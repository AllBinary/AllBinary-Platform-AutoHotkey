; Generated Code Do Not Modify
; package org.allbinary.graphics

class ItemColorFactory extends JObject {
    f_INVERT_PAINT := 0
    f_PAINT := 0
    f_TEXT_FIELD_NO_FOCUS := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ItemColorFactory")
            return
        ItemColorFactory.f_instance := ItemColorFactory().jinit_ItemColorFactory_0()
    }

    initFields_ItemColorFactory() {
        this.f_INVERT_PAINT := JR.i32(0xFF000000)
        this.f_PAINT := JR.i32(0xFFe07718)
        this.f_TEXT_FIELD_NO_FOCUS := 0x7F7F7F
    }

    jinit_ItemColorFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ItemColorFactory()
        return this
    }
    static getInstance_0() {
        return ItemColorFactory.f_instance
    }
}


