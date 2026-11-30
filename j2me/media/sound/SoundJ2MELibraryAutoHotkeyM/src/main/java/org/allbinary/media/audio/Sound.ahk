; Generated Code Do Not Modify
; package org.allbinary.media.audio

class Sound extends JObject {
    static jinterfaces := " SoundInterface Runnable "
    f_resource := JNull
    f_player := JNull

    initFields_Sound() {
        this.f_player := NoPlayer.f_NO_PLAYER
    }
    jinit_Sound_1(l_resource) {
        this.jinit_JObject_0()
        this.initFields_Sound()
        this.f_resource := l_resource
        return this
    }
    getResource_0() {
        return this.f_resource
    }
    getPlayerP_0() {
        return this.f_player
    }
    setPlayerP_1(l_player) {
        this.f_player := l_player
    }
    init_0() {
    }
    getDuration_0() {
        return JR.i32(-(1))
    }
    run_0() {
        try {
            this.f_player.start_0()
        } catch Any as jcaughtN70493e {
            jcaughtN70493 := JR.caught(jcaughtN70493e)
            if (JR.instanceOf(jcaughtN70493, "Exception")) {
                l_e := jcaughtN70493
            l_commonStrings := CommonStrings.getInstance_0()
            PreLogUtil.put_3(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN)
            } else {
                throw jcaughtN70493
            }
        }
    }
}


