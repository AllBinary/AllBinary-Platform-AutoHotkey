; Generated Code Do Not Modify
; package org.allbinary.direction

class DirectionUtil extends JObject {
    f_directionArray := JNull
    f_directionArray2 := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DirectionUtil")
            return
        DirectionUtil.f_instance := DirectionUtil().jinit_DirectionUtil_0()
    }

    initFields_DirectionUtil() {
        this.f_directionArray := JR.newArray(10, JNull)
        this.f_directionArray2 := JR.newArray(10, JNull)
    }
    static getInstance_0() {
        return DirectionUtil.f_instance
    }
    jinit_DirectionUtil_0() {
        this.jinit_JObject_0()
        this.initFields_DirectionUtil()
        l_angleFactory := AngleFactory.getInstance_0()
        l_directionFactory := DirectionFactory.getInstance_0()
        this.f_directionArray[l_directionFactory.f_LEFT.getValue_0() + 1] := l_angleFactory.f_LEFT
        this.f_directionArray[l_directionFactory.f_RIGHT.getValue_0() + 1] := l_angleFactory.f_RIGHT
        this.f_directionArray[l_directionFactory.f_UP.getValue_0() + 1] := l_angleFactory.f_UP
        this.f_directionArray[l_directionFactory.f_DOWN.getValue_0() + 1] := l_angleFactory.f_DOWN
        this.f_directionArray2[l_directionFactory.f_LEFT.getValue_0() + 1] := l_angleFactory.f_LEFT
        this.f_directionArray2[l_directionFactory.f_RIGHT.getValue_0() + 1] := l_angleFactory.f_RIGHT
        this.f_directionArray2[l_directionFactory.f_UP.getValue_0() + 1] := l_angleFactory.f_UP
        this.f_directionArray2[l_directionFactory.f_DOWN.getValue_0() + 1] := l_angleFactory.f_DOWN
        return this
    }
    getAngle_1(l_direction) {
        return this.f_directionArray2[l_direction.getValue_0() + 1]
    }
    getFrameAngle_1(l_direction) {
        return this.f_directionArray[l_direction.getValue_0() + 1]
    }
}


