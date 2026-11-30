; Generated Code Do Not Modify
; package org.allbinary.media.audio

class MediaPlayerUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaPlayerUtil")
            return
        MediaPlayerUtil.f_instance := MediaPlayerUtil().jinit_MediaPlayerUtil_0()
    }

    initFields_MediaPlayerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_MediaPlayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MediaPlayerUtil()
        return this
    }
    static getInstance_0() {
        return MediaPlayerUtil.f_instance
    }
    waitForMediaPlayer_1(l_mediaPlayer) {
        l_MESSAGE := "Not Stopped Waiting"
        l_METHOD_NAME := "wait"
        l_index := 0
        while ((l_mediaPlayer.isPlaying_0() && (l_index < 50))) {
            this.f_logUtil.putF_3(l_MESSAGE, this, l_METHOD_NAME)
            JThread.sleep_1(100)
            l_index++
        }
    }
}


