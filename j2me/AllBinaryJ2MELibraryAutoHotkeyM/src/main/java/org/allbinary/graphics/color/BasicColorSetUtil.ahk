; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColorSetUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicColorSetUtil")
            return
        BasicColorSetUtil.f_instance := BasicColorSetUtil().jinit_BasicColorSetUtil_0()
    }

    initFields_BasicColorSetUtil() {
    }
    static getInstance_0() {
        return BasicColorSetUtil.f_instance
    }
    jinit_BasicColorSetUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicColorSetUtil()
        return this
    }
    setBasicColorP_2(l_graphics, l_basicColor) {
        l_graphics.setColor_1(l_basicColor.intValue_0())
    }
    setBasicColorP3_3(l_graphics, l_basicColor, l_value) {
        l_graphics.setColor_1(l_value)
    }
}


