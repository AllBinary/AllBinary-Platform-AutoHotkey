; Generated Code Do Not Modify
; package org.allbinary.animation

class Animation extends JObject {
    static jinterfaces := " AnimationInterface OpenGLSurfaceChangedInterface "
    f_basicSetColorUtil := JNull
    f_basicColor := JNull
    f_colorP := 0
    f_changeBasicColorP := JNull
    f_changeColorP := 0
    f_alphaP := 0

    initFields_Animation() {
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_basicColor := BasicColorFactory.getInstance_0().f_WHITE
        this.f_changeBasicColorP := BasicColorFactory.getInstance_0().f_NULL_COLOR
    }
    jinit_Animation_0() {
        this.jinit_JObject_0()
        this.initFields_Animation()
        return this
    }
    setAlpha_1(l_alpha) {
        this.f_alphaP := l_alpha
    }
    nextFrame_0() {
    }
    paintXY_3(l_graphics, l_x, l_y) {
        this.f_basicSetColorUtil.setBasicColorP3_3(l_graphics, this.getBasicColorP_0(), this.getColor_0())
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
    }
    isThreed_0() {
        return false
    }
    getBasicColorP_0() {
        return this.f_basicColor
    }
    setBasicColorP_1(l_basicColor) {
        this.f_basicColor := l_basicColor
        this.f_colorP := this.f_basicColor.intValue_0()
    }
    setBackgroundBasicColorP_1(l_basicColor) {
    }
    getChangeBasicColor_0() {
        return this.f_changeBasicColorP
    }
    changeBasicColor_1(l_basicColor) {
        this.f_changeBasicColorP := l_basicColor
        this.f_changeColorP := this.f_changeBasicColorP.intValue_0()
    }
    getChangeColor_0() {
        return this.f_changeColorP
    }
    getColor_0() {
        return this.f_colorP
    }
    setScale_2(l_scaleX, l_scaleY) {
    }
    setMaxScale_2(l_maxScaleX, l_maxScaleY) {
    }
    set_1(l_gl) {
    }
    setDx_1(l_dx) {
    }
    getDx_0() {
        return 0
    }
    setDy_1(l_dy) {
    }
    getDy_0() {
        return 0
    }
}


