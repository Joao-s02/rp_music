package com.example.rp_music

import android.content.Context
import android.media.AudioFormat
import android.media.MediaCodec
import android.media.MediaExtractor
import android.media.MediaFormat
import android.net.Uri
import android.os.SystemClock
import java.nio.ByteOrder
import kotlin.math.abs

/** Decode audio through the same Android codec registry available to local playback. */
internal fun decodeMixerWaveform(context: Context, id: String, durationMs: Int, startMs: Int = 0, endMs: Int = durationMs, keyEstimator: MixerKeyEstimator? = null): ByteArray? {
    if (startMs < 0 || endMs > durationMs || startMs >= endMs) return null
    val extractor = MediaExtractor()
    try {
        if (id.startsWith("content://")) extractor.setDataSource(context, Uri.parse(id), null)
        else extractor.setDataSource(id)
        val track = (0 until extractor.trackCount).firstOrNull {
            extractor.getTrackFormat(it).getString(MediaFormat.KEY_MIME)?.startsWith("audio/") == true
        } ?: return null
        extractor.selectTrack(track)
        val format = extractor.getTrackFormat(track)
        val codec = MediaCodec.createDecoderByType(format.getString(MediaFormat.KEY_MIME)!!)
        try {
            codec.configure(format, null, null, 0)
            codec.start()
            val partial = startMs != 0 || endMs != durationMs
            val peaks = ByteArray(if (partial) 1024 else 8192)
            val info = MediaCodec.BufferInfo()
            var inputDone = false
            var gotFrames = false
            var lastActivity = SystemClock.elapsedRealtime()
            var rate = format.getInteger(MediaFormat.KEY_SAMPLE_RATE)
            var channels = format.getInteger(MediaFormat.KEY_CHANNEL_COUNT)
            var encoding = AudioFormat.ENCODING_PCM_16BIT
            val origin = extractor.sampleTime.coerceAtLeast(0)
            val startUs = origin + startMs * 1000L
            val spanUs = (endMs - startMs) * 1000L
            if (startMs > 0) extractor.seekTo(startUs, MediaExtractor.SEEK_TO_PREVIOUS_SYNC)
            while (SystemClock.elapsedRealtime() - lastActivity < 10000) {
                while (!inputDone) {
                    val input = codec.dequeueInputBuffer(0)
                    if (input < 0) break
                    val buffer = codec.getInputBuffer(input) ?: return null
                    buffer.clear()
                    val count = extractor.readSampleData(buffer, 0)
                    inputDone = count < 0
                    codec.queueInputBuffer(input, 0, count.coerceAtLeast(0),
                        if (inputDone) 0 else extractor.sampleTime,
                        if (inputDone) MediaCodec.BUFFER_FLAG_END_OF_STREAM else 0)
                    if (!inputDone) extractor.advance()
                    lastActivity = SystemClock.elapsedRealtime()
                }
                val output = codec.dequeueOutputBuffer(info, 5000)
                if (output == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    val pcm = codec.outputFormat
                    rate = pcm.getInteger(MediaFormat.KEY_SAMPLE_RATE)
                    channels = pcm.getInteger(MediaFormat.KEY_CHANNEL_COUNT)
                    if (pcm.containsKey("pcm-encoding")) encoding = pcm.getInteger("pcm-encoding")
                    if (encoding != AudioFormat.ENCODING_PCM_FLOAT && encoding != AudioFormat.ENCODING_PCM_16BIT) return null
                }
                if (output < 0) continue
                try {
                    if (info.size > 0 && info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG == 0) {
                        val buffer = codec.getOutputBuffer(output) ?: return null
                        buffer.order(ByteOrder.nativeOrder())
                        buffer.limit(info.offset + info.size)
                        buffer.position(info.offset)
                        val floats = encoding == AudioFormat.ENCODING_PCM_FLOAT
                        if (rate <= 0 || channels <= 0) return null
                        val frames = info.size / ((if (floats) 4 else 2) * channels)
                        val offsetUs = info.presentationTimeUs - startUs
                        if (partial && offsetUs >= spanUs) return if (gotFrames) peaks else null
                        keyEstimator?.accept(buffer, info.offset, frames, channels, floats, rate)
                        if (collectWavePeaks(buffer, info.offset, frames, channels, floats, rate, offsetUs, spanUs, peaks)) gotFrames = true
                    }
                } finally { codec.releaseOutputBuffer(output, false) }
                if (info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) return if (gotFrames) peaks else null
                lastActivity = SystemClock.elapsedRealtime()
            }
            return null
        } finally { codec.release() }
    } finally { extractor.release() }
}


internal fun collectWavePeaks(buffer: java.nio.ByteBuffer, offset: Int, frames: Int, channels: Int,
                              floats: Boolean, rate: Int, offsetUs: Long, spanUs: Long, peaks: ByteArray): Boolean {
    var wrote = false
    // Convert time to a frame boundary once per display column.
    // Within the column only compare PCM magnitudes.
    var frame = if (offsetUs < 0) ((-offsetUs * rate + 999999) / 1000000).coerceAtMost(frames.toLong()).toInt() else 0
    val bytesPerSample = if (floats) 4 else 2
    buffer.position(offset + frame * channels * bytesPerSample)
    while (frame < frames) {
        val timeUs = offsetUs + frame * 1000000L / rate
        if (timeUs >= spanUs) break
        val bin = (timeUs * peaks.size / spanUs).toInt()
        val nextUs = ((bin + 1L) * spanUs + peaks.size - 1) / peaks.size
        val nextFrame = (((nextUs - offsetUs) * rate + 999999) / 1000000)
            .coerceIn(frame.toLong() + 1, frames.toLong()).toInt()
        val count = (nextFrame - frame) * channels
        val peak = if (floats) {
            var max = 0f
            repeat(count) { max = maxOf(max, abs(buffer.float)) }
            (max * 255f).toInt().coerceIn(0, 255)
        } else {
            var max = 0
            repeat(count) { max = maxOf(max, abs(buffer.short.toInt())) }
            max * 255 / 32768
        }
        if (peak > (peaks[bin].toInt() and 255)) peaks[bin] = peak.toByte()
        wrote = true
        frame = nextFrame
    }
    return wrote
}
