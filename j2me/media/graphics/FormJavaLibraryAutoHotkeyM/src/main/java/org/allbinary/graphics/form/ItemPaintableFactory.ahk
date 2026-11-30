; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class ItemPaintableFactory extends ItemPaintable {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ItemPaintableFactory")
            return
        ItemPaintableFactory.f_instance := ItemPaintableFactory().jinit_ItemPaintableFactory_0()
    }

    initFields_ItemPaintableFactory() {
    }

    jinit_ItemPaintableFactory_0() {
        this.jinit_ItemPaintable_0()
        this.initFields_ItemPaintableFactory()
        return this
    }
    static getInstance_0() {
        return ItemPaintableFactory.f_instance
    }
    getInstanceItemPaintable_1(l_paintableForm) {
        return ItemPaintableFactory.f_instance
    }
}


