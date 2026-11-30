; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchScreenFactory extends JObject {
    f_multiTouch := false
    f_touch := false
    f_touchScreenType := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchScreenFactory")
            return
        TouchScreenFactory.f_SINGLETON := TouchScreenFactory().jinit_TouchScreenFactory_0()
    }

    initFields_TouchScreenFactory() {
        this.f_touchScreenType := TouchScreenTypesFactory.getInstance_0().f_NOTOUCH
    }
    jinit_TouchScreenFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchScreenFactory()
        return this
    }
    static getInstance_0() {
        return TouchScreenFactory.f_SINGLETON
    }
    isMultiTouch_0() {
        return this.f_multiTouch
    }
    setTouch_1(l_touch) {
    }
    isTouch_0() {
        return this.f_touch
    }
    getTouchScreenType_0() {
        return this.f_touchScreenType
    }
}


