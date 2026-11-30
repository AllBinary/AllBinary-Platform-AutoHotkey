; Generated Code Do Not Modify
; package org.allbinary.media.audio.music

class MusicManager extends JObject {
    f_PLAY := JNull
    f_FOR := JNull
    f_commonStrings := JNull
    f_musicStrings := JNull
    f_commonStateStrings := JNull
    f_basicArrayListUtil := JNull
    f_resourceUtil := JNull
    f_androidServicesUtil := JNull
    f_gameTickTimeDelayHelper := JNull
    f_timeDelayHelper := JNull
    f_timeDelayHelper2 := JNull
    f_songList := JNull
    f_currentSongSound := JNull
    f_nextSongSound := JNull
    f_leftVolume := 0
    f_rightVolume := 0
    f_musicServiceClass := JNull
    f_currentIntent := JNull

    initFields_MusicManager() {
        this.f_PLAY := "Play "
        this.f_FOR := " for: "
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_musicStrings := MusicStrings.getInstance_0()
        this.f_commonStateStrings := CommonStateStrings.getInstance_0()
        this.f_basicArrayListUtil := BasicArrayListUtil.getInstance_0()
        this.f_resourceUtil := ResourceUtil.getInstance_0()
        this.f_androidServicesUtil := AndroidServicesUtil.getInstance_0()
        this.f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory.getInstance_0()
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(0)
        this.f_timeDelayHelper2 := TimeDelayHelper().jinit_TimeDelayHelper_1(1200)
        this.f_currentSongSound := NoSound.getInstance_0()
        this.f_nextSongSound := NoSound.getInstance_0()
        this.f_leftVolume := 100
        this.f_rightVolume := 100
    }
    jinit_MusicManager_2(l_musicServiceClass, l_songList) {
        this.jinit_JObject_0()
        this.initFields_MusicManager()
        PreLogUtil.put_3((this.f_commonStateStrings.f_CONTEXT . JR.str(this.f_resourceUtil.getContext_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_musicServiceClass := l_musicServiceClass
        this.f_currentIntent := Intent().jinit_Intent_2(this.f_resourceUtil.getContext_0(), l_musicServiceClass)
        this.f_songList := l_songList
        return this
    }
    nextSong_3(l_nextSongSound, l_leftVolume, l_rightVolume) {
        if ((l_nextSongSound == JNull)) {
            l_nextSongSound := NoSound.getInstance_0()
        }
        this.f_nextSongSound := l_nextSongSound
        this.f_leftVolume := l_leftVolume
        this.f_rightVolume := l_rightVolume
        this.reset_0()
    }
    reset_0() {
        this.f_timeDelayHelper.f_delay := 0
    }
    process_0() {
        if ((this.f_songList.size_0() == 0)) {
            return
        }
        if (this.f_timeDelayHelper.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            this.startNewSong_0()
            return
        }
        if (this.f_timeDelayHelper2.isTime_1(this.f_gameTickTimeDelayHelper.f_startTime)) {
            if (this.f_androidServicesUtil.isServiceRunning_1(this.f_musicServiceClass.getName_0())) {
            } else {
                this.startNewSong_0()
            }
        }
    }
    show_0() {
        l_index := this.f_songList.size_0()
        while ((((--l_index) >= 0))) {
            l_sound := this.f_songList.get_1(l_index)
            l_duration := l_sound.getDuration_0()
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_PLAY).append_1(l_sound.getResource_0()).append_1(this.f_FOR).appendlong_1(l_duration).toString_0(), this, this.f_commonStrings.f_PROCESS)
        }
    }
    startNewSong_0() {
        try {
            this.f_resourceUtil.getContext_0().stopService_1(this.f_currentIntent)
            if ((JR.eq(this.f_nextSongSound, NoSound.getInstance_0()))) {
                this.f_currentSongSound := this.f_basicArrayListUtil.getRandom_1(this.f_songList)
            } else {
                this.f_currentSongSound := this.f_nextSongSound
                this.f_nextSongSound := NoSound.getInstance_0()
            }
            l_duration := JR.d2l(this.f_currentSongSound.getDuration_0())
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_PLAY).append_1(this.f_currentSongSound.getResource_0()).append_1(this.f_FOR).appendlong_1(l_duration).toString_0(), this, this.f_commonStrings.f_PROCESS)
            this.f_timeDelayHelper.f_delay := JR.i32(l_duration)
            this.f_currentIntent.putExtra_2(this.f_musicStrings.f_SONG_EXTRA, this.f_resourceUtil.getResourceId_1(this.f_currentSongSound.getResource_0()).intValue_0())
            this.f_currentIntent.putExtra_2(this.f_musicStrings.f_LEFT_VOLUME, this.f_leftVolume)
            this.f_currentIntent.putExtra_2(this.f_musicStrings.f_RIGHT_VOLUME, this.f_rightVolume)
            this.f_resourceUtil.getContext_0().startService_1(this.f_currentIntent)
        } catch Any as jcaughtN71700e {
            jcaughtN71700 := JR.caught(jcaughtN71700e)
            if (JR.instanceOf(jcaughtN71700, "Exception")) {
                l_e := jcaughtN71700
            l_resource := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((this.f_currentSongSound != JNull)) {
                l_resource := this.f_currentSongSound.getResource_0()
            }
            PreLogUtil.putOE_4((this.f_commonStrings.f_EXCEPTION_LABEL . l_resource), this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN71700
            }
        }
    }
    stop_0() {
        this.f_resourceUtil.getContext_0().stopService_1(this.f_currentIntent)
    }
    static pause_2(l_activity, l_musicServiceClass) {
        l_commonStateStrings := CommonStateStrings.getInstance_0()
        l_musicPauseIntent := Intent().jinit_Intent_2(l_activity, l_musicServiceClass)
        l_musicPauseIntent.putExtra_2(l_commonStateStrings.f_ON_START_COMMAND, 1)
        l_activity.startService_1(l_musicPauseIntent)
    }
    static resume_2(l_activity, l_musicServiceClass) {
        if (AndroidServicesUtil.getInstance_0().isServiceRunning_1(l_musicServiceClass.getName_0())) {
            l_commonStateStrings := CommonStateStrings.getInstance_0()
            l_musicResumeIntent := Intent().jinit_Intent_2(l_activity, l_musicServiceClass)
            l_musicResumeIntent.putExtra_2(l_commonStateStrings.f_ON_START_COMMAND, 2)
            l_activity.startService_1(l_musicResumeIntent)
        }
    }
}


