; Generated Code Do Not Modify
; package org.allbinary.media

class ScaleProperties extends JObject {
    f_scaleX := 0.0
    f_scaleY := 0.0
    f_scaleWidth := 0
    f_scaleHeight := 0
    f_shouldScale := false
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ScaleProperties")
            return
        ScaleProperties.f_instance := ScaleProperties().jinit_ScaleProperties_0()
    }

    initFields_ScaleProperties() {
        this.f_scaleX := JR.f32(1.0)
        this.f_scaleY := JR.f32(1.0)
    }

    jinit_ScaleProperties_0() {
        this.jinit_JObject_0()
        this.initFields_ScaleProperties()
        return this
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_COLON_SEP).appendboolean_1(this.f_shouldScale).append_1("scaleX: ").appendfloat_1(this.f_scaleX).append_1("scaleY: ").appendfloat_1(this.f_scaleY).append_1("scaleWidth: ").appendint_1(this.f_scaleWidth).append_1("scaleHeight: ").appendint_1(this.f_scaleHeight).toString_0()
    }
}


