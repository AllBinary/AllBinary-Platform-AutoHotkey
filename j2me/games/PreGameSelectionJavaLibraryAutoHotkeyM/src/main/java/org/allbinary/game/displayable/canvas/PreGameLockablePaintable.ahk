; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class PreGameLockablePaintable extends LockablePaintable {
    f_halfWidth := 0
    f_paintableForm := JNull

    initFields_PreGameLockablePaintable() {
    }
    jinit_PreGameLockablePaintable_2(l_paintableForm, l_lockedIndex) {
        this.jinit_LockablePaintable_1(l_lockedIndex)
        this.initFields_PreGameLockablePaintable()
        this.f_paintableForm := l_paintableForm
        this.f_halfWidth := JR.idiv(GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(LockedResources.getInstance_0().f_LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth_0(), 2)
        return this
    }
    paint_4(l_graphics, l_currentIndex, l_x, l_y) {
        if ((LockedUtil.getInstance_0().isLocked_0() && (this.getPaintableForm_0().getSelectedIndex_0() >= this.getLockedIndex_0()))) {
            this.getAnimation_0().paintXY_3(l_graphics, JR.i32(this.getPaintableForm_0().getDx_0() - this.f_halfWidth), JR.i32(this.getPaintableForm_0().getDy_0() + 34))
        }
    }
    getPaintableForm_0() {
        return this.f_paintableForm
    }
}


