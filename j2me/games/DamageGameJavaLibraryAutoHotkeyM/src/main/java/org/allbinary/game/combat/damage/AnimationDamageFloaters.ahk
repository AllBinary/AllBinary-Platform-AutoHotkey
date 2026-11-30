; Generated Code Do Not Modify
; package org.allbinary.game.combat.damage

class AnimationDamageFloaters extends DamageFloaters {
    f_logUtil := JNull
    f_layerInterface := JNull
    f_animationInterfaceArray := JNull
    f_circularIndexUtil := JNull
    f_dx := 0
    f_dy := 0

    initFields_AnimationDamageFloaters() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AnimationDamageFloaters_4(l_layerInterface, l_animationInterfaceArray, l_dx, l_dy) {
        this.jinit_DamageFloaters_0()
        this.initFields_AnimationDamageFloaters()
        this.f_animationInterfaceArray := l_animationInterfaceArray
        l_index := JR.i32(this.f_animationInterfaceArray.Length - 1)
        jforN71424 := true
        while ((jforN71424 ? (jforN71424 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_animationInterfaceArray[l_index + 1].setFrame_1(JR.i32(this.f_animationInterfaceArray[l_index + 1].getSize_0() - 1))
        }
        this.f_layerInterface := l_layerInterface
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_animationInterfaceArray.Length)
        this.f_dx := l_dx
        this.f_dy := l_dy
        return this
    }
    add_1(l_damage) {
        l_i := this.f_circularIndexUtil.getIndex_0()
        this.f_animationInterfaceArray[l_i + 1].setFrame_1(0)
        this.f_circularIndexUtil.next_0()
    }
    paint_1(l_graphics) {
        try {
            l_viewPosition := this.f_layerInterface.getViewPosition_0()
            l_x := l_viewPosition.getX_0()
            l_y := l_viewPosition.getY_0()
            l_index := 0
            jforN72154 := true
            while ((jforN72154 ? (jforN72154 := false, true) : (l_index++, true)) && ((l_index < this.f_animationInterfaceArray.Length))) {
                l_animationInterface := this.f_animationInterfaceArray[l_index + 1]
                if ((l_animationInterface.getFrame_0() < JR.i32(l_animationInterface.getAnimationSize_0() - 1))) {
                    l_delta := JR.i32(l_animationInterface.getFrame_0() * 20)
                    l_animationInterface.paintXY_3(l_graphics, JR.i32(l_x + this.f_dx), JR.i32(JR.i32(l_y - l_delta) + this.f_dy))
                    l_animationInterface.nextFrame_0()
                }
            }
        } catch Any as jcaughtN72001e {
            jcaughtN72001 := JR.caught(jcaughtN72001e)
            if (JR.instanceOf(jcaughtN72001, "Exception")) {
                l_e := jcaughtN72001
            l_commonStrings := CommonStrings.getInstance_0()
            l_canvasStrings := CanvasStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_canvasStrings.f_PAINT, l_e)
            } else {
                throw jcaughtN72001
            }
        }
    }
}


