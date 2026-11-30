; Generated Code Do Not Modify
; package org.allbinary.business.init

class InitInfo2 extends JObject {
    f_directory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "InitInfo2")
            return
        InitInfo2.f_instance := InitInfo2().jinit_InitInfo2_0()
    }

    initFields_InitInfo2() {
        this.f_directory := Directory.getInstance_0()
    }

    jinit_InitInfo2_0() {
        this.jinit_JObject_0()
        this.initFields_InitInfo2()
        return this
    }
    static getInstance_0() {
        return InitInfo2.f_instance
    }
    isTestHtmlPathValid_1(l_value) {
        return this.f_directory.create_1(l_value)
    }
    isMainPathValid_1(l_value) {
        return this.f_directory.create_1(l_value)
    }
}


