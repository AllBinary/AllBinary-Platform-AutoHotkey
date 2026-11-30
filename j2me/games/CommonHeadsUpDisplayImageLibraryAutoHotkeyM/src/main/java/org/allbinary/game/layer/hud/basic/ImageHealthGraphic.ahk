; Generated Code Do Not Modify
; package org.allbinary.game.layer.hud.basic

class ImageHealthGraphic extends HealthGraphic {
    f_image := JNull

    initFields_ImageHealthGraphic() {
    }
    jinit_ImageHealthGraphic_4(l_animationInterface, l_healthInterface, l_location, l_direction) {
        this.jinit_HealthGraphic_4(l_animationInterface, l_healthInterface, l_location, l_direction)
        this.initFields_ImageHealthGraphic()
        this.f_image := JR.newArray(this.f_healthInterface.getMaxHealth_0(), JNull)
        l_imageCacheFactory := ImageCacheFactory.getInstance_0()
        l_numOfHealth := 0
        jforN71183 := true
        while ((jforN71183 ? (jforN71183 := false, true) : (l_numOfHealth++, true)) && ((l_numOfHealth <= this.f_max))) {
            this.f_image[l_numOfHealth + 1] := l_imageCacheFactory.get_3(this, JR.i32(l_numOfHealth + JR.i32(1 * 10)), 10)
        }
        l_numOfHealth := 0
        jforN71341 := true
        while ((jforN71341 ? (jforN71341 := false, true) : (l_numOfHealth++, true)) && ((l_numOfHealth <= this.f_max))) {
            l_index := 0
            jforN71349 := true
            while ((jforN71349 ? (jforN71349 := false, true) : (l_index++, true)) && ((l_index < l_numOfHealth))) {
                this.f_animationInterface.paint_3(this.f_image[l_numOfHealth + 1].getGraphics_0(), JR.i32(l_numOfHealth * 10), 0)
            }
        }
        return this
    }
    paint_1(l_graphics) {
        l_graphics.drawImage_4(this.f_image[this.f_max + 1], this.f_x, this.f_y, Anchor.f_TOP_LEFT)
    }
}


