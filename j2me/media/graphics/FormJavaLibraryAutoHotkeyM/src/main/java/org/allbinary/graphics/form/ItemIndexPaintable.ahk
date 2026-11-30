; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ItemIndexPaintable extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ItemIndexPaintable")
            return
        ItemIndexPaintable.f_instance := ItemIndexPaintable().jinit_ItemIndexPaintable_0()
    }

    initFields_ItemIndexPaintable() {
    }

    jinit_ItemIndexPaintable_0() {
        this.jinit_JObject_0()
        this.initFields_ItemIndexPaintable()
        return this
    }
    static getInstance_0() {
        return ItemIndexPaintable.f_instance
    }
    paint_5(l_graphics, l_index, l_item, l_dx, l_dy) {
        return 0
    }
}


