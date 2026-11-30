; Generated Code Do Not Modify
; package org.allbinary.media.audio

class SoundStrings extends JObject {
    f_STOP_ALL := JNull
    f_CLOSE_ALL := JNull
    f_SOUND := JNull
    f_INIT_SOUND := JNull
    f_STOPPING_SOUND := JNull
    f_CLOSING_SOUND := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "SoundStrings")
            return
        SoundStrings.f_instance := SoundStrings().jinit_SoundStrings_0()
    }

    initFields_SoundStrings() {
        this.f_STOP_ALL := "stopAll"
        this.f_CLOSE_ALL := "closeAll"
        this.f_SOUND := " Sound: "
        this.f_INIT_SOUND := "Initializing Sound: "
        this.f_STOPPING_SOUND := "Stopping Sound: "
        this.f_CLOSING_SOUND := "Closing Sound: "
    }

    jinit_SoundStrings_0() {
        this.jinit_JObject_0()
        this.initFields_SoundStrings()
        return this
    }
    static getInstance_0() {
        return SoundStrings.f_instance
    }
}


