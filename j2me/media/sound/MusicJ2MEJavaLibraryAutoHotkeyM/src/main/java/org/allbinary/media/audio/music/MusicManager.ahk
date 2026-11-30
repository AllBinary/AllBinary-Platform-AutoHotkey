; Generated Code Do Not Modify
; package org.allbinary.media.audio.music

class MusicManager extends JObject {
    f_commonStrings := JNull
    f_commonSeps := JNull
    f_basicArrayListUtil := JNull
    f_gameTickTimeDelayHelper := JNull
    f_playerStateUtil := JNull
    f_timeDelayHelper := JNull
    f_playerListener := JNull
    f_PLAY := JNull
    f_SONG := JNull
    f_NEXT_SONG := JNull
    f_STOPPING := JNull
    f_ENDING := JNull
    f_WAITING_FOR_MEDIA_TO_END := JNull
    f_ALREADY_PLAYING := JNull
    f_ALREADY_ENDED := JNull
    f_songList := JNull
    f_currentSongSound := JNull
    f_nextSongSound := JNull
    f_reset := false
    f_noDuration := false
    f_stopped := false

    initFields_MusicManager() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_playerStateUtil := PlayerStateUtil.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_playerListener := MusicManager_MusicManagerPlayerListener().jinit_MusicManager_MusicManagerPlayerListener_1(this)
        this.f_PLAY := "Play "
        this.f_SONG := " for: "
        this.f_NEXT_SONG := (CommonLabels.getInstance_0().f_NEXT . " Song: ")
        this.f_STOPPING := "Stopping Current Song: "
        this.f_ENDING := "Ending Current Song: "
        this.f_WAITING_FOR_MEDIA_TO_END := "Waiting for media to end"
        this.f_ALREADY_PLAYING := "Already Playing: "
        this.f_ALREADY_ENDED := "Last Song already ended: "
        this.f_currentSongSound := NoSound.getInstance_0()
        this.f_nextSongSound := NoSound.getInstance_0()
        this.f_stopped := true
    }
    jinit_MusicManager_2(l_musicServiceClass, l_songList) {
        this.jinit_JObject_0()
        this.initFields_MusicManager()
        this.f_songList := l_songList
        return this
    }
    startNewSong_0() {
        if ((JR.eq(this.f_nextSongSound, NoSound.getInstance_0()))) {
            l_randomSongSound := this.f_basicArrayListUtil.getRandom_1(this.f_songList)
            this.nextSong_3(l_randomSongSound, 0, 0)
        }
        this.process_0()
    }
    nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) {
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_NEXT_SONG).append_1(l_nextSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
        this.f_nextSongSound := l_nextSongSound
        this.reset_0()
        this.f_stopped := false
    }
    reset_0() {
        this.f_reset := true
    }
    process_0() {
        try {
            if (this.f_stopped) {
                return
            }
            if ((this.f_songList.size_0() == 0)) {
                return
            }
            if ((((this.f_timeDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime) && (!this.f_noDuration))) || this.f_reset)) {
                this.f_reset := false
                this.f_noDuration := false
                l_endingCurrentSongSound := this.f_currentSongSound
                l_nextSongSound := this.f_nextSongSound
                this.f_nextSongSound := NoSound.getInstance_0()
                if ((JR.eq(l_nextSongSound, NoSound.getInstance_0()))) {
                    this.f_currentSongSound := BasicArrayListUtil.getInstance_0().getRandom_1(this.f_songList)
                } else {
                    this.f_currentSongSound := l_nextSongSound
                }
                l_startingCurrentSongSound := this.f_currentSongSound
                l_duration := JR.d2l(this.f_currentSongSound.getDuration_0())
                this.f_timeDelayHelper.f_delay := JR.i32(l_duration)
                if ((l_duration <= 0)) {
                    l_NO_DURATION_FOR := "No Duration for: "
                    PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(l_NO_DURATION_FOR).append_1(this.f_currentSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
                    this.f_currentSongSound.getPlayerP_0().addPlayerListener_1(this.f_playerListener)
                    this.f_noDuration := true
                }
                if ((!JR.eq(l_endingCurrentSongSound, NoSound.getInstance_0()))) {
                    if (((JR.eq(l_endingCurrentSongSound, l_startingCurrentSongSound)) && (JR.eq(l_endingCurrentSongSound.getPlayerP_0().getState_0(), Player.f_STARTED)))) {
                        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_ALREADY_PLAYING).append_1(l_endingCurrentSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
                        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_STOPPING).append_1(l_endingCurrentSongSound.getResource_0()).append_1(this.f_SONG).appendlong_1(l_duration).toString_0(), this, this.f_commonStrings.f_PROCESS)
                        l_endingCurrentSongSound.getPlayerP_0().stop_0()
                        this.waitForStateChange_2(l_endingCurrentSongSound, l_startingCurrentSongSound)
                    } else {
                        if ((JR.eq(l_endingCurrentSongSound.getPlayerP_0().getState_0(), Player.f_STARTED))) {
                            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_STOPPING).append_1(l_endingCurrentSongSound.getResource_0()).append_1(this.f_SONG).appendlong_1(l_duration).toString_0(), this, this.f_commonStrings.f_PROCESS)
                            l_endingCurrentSongSound.getPlayerP_0().stop_0()
                            this.waitForStateChange_2(l_endingCurrentSongSound, l_startingCurrentSongSound)
                        } else {
                            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_ALREADY_ENDED).append_1(this.f_PLAY).append_1(l_startingCurrentSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
                            if (AvianUtil.isAvian_0()) {
                                l_endingCurrentSongSound.getPlayerP_0().stop_0()
                                l_startingCurrentSongSound.getPlayerP_0().stop_0()
                            }
                            l_startingCurrentSongSound.getPlayerP_0().start_0()
                        }
                    }
                } else {
                    PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_PLAY).append_1(this.f_currentSongSound.getResource_0()).append_1(this.f_SONG).appendlong_1(l_duration).toString_0(), this, this.f_commonStrings.f_PROCESS)
                    this.f_currentSongSound.getPlayerP_0().start_0()
                }
            }
        } catch Any as jcaughtN75625e {
            jcaughtN75625 := JR.caught(jcaughtN75625e)
            if (JR.instanceOf(jcaughtN75625, "Exception")) {
                l_e := jcaughtN75625
            l_resource := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((!JR.eq(this.f_currentSongSound, NoSound.getInstance_0()))) {
                l_resource := this.f_currentSongSound.getResource_0()
            }
            PreLogUtil.putOE_4((this.f_commonStrings.f_EXCEPTION_LABEL . l_resource), this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN75625
            }
        }
    }
    waitForStateChange_2(l_endingCurrentSongSound, l_startingCurrentSongSound) {
        while ((JR.eq(l_endingCurrentSongSound.getPlayerP_0().getState_0(), Player.f_STARTED))) {
            PreLogUtil.put_3(this.f_WAITING_FOR_MEDIA_TO_END, this, this.f_commonStrings.f_PROCESS)
            JThread.sleep_1(100)
        }
        PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_playerStateUtil.convert_1(l_endingCurrentSongSound.getPlayerP_0().getState_0())).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_PLAY).append_1(l_startingCurrentSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
        l_startingCurrentSongSound.getPlayerP_0().start_0()
    }
    stop_0() {
        try {
            l_currentSongSound := this.f_currentSongSound
            if ((!JR.eq(l_currentSongSound, NoSound.getInstance_0()))) {
                this.f_stopped := true
                PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_ENDING).append_1(l_currentSongSound.getResource_0()).toString_0(), this, this.f_commonStrings.f_PROCESS)
                l_currentSongSound.getPlayerP_0().stop_0()
            }
            this.f_timeDelayHelper.setStartTime_1(0)
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_END).append_1(StringUtil.getInstance_0().toString_1(l_currentSongSound)).toString_0(), this, this.f_commonStrings.f_END)
        } catch Any as jcaughtN78454e {
            jcaughtN78454 := JR.caught(jcaughtN78454e)
            if (JR.instanceOf(jcaughtN78454, "Exception")) {
                l_e := jcaughtN78454
            l_resource := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((!JR.eq(l_currentSongSound, NoSound.getInstance_0()))) {
                l_resource := l_currentSongSound.getResource_0()
            }
            PreLogUtil.putOE_4((this.f_commonStrings.f_EXCEPTION_LABEL . l_resource), this, this.f_commonStrings.f_END, l_e)
            } else {
                throw jcaughtN78454
            }
        }
    }
}

class MusicManager_MusicManagerPlayerListener extends JObject {
    static jinterfaces := " PlayerListener "
    f_musicManager := JNull

    initFields_MusicManager_MusicManagerPlayerListener() {
    }
        jinit_MusicManager_MusicManagerPlayerListener_1(l_musicManager) {
            this.jinit_JObject_0()
            this.initFields_MusicManager_MusicManagerPlayerListener()
            this.f_musicManager := l_musicManager
            return this
        }
        playerUpdate_3(l_player, l_event, l_eventData) {
            PreLogUtil.put_3(l_event, this, this.f_musicManager.f_commonStrings.f_PROCESS)
            if ((((JR.eq(l_event, PlayerListener.f_END_OF_MEDIA)) || (JR.eq(l_event, PlayerListener.f_STOPPED))) || (JR.eq(l_event, PlayerListener.f_CLOSED)))) {
                this.f_musicManager.reset_0()
            }
        }
}


