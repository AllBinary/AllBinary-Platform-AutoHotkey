; Generated Code Do Not Modify
; package org.allbinary.media.image.comparison

class ImageComparator extends JObject {
    f_imageComparatorConstraintsInterface := JNull

    initFields_ImageComparator() {
    }
    jinit_ImageComparator_1(l_imageComparatorConstraintsInterface) {
        this.jinit_JObject_0()
        this.initFields_ImageComparator()
        this.f_imageComparatorConstraintsInterface := l_imageComparatorConstraintsInterface
        return this
    }
    process_2(l_imageComparisonInfo, l_point) {
        l_isCollsionWithAvoidRectangles := this.f_imageComparatorConstraintsInterface.isCollisionWithAvoidRectangles_1(l_point)
        if ((!l_isCollsionWithAvoidRectangles)) {
            l_rgb1 := l_imageComparisonInfo.getBufferedImages_0()[1].getRGB_2(l_point.getX_0(), l_point.getY_0())
            l_rgb2 := l_imageComparisonInfo.getBufferedImages_0()[2].getRGB_2(l_point.getX_0(), l_point.getY_0())
            l_automaticCacheInterface := ColorCacheFactory.getInstance_0()
            l_colorInteger := JInteger.valueOf_1(l_rgb1)
            l_colorCacheable := l_automaticCacheInterface.get_1(l_colorInteger)
            l_color := l_colorCacheable.getColor_0()
            l_colorInteger2 := JInteger.valueOf_1(l_rgb2)
            l_colorCacheable2 := l_automaticCacheInterface.get_1(l_colorInteger)
            l_color2 := l_colorCacheable.getColor_0()
            if ((this.f_imageComparatorConstraintsInterface.isColorAllowed_3(0, l_point, l_color) || this.f_imageComparatorConstraintsInterface.isColorAllowed_3(1, l_point, l_color2))) {
                if ((Math.abs_1(JR.i32(l_rgb1 - l_rgb2)) <= l_imageComparisonInfo.getTolerance_0())) {
                    l_imageComparisonInfo.f_pixelsThatMatch++
                } else {
                    l_imageComparisonInfo.add_1(PixelDeltaFactory.getInstance_4(l_point.getX_0(), l_point.getY_0(), l_rgb1, l_rgb2))
                }
            }
        } else {
            l_imageComparisonInfo.f_pixelsIgnored++
        }
    }
    compare_5(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance) {
        return this.compare_6(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, StringUtil.getInstance_0().f_EMPTY_STRING)
    }
    compare_6(l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance, l_name) {
        if (((l_bufferedImage1 == JNull) || (l_bufferedImage2 == JNull))) {
            throw JR.throwable(Exception().jinit_Exception_1("Input images must not be null."))
        }
        l_imageComparisonInfo := ImageComparisonResult().jinit_ImageComparisonResult_6(l_name, l_bufferedImage1, l_bufferedImage2, l_frameOne, l_frameTwo, l_tolerance)
        l_indexY := 0
        jforN70221 := true
        while ((jforN70221 ? (jforN70221 := false, true) : (l_indexY++, true)) && ((l_indexY < l_imageComparisonInfo.f_imageHeight))) {
            l_indexX := 0
            jforN70229 := true
            while ((jforN70229 ? (jforN70229 := false, true) : (l_indexX++, true)) && ((l_indexX < l_imageComparisonInfo.f_imageWidth))) {
                this.process_2(l_imageComparisonInfo, PointFactory.getInstance_0().createXY_2(l_indexX, l_indexY))
                if ((l_imageComparisonInfo.getNonMatchingPixelVector_0().size_0() > this.f_imageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas_0())) {
                    break
                }
            }
        }
        return l_imageComparisonInfo
    }
}


