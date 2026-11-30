; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageJ2SERotationUtil extends JObject {
    f_imageUtil := JNull
    f_imageJ2SEUtil := JNull
    f_TWO_PIE := 0.0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageJ2SERotationUtil")
            return
        ImageJ2SERotationUtil.f_instance := ImageJ2SERotationUtil().jinit_ImageJ2SERotationUtil_0()
    }

    initFields_ImageJ2SERotationUtil() {
        this.f_imageUtil := ImageUtil.getInstance_0()
        this.f_imageJ2SEUtil := ImageJ2SEUtil.getInstance_0()
        this.f_TWO_PIE := (2.0 * Math.f_PI)
    }
    static getInstance_0() {
        return ImageJ2SERotationUtil.f_instance
    }
    jinit_ImageJ2SERotationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageJ2SERotationUtil()
        return this
    }
    getRotatedImage_2(l_bufferedImage, l_totalAngle) {
        return this.getRotatedImageRadians_2(l_bufferedImage, JR.fdiv((this.f_TWO_PIE * Float(l_totalAngle)), 360.0))
    }
    getRotatedImageRadians_2(l_bufferedImage, l_radians) {
        l_newBufferedImage := this.f_imageUtil.create_2(l_bufferedImage.getWidth_1(JNull), l_bufferedImage.getHeight_1(JNull))
        return this.drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_newBufferedImage.createGraphics_0(), l_radians)
    }
    drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_g, l_radians) {
        l_g.rotate_3(l_radians, JR.div(l_newBufferedImage.getWidth_1(JNull), 2), JR.div(l_newBufferedImage.getHeight_1(JNull), 2))
        l_g.drawImage_6(l_bufferedImage, 0, 0, l_bufferedImage.getWidth_1(JNull), l_bufferedImage.getHeight_1(JNull), JNull)
        l_g.dispose_0()
        return l_newBufferedImage
    }
    rotateImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle) {
        l_g := l_newBufferedImage.createGraphics_0()
        l_g.setBackground_1(this.f_imageJ2SEUtil.f_TRANSPARENT_COLOR)
        l_g.clearRect_4(0, 0, l_newBufferedImage.getWidth_0(), l_newBufferedImage.getHeight_0())
        return this.drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_g, JR.fdiv((this.f_TWO_PIE * Float(l_totalAngle)), 360.0))
    }
    createRotatedImage_3(l_bufferedImage, l_newBufferedImage, l_totalAngle) {
        l_g := l_newBufferedImage.createGraphics_0()
        return this.drawRotatedImageRadians_4(l_bufferedImage, l_newBufferedImage, l_g, JR.fdiv((this.f_TWO_PIE * Float(l_totalAngle)), 360.0))
    }
    getRotatedImages_3(l_bufferedImage, l_numberOfFrames, l_totalAngle) {
        l_bufferedImageArray := JR.newArray(l_numberOfFrames, JNull)
        l_arc := JR.fdiv(((this.f_TWO_PIE) * Float(l_totalAngle)), 360.0)
        l_size := l_bufferedImageArray.Length
        l_index := 0
        jforN72916 := true
        while ((jforN72916 ? (jforN72916 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_radians := ((JR.fdiv(l_arc, Float(l_size))) * Float(l_index))
            l_bufferedImageArray[l_index + 1] := this.getRotatedImageRadians_2(l_bufferedImage, l_radians)
        }
        return l_bufferedImageArray
    }
    createSpriteImage_1(l_bufferedImageArray) {
        l_columns := 9
        l_rows := 0
        l_size := l_bufferedImageArray.Length
        if ((l_size < l_columns)) {
            l_columns := l_size
        }
        l_rows := (JR.idiv(l_size, l_columns))
        if ((Mod(l_size, l_columns) != 0)) {
            l_rows++
        }
        l_firstBufferedImage := l_bufferedImageArray[1]
        l_bufferedImage := this.f_imageUtil.create_2((l_firstBufferedImage.getWidth_1(JNull) * l_columns), (l_firstBufferedImage.getHeight_1(JNull) * l_rows))
        l_g := l_bufferedImage.createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_nextBufferedImage := JNull
        l_index := 0
        jforN73804 := true
        while ((jforN73804 ? (jforN73804 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if (((JR.idiv(l_index, 9) != 0) && (Mod(l_index, 9) == 0))) {
                l_rowIndex++
                l_columnIndex := 0
            }
            l_nextBufferedImage := l_bufferedImageArray[l_index + 1]
            l_g.drawImage_6(l_nextBufferedImage, (l_nextBufferedImage.getWidth_1(JNull) * l_columnIndex), (l_nextBufferedImage.getHeight_1(JNull) * l_rowIndex), l_nextBufferedImage.getWidth_1(JNull), l_nextBufferedImage.getHeight_1(JNull), JNull)
            l_columnIndex++
        }
        l_g.dispose_0()
        return l_bufferedImage
    }
}


