; Generated Code Do Not Modify
; package org.allbinary.graphics

class RectangleFactory extends JObject {
    static f_SINGLETON := JNull
    static f_ARRAY_OF_ARRAYS := JNull

    static __New() {
        if (this.Prototype.__Class != "RectangleFactory")
            return
        RectangleFactory.f_SINGLETON := Rectangle().jinit_Rectangle_3(PointFactory.getInstance_0().f_ZERO_ZERO, 0, 0)
        RectangleFactory.f_ARRAY_OF_ARRAYS := JR.newArray2(0, 0, JNull)
    }

    initFields_RectangleFactory() {
    }

    jinit_RectangleFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RectangleFactory()
        return this
    }
}


