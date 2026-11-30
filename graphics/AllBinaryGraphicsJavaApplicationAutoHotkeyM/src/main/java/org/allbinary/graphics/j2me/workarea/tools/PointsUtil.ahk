; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class PointsUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PointsUtil")
            return
        PointsUtil.f_instance := PointsUtil().jinit_PointsUtil_0()
    }

    initFields_PointsUtil() {
    }

    jinit_PointsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PointsUtil()
        return this
    }
    static getInstance_0() {
        return PointsUtil.f_instance
    }
    doTransforms_3(l_pointVector, l_angle, l_fulcrumPoint) {
        return VectorRotationGenerator.getInstance_0().getListAtAngle_4(l_fulcrumPoint.getX_0(), l_fulcrumPoint.getY_0(), l_pointVector, AngleFactory.getInstance_0().getAt_1(l_angle.intValue_0()))
    }
}


