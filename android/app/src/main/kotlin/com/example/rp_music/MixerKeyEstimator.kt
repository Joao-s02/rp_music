package com.example.rp_music

import java.nio.ByteBuffer
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.pow
import kotlin.math.sqrt

/** Krumhansl major/minor profiles and key numbering used by rp_mixer. */
internal class MixerKeyEstimator {
    private val chroma = DoubleArray(12)
    private var rate = 0
    private var channels = 0
    private var position = 0L
    private var stride = 1
    private var sum = 0.0
    private var count = 0
    private var window = DoubleArray(0)
    private var size = 0

    fun accept(buffer: ByteBuffer, offset: Int, frames: Int, channels: Int, floats: Boolean, rate: Int) {
        if (this.rate != rate || this.channels != channels) {
            finishWindow()
            this.rate = rate
            this.channels = channels
            stride = (rate / 4000).coerceAtLeast(1)
            window = DoubleArray(rate / 5 / stride + 1)
            position = 0
        }
        // Analyze 200 ms every three seconds during the first minute.
        val end = position + frames
        var frame = position
        val period = rate * 3L
        while (frame < end && frame < rate * 60L) {
            val phase = frame % period
            val width = rate / 5
            if (phase >= width) {
                frame += period - phase
                continue
            }
            val length = minOf(end - frame, width - phase).toInt()
            val bytes = if (floats) 4 else 2
            var index = offset + (frame - position).toInt() * channels * bytes
            repeat(length) {
                repeat(channels) {
                    sum += if (floats) buffer.getFloat(index).toDouble() else buffer.getShort(index) / 32768.0
                    index += bytes
                }
                if (++count == stride) {
                    window[size++] = sum / (stride * channels)
                    sum = 0.0
                    count = 0
                }
            }
            frame += length
            if (phase + length == width.toLong()) finishWindow()
        }
        position = end
    }

    private fun finishWindow() {
        if (size >= 128) {
            for (note in 48 until 84) {
                val hz = 440.0 * 2.0.pow((note - 69) / 12.0)
                val coefficient = 2 * cos(2 * PI * hz * stride / rate)
                var previous = 0.0
                var older = 0.0
                for (i in 0 until size) {
                    val next = window[i] + coefficient * previous - older
                    older = previous
                    previous = next
                }
                chroma[note % 12] += sqrt((previous * previous + older * older - coefficient * previous * older).coerceAtLeast(0.0))
            }
        }
        size = 0
        sum = 0.0
        count = 0
    }

    fun result(): Int {
        finishWindow()
        val mean = chroma.average()
        var best = 0.55
        var key = 0
        for ((mode, profile) in profiles.withIndex()) {
            val center = profile.average()
            for (root in 0 until 12) {
                var dot = 0.0
                var signal = 0.0
                var model = 0.0
                for (i in profile.indices) {
                    val x = chroma[(i + root) % 12] - mean
                    val y = profile[i] - center
                    dot += x * y
                    signal += x * x
                    model += y * y
                }
                val score = dot / sqrt(signal * model).coerceAtLeast(1e-9)
                if (score > best) {
                    best = score
                    key = 1 + mode * 12 + root
                }
            }
        }
        return key
    }

    private companion object {
        val profiles = arrayOf(
            doubleArrayOf(6.35,2.23,3.48,2.33,4.38,4.09,2.52,5.19,2.39,3.66,2.29,2.88),
            doubleArrayOf(6.33,2.68,3.52,5.38,2.60,3.53,2.54,4.75,3.98,2.69,3.34,3.17)
        )
    }
}
