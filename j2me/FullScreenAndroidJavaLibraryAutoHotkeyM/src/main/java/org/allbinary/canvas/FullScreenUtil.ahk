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
    }
    init_1(l_fullScreenInterface) {
    }
    isScreenChange_1(l_isFullScreen) {
        return false
    }
    isScreenChangeCanvas_1(l_fullScreenInterface) {
        return this.isScreenChange_1(l_fullScreenInterface.isFullScreenMode_0())
    }
}


