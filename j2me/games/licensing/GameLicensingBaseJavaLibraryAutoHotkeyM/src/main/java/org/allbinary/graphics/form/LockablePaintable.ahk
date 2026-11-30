; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class LockablePaintable extends ItemPaintable {
    f_animation := JNull
    f_lockedIndex := 0

    initFields_LockablePaintable() {
        this.f_animation := FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(LockedResources.getInstance_0().f_LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance_1(0)
    }
    jinit_LockablePaintable_1(l_lockedIndex) {
        this.jinit_ItemPaintable_0()
        this.initFields_LockablePaintable()
        this.f_lockedIndex := l_lockedIndex
        return this
    }
    paint_4(l_graphics, l_currentIndex, l_x, l_y) {
        if ((LockedUtil.getInstance_0().isLocked_0() && (l_currentIndex >= this.getLockedIndex_0()))) {
            this.getAnimation_0().paintXY_3(l_graphics, l_x, l_y)
        }
    }
    getLockedIndex_0() {
        return this.f_lockedIndex
    }
    getAnimation_0() {
        return this.f_animation
    }
}


