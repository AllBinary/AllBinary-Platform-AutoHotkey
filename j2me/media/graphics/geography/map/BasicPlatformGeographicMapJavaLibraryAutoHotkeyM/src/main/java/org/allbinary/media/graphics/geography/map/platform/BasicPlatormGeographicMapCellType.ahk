; Generated Code Do Not Modify
; package org.allbinary.media.graphics.geography.map.platform

class BasicPlatormGeographicMapCellType extends JObject {
    f_types := JNull

    initFields_BasicPlatormGeographicMapCellType() {
    }
    static createType_1(l_type) {
        l_types := BasicArrayListS().jinit_BasicArrayListS_1(1)
        l_types.add_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(l_type))
        l_basicPlatormGeographicMapCellType := BasicPlatormGeographicMapCellType().jinit_BasicPlatormGeographicMapCellType_1(l_types)
        return l_basicPlatormGeographicMapCellType
    }
    jinit_BasicPlatormGeographicMapCellType_1(l_types) {
        this.jinit_JObject_0()
        this.initFields_BasicPlatormGeographicMapCellType()
        l_size := l_types.size_0()
        l_typeArray := JR.newArray(l_size, 0)
        l_typeAsInteger := JNull
        l_type := 0
        l_index := 0
        jforN67213 := true
        while ((jforN67213 ? (jforN67213 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_typeAsInteger := (l_types.get_1(l_index))
            l_type := l_typeAsInteger.intValue_0()
            GeographicMapCellType().jinit_GeographicMapCellType_2(l_type, 0)
            l_typeArray[l_index + 1] := l_type
        }
        this.f_types := l_typeArray
        return this
    }
    isType_1(l_type) {
        return this.hasType_1(l_type.getType_0())
    }
    hasType_1(l_type) {
        l_size := this.f_types.Length
        l_index := 0
        jforN67664 := true
        while ((jforN67664 ? (jforN67664 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((this.f_types[l_index + 1] == l_type)) {
                return true
            }
        }
        return false
    }
}


