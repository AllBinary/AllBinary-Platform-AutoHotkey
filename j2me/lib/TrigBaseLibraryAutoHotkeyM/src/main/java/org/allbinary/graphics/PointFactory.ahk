; Generated Code Do Not Modify
; package org.allbinary.graphics

class PointFactory extends JObject {
    f_ZERO_ZERO := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PointFactory")
            return
        PointFactory.f_instance := PointFactory().jinit_PointFactory_0()
    }

    initFields_PointFactory() {
        this.f_ZERO_ZERO := this.createXYZ_3(0, 0, 0)
    }
    static getInstance_0() {
        return PointFactory.f_instance
    }
    init_0() {
    }
    jinit_PointFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PointFactory()
        return this
    }
    createXY_2(l_x, l_y) {
        return GPoint().jinit_GPoint_3(l_x, l_y, 0)
    }
    createXYZ_3(l_x, l_y, l_z) {
        return GPoint().jinit_GPoint_3(l_x, l_y, l_z)
    }
}


