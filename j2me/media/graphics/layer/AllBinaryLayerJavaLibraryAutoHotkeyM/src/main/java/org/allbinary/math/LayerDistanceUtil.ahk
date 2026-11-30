; Generated Code Do Not Modify
; package org.allbinary.math

class LayerDistanceUtil extends JObject {
    f_mathUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LayerDistanceUtil")
            return
        LayerDistanceUtil.f_instance := LayerDistanceUtil().jinit_LayerDistanceUtil_0()
    }

    initFields_LayerDistanceUtil() {
        this.f_mathUtil := MathUtil.getInstance_0()
    }

    jinit_LayerDistanceUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LayerDistanceUtil()
        return this
    }
    static getInstance_0() {
        return LayerDistanceUtil.f_instance
    }
    getDistance_2(l_layerInterface, l_layerInterface2) {
        l_dx := JR.i32((JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getHalfWidth_0())) - (JR.i32(l_layerInterface2.getXP_0() + l_layerInterface2.getHalfWidth_0())))
        l_dy := JR.i32((JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHalfHeight_0())) - (JR.i32(l_layerInterface2.getYP_0() + l_layerInterface2.getHalfHeight_0())))
        return this.f_mathUtil.sqrt_1(JR.i32((JR.i32(l_dx * l_dx)) + (JR.i32(l_dy * l_dy))))
    }
    getDistance3D_2(l_layerInterface, l_layerInterface2) {
        l_dx := JR.i32((JR.i32(l_layerInterface.getXP_0() + l_layerInterface.getHalfWidth_0())) - (JR.i32(l_layerInterface2.getXP_0() + l_layerInterface2.getHalfWidth_0())))
        l_dy := JR.i32((JR.i32(l_layerInterface.getYP_0() + l_layerInterface.getHalfHeight_0())) - (JR.i32(l_layerInterface2.getYP_0() + l_layerInterface2.getHalfHeight_0())))
        l_dz := JR.i32((JR.i32(l_layerInterface.getZP_0() + l_layerInterface.getHalfDepth_0())) - (JR.i32(l_layerInterface2.getZP_0() + l_layerInterface2.getHalfDepth_0())))
        return this.f_mathUtil.sqrt_1(JR.i32(JR.i32((JR.i32(l_dx * l_dx)) + (JR.i32(l_dy * l_dy))) + (JR.i32(l_dz * l_dz))))
    }
    getDistanceAt_2(l_layerInterface, l_point) {
        l_dx := JR.i32(l_layerInterface.getXP_0() - l_point.getX_0())
        l_dy := JR.i32(l_layerInterface.getYP_0() - l_point.getY_0())
        return this.f_mathUtil.sqrt_1(JR.i32((JR.i32(l_dx * l_dx)) + (JR.i32(l_dy * l_dy))))
    }
}


