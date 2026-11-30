; Generated Code Do Not Modify
; package org.allbinary.media.audio

class AllBinaryMediaManagerShutdown extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryMediaManagerShutdown")
            return
        AllBinaryMediaManagerShutdown.f_instance := AllBinaryMediaManagerShutdown().jinit_AllBinaryMediaManagerShutdown_0()
    }

    initFields_AllBinaryMediaManagerShutdown() {
    }

    jinit_AllBinaryMediaManagerShutdown_0() {
        this.jinit_JObject_0()
        this.initFields_AllBinaryMediaManagerShutdown()
        return this
    }
    static shutdown_1(l_soundsFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        l_logUtil.putF_3("No Media Shutdown for Android Process", AllBinaryMediaManagerShutdown.f_instance, "shutdown")
    }
}


