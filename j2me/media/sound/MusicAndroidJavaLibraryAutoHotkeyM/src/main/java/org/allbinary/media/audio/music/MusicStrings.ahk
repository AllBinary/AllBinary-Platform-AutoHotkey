; Generated Code Do Not Modify
; package org.allbinary.media.audio.music

class MusicStrings extends JObject {
    f_SONG_EXTRA := JNull
    f_LEFT_VOLUME := JNull
    f_RIGHT_VOLUME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MusicStrings")
            return
        MusicStrings.f_instance := MusicStrings().jinit_MusicStrings_0()
    }

    initFields_MusicStrings() {
        this.f_SONG_EXTRA := "SONG"
        this.f_LEFT_VOLUME := "LEFT_VOLUME"
        this.f_RIGHT_VOLUME := "RIGHT_VOLUME"
    }

    jinit_MusicStrings_0() {
        this.jinit_JObject_0()
        this.initFields_MusicStrings()
        return this
    }
    static getInstance_0() {
        return MusicStrings.f_instance
    }
}


