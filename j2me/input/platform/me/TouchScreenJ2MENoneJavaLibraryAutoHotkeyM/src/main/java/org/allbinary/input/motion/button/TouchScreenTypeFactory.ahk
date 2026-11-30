; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchScreenTypeFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchScreenTypeFactory")
            return
        TouchScreenTypeFactory.f_instance := TouchScreenTypeFactory().jinit_TouchScreenTypeFactory_0()
    }

    initFields_TouchScreenTypeFactory() {
    }
    static getInstance_0() {
        return TouchScreenTypeFactory.f_instance
    }
    jinit_TouchScreenTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchScreenTypeFactory()
        l_touchScreenFactory := TouchScreenFactory.getInstance_0()
        l_touchScreenFactory.setTouch_1(false)
        return this
    }
}


