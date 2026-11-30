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

    jinit_TouchScreenTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchScreenTypeFactory()
        return this
    }
    static getInstance_0() {
        return TouchScreenTypeFactory.f_instance
    }
    update_1(l_activity) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_touchScreenFactory := TouchScreenFactory.getInstance_0()
        l_touchScreenTypesFactory := TouchScreenTypesFactory.getInstance_0()
        l_configuration := l_activity.getResources_0().getConfiguration_0()
        l_touchScreen := l_configuration.f_touchscreen
        if ((JR.eq(l_touchScreen, Configuration.f_TOUCHSCREEN_FINGER))) {
            l_touchScreenFactory.setTouchScreenType_1(l_touchScreenTypesFactory.f_FINGER)
            if ((!l_touchScreenFactory.isTouch_0())) {
                PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, l_commonStrings.f_PROCESS)
                l_touchScreenFactory.setTouch_1(true)
            }
        } else if ((JR.eq(l_touchScreen, Configuration.f_TOUCHSCREEN_STYLUS))) {
            l_touchScreenFactory.setTouchScreenType_1(l_touchScreenTypesFactory.f_STYLUS)
            if ((!l_touchScreenFactory.isTouch_0())) {
                PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", this, l_commonStrings.f_PROCESS)
                l_touchScreenFactory.setTouch_1(true)
            }
        } else if ((JR.eq(l_touchScreen, Configuration.f_TOUCHSCREEN_NOTOUCH))) {
            l_touchScreenFactory.setTouchScreenType_1(l_touchScreenTypesFactory.f_NOTOUCH)
        } else if ((JR.eq(l_touchScreen, Configuration.f_TOUCHSCREEN_UNDEFINED))) {
            l_touchScreenFactory.setTouchScreenType_1(l_touchScreenTypesFactory.f_UNDEFINED)
        }
    }
}


