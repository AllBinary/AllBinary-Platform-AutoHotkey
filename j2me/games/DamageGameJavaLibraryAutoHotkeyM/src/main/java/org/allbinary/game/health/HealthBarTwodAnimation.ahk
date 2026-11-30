; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBarTwodAnimation extends HealthBarAnimation {

    initFields_HealthBarTwodAnimation() {
    }
    jinit_HealthBarTwodAnimation_2(l_layerInterface, l_location) {
        this.jinit_HealthBarAnimation_2(l_layerInterface, l_location)
        this.initFields_HealthBarTwodAnimation()
        return this
    }
    paintXY_3(l_graphics, l_x, l_y) {
        l_ax := this.f_allbinaryLayer.getViewPosition_0().getX_0()
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.f_basicColor, this.f_colorP)
        l_graphics.fillRect_4(l_ax, JR.i32(this.getY_0() - 1), this.f_x2, this.f_thickness)
    }
}


