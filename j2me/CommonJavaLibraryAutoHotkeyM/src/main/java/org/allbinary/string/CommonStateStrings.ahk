; Generated Code Do Not Modify
; package org.allbinary.string

class CommonStateStrings extends JObject {
    f_CONTEXT := JNull
    f_FINISH := JNull
    f_CREATE := JNull
    f_START := JNull
    f_RESTART := JNull
    f_RESUME := JNull
    f_PAUSE := JNull
    f_STOP := JNull
    f_DESTROY := JNull
    f_BIND := JNull
    f_ON_SAVE_INSTANCE_STATE := JNull
    f_ON_START_COMMAND := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonStateStrings")
            return
        CommonStateStrings.f_instance := CommonStateStrings().jinit_CommonStateStrings_0()
    }

    initFields_CommonStateStrings() {
        this.f_CONTEXT := "Context: "
        this.f_FINISH := "finish"
        this.f_CREATE := "onCreate"
        this.f_START := "onStart"
        this.f_RESTART := "onRestart"
        this.f_RESUME := "onResume"
        this.f_PAUSE := "onPause"
        this.f_STOP := "onStop"
        this.f_DESTROY := "onDestroy"
        this.f_BIND := "onBind"
        this.f_ON_SAVE_INSTANCE_STATE := "onSaveInstanceState"
        this.f_ON_START_COMMAND := "onStartCommand"
    }

    jinit_CommonStateStrings_0() {
        this.jinit_JObject_0()
        this.initFields_CommonStateStrings()
        return this
    }
    static getInstance_0() {
        return CommonStateStrings.f_instance
    }
}


