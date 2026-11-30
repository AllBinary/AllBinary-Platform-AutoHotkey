; Generated Code Do Not Modify
; package org.allbinary.media.image

class MirrorImageUtil extends JObject {
    f_logUtil := JNull
    f_imageUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MirrorImageUtil")
            return
        MirrorImageUtil.f_instance := MirrorImageUtil().jinit_MirrorImageUtil_0()
    }

    initFields_MirrorImageUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_imageUtil := ImageUtil.getInstance_0()
    }
    static getInstance_0() {
        return MirrorImageUtil.f_instance
    }
    jinit_MirrorImageUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MirrorImageUtil()
        return this
    }
    getImage_3(l_bufferedImage, l_verticle, l_horizontal) {
        this.f_logUtil.putF_3("Starting", this, "getImage")
        l_newBufferedImage := this.f_imageUtil.create_2(l_bufferedImage.getWidth_1(JNull), l_bufferedImage.getHeight_1(JNull))
        l_g := l_newBufferedImage.createGraphics_0()
        if (l_verticle) {
            l_tx := AffineTransform.getScaleInstance_2(1, JR.i32(-(1)))
            l_tx.translate_2(0, (-(l_bufferedImage.getHeight_1(JNull))))
            l_op := AffineTransformOp().jinit_AffineTransformOp_2(l_tx, AffineTransformOp.f_TYPE_NEAREST_NEIGHBOR)
            l_bufferedImage := l_op.filter_2(l_bufferedImage, JNull)
        }
        if (l_horizontal) {
            l_tx := AffineTransform.getScaleInstance_2(JR.i32(-(1)), 1)
            l_tx.translate_2((-(l_bufferedImage.getWidth_1(JNull))), 0)
            l_op := AffineTransformOp().jinit_AffineTransformOp_2(l_tx, AffineTransformOp.f_TYPE_NEAREST_NEIGHBOR)
            l_bufferedImage := l_op.filter_2(l_bufferedImage, JNull)
        }
        l_g.drawImage_6(l_bufferedImage, 0, 0, l_bufferedImage.getWidth_1(JNull), l_bufferedImage.getHeight_1(JNull), JNull)
        l_g.dispose_0()
        return l_newBufferedImage
    }
    getImages_3(l_bufferedImage, l_verticle, l_horizontal) {
        l_width := l_bufferedImage.getWidth_0()
        l_height := l_bufferedImage.getHeight_0()
        l_cellHeight := l_height
        l_cellWidth := l_height
        l_numberOfFramesPerOrientation := JR.idiv(l_width, l_cellWidth)
        l_numberOfFrames := l_numberOfFramesPerOrientation
        if (l_verticle) {
            l_numberOfFrames := JR.i32(l_numberOfFrames * 2)
        }
        if (l_horizontal) {
            l_numberOfFrames := JR.i32(l_numberOfFrames * 2)
        }
        this.f_logUtil.putF_3(((("numberOfFramesPerOrientation: " . JR.str(l_numberOfFramesPerOrientation)) . " numberOfFrames: ") . JR.str(l_numberOfFrames)), this, "getImages")
        l_bufferedImageArray := JR.newArray(l_numberOfFrames, JNull)
        l_y := 0
        l_index := 0
        jforN70455 := true
        while ((jforN70455 ? (jforN70455 := false, true) : (l_index++, true)) && ((l_index < l_numberOfFramesPerOrientation))) {
            l_x := JR.i32(l_index * l_cellWidth)
            l_bufferedImageArray[l_index + 1] := l_bufferedImage.getSubimage_4(l_x, l_y, l_cellWidth, l_cellHeight)
        }
        l_index := 0
        jforN70653 := true
        while ((jforN70653 ? (jforN70653 := false, true) : (l_index++, true)) && ((l_index < l_numberOfFramesPerOrientation))) {
            l_bufferedImageArray[JR.i32(l_index + l_numberOfFramesPerOrientation) + 1] := this.getImage_3(l_bufferedImageArray[l_index + 1], l_verticle, l_horizontal)
        }
        return l_bufferedImageArray
    }
}


