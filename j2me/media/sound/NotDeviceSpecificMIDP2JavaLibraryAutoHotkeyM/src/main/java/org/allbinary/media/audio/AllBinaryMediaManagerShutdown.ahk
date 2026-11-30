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
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3(l_commonStrings.f_START, AllBinaryMediaManagerShutdown.f_instance, "shutdown")
        AllBinaryMediaManager.shutdown_1(l_soundsFactoryInterface)
    }
}


