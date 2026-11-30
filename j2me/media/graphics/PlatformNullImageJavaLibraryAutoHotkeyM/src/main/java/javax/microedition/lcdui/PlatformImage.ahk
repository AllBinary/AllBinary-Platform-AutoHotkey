; Generated Code Do Not Modify
; package javax.microedition.lcdui

class PlatformImage extends JObject {

    initFields_PlatformImage() {
    }

    jinit_PlatformImage_0() {
        this.jinit_JObject_0()
        this.initFields_PlatformImage()
        return this
    }
    getImage_1(l_graphicsSurface2) {
        return NullImage.f_NULL_IMAGE
    }
    getSurfaceWidth_2(l_graphicsSurface2, l_width) {
        return l_width
    }
    getSurfaceHeight_2(l_graphicsSurface2, l_height) {
        return l_height
    }
    getWidth_2(l_image, l_width) {
        return l_width
    }
    getHeight_2(l_image, l_height) {
        return l_height
    }
    getGraphics_4(l_graphicsSurface, l_width, l_height, l_image) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    drawImage_6(l_image, l_x, l_y, l_anchor, l_g2, l_g) {
    }
    drawRegion_10(l_image, l_x_src, l_y_src, l_width, l_height, l_transform, l_x_dst, l_y_dst, l_anchor, l_g) {
    }
    getRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image) {
    }
    setRGB_8(l_argb, l_offset, l_scanlength, l_x, l_y, l_width, l_height, l_image) {
    }
    getData_1(l_image) {
        return NullUtil.getInstance_0().f_NULL_INT_ARRAY
    }
}


