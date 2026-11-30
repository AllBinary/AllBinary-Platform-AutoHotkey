; Generated Code Do Not Modify
; package org.allbinary.direction

class DirectionFactory extends JObject {
    f_NAME := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_DOWN := JNull
    f_UP := JNull
    f_UP_LEFT := JNull
    f_UP_RIGHT := JNull
    f_DOWN_LEFT := JNull
    f_DOWN_RIGHT := JNull
    f_NOT_BORDERED_WITH := JNull
    f_NO_DIRECTION := JNull
    f_TOP := JNull
    f_BOTTOM := JNull
    f_ALL_DIRECTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "DirectionFactory")
            return
        DirectionFactory.f_instance := DirectionFactory().jinit_DirectionFactory_0()
    }

    initFields_DirectionFactory() {
        this.f_NAME := "DIRECTION"
        this.f_LEFT := Direction().jinit_Direction_4(CommonPhoneStrings.getInstance_0().f_LEFT, "WEST", 0, 1)
        this.f_RIGHT := Direction().jinit_Direction_4(CommonPhoneStrings.getInstance_0().f_RIGHT, "EAST", 1, 0)
        this.f_DOWN := Direction().jinit_Direction_4(CommonPhoneStrings.getInstance_0().f_DOWN, "SOUTH", 2, 0)
        this.f_UP := Direction().jinit_Direction_4(CommonPhoneStrings.getInstance_0().f_UP, "NORTH", 3, 0)
        this.f_NOT_BORDERED_WITH := Direction().jinit_Direction_4("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0)
        this.f_NO_DIRECTION := Direction().jinit_Direction_4("NO_DIRECTION", "NO_DIRECTION", 9, 0)
        this.f_TOP := Direction().jinit_Direction_4("TOP", "TOP", 10, 0)
        this.f_BOTTOM := Direction().jinit_Direction_4("BOTTOM", "BOTTOM", 11, 0)
        this.f_ALL_DIRECTION := Direction().jinit_Direction_4("ALL_DIRECTION", "ALL_DIRECTION", 12, 0)
    }
    static getInstance_0() {
        return DirectionFactory.f_instance
    }
    jinit_DirectionFactory_0() {
        this.jinit_JObject_0()
        this.initFields_DirectionFactory()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        this.f_UP_LEFT := Direction().jinit_Direction_4("UP LEFT", l_stringBuffer.append_1(this.f_UP.getOtherName_0()).append_1(l_commonSeps.f_SPACE).append_1(this.f_LEFT.getOtherName_0()).toString_0(), 4, 0)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        this.f_UP_RIGHT := Direction().jinit_Direction_4("UP RIGHT", l_stringBuffer.append_1(this.f_UP.getOtherName_0()).append_1(l_commonSeps.f_SPACE).append_1(this.f_RIGHT.getOtherName_0()).toString_0(), 5, 0)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        this.f_DOWN_LEFT := Direction().jinit_Direction_4("DOWN LEFT", l_stringBuffer.append_1(this.f_DOWN.getOtherName_0()).append_1(l_commonSeps.f_SPACE).append_1(this.f_LEFT.getOtherName_0()).toString_0(), 6, 0)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        this.f_DOWN_RIGHT := Direction().jinit_Direction_4("DOWN RIGHT", l_stringBuffer.append_1(this.f_DOWN.getOtherName_0()).append_1(l_commonSeps.f_SPACE).append_1(this.f_RIGHT.getOtherName_0()).toString_0(), 7, 0)
        return this
    }
}


