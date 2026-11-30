; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class TouchScreenFactory extends JObject {
    f_logUtil := JNull
    f_touch := false
    f_multiTouch := false
    f_multiTouchDistinct := false
    f_touchScreenType := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "TouchScreenFactory")
            return
        TouchScreenFactory.f_SINGLETON := TouchScreenFactory().jinit_TouchScreenFactory_0()
    }

    initFields_TouchScreenFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_touchScreenType := TouchScreenTypesFactory.getInstance_0().f_NOTOUCH
    }
    jinit_TouchScreenFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TouchScreenFactory()
        try {
            this.setTouch_1(true)
            this.setMultiTouch_1(false)
        } catch Any as jcaughtN67756e {
            jcaughtN67756 := JR.caught(jcaughtN67756e)
            if (JR.instanceOf(jcaughtN67756, "Exception")) {
                l_e := jcaughtN67756
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, TouchScreenFactory.f_SINGLETON, l_commonStrings.f_GET_INSTANCE, l_e)
            } else {
                throw jcaughtN67756
            }
        }
        return this
    }
    static getInstance_0() {
        return TouchScreenFactory.f_SINGLETON
    }
    setMultiTouch_1(l_multiTouch) {
        this.f_multiTouch := l_multiTouch
    }
    isMultiTouch_0() {
        return this.f_multiTouch
    }
    setTouch_1(l_touch) {
        this.f_touch := l_touch
    }
    isTouch_0() {
        return this.f_touch
    }
    setMultiTouchDistinct_1(l_multiTouchDistinct) {
        this.f_multiTouchDistinct := l_multiTouchDistinct
    }
    isMultiTouchDistinct_0() {
        return this.f_multiTouchDistinct
    }
    setTouchScreenType_1(l_touchScreenType) {
        this.f_touchScreenType := l_touchScreenType
    }
    getTouchScreenType_0() {
        return this.f_touchScreenType
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("TouchScreen: ")
        l_stringBuffer.appendboolean_1(this.isTouch_0())
        l_stringBuffer.append_1(" MultiTouch: ")
        l_stringBuffer.appendboolean_1(this.isMultiTouch_0())
        l_stringBuffer.append_1(" Distinct MultiTouch: ")
        l_stringBuffer.appendboolean_1(this.isMultiTouchDistinct_0())
        l_stringBuffer.append_1(" TouchScreenType: ")
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.getTouchScreenType_0()))
        return l_stringBuffer.toString_0()
    }
}


