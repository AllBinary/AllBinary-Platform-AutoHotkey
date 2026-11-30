; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class CommonButtons extends JObject {
    f_STANDARD_BUTTON_SIZE := 0
    f_NORMAL_BUTTON := JNull
    f_LARGE_BUTTON := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonButtons")
            return
        CommonButtons.f_instance := CommonButtons().jinit_CommonButtons_0()
    }

    initFields_CommonButtons() {
    }
    static getInstance_0() {
        return CommonButtons.f_instance
    }
    jinit_CommonButtons_0() {
        this.jinit_JObject_0()
        this.initFields_CommonButtons()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_commonButtonSize := 128
        while ((l_commonButtonSize > 64)) {
            l_totalColumns := JR.idiv(l_displayInfo.getLastWidth_0(), l_commonButtonSize)
            l_totalRows := JR.idiv(l_displayInfo.getLastHeight_0(), l_commonButtonSize)
            l_max := l_totalColumns
            if ((l_totalRows > l_max)) {
                l_max := l_totalRows
            }
            if ((l_max > 9)) {
                break
            }
            l_commonButtonSize := (l_commonButtonSize >> ((1) & 31))
        }
        this.f_STANDARD_BUTTON_SIZE := l_commonButtonSize
        this.f_NORMAL_BUTTON := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, this.f_STANDARD_BUTTON_SIZE, this.f_STANDARD_BUTTON_SIZE)
        this.f_LARGE_BUTTON := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, JR.i32(this.f_STANDARD_BUTTON_SIZE << ((1) & 31)), JR.i32(this.f_STANDARD_BUTTON_SIZE << ((1) & 31)))
        return this
    }
}


