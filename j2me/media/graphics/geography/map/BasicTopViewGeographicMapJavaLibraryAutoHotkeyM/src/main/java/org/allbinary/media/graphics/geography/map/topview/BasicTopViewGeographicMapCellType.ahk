; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.topview

class BasicTopViewGeographicMapCellType extends JObject {
    f_logUtil := JNull
    f_name := JNull
    f_cost := 0
    f_types := JNull

    initFields_BasicTopViewGeographicMapCellType() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static createType_3(l_name, l_type, l_cost) {
        l_types := BasicArrayListS().jinit_BasicArrayListS_1(1)
        l_types.add_1(l_type)
        return BasicTopViewGeographicMapCellType().jinit_BasicTopViewGeographicMapCellType_3(l_name, l_types, l_cost)
    }
    jinit_BasicTopViewGeographicMapCellType_3(l_name, l_types, l_cost) {
        this.jinit_JObject_0()
        this.initFields_BasicTopViewGeographicMapCellType()
        l_size := l_types.size_0()
        l_typeArray := JR.newArray(l_size, 0)
        l_typeAsInteger := JNull
        l_type := 0
        l_index := 0
        jforN68328 := true
        while ((jforN68328 ? (jforN68328 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_typeAsInteger := (l_types.get_1(l_index))
            l_type := l_typeAsInteger.intValue_0()
            if ((GeographicMapCellTypeFactory.getInstance_0().getGeographicMapCellTypeArray_0()[l_type + 1] == JNull)) {
                RaceTrackGeographicMapCellType().jinit_RaceTrackGeographicMapCellType_4(l_name, l_type, l_cost, 0)
            } else {
            }
            l_typeArray[l_index + 1] := l_type
        }
        this.f_name := l_name
        this.f_cost := l_cost
        this.f_types := l_typeArray
        return this
    }
    isType_1(l_type) {
        return this.hasType_1(l_type.getType_0())
    }
    hasType_1(l_type) {
        l_size := this.f_types.Length
        l_index := 0
        jforN68956 := true
        while ((jforN68956 ? (jforN68956 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((this.f_types[l_index + 1] == l_type)) {
                return true
            }
        }
        return false
    }
    getTypes_0() {
        return this.f_types
    }
    toString_0() {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_size := this.f_types.Length
        l_index := 0
        jforN69285 := true
        while ((jforN69285 ? (jforN69285 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringMaker.appendint_1(this.f_types[l_index + 1]).append_1(CommonSeps.getInstance_0().f_COMMA)
        }
        return l_stringMaker.toString_0()
    }
}


