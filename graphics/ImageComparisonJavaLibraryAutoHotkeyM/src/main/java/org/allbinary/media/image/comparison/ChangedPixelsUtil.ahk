; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ChangedPixelsUtil extends JObject {
    static f_START_X := 0
    static f_START_Y := 0
    static f_OFFSET := 0
    static f_SCAN_SIZE := 0
    static f_CLEAR_INT_ARRAY := JNull

    static __New() {
        if (this.Prototype.__Class != "ChangedPixelsUtil")
            return
        ChangedPixelsUtil.f_CLEAR_INT_ARRAY := JR.newArray(JR.i32(1800 * 1600), 0)
    }

    initFields_ChangedPixelsUtil() {
    }
    jinit_ChangedPixelsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ChangedPixelsUtil()
        return this
    }
    static generateBufferedImageChacheables_1(l_imageComparisonInfo) {
        l_bufferedImageCacheables := JNull
        l_originalBufferedImage := l_imageComparisonInfo.getBufferedImages_0()[1]
        l_bufferedImageCacheables := JR.newArray(2, JNull)
        l_bufferedImageInfo := BufferedImageInfoFactory.getInstance_3(l_imageComparisonInfo.f_imageWidth, l_imageComparisonInfo.f_imageHeight, l_originalBufferedImage.getType_0())
        l_poolInterface := BufferedImagePoolSingleton.getInstance_0()
        l_index := 0
        jforN68477 := true
        while ((jforN68477 ? (jforN68477 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageCacheables.Length))) {
            l_bufferedImageCacheable := l_poolInterface.remove_1(l_bufferedImageInfo)
            l_bufferedImageCacheables[l_index + 1] := l_bufferedImageCacheable
            l_bufferedImageCacheables[l_index + 1].getBufferedImage_0().setRGB_7(ChangedPixelsUtil.f_START_X, ChangedPixelsUtil.f_START_Y, l_bufferedImageInfo.getWidth_0(), l_bufferedImageInfo.getHeight_0(), ChangedPixelsUtil.f_CLEAR_INT_ARRAY, ChangedPixelsUtil.f_OFFSET, ChangedPixelsUtil.f_SCAN_SIZE)
        }
        l_vector := l_imageComparisonInfo.getNonMatchingPixelVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN68917 := true
        while ((jforN68917 ? (jforN68917 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_pixelDelta := l_vector.get_1(l_index)
            if ((l_pixelDelta.getColorDelta_0() == JNull)) {
                System.f_out.print_1("ColorDelta")
                System.exit_1(0)
            }
            l_bufferedImageCacheables[1].getBufferedImage_0().setRGB_3(l_pixelDelta.getPoint_0().getX_0(), l_pixelDelta.getPoint_0().getY_0(), l_pixelDelta.getColorDelta_0().getRgb1_0())
            l_bufferedImageCacheables[2].getBufferedImage_0().setRGB_3(l_pixelDelta.getPoint_0().getX_0(), l_pixelDelta.getPoint_0().getY_0(), l_pixelDelta.getColorDelta_0().getRgb2_0())
        }
        return l_bufferedImageCacheables
    }
}


