; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class LockableFormPaintableFactory extends ItemPaintableFactory {
    f_lockedIndex := 0

    initFields_LockableFormPaintableFactory() {
    }
    jinit_LockableFormPaintableFactory_1(l_lockedIndex) {
        this.jinit_ItemPaintableFactory_0()
        this.initFields_LockableFormPaintableFactory()
        this.f_lockedIndex := l_lockedIndex
        return this
    }
    getInstanceItemPaintable_1(l_paintableForm) {
        return LockablePaintable().jinit_LockablePaintable_1(this.f_lockedIndex)
    }
}


