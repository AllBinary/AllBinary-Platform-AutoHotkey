; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AndroidMediaPlayerWrapperListener extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_androidMediaPlayerWrapper := JNull
    f_mOnBufferingUpdateListener := JNull
    f_mOnPreparedListener := JNull
    f_mOnErrorListener := JNull
    f_mOnCompletionListener := JNull

    initFields_AndroidMediaPlayerWrapperListener() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_androidMediaPlayerWrapper := AndroidMediaPlayerWrapper.f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER
        this.f_mOnBufferingUpdateListener := AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(this)
        this.f_mOnPreparedListener := AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(this)
        this.f_mOnErrorListener := AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(this)
        this.f_mOnCompletionListener := AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener().jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(this)
    }
    jinit_AndroidMediaPlayerWrapperListener_1(l_androidMediaPlayerWrapper) {
        this.jinit_JObject_0()
        this.initFields_AndroidMediaPlayerWrapperListener()
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
            this.f_androidMediaPlayerWrapper := l_androidMediaPlayerWrapper
            l_mediaPlayer := l_androidMediaPlayerWrapper.getMediaPlayer_0()
            l_mediaPlayer.setOnCompletionListener_1(this.f_mOnCompletionListener)
            l_mediaPlayer.setOnBufferingUpdateListener_1(this.f_mOnBufferingUpdateListener)
            l_mediaPlayer.setOnPreparedListener_1(this.f_mOnPreparedListener)
            l_mediaPlayer.setOnErrorListener_1(this.f_mOnErrorListener)
        } catch Any as jcaughtN71551e {
            jcaughtN71551 := JR.caught(jcaughtN71551e)
            if (JR.instanceOf(jcaughtN71551, "Exception")) {
                l_e := jcaughtN71551
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            } else {
                throw jcaughtN71551
            }
        }
        return this
    }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener extends JObject {
    static jinterfaces := " MediaPlayer_OnBufferingUpdateListener "

    initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener() {
    }

    jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener()
        return this
    }
        onBufferingUpdate_2(l_mediaPlayer, l_i) {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener extends JObject {
    static jinterfaces := " MediaPlayer_OnPreparedListener "

    initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener() {
    }

    jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener()
        return this
    }
        onPrepared_1(l_mp) {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener extends JObject {
    static jinterfaces := " MediaPlayer_OnErrorListener "

    initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener() {
    }

    jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener()
        return this
    }
        onError_3(l_mp, l_what, l_extra) {
            return false
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener extends JObject {
    static jinterfaces := " MediaPlayer_OnCompletionListener "

    initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener() {
    }

    jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener()
        return this
    }
        onCompletion_1(l_mp) {
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener extends AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    f_ON_BUFFERING_UPDATE := JNull
    f_androidMediaPlayerWrapperListener := JNull

    initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener() {
            this.f_ON_BUFFERING_UPDATE := "onBufferingUpdate()"
    }
        jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(l_androidMediaPlayerWrapperListener) {
            this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0()
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener()
            this.f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
            return this
        }
        onBufferingUpdate_2(l_mediaPlayer, l_i) {
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Update buffer: ").appendint_1(l_i).append_1("%").toString_0(), this, this.f_ON_BUFFERING_UPDATE)
            this.f_androidMediaPlayerWrapperListener.f_androidMediaPlayerWrapper.update_1(PlayerListener.f_DEVICE_UNAVAILABLE)
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener extends AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    f_ON_PREPARE := JNull
    f_androidMediaPlayerWrapperListener := JNull

    initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener() {
            this.f_ON_PREPARE := "onPrepare()"
    }
        jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(l_androidMediaPlayerWrapperListener) {
            this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0()
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener()
            this.f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
            return this
        }
        onPrepared_1(l_mp) {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.putF_3(l_commonStrings.f_START, this, this.f_ON_PREPARE)
            this.f_androidMediaPlayerWrapperListener.f_androidMediaPlayerWrapper.update_1(PlayerListener.f_DEVICE_AVAILABLE)
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener extends AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    f_ON_ERROR := JNull
    f_androidMediaPlayerWrapperListener := JNull

    initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener() {
            this.f_ON_ERROR := "onError()"
    }
        jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(l_androidMediaPlayerWrapperListener) {
            this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0()
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener()
            this.f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
            return this
        }
        onError_3(l_mp, l_what, l_extra) {
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_START_LABEL).append_1("What: ").appendint_1(l_what).append_1(" Extra: ").appendint_1(l_extra).toString_0(), this, this.f_ON_ERROR)
            this.f_androidMediaPlayerWrapperListener.f_androidMediaPlayerWrapper.update_1(PlayerListener.f_ERROR)
            return true
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener extends AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    f_ON_COMPLETE := JNull
    f_androidMediaPlayerWrapperListener := JNull

    initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener() {
            this.f_ON_COMPLETE := "onComplete()"
    }
        jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(l_androidMediaPlayerWrapperListener) {
            this.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0()
            this.initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener()
            this.f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
            return this
        }
        onCompletion_1(l_mp) {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            l_logUtil.putF_3(l_commonStrings.f_START, this, this.f_ON_COMPLETE)
            this.f_androidMediaPlayerWrapperListener.f_androidMediaPlayerWrapper.update_1(PlayerListener.f_END_OF_MEDIA)
        }
}


