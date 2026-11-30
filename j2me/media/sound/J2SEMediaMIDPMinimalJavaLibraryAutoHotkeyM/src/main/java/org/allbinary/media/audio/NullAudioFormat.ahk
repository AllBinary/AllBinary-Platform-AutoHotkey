; Generated Code Do Not Modify
; package org.allbinary.media.audio

class NullAudioFormat extends JObject {
    static f_NULL_AUDIO_FORMAT := JNull

    static __New() {
        if (this.Prototype.__Class != "NullAudioFormat")
            return
        NullAudioFormat.f_NULL_AUDIO_FORMAT := AudioFormat().jinit_AudioFormat_7(AudioFormat.f_Encoding.f_PCM_UNSIGNED, JR.f32(0.0), 0, 0, 0, JR.f32(0.0), false)
    }

    initFields_NullAudioFormat() {
    }

    jinit_NullAudioFormat_0() {
        this.jinit_JObject_0()
        this.initFields_NullAudioFormat()
        return this
    }
}


