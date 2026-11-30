; Generated Code Do Not Modify
; package org.allbinary.audio

class AudioContentTypeDataFactory extends JObject {
    f_MIME_AUDIO_TONE := JNull
    f_MIME_AUDIO_AMR := JNull
    f_MIME_AUDIO_AMR_WB := JNull
    f_MIME_AUDIO_WAV := JNull
    f_MIME_AUDIO_MIDI := JNull
    f_MIME_AUDIO_SP_MIDI := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AudioContentTypeDataFactory")
            return
        AudioContentTypeDataFactory.f_instance := AudioContentTypeDataFactory().jinit_AudioContentTypeDataFactory_0()
    }

    initFields_AudioContentTypeDataFactory() {
        this.f_MIME_AUDIO_TONE := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/x-tone-seq")
        this.f_MIME_AUDIO_AMR := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/amr")
        this.f_MIME_AUDIO_AMR_WB := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/amr-wb")
        this.f_MIME_AUDIO_WAV := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/x-wav")
        this.f_MIME_AUDIO_MIDI := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/midi")
        this.f_MIME_AUDIO_SP_MIDI := AudioContentTypeData().jinit_AudioContentTypeData_1("audio/sp-midi")
    }
    static getInstance_0() {
        return AudioContentTypeDataFactory.f_instance
    }
    jinit_AudioContentTypeDataFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AudioContentTypeDataFactory()
        return this
    }
}


