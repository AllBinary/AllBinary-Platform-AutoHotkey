; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class FormUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FormUtil")
            return
        FormUtil.f_instance := FormUtil().jinit_FormUtil_0()
    }

    initFields_FormUtil() {
    }

    jinit_FormUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FormUtil()
        return this
    }
    static getInstance_0() {
        return FormUtil.f_instance
    }
    createFormRectangle_0() {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_pointFactory := PointFactory.getInstance_0()
        l_rectangle := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(30, 10), JR.i32(l_displayInfo.getLastWidth_0() - 30), JR.i32(l_displayInfo.getLastHeight_0() - 35))
        return l_rectangle
    }
}


