; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class MyFormUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_popupMenuRectangle := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MyFormUtil")
            return
        MyFormUtil.f_instance := MyFormUtil().jinit_MyFormUtil_0()
    }

    initFields_MyFormUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_popupMenuRectangle := RectangleFactory.f_SINGLETON
    }

    jinit_MyFormUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MyFormUtil()
        return this
    }
    static getInstance_0() {
        return MyFormUtil.f_instance
    }
    updateMeasurement_1(l_graphics) {
        l_font := l_graphics.getFont_0()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_features := Features.getInstance_0()
        l_isOpenGL := l_features.isDefault_1(OpenGLFeatureFactory.getInstance_0().f_OPENGL)
        l_TOTAL_CHAR_WIDTH := ((SWTJOGLProcessor.getInstance_0().isJOGL_0() && l_isOpenGL) ? 2 : 3)
        l_width := MyFontProcessor.defaultStringWidth_2(l_font, l_TOTAL_CHAR_WIDTH)
        l_pointFactory := PointFactory.getInstance_0()
        if ((l_displayInfo.getLastHeight_0() < 320)) {
            this.f_popupMenuRectangle := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(0, 25), l_width, JR.i32((JR.i32(l_font.getHeight_0() * 4)) + 2))
        } else {
            this.f_popupMenuRectangle := Rectangle().jinit_Rectangle_3(l_pointFactory.createXY_2(0, JR.i32(l_displayInfo.getLastHalfHeight_0() - 70)), l_width, (JR.i32(l_font.getHeight_0() * 5)))
        }
    }
    getPopupMenuRectangle_0() {
        return this.f_popupMenuRectangle
    }
}


