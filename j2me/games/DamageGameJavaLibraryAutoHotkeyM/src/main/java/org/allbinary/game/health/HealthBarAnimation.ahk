; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBarAnimation extends Animation {
    f_basicColorFactory := JNull
    f_x2 := 0
    f_thickness := 0
    f_location := 0
    f_allbinaryLayer := JNull

    initFields_HealthBarAnimation() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
    }
    jinit_HealthBarAnimation_2(l_layerInterface, l_location) {
        this.jinit_Animation_0()
        this.initFields_HealthBarAnimation()
        this.f_allbinaryLayer := l_layerInterface
        this.f_location := l_location
        l_basicHudFactory := BasicHudFactory.getInstance_0()
        if (((this.f_location != l_basicHudFactory.f_TOPLEFT) && (this.f_location != l_basicHudFactory.f_BOTTOMLEFT))) {
            throw JR.throwable(Exception().jinit_Exception_1("Location Not Valid"))
        }
        if ((l_layerInterface.getWidth_0() > 40)) {
            this.f_thickness := 3
        } else if ((l_layerInterface.getWidth_0() > 20)) {
            this.f_thickness := 2
        } else {
            this.f_thickness := 1
        }
        return this
    }
    onHealthChange_1(l_newX2) {
        this.f_x2 := l_newX2
        l_quarter := ((this.f_allbinaryLayer.getWidth_0() >> ((2) & 31)))
        if ((this.f_x2 > JR.i32(l_quarter * 3))) {
            this.f_basicColor := this.f_basicColorFactory.f_GREEN
            this.f_colorP := this.f_basicColor.intValue_0()
        } else if ((this.f_x2 > JR.i32(l_quarter * 2))) {
            this.f_basicColor := this.f_basicColorFactory.f_YELLOW
            this.f_colorP := this.f_basicColor.intValue_0()
        } else if ((this.f_x2 > l_quarter)) {
            this.f_basicColor := this.f_basicColorFactory.f_ORANGE
            this.f_colorP := this.f_basicColor.intValue_0()
        } else {
            this.f_basicColor := this.f_basicColorFactory.f_RED
            this.f_colorP := this.f_basicColor.intValue_0()
        }
    }
    getY_0() {
        l_basicHudFactory := BasicHudFactory.getInstance_0()
        if ((this.f_location == l_basicHudFactory.f_TOPLEFT)) {
            return (this.f_allbinaryLayer.getViewPosition_0().getY_0() - 4)
        } else if ((this.f_location == l_basicHudFactory.f_BOTTOMLEFT)) {
            return JR.i32(this.f_allbinaryLayer.getViewPosition_0().getY2_0() + 4)
        }
        return JR.i32(-(1))
    }
}


