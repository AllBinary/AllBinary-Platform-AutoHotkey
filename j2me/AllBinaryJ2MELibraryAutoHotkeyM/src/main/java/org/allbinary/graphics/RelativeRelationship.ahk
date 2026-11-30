; Generated Code Do Not Modify
; package org.allbinary.graphics

class RelativeRelationship extends JObject {
    f_typesAllowedList := JNull
    f_x := 0
    f_y := 0
    f_z := 0
    static f_NULL_RELATIVE_RELATIONSHIP := JNull

    static __New() {
        if (this.Prototype.__Class != "RelativeRelationship")
            return
        RelativeRelationship.f_NULL_RELATIVE_RELATIONSHIP := RelativeRelationship().jinit_RelativeRelationship_2(PointFactory.getInstance_0().f_ZERO_ZERO, BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
    }

    initFields_RelativeRelationship() {
    }
    jinit_RelativeRelationship_2(l_point, l_typesAllowedList) {
        this.jinit_JObject_0()
        this.initFields_RelativeRelationship()
        this.f_x := l_point.getX_0()
        this.f_y := l_point.getY_0()
        this.f_z := l_point.getZ_0()
        this.f_typesAllowedList := l_typesAllowedList
        return this
    }
    getX_0() {
        return this.f_x
    }
    getY_0() {
        return this.f_y
    }
    getZ_0() {
        return this.f_z
    }
    getTypesAllowedList_0() {
        return this.f_typesAllowedList
    }
    setTypesAllowedList_1(l_typesAllowedList) {
        this.f_typesAllowedList := l_typesAllowedList
    }
}


