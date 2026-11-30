; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchScreenTypesFactory extends JObject {
    f_FINGER := JNull
    f_NOTOUCH := JNull
    f_STYLUS := JNull
    f_UNDEFINED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchScreenTypesFactory")
            return
        TouchScreenTypesFactory.f_instance := TouchScreenTypesFactory().jinit_TouchScreenTypesFactory_0()
    }

    initFields_TouchScreenTypesFactory() {
        this.f_FINGER := TouchScreenType().jinit_TouchScreenType_1("Finger")
        this.f_NOTOUCH := TouchScreenType().jinit_TouchScreenType_1("No Touch")
        this.f_STYLUS := TouchScreenType().jinit_TouchScreenType_1("Stylus")
        this.f_UNDEFINED := TouchScreenType().jinit_TouchScreenType_1("Undefined")
    }

    jinit_TouchScreenTypesFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchScreenTypesFactory()
        return this
    }
    static getInstance_0() {
        return TouchScreenTypesFactory.f_instance
    }
}


