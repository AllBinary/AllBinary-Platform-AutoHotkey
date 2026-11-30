; Generated Code Do Not Modify
; package org.allbinary.graphics.paint

class AnimationCompositePaintable extends InitUpdatePaintable {
    f_animationInterface := JNull

    initFields_AnimationCompositePaintable() {
    }
    jinit_AnimationCompositePaintable_1(l_animationInterface) {
        this.jinit_InitUpdatePaintable_0()
        this.initFields_AnimationCompositePaintable()
        this.f_animationInterface := l_animationInterface
        return this
    }
    paint_1(l_graphics) {
        this.f_animationInterface.paintXY_3(l_graphics, 0, 0)
    }
    paintThreed_1(l_graphics) {
        this.f_animationInterface.paintThreedXYZ_4(l_graphics, 0, 0, 0)
    }
}


