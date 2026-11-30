; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AllBinaryMediaManager extends JObject {
    static f_THIS := "AllBinaryMediaManagerPC"
    static f_CREATE_PLAYER := "createPlayer"

    initFields_AllBinaryMediaManager() {
    }
    jinit_AllBinaryMediaManager_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryMediaManager()
        return this
    }
    static isMuted_0() {
        return false
    }
    static setMuted_1(l_aMuted) {
    }
    static update_0() {
        return true
    }
    static init_1(l_soundsFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonString := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonString.f_START, AllBinaryMediaManager.f_THIS, l_commonString.f_INIT)
        ProgressCanvasFactory.getInstance_0().addNormalPortion_2(50, "Media Manager")
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).init_0()
    }
    static shutdown_1(l_soundsFactoryInterface) {
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).stopAll_0()
        Sounds().jinit_Sounds_1(l_soundsFactoryInterface).closeAll_0()
        TsUtil.getInstance_0().gc_0()
    }
    static createPlayer_1(l_resource) {
        if (l_resource.startsWith_1(Manager.f_TONE_DEVICE_LOCATOR)) {
            return AllBinaryMediaManager.createPlayerFromInputStream_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(NullUtil.getInstance_0().f_NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance_0().f_MIME_AUDIO_TONE.getName_0())
        } else if (Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().f_SOUND)) {
            try {
                l_inputStream := ResourceUtil.getInstance_0().getResourceAsStream_1(l_resource)
                l_bufferedInputStream := BufferedInputStream().jinit_BufferedInputStream_1(l_inputStream)
                return PCClipWavPlayer().jinit_PCClipWavPlayer_1(l_bufferedInputStream)
            } catch Any as jcaughtN76902e {
                jcaughtN76902 := JR.caught(jcaughtN76902e)
                if (JR.instanceOf(jcaughtN76902, "Exception")) {
                    l_e := jcaughtN76902
                l_logUtil := LogUtil.getInstance_0()
                l_commonString := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonString.f_EXCEPTION, AllBinaryMediaManager.f_THIS, AllBinaryMediaManager.f_CREATE_PLAYER, l_e)
                return NoPlayer.f_NO_PLAYER
                } else {
                    throw jcaughtN76902
                }
            }
        } else {
            return NoPlayer.f_NO_PLAYER
        }
    }
    static createPlayerFromInputStream_2(l_stream, l_type) {
        throw JR.throwable(MediaException().jinit_MediaException_1("No Impl"))
    }
    static playTone_3(l_frequency, l_time, l_volume) {
        throw JR.throwable(MediaException().jinit_MediaException_1("No Impl"))
    }
    static isInitialized_0() {
        return true
    }
}


