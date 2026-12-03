package com.ryanheise.just_audio;

import androidx.media3.common.C;
import androidx.media3.common.audio.BaseAudioProcessor;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** Per-deck crossover and swept filter. Coefficient updates keep stream history. */
final class RpMixProcessor extends BaseAudioProcessor {
    private volatile int[] tone = new int[4];
    private double[] bass, treble, filter;
    private boolean bypassed;
    void setTone(int low,int mid,int high,int sweep) { tone = new int[]{low,mid,high,sweep}; }
    @Override protected AudioFormat onConfigure(AudioFormat format) {
        return format.encoding == C.ENCODING_PCM_16BIT ? format : AudioFormat.NOT_SET;
    }
    @Override protected void onFlush() {
        int n = inputAudioFormat.channelCount;
        if (n > 0) { bass=new double[n]; treble=new double[n]; filter=new double[n]; }
        bypassed=true;
    }
    private double coefficient(double hz) { return 1-Math.exp(-2*Math.PI*hz/inputAudioFormat.sampleRate); }
    @Override public void queueInput(ByteBuffer input) {
        // Media3 may pass its shared empty buffer while draining the audio sink.
        if (!input.hasRemaining()) return;
        ByteBuffer out=replaceOutputBuffer(input.remaining()).order(ByteOrder.LITTLE_ENDIAN);
        int[] t=tone;
        if(t[0]==0 && t[1]==0 && t[2]==0 && t[3]==0) {
            out.put(input); out.flip(); bypassed=true; return;
        }
        if(bypassed) {
            java.util.Arrays.fill(bass,0); java.util.Arrays.fill(treble,0); java.util.Arrays.fill(filter,0);
            bypassed=false;
        }
        input.order(ByteOrder.LITTLE_ENDIAN);
        double low=coefficient(250), high=coefficient(3500);
        double l=Math.pow(10,t[0]/20.0),m=Math.pow(10,t[1]/20.0),h=Math.pow(10,t[2]/20.0);
        double cutoff=coefficient(t[3]<0 ? 20000*Math.pow(.015,-t[3]/100.0) : 20*Math.pow(150,t[3]/100.0));
        while(input.hasRemaining()) for(int ch=0; ch<bass.length; ch++) {
            double x=input.getShort();
            bass[ch]+=low*(x-bass[ch]); treble[ch]+=high*(x-treble[ch]);
            x=l*bass[ch]+m*(treble[ch]-bass[ch])+h*(x-treble[ch]);
            filter[ch]+=cutoff*(x-filter[ch]);
            if(t[3]<0) x=filter[ch]; else if(t[3]>0) x-=filter[ch];
            out.putShort((short)Math.round(Math.max(-32768,Math.min(32767,x))));
        }
        out.flip();
    }
}
