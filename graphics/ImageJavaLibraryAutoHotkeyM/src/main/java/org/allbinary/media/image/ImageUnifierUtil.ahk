; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageUnifierUtil extends JObject {
    f_logUtil := JNull
    f_imageUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageUnifierUtil")
            return
        ImageUnifierUtil.f_instance := ImageUnifierUtil().jinit_ImageUnifierUtil_0()
    }

    initFields_ImageUnifierUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_imageUtil := ImageUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImageUnifierUtil.f_instance
    }
    jinit_ImageUnifierUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageUnifierUtil()
        return this
    }
    getDefaultConfiguration_0() {
        l_ge := GraphicsEnvironment.getLocalGraphicsEnvironment_0()
        l_gd := l_ge.getDefaultScreenDevice_0()
        return l_gd.getDefaultConfiguration_0()
    }
    getImage_2(l_bufferedImageArray, l_imageUnifierProperties) {
        l_newBufferedImage := this.f_imageUtil.create_2(l_imageUnifierProperties.getWidth_0(), l_imageUnifierProperties.getHeight_0())
        l_commonLabels := CommonLabels.getInstance_0()
        this.f_logUtil.putF_3((((("Setting Image - " . l_commonLabels.f_WIDTH_LABEL) . JR.str(l_newBufferedImage.getWidth_0())) . l_commonLabels.f_HEIGHT_LABEL) . JR.str(l_newBufferedImage.getHeight_0())), this, "getImage")
        l_g := l_newBufferedImage.createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_index := 0
        jforN69972 := true
        while ((jforN69972 ? (jforN69972 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
            l_x := JR.i32(l_imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0() * (l_columnIndex++))
            l_y := JR.i32(l_imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0() * l_rowIndex)
            this.f_logUtil.putF_3(((((("Adding Image: " . JR.str(l_index)) . " x: ") . JR.str(l_x)) . " y: ") . JR.str(l_y)), this, "getImage")
            l_g.drawImage_6(l_bufferedImageArray[l_index + 1], l_x, l_y, l_imageUnifierProperties.getImageUnifierCell_0().getWidth_0().intValue_0(), l_imageUnifierProperties.getImageUnifierCell_0().getHeight_0().intValue_0(), JNull)
            l_totalColumnsMinusOne := (JR.i32(l_imageUnifierProperties.getColumns_0().intValue_0() - 1))
            if ((l_columnIndex > l_totalColumnsMinusOne)) {
                l_rowIndex++
                l_columnIndex := 0
            }
        }
        l_g.dispose_0()
        return l_newBufferedImage
    }
}


