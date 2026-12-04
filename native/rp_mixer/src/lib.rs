use std::{ffi::{CStr, c_char}, fs::File};
use symphonia::{core::{audio::SampleBuffer, codecs::DecoderOptions, formats::FormatOptions,
    io::MediaSourceStream, meta::MetadataOptions, probe::Hint}, default::{get_codecs, get_probe}};

// Return the beat period and first beat phase in milliseconds, packed for Dart.
fn estimate(onsets: &[f64]) -> Option<u32> {
    if onsets.len() < 500 { return None; }
    let mut best = (0.0, 0);
    for lag in 32..=100 {
        let mut dot = 0.0;
        let mut left = 0.0;
        let mut right = 0.0;
        for (a, b) in onsets.iter().skip(lag).zip(onsets) {
            dot += a * b;
            left += a * a;
            right += b * b;
        }
        let score = dot / (left * right).sqrt().max(1e-12);
        if score > best.0 { best = (score, lag); }
    }
    if best.0 < 0.38 { return None; }
    let mut bins = vec![0.0; best.1];
    for (i, value) in onsets.iter().enumerate() { bins[i % best.1] += value; }
    let phase = bins.iter().enumerate().max_by(|a,b| a.1.total_cmp(b.1))?.0;
    Some(((best.1 as u32 * 10) << 16) | (phase as u32 * 10))
}

fn open_input(path: &str) -> Option<File> {
    #[cfg(target_os = "android")]
    if let Some(number) = path.strip_prefix("/proc/self/fd/") {
        use std::os::fd::{BorrowedFd, RawFd};
        let fd = number.parse::<RawFd>().ok()?;
        if fd < 0 { return None; }
        // Kotlin retains the descriptor until this synchronous analysis finishes.
        let owned = unsafe { BorrowedFd::borrow_raw(fd) }.try_clone_to_owned().ok()?;
        return Some(File::from(owned));
    }
    File::open(path).ok()
}

// Estimate major/minor key from short mono windows using pitch-class energy.
// Once a bin reaches full scale, later packets cannot increase its value.
fn update_peak(peak: &mut u8, samples: &[f32]) {
    if *peak == u8::MAX {
        return;
    }
    let amplitude = samples.iter().fold(0.0_f32, |p, v| p.max(v.abs()));
    *peak = (*peak).max((amplitude * 255.0) as u8);
}

fn add_chroma(samples: &[f32], channels: usize, rate: u32, chroma: &mut [f64;12], mono: &mut Vec<f64>) {
    let stride = (rate / 4000).max(1) as usize;
    mono.clear();
    mono.extend(samples.chunks_exact(channels * stride).map(|frame|
        frame.iter().map(|v| *v as f64).sum::<f64>() / frame.len() as f64));
    if mono.len()<128 {return;}
    for note in 48..84 {
        let hz=440.0 * 2f64.powf((note as f64-69.0)/12.0);
        let c=2.0*(std::f64::consts::TAU * hz * stride as f64 / rate as f64).cos();
        let (mut a,mut b)=(0.,0.);
        for v in mono.iter() {let y=v+c*a-b;b=a;a=y;}
        chroma[note%12]+=(a*a+b*b-c*a*b).max(0.).sqrt();
    }
}

fn estimate_key(chroma:[f64;12])->u32 {
    let profiles=[[6.35,2.23,3.48,2.33,4.38,4.09,2.52,5.19,2.39,3.66,2.29,2.88],
                  [6.33,2.68,3.52,5.38,2.60,3.53,2.54,4.75,3.98,2.69,3.34,3.17]];
    let mean=chroma.iter().sum::<f64>()/12.;
    let mut best=(0.0,0);
    for (mode,p) in profiles.iter().enumerate(){
        let pm=p.iter().sum::<f64>()/12.;
        for root in 0..12{
            let (mut dot,mut aa,mut bb)=(0.,0.,0.);
            for i in 0..12{let a=chroma[(i+root)%12]-mean;let b=p[i]-pm;dot+=a*b;aa+=a*a;bb+=b*b;}
            let score=dot/(aa*bb).sqrt().max(1e-9);
            if score>best.0{best=(score,1+(mode*12+root) as u32);}
        }
    }
    if best.0>0.55{best.1}else{0}
}

fn analyze(path: &str, mut waveform: Option<(&mut [u8], u32, &mut u32)>) -> Option<u32> {
    let file = open_input(path)?;
    let stream = MediaSourceStream::new(Box::new(file), Default::default());
    let mut reader = get_probe().format(&Hint::new(), stream, &FormatOptions::default(),
        &MetadataOptions::default()).ok()?.format;
    let (id, mut decoder) = reader.tracks().iter().find_map(|track|
        get_codecs().make(&track.codec_params, &DecoderOptions::default()).ok()
            .map(|decoder| (track.id, decoder)))?;
    let mut onsets = Vec::with_capacity(2400);
    let (mut sum, mut frames, mut previous) = (0.0_f64, 0_usize, 0.0_f64);
    let mut scratch: Option<SampleBuffer<f32>> = None;
    let mut scratch_capacity = 0;
    let deadline = std::time::Instant::now() + std::time::Duration::from_secs(12);
    let mut chroma=[0.;12];
    let mut mono = Vec::new();
    let mut tonal_window=Vec::new();
    let mut frame_index = 0u64;
    while waveform.is_some() || (onsets.len() < 2400 && std::time::Instant::now() < deadline) {
        let Ok(packet) = reader.next_packet() else { break };
        if packet.track_id() != id { continue; }
        let Ok(audio) = decoder.decode(&packet) else { continue };
        let spec = *audio.spec();
        let capacity = audio.capacity() * spec.channels.count();
        if capacity > scratch_capacity {
            scratch_capacity = capacity;
            scratch = Some(SampleBuffer::<f32>::new(audio.capacity() as u64, spec));
        }
        let samples = scratch.as_mut()?;
        samples.copy_interleaved_ref(audio);
        let channels = spec.channels.count();
        if let Some((peaks, duration, _key)) = waveform.as_mut() {
            // Process one contiguous slice per display bin. Avoid integer division
            // and peak writes for every individual decoded frame.
            // Sample about 200 ms every 3 seconds in the first minute.
            if frame_index < spec.rate as u64 * 60 && frame_index % (spec.rate as u64*3) < spec.rate as u64/5 {
                tonal_window.extend_from_slice(samples.samples());
            } else if !tonal_window.is_empty() {
                add_chroma(&tonal_window, channels, spec.rate, &mut chroma, &mut mono);
                tonal_window.clear();
            }
            let scale = peaks.len() as u64 * 1000;
            let denominator = spec.rate as u64 * *duration as u64;
            let mut remaining = samples.samples();
            while !remaining.is_empty() {
                let bin = frame_index * scale / denominator;
                if bin >= peaks.len() as u64 {
                    frame_index += (remaining.len() / channels) as u64;
                    break;
                }
                let boundary = ((bin + 1) * denominator).div_ceil(scale);
                let count = (boundary - frame_index).min((remaining.len() / channels) as u64);
                let (part, rest) = remaining.split_at(count as usize * channels);
                update_peak(&mut peaks[bin as usize], part);
                remaining = rest;
                frame_index += count;
            }
            if onsets.len() >= 2400 { continue; }
        }
        for frame in samples.samples().chunks_exact(channels) {
            sum += frame.iter().map(|x| (*x as f64).abs()).sum::<f64>() / frame.len() as f64;
            frames += 1;
            if frames >= (spec.rate as usize / 100).max(1) {
                let energy = sum / frames as f64;
                onsets.push((energy - previous).max(0.0));
                previous = energy; frames = 0; sum = 0.0;
            }
        }
    }
    if let Some((_,_,key))=waveform.as_mut(){**key=estimate_key(chroma);}
    if waveform.is_some() && frame_index > 0 { Some(estimate(&onsets).unwrap_or(0)) } else { estimate(&onsets) }
}

/// The caller owns a NUL-terminated UTF-8 path for the duration of the call.
#[no_mangle]
pub unsafe extern "C" fn rp_beat_grid(path: *const c_char) -> u32 {
    if path.is_null() { return 0; }
    std::panic::catch_unwind(|| CStr::from_ptr(path).to_str().ok().and_then(|p| analyze(p, None)).unwrap_or(0)).unwrap_or(0)
}

/// Caller provides 8192 writable peak bins and a NUL-terminated path.
#[no_mangle]
pub unsafe extern "C" fn rp_waveform(path: *const c_char, bins: *mut u8, duration: u32) -> i64 {
    if path.is_null() || bins.is_null() || duration == 0 { return -1; }
    std::panic::catch_unwind(|| {
        let peaks = std::slice::from_raw_parts_mut(bins, 8192);
        peaks.fill(0);
        let mut key=0;
        CStr::from_ptr(path).to_str().ok()
            .and_then(|path| analyze(path, Some((peaks, duration,&mut key))))
            .map(|grid| (i64::from(key)<<32)|i64::from(grid)).unwrap_or(-1)
    }).unwrap_or(-1)
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn waveform_matches_scalar_for_partial_blocks_and_clipping() {
        let data = [0.0, -0.12, 0.1, f32::NAN, -0.73, 0.9, -1.5, 0.0, 0.2];
        for start in 0..=data.len() {
            for end in start..=data.len() {
                let part = &data[start..end];
                let old = part.iter().fold(0.0_f32, |p, v| p.max(v.abs()));
                for initial in [0, 127, 255] {
                    let mut peak = initial;
                    update_peak(&mut peak, part);
                    assert_eq!(peak, initial.max((old * 255.0) as u8));
                }
            }
        }
    }
    #[test]
    fn tonal_profile_and_silence() {
        assert_eq!(estimate_key([0.;12]),0);
        assert_eq!(estimate_key([6.35,2.23,3.48,2.33,4.38,4.09,2.52,5.19,2.39,3.66,2.29,2.88]),1);
    }
    #[test]
    fn regular_beats_and_silence() {
        let mut signal = vec![0.0; 2000];
        for i in (7..2000).step_by(50) { signal[i] = 1.0; }
        assert_eq!(estimate(&signal), Some((500 << 16) | 70));
        assert_eq!(estimate(&vec![0.0; 1000]), None);
    }
}
