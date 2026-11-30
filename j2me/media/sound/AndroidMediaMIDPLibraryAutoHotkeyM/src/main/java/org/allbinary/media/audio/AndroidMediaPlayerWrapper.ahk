; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AndroidMediaPlayerWrapper extends BasicPlayer {
    f_logUtil := JNull
    f_mediaPlayer := JNull
    static f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidMediaPlayerWrapper")
            return
        AndroidMediaPlayerWrapper.f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER := AndroidMediaPlayerWrapper.createPlayerWrapper_0()
    }

    initFields_AndroidMediaPlayerWrapper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_mediaPlayer := NullAndroidCanvas.f_NULL_MEDIA_PLAYER
    }
    static createPlayerWrapper_0() {
        try {
            return AndroidMediaPlayerWrapper().jinit_AndroidMediaPlayerWrapper_1(StringUtil.getInstance_0().f_EMPTY_STRING)
        } catch Any as jcaughtN73205e {
            jcaughtN73205 := JR.caught(jcaughtN73205e)
            if (JR.instanceOf(jcaughtN73205, "Exception")) {
                l_e := jcaughtN73205
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN73205
            }
        }
    }
    jinit_AndroidMediaPlayerWrapper_1(l_resource) {
        this.jinit_BasicPlayer_0()
        this.initFields_AndroidMediaPlayerWrapper()
        try {
            if ((JR.eq(l_resource, StringUtil.getInstance_0().f_EMPTY_STRING))) {
            } else {
                l_resourceUtil := ResourceUtil.getInstance_0()
                l_mediaPlayer := MediaPlayer.create_2(l_resourceUtil.getContext_0(), l_resourceUtil.getResourceId_1(l_resource).intValue_0())
                if ((l_mediaPlayer == JNull)) {
                    throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Failed to create media player for: ").append_1(l_resource).append_1(" with id: ").append_1(l_resourceUtil.getResourceId_1(l_resource).toString_0()).toString_0()))
                }
                this.setMediaPlayer_1(l_mediaPlayer)
                this.f_mediaPlayer.setLooping_1(false)
            }
        } catch Any as jcaughtN73495e {
            jcaughtN73495 := JR.caught(jcaughtN73495e)
            if (JR.instanceOf(jcaughtN73495, "Exception")) {
                l_e := jcaughtN73495
            this.f_logUtil.put_4((this.f_commonStrings.f_EXCEPTION_LABEL . l_resource), this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73495
            }
        }
        return this
    }
    setLoopCount_1(l_count) {
        super.setLoopCount_1(l_count)
        if (((!JR.eq(this.f_mediaPlayer, NullAndroidCanvas.f_NULL_MEDIA_PLAYER)) && (this.f_mediaPlayer != JNull))) {
            if ((l_count == 0)) {
                this.f_mediaPlayer.setLooping_1(false)
            } else {
            }
        }
    }
    addPlayerListener_1(l_playerListener) {
        super.addPlayerListener_1(l_playerListener)
    }
    removePlayerListener_1(l_playerListener) {
        super.removePlayerListener_1(l_playerListener)
    }
    getState_0() {
        if (this.f_mediaPlayer.isPlaying_0()) {
            return Player.f_STARTED
        } else {
            return Player.f_PREFETCHED
        }
    }
    close_0() {
        try {
            this.f_mediaPlayer.release_0()
            this.f_mediaPlayer := NullAndroidCanvas.f_NULL_MEDIA_PLAYER
        } catch Any as jcaughtN74617e {
            jcaughtN74617 := JR.caught(jcaughtN74617e)
            if (JR.instanceOf(jcaughtN74617, "Exception")) {
                l_e := jcaughtN74617
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CLOSE, l_e)
            } else {
                throw jcaughtN74617
            }
        }
    }
    start_0() {
        try {
            if (this.f_mediaPlayer.isPlaying_0()) {
                this.f_mediaPlayer.pause_0()
                this.f_mediaPlayer.seekTo_1(0)
            }
            this.f_mediaPlayer.start_0()
            super.start_0()
        } catch Any as jcaughtN74830e {
            jcaughtN74830 := JR.caught(jcaughtN74830e)
            if (JR.instanceOf(jcaughtN74830, "Exception")) {
                l_e := jcaughtN74830
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_START_METHOD_NAME, l_e)
            } else {
                throw jcaughtN74830
            }
        }
    }
    stop_0() {
        try {
            this.f_mediaPlayer.stop_0()
            this.f_mediaPlayer.prepare_0()
            super.stop_0()
        } catch Any as jcaughtN75128e {
            jcaughtN75128 := JR.caught(jcaughtN75128e)
            if (JR.instanceOf(jcaughtN75128, "Exception")) {
                l_e := jcaughtN75128
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "stop", l_e)
            } else {
                throw jcaughtN75128
            }
        }
    }
    update_1(l_event) {
        this.f_logUtil.putF_3(("LineEvent: " . l_event), this, this.f_commonStrings.f_UPDATE)
        l_size := this.f_listenersList.size_0()
        l_index := 0
        jforN75450 := true
        while ((jforN75450 ? (jforN75450 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_listener := this.f_listenersList.f_objectArray[l_index + 1]
            l_listener.playerUpdate_3(this, l_event, NullUtil.getInstance_0().f_NULL_OBJECT)
        }
    }
    setVolume_2(l_leftVolume, l_rightVolume) {
        this.f_mediaPlayer.setVolume_2(JR.f32(JR.fdiv((JR.f32(l_leftVolume)), JR.f32(100.0))), JR.f32(JR.fdiv((JR.f32(l_rightVolume)), JR.f32(100.0))))
    }
    getDuration_0() {
        return JR.d2l(this.f_mediaPlayer.getDuration_0())
    }
    setMediaPlayer_1(l_mediaPlayer) {
        this.f_mediaPlayer := l_mediaPlayer
    }
    getMediaPlayer_0() {
        return this.f_mediaPlayer
    }
}


