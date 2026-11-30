; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class PreGameLockableFormPaintableFactory extends ItemPaintableFactory {
    f_lockedIndex := 0

    initFields_PreGameLockableFormPaintableFactory() {
    }
    jinit_PreGameLockableFormPaintableFactory_1(l_lockedIndex) {
        this.jinit_ItemPaintableFactory_0()
        this.initFields_PreGameLockableFormPaintableFactory()
        this.f_lockedIndex := l_lockedIndex
        return this
    }
    getInstanceItemPaintable_1(l_paintableForm) {
        return PreGameLockablePaintable().jinit_PreGameLockablePaintable_2(l_paintableForm, this.f_lockedIndex)
    }
}


