; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map

class GeographicMapCellType extends JObject {
    f_logUtil := JNull
    f_type := 0
    static f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY := JNull
    static f_NULL_GEOGRAPHIC_MAP_CELL_TYPE := JNull

    static __New() {
        if (this.Prototype.__Class != "GeographicMapCellType")
            return
        GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY := JR.newArray(0, JNull)
        GeographicMapCellType.f_NULL_GEOGRAPHIC_MAP_CELL_TYPE := GeographicMapCellType().jinit_GeographicMapCellType_2(JInteger.f_MIN_VALUE, 0)
    }

    initFields_GeographicMapCellType() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GeographicMapCellType_2(l_type, l_reset) {
        this.jinit_JObject_0()
        this.initFields_GeographicMapCellType()
        this.f_type := l_type
        if ((l_type != JInteger.f_MIN_VALUE)) {
            l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory.getInstance_0()
            l_geographicMapCellTypeArray := l_geographicMapCellTypeFactory.getGeographicMapCellTypeArray_0()
            if (((l_geographicMapCellTypeArray[l_type + 1] == JNull) || (l_reset == 1))) {
                l_geographicMapCellTypeArray[l_type + 1] := this
            } else {
                if ((l_reset != JR.i32(-(1)))) {
                    throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
                }
            }
        }
        return this
    }
    getType_0() {
        return this.f_type
    }
    toString_0() {
        return SmallIntegerSingletonFactory.getInstance_0().getAt_1(this.f_type).toString_0()
    }
}


