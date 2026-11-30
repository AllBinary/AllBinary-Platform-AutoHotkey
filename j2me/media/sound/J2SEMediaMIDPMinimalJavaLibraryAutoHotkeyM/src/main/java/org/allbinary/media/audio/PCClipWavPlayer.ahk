; Generated Code Do Not Modify
; package org.allbinary.media.audio

class PCClipWavPlayer extends BasicPlayer {
    static jinterfaces := " LineListener "
    f_logUtil := JNull
    f_audioInputStream := JNull
    f_clip := JNull

    initFields_PCClipWavPlayer() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PCClipWavPlayer_1(l_inputStream) {
        this.jinit_BasicPlayer_0()
        this.initFields_PCClipWavPlayer()
        l_audioInputStream := AudioInputStream().jinit_AudioInputStream_3(ByteArrayInputStream().jinit_ByteArrayInputStream_1(NullUtil.getInstance_0().f_NULL_BYTE_ARRAY), NullAudioFormat.f_NULL_AUDIO_FORMAT, 0)
        l_clip := NullClip().jinit_NullClip_0()
        try {
            l_audioInputStream := AudioSystem.getAudioInputStream_1(l_inputStream)
            l_clip := this.create_1(l_audioInputStream)
            if ((l_clip == JNull)) {
                this.f_logUtil.put_4("Clip was null", this, this.f_commonStrings.f_CONSTRUCTOR, Exception().jinit_Exception_0())
                throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            }
        } catch Any as jcaughtN83032e {
            jcaughtN83032 := JR.caught(jcaughtN83032e)
            if (JR.instanceOf(jcaughtN83032, "Exception")) {
                l_e := jcaughtN83032
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN83032
            }
        }
        this.f_audioInputStream := l_audioInputStream
        this.f_clip := l_clip
        return this
    }
    close_0() {
        MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer_PCClipWavPlayer_Anon_close_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(this))
    }
    close2_0() {
        this.f_clip.drain_0()
        this.f_clip.flush_0()
        this.f_clip.close_0()
    }
    getContentType_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    start_0() {
        MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer_PCClipWavPlayer_Anon_start_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(this))
    }
    start2_0() {
        this.f_clip.setFramePosition_1(0)
        this.f_clip.loop_1(this.getLoopCount_0())
        this.f_clip.start_0()
        super.start_0()
    }
    create_1(l_audioInputStream) {
        l_clip := AudioSystem.getClip_0()
        l_clip.addLineListener_1(this)
        l_clip.open_1(l_audioInputStream)
        return l_clip
    }
    stop_0() {
        MusicThreadPool.getInstance_0().runTask_1(PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1().jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(this))
    }
    stop2_0() {
        this.f_clip.stop_0()
        super.stop_0()
    }
    getControl_1(l_controlType) {
        return NullControl().jinit_NullControl_0()
    }
    getControls_0() {
        return JR.newArray(0, JNull)
    }
    setVolume_2(l_leftVolume, l_rightVolume) {
        this.setVolumeF_1(JR.f32(JR.fdiv((JR.f32(l_leftVolume)), JR.f32(100.0))))
    }
    getVolume_0() {
        l_masterGainFloatControl := this.f_clip.getControl_1(FloatControl.f_Type.f_MASTER_GAIN)
        return JR.f32(Math.pow_2(JR.f32(10.0), JR.fdiv(l_masterGainFloatControl.getValue_0(), JR.f32(20.0))))
    }
    setVolumeF_1(l_volume) {
        if (((l_volume < JR.f32(0.0)) || (l_volume > JR.f32(1.0)))) {
            throw JR.throwable(IllegalArgumentException().jinit_IllegalArgumentException_1(("Volume: " . JR.floatString(l_volume))))
        }
        l_masterGainFloatControl := this.f_clip.getControl_1(FloatControl.f_Type.f_MASTER_GAIN)
        l_masterGainFloatControl.setValue_1(JR.f32(JR.f32(20.0) * JR.f32(Math.log10_1(l_volume))))
    }
    getDuration_0() {
        return JR.ldiv(this.f_clip.getMicrosecondLength_0(), 1000)
    }
    update_1(l_event) {
        if (l_event.getType_0().equals_1(LineEvent.f_Type.f_STOP)) {
            l_size := this.f_listenersList.size_0()
            l_index := 0
            jforN85238 := true
            while ((jforN85238 ? (jforN85238 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_listener := this.f_listenersList.get_1(l_size)
                l_listener.playerUpdate_3(this, PlayerListener.f_END_OF_MEDIA, JNull)
            }
        }
    }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 extends ARunnable {
    f_jouter := JNull

    initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1() {
    }
        jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(l_jouter) {
            this.jinit_ARunnable_0()
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            try {
                this.f_jouter.close2_0()
            } catch Any as jcaughtN85588e {
                jcaughtN85588 := JR.caught(jcaughtN85588e)
                if (JR.instanceOf(jcaughtN85588, "Exception")) {
                    l_e := jcaughtN85588
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
                } else {
                    throw jcaughtN85588
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 extends ARunnable {
    f_jouter := JNull

    initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1() {
    }
        jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(l_jouter) {
            this.jinit_ARunnable_0()
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            try {
                this.f_jouter.start2_0()
            } catch Any as jcaughtN85863e {
                jcaughtN85863 := JR.caught(jcaughtN85863e)
                if (JR.instanceOf(jcaughtN85863, "Exception")) {
                    l_e := jcaughtN85863
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
                } else {
                    throw jcaughtN85863
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 extends ARunnable {
    f_jouter := JNull

    initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1() {
    }
        jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(l_jouter) {
            this.jinit_ARunnable_0()
            this.initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1()
            this.f_jouter := l_jouter
            return this
        }
        run_0() {
            try {
                this.f_jouter.stop2_0()
            } catch Any as jcaughtN86138e {
                jcaughtN86138 := JR.caught(jcaughtN86138e)
                if (JR.instanceOf(jcaughtN86138, "Exception")) {
                    l_e := jcaughtN86138
                PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
                } else {
                    throw jcaughtN86138
                }
            }
        }
}


