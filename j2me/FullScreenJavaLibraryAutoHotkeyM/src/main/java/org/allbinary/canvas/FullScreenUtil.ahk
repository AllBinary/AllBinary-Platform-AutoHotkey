; Generated Code Do Not Modify
; package org.allbinary.canvas

class FullScreenUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FullScreenUtil")
            return
        FullScreenUtil.f_instance := FullScreenUtil().jinit_FullScreenUtil_0()
    }

    initFields_FullScreenUtil() {
    }

    jinit_FullScreenUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FullScreenUtil()
        return this
    }
    static getInstance_0() {
        return FullScreenUtil.f_instance
    }
    initOnRun_2(l_fullScreenInterface, l_commandListener) {
        (l_fullScreenInterface).waitOnNotify_1(0)
        if ((l_commandListener != JNull)) {
            this.init_1(l_fullScreenInterface)
        }
    }
    init_1(l_fullScreenInterface) {
        l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
        l_features := Features.getInstance_0()
        if (l_features.isFeature_1(l_mainFeatureFactory.f_FULL_SCREEN)) {
            l_fullScreenInterface.setFullScreenMode_1(true)
        } else {
            l_fullScreenInterface.setFullScreenMode_1(false)
        }
    }
    isScreenChange_1(l_isFullScreen) {
        l_mainFeatureFactory := MainFeatureFactory.getInstance_0()
        l_features := Features.getInstance_0()
        if ((l_features.isFeature_1(l_mainFeatureFactory.f_FULL_SCREEN) != l_isFullScreen)) {
            return true
        }
        return false
    }
    isScreenChangeCanvas_1(l_fullScreenInterface) {
        return this.isScreenChange_1(l_fullScreenInterface.isFullScreenMode_0())
    }
}


