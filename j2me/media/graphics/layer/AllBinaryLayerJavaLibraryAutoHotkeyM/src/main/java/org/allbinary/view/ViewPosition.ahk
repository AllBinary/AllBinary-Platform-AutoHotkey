; Generated Code Do Not Modify
; package org.allbinary.view

class ViewPosition extends ViewPositionBase {
    f_allbinaryLayer := JNull

    initFields_ViewPosition() {
        this.f_allbinaryLayer := AllBinaryLayer.f_NULL_ALLBINARY_LAYER
    }
    static getInstanceD_0() {
        return ViewPosition().jinit_ViewPosition_3(0, 0, 0)
    }
    jinit_ViewPosition_3(l_x, l_y, l_z) {
        this.jinit_ViewPositionBase_3(l_x, l_y, l_z)
        this.initFields_ViewPosition()
        return this
    }
    getX_0() {
        return this.f_allbinaryLayer.getXP_0()
    }
    getY_0() {
        return this.f_allbinaryLayer.getYP_0()
    }
    getZ_0() {
        return this.f_allbinaryLayer.getZP_0()
    }
    getX2_0() {
        return JR.i32(this.getX_0() + this.f_allbinaryLayer.getWidth_0())
    }
    getY2_0() {
        return JR.i32(this.getY_0() + this.f_allbinaryLayer.getHeight_0())
    }
    getZ2_0() {
        return JR.i32(((this.getZ_0() + this.f_allbinaryLayer.getDepth_0())))
    }
    setAllbinaryLayer_1(l_allbinaryLayer) {
        this.f_allbinaryLayer := l_allbinaryLayer
    }
}


