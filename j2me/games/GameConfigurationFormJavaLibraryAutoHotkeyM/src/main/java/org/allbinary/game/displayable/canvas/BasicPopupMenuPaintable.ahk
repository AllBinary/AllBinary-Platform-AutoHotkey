; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class BasicPopupMenuPaintable extends Paintable {
    static jinterfaces := " UpdateMyFontInterface "
    f_basicSetColorUtil := JNull
    f_drawStringUtil := JNull
    f_label := JNull
    f_foregroundBasicColor := JNull
    f_myFontProcessor := JNull
    f_rectangle := JNull
    f_BORDER := 0
    f_heightOffset := 0
    f_offset := 0
    f_animationInterface := JNull
    static f_NAME := "MENU"

    initFields_BasicPopupMenuPaintable() {
        this.f_basicSetColorUtil := BasicColorSetUtil.getInstance_0()
        this.f_drawStringUtil := DrawVerticalStringUtil.getInstance_0()
        this.f_myFontProcessor := UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this)
    }
    jinit_BasicPopupMenuPaintable_3(l_rectangle, l_backgroundBasicColor, l_foregroundBasicColor) {
        this.jinit_Paintable_0()
        this.initFields_BasicPopupMenuPaintable()
        this.f_foregroundBasicColor := l_foregroundBasicColor
        this.f_label := BasicPopupMenuPaintable.f_NAME
        this.f_rectangle := l_rectangle
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
            this.f_animationInterface := NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        } else {
            this.f_animationInterface := RectangleFilledAnimation().jinit_RectangleFilledAnimation_3(this.f_rectangle.getWidth_0(), this.f_rectangle.getHeight_0(), BasicColorFactory.getInstance_0().f_TRANSPARENT_GREY)
        }
        this.init_1(l_rectangle)
        return this
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_features := Features.getInstance_0()
        l_isOpenGL := l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)
        this.f_drawStringUtil.updateMeasurement_2(l_graphics, this.f_label)
        l_BORDER := 0
        if ((J2MEUtil.isHTML_0() || l_isOpenGL)) {
            l_BORDER := JR.idiv(MyFontProcessor.defaultCharWidth_1(l_font), 2)
        } else if (((AndroidUtil.isAndroid_0() || J2MEUtil.isJ2SE_0()) || SWTUtil.f_isSWT)) {
            l_BORDER := MyFontProcessor.defaultCharWidth_1(l_font)
        } else {
            l_BORDER := JR.i32(MyFontProcessor.defaultCharWidth_1(l_font) * 2)
        }
        this.f_BORDER := l_BORDER
        this.f_heightOffset := JR.i32(this.f_rectangle.getHeight_0() - (JR.i32(l_font.getHeight_0() * BasicPopupMenuPaintable.f_NAME.length_0())))
        if (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0()) {
            this.f_heightOffset := JR.i32(this.f_heightOffset - JR.i32(l_font.getHeight_0() + 2))
            if (AndroidUtil.isAndroid_0()) {
                this.f_heightOffset := l_font.getHeight_0()
            } else {
                this.f_heightOffset := JR.i32(this.f_heightOffset - JR.i32(l_font.getHeight_0() + 2))
            }
        }
        this.f_offset := JR.i32(((this.f_heightOffset >> ((1) & 31))) + ((SWTJOGLProcessor.getInstance_0().isJOGL_0() ? 4 : 0)))
        this.f_myFontProcessor := MyFontProcessor.getInstance_0()
    }
    init_1(l_rectangle) {
        this.f_rectangle := l_rectangle
        l_width := this.f_rectangle.getWidth_0()
        l_height := this.f_rectangle.getHeight_0()
        if ((J2MEUtil.isJ2ME_0() || J2MEUtil.isHTML_0())) {
        } else {
            l_rectangleFilledAnimation := this.f_animationInterface
            l_rectangleFilledAnimation.setWidth_1(l_width)
            l_rectangleFilledAnimation.setHeight_1(l_height)
        }
    }
    paint_1(l_graphics) {
        this.f_myFontProcessor.process_1(l_graphics)
        l_point := this.f_rectangle.getPoint_0()
        l_x := l_point.getX_0()
        l_y := l_point.getY_0()
        l_width := this.f_rectangle.getWidth_0()
        l_height := this.f_rectangle.getHeight_0()
        this.f_animationInterface.paintXY_3(l_graphics, l_x, l_y)
        this.f_basicSetColorUtil.setBasicColorP_2(l_graphics, this.f_foregroundBasicColor)
        this.f_drawStringUtil.paintVerticle_5(l_graphics, this.f_label, JR.i32(l_x + this.f_BORDER), JR.i32(l_y + this.f_offset), 0)
        l_graphics.drawRect_4(l_x, l_y, l_width, l_height)
    }
}


