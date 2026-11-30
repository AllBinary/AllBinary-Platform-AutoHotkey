; Generated Code Do Not Modify
; package org.allbinary.math

class AngleIncrementInfoFactory extends JObject {
    f_angleIncrementInfo := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AngleIncrementInfoFactory")
            return
        AngleIncrementInfoFactory.f_instance := AngleIncrementInfoFactory().jinit_AngleIncrementInfoFactory_0()
    }

    initFields_AngleIncrementInfoFactory() {
        this.f_angleIncrementInfo := JR.newArray(AngleFactory.getInstance_0().f_TOTAL_ANGLE, JNull)
    }

    jinit_AngleIncrementInfoFactory_0() {
        this.jinit_JObject_0()
        this.initFields_AngleIncrementInfoFactory()
        return this
    }
    static getInstance_0() {
        return AngleIncrementInfoFactory.f_instance
    }
    getAt_1(l_angleIncrement) {
        l_halfAngleIncrement := ((l_angleIncrement >> ((1) & 31)))
        l_angleIncrementInfo := JNull
        l_angleIncrementInfoCanBeNull := this.f_angleIncrementInfo[l_halfAngleIncrement + 1]
        if ((l_angleIncrementInfoCanBeNull == JNull)) {
            l_angleIncrementInfo := AngleIncrementInfo().jinit_AngleIncrementInfo_1(l_angleIncrement)
            this.f_angleIncrementInfo[l_halfAngleIncrement + 1] := l_angleIncrementInfo
            return l_angleIncrementInfo
        } else {
            l_angleIncrementInfo := l_angleIncrementInfoCanBeNull
        }
        return l_angleIncrementInfo
    }
}


