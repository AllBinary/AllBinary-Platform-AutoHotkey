; Generated Code Do Not Modify
; package org.allbinary.media.audio.music

class BaseMusicService extends Service {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_commonStateStrings := JNull
    f_ALREADY_PLAYING := JNull
    f_WAITING_FOR_MUSIC_TO_END := JNull
    f_player := JNull
    f_songId := 0
    f_leftVolume := 0
    f_rightVolume := 0

    initFields_BaseMusicService() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonStateStrings := CommonStateStrings.getInstance_0()
        this.f_ALREADY_PLAYING := "This is one song per music service"
        this.f_WAITING_FOR_MUSIC_TO_END := "Waiting for music to end"
        this.f_player := NullAndroidCanvas.f_NULL_MEDIA_PLAYER
        this.f_songId := JR.i32(-(1))
        this.f_leftVolume := JR.i32(-(1))
        this.f_rightVolume := JR.i32(-(1))
    }

    jinit_BaseMusicService_0() {
        this.jinit_Service_0()
        this.initFields_BaseMusicService()
        return this
    }
    onBind_1(l_intent) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_BIND)
        return JNull
    }
    onCreate_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_CREATE)
    }
    onDestroy_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_DESTROY)
        if ((!JR.eq(this.f_player, NullAndroidCanvas.f_NULL_MEDIA_PLAYER))) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_PAUSE)
            this.f_player.stop_0()
            this.f_player.reset_0()
            this.f_player.release_0()
        }
    }
    pause_0() {
        if ((!JR.eq(this.f_player, NullAndroidCanvas.f_NULL_MEDIA_PLAYER))) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_PAUSE)
            this.f_player.pause_0()
        }
    }
    resume_0() {
        if (((!JR.eq(this.f_player, NullAndroidCanvas.f_NULL_MEDIA_PLAYER)) && (!this.f_player.isPlaying_0()))) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_RESUME)
            this.f_player.start_0()
        }
    }
    start_0() {
        this.f_player := MediaPlayer.create_2(this, this.f_songId)
        this.f_player.setVolume_2(JR.f32(JR.fdiv((JR.f32(this.f_leftVolume)), JR.f32(100.0))), JR.f32(JR.fdiv((JR.f32(this.f_rightVolume)), JR.f32(100.0))))
        this.f_player.setLooping_1(false)
        this.f_player.start_0()
    }
    onStart_2(l_intent, l_startid) {
        this.onStartCommandIntent_1(l_intent)
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_START)
    }
    onStartCommand_3(l_intent, l_flags, l_startId) {
        this.onStartCommandIntent_1(l_intent)
        return Service.f_START_STICKY
    }
    onStartCommandIntent_1(l_intent) {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStateStrings.f_ON_START_COMMAND)
        l_musicStrings := MusicStrings.getInstance_0()
        if ((l_intent != JNull)) {
            l_command := l_intent.getIntExtra_2(this.f_commonStateStrings.f_ON_START_COMMAND, JR.i32(-(1)))
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_COMMAND_LABEL . JR.str(l_command)), this, this.f_commonStateStrings.f_ON_START_COMMAND)
            if ((l_command == 1)) {
                this.pause_0()
                return
            } else if ((l_command == 2)) {
                this.resume_0()
                return
            } else {
                this.f_songId := l_intent.getIntExtra_2(l_musicStrings.f_SONG_EXTRA, JR.i32(-(1)))
                this.f_leftVolume := l_intent.getIntExtra_2(l_musicStrings.f_LEFT_VOLUME, JR.i32(-(1)))
                this.f_rightVolume := l_intent.getIntExtra_2(l_musicStrings.f_RIGHT_VOLUME, JR.i32(-(1)))
            }
        } else {
            throw JR.throwable(RuntimeException().jinit_RuntimeException_1("Started service without intent"))
        }
        if ((this.f_songId != JR.i32(-(1)))) {
            System.gc_0()
            if (((!JR.eq(this.f_player, NullAndroidCanvas.f_NULL_MEDIA_PLAYER)) && this.f_player.isPlaying_0())) {
                l_player := this.f_player
                this.f_logUtil.putF_3(this.f_ALREADY_PLAYING, this, this.f_commonStateStrings.f_ON_START_COMMAND)
                l_runnable := BaseMusicService_MusicRunnable().jinit_BaseMusicService_MusicRunnable_3(this, l_player, l_intent)
                l_thread := JThread().jinit_JThread_1(l_runnable)
                l_thread.start_0()
                return
            }
            this.start_0()
        }
    }
}

class BaseMusicService_MusicRunnable extends ARunnable {
    f_baseMusicService := JNull
    f_player := JNull
    f_intent := JNull

    initFields_BaseMusicService_MusicRunnable() {
    }
        jinit_BaseMusicService_MusicRunnable_3(l_baseMusicService, l_player, l_intent) {
            this.jinit_ARunnable_0()
            this.initFields_BaseMusicService_MusicRunnable()
            this.f_baseMusicService := l_baseMusicService
            this.f_player := l_player
            this.f_intent := l_intent
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_commonStateStrings := CommonStateStrings.getInstance_0()
            try {
                while (this.f_player.isPlaying_0()) {
                    l_logUtil.putF_3(this.f_baseMusicService.f_WAITING_FOR_MUSIC_TO_END, this, l_commonStateStrings.f_ON_START_COMMAND)
                    JThread.sleep_1(1200)
                }
                this.f_baseMusicService.onStartCommandIntent_1(this.f_intent)
            } catch Any as jcaughtN73572e {
                jcaughtN73572 := JR.caught(jcaughtN73572e)
                if (JR.instanceOf(jcaughtN73572, "Exception")) {
                    l_e := jcaughtN73572
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStateStrings.f_ON_START_COMMAND, l_e)
                } else {
                    throw jcaughtN73572
                }
            }
        }
}


