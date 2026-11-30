; Generated Code Do Not Modify
; package org.allbinary.input.motion.button

class CancelTouchButtonInputFactory extends JObject {
    f_cancelInputArray := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CancelTouchButtonInputFactory")
            return
        CancelTouchButtonInputFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_CancelTouchButtonInputFactory() {
        this.f_cancelInputArray := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
    }
    static getInstance_0() {
        if ((JR.eq(CancelTouchButtonInputFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            CancelTouchButtonInputFactory.f_instance := CancelTouchButtonInputFactory().jinit_CancelTouchButtonInputFactory_0()
        }
        return CancelTouchButtonInputFactory.f_instance
    }
    jinit_CancelTouchButtonInputFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CancelTouchButtonInputFactory()
        l_basicTouchInputFactory := BasicTouchInputFactory.getInstance_0()
        l_index := JR.i32(this.f_cancelInputArray.Length - 1)
        jforN67585 := true
        while ((jforN67585 ? (jforN67585 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_cancelInputArray[l_index + 1] := l_basicTouchInputFactory.f_NONE
        }
        this.f_cancelInputArray[l_basicTouchInputFactory.f_UP.getSourceId_0() + 1] := l_basicTouchInputFactory.f_DOWN
        this.f_cancelInputArray[l_basicTouchInputFactory.f_DOWN.getSourceId_0() + 1] := l_basicTouchInputFactory.f_UP
        this.f_cancelInputArray[l_basicTouchInputFactory.f_LEFT.getSourceId_0() + 1] := l_basicTouchInputFactory.f_RIGHT
        this.f_cancelInputArray[l_basicTouchInputFactory.f_RIGHT.getSourceId_0() + 1] := l_basicTouchInputFactory.f_LEFT
        return this
    }
    getCancel_1(l_touchButtonInput) {
        return this.f_cancelInputArray[l_touchButtonInput.getSourceId_0() + 1]
    }
}


