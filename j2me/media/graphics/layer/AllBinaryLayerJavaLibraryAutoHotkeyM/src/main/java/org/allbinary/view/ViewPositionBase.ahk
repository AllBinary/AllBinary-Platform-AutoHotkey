; Generated Code Do Not Modify
; package org.allbinary.view

class ViewPositionBase extends GPoint {
    static f_NULL_VIEW_POSITION := JNull

    static __New() {
        if (this.Prototype.__Class != "ViewPositionBase")
            return
        ViewPositionBase.f_NULL_VIEW_POSITION := ViewPositionBase().jinit_ViewPositionBase_3(0, 0, 0)
    }

    initFields_ViewPositionBase() {
    }
    jinit_ViewPositionBase_3(l_x, l_y, l_z) {
        this.jinit_GPoint_3(l_x, l_y, l_z)
        this.initFields_ViewPositionBase()
        return this
    }
    getX2_0() {
        return this.getX_0()
    }
    getY2_0() {
        return this.getY_0()
    }
    getZ2_0() {
        return this.getZ_0()
    }
    setAllbinaryLayer_1(l_allbinaryLayer) {
    }
}


