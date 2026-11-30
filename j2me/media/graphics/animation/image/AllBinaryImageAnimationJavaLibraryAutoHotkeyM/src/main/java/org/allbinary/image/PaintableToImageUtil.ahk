; Generated Code Do Not Modify
; package org.allbinary.image

class PaintableToImageUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaintableToImageUtil")
            return
        PaintableToImageUtil.f_instance := PaintableToImageUtil().jinit_PaintableToImageUtil_0()
    }

    initFields_PaintableToImageUtil() {
    }

    jinit_PaintableToImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PaintableToImageUtil()
        return this
    }
    static getImage_3(l_paintableInterface, l_width, l_height) {
        l_image := GameFeatureImageCacheFactory.getInstance_0().get_3(JR.getClass(PaintableToImageUtil.f_instance).getName_0(), l_width, l_height)
        l_graphics := l_image.getGraphics_0()
        l_paintableInterface.paint_1(l_graphics)
        return l_image
    }
}


