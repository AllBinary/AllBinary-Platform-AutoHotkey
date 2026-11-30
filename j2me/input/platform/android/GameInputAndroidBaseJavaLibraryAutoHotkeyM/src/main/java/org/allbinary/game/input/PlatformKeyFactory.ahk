; Generated Code Do Not Modify
; package org.allbinary.game.input

class PlatformKeyFactory extends JObject {
    f_androidKeyFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PlatformKeyFactory")
            return
        PlatformKeyFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_PlatformKeyFactory() {
        this.f_androidKeyFactory := ActivityFractureControllerUtilFactory.getInstance_0()
    }

    jinit_PlatformKeyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformKeyFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(PlatformKeyFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            PlatformKeyFactory.f_instance := PlatformKeyFactory().jinit_PlatformKeyFactory_0()
        }
        return PlatformKeyFactory.f_instance
    }
    getString_1(l_keyCode) {
        return AndroidGameKey.getString_1(l_keyCode)
    }
    isSubmission_1(l_input) {
        return this.f_androidKeyFactory.isSubmission_1(l_input)
    }
    isDelete_1(l_input) {
        return this.f_androidKeyFactory.isDelete_1(l_input)
    }
    isBackSpace_1(l_input) {
        return this.f_androidKeyFactory.isBackSpace_1(l_input)
    }
    isLeft_1(l_input) {
        return this.f_androidKeyFactory.isLeft_1(l_input)
    }
    isRight_1(l_input) {
        return this.f_androidKeyFactory.isRight_1(l_input)
    }
    isUp_1(l_input) {
        return this.f_androidKeyFactory.isUp_1(l_input)
    }
    isDown_1(l_input) {
        return this.f_androidKeyFactory.isDown_1(l_input)
    }
    isEnter_1(l_input) {
        return this.f_androidKeyFactory.isEnter_1(l_input)
    }
}


