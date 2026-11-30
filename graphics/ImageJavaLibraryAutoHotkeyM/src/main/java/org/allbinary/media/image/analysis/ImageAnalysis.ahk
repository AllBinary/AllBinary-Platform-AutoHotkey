; Generated Code Do Not Modify
; package org.allbinary.media.image.analysis

class ImageAnalysis extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageAnalysis")
            return
        ImageAnalysis.f_instance := ImageAnalysis().jinit_ImageAnalysis_0()
    }

    initFields_ImageAnalysis() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return ImageAnalysis.f_instance
    }
    jinit_ImageAnalysis_0() {
        this.jinit_JObject_0()
        this.initFields_ImageAnalysis()
        return this
    }
    process_2(l_bufferedImageArray, l_colorRangeInterface) {
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_colorRangeInterface.toString_0()), this, l_commonStrings.f_PROCESS)
        l_imageAnalysisResultsArray := JR.newArray(l_bufferedImageArray.Length, JNull)
        l_index := 0
        jforN69383 := true
        while ((jforN69383 ? (jforN69383 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
            l_imageAnalysisResultsArray[l_index + 1] := ImageAnalysis.process_2(l_bufferedImageArray[l_index + 1], l_colorRangeInterface)
        }
        return l_imageAnalysisResultsArray
    }
    static process_2(l_bufferedImage, l_colorRangeInterface) {
        l_imageAnalysisResults := ImageAnalysisResults().jinit_ImageAnalysisResults_0()
        l_redTotal := 0
        l_greenTotal := 0
        l_blueTotal := 0
        l_indexY := 0
        jforN69762 := true
        while ((jforN69762 ? (jforN69762 := false, true) : (l_indexY++, true)) && ((l_indexY < l_bufferedImage.getHeight_0()))) {
            l_indexX := 0
            jforN69770 := true
            while ((jforN69770 ? (jforN69770 := false, true) : (l_indexX++, true)) && ((l_indexX < l_bufferedImage.getWidth_0()))) {
                l_keyInteger := JInteger.valueOf_1(l_bufferedImage.getRGB_2(l_indexX, l_indexY))
                l_colorCacheable := ColorCacheFactory.getInstance_0().get_1(l_keyInteger)
                l_color := l_colorCacheable.getColor_0()
                ImageAnalysis.processColorRangeResults_3(l_imageAnalysisResults, l_colorRangeInterface, l_color)
                ImageAnalysis.processImageColorResults_3(l_imageAnalysisResults.getImageColorResults_0(), l_colorRangeInterface, l_color)
                l_redTotal := (l_redTotal + l_color.getRed_0())
                l_greenTotal := (l_greenTotal + l_color.getGreen_0())
                l_blueTotal := (l_blueTotal + l_color.getBlue_0())
            }
        }
        l_totalPixels := l_imageAnalysisResults.getImageColorRangeResults_0().getTotalPixelsChecked_0()
        l_colorAverage := l_imageAnalysisResults.getImageColorResults_0().getColorAverage_0()
        l_colorAverage.setAvgRed_1(JR.f32(JR.fdiv(JR.f32(l_redTotal), JR.f32(l_totalPixels))))
        l_colorAverage.setAvgGreen_1(JR.f32(JR.fdiv(JR.f32(l_greenTotal), JR.f32(l_totalPixels))))
        l_colorAverage.setAvgBlue_1(JR.f32(JR.fdiv(JR.f32(l_blueTotal), JR.f32(l_totalPixels))))
        return l_imageAnalysisResults
    }
    static processColorRangeResults_3(l_imageAnalysisResults, l_colorRangeInterface, l_color) {
        if (l_colorRangeInterface.isInRange_1(l_color)) {
            l_imageAnalysisResults.getImageColorRangeResults_0().addMatchingPixelsChecked_0()
        } else {
        }
        l_imageAnalysisResults.getImageColorRangeResults_0().addTotalPixelsChecked_0()
    }
    static processImageColorResults_3(l_imageColorResults, l_colorRangeInterface, l_color) {
        if ((l_color.getRed_0() < l_imageColorResults.getColorRange_0().getMinRed_0())) {
            l_imageColorResults.getColorRange_0().setMinRed_1(l_color.getRed_0())
        }
        if ((l_color.getGreen_0() < l_imageColorResults.getColorRange_0().getMinGreen_0())) {
            l_imageColorResults.getColorRange_0().setMinGreen_1(l_color.getGreen_0())
        }
        if ((l_color.getBlue_0() < l_imageColorResults.getColorRange_0().getMinBlue_0())) {
            l_imageColorResults.getColorRange_0().setMinBlue_1(l_color.getBlue_0())
        }
        if ((l_color.getRed_0() > l_imageColorResults.getColorRange_0().getMaxRed_0())) {
            l_imageColorResults.getColorRange_0().setMaxRed_1(l_color.getRed_0())
        }
        if ((l_color.getGreen_0() > l_imageColorResults.getColorRange_0().getMaxGreen_0())) {
            l_imageColorResults.getColorRange_0().setMaxGreen_1(l_color.getGreen_0())
        }
        if ((l_color.getBlue_0() > l_imageColorResults.getColorRange_0().getMaxBlue_0())) {
            l_imageColorResults.getColorRange_0().setMaxBlue_1(l_color.getBlue_0())
        }
    }
}


