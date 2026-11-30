; Generated Code Do Not Modify
; package org.allbinary.game.paint

class ColorFillPaintableFactory extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ColorFillPaintableFactory")
            return
        ColorFillPaintableFactory.f_instance := ColorFillPaintableFactory().jinit_ColorFillPaintableFactory_0()
    }

    initFields_ColorFillPaintableFactory() {
    }

    jinit_ColorFillPaintableFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ColorFillPaintableFactory()
        return this
    }
    static getInstance_0() {
        return ColorFillPaintableFactory.f_instance
    }
    getInstance_2(l_basicColor, l_forThreedCanvas) {
        l_operatingSystem := OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
        if (l_operatingSystem.isOverScan_0()) {
            return OverScanColorFillPaintable().jinit_OverScanColorFillPaintable_1(l_basicColor)
        } else {
            return ColorFillPaintable().jinit_ColorFillPaintable_1(l_basicColor)
        }
    }
}


