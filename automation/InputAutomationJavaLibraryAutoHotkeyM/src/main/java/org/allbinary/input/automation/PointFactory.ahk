; Generated Code Do Not Modify
; package org.allbinary.input.automation

class PointFactory extends JObject {
    static f_pointArray := JNull

    static __New() {
        if (this.Prototype.__Class != "PointFactory")
            return
        PointFactory.f_pointArray := JR.newArray2(3000, 3000, JNull)
    }

    initFields_PointFactory() {
    }
    jinit_PointFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PointFactory()
        return this
    }
    static getInstance_2(l_x, l_y) {
        l_point := PointFactory.f_pointArray[l_x + 1][l_y + 1]
        if ((l_point == JNull)) {
            PointFactory.f_pointArray[l_x + 1][l_y + 1] := Point().jinit_Point_2(l_x, l_y)
            l_point := PointFactory.f_pointArray[l_x + 1][l_y + 1]
        }
        return l_point
    }
}


