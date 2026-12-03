; Generated Code Do Not Modify
; package org.allbinary.animation

class AnimationInterface extends JObject {
    static jinterfaces := " LocationPaintableInterface "

    jinit_AnimationInterface_0() {
        return this
    }
    nextFrame_0() {
        throw JR.abstractMethod("nextFrame")
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        throw JR.abstractMethod("paintThreedXYZ")
    }
}


