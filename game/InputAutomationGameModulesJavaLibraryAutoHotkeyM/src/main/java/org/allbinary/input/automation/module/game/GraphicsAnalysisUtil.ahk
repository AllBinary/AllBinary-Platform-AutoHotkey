; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game

class GraphicsAnalysisUtil extends JObject {
    static f_MAX := 122

    initFields_GraphicsAnalysisUtil() {
    }
    jinit_GraphicsAnalysisUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GraphicsAnalysisUtil()
        return this
    }
    static getNominator_4(l_bufferedImage, l_min_x, l_max_x, l_y) {
        l_index := l_max_x.intValue_0()
        jforN67181 := true
        while ((jforN67181 ? (jforN67181 := false, true) : (l_index := JR.i32(l_index - 1), true)) && ((l_index > l_min_x.intValue_0()))) {
            l_colorInteger := JInteger.valueOf_1(l_bufferedImage.getRGB_2(l_index, l_y.intValue_0()))
            l_automaticCacheInterface := ColorCacheFactory.getInstance_0()
            l_colorCacheable := l_automaticCacheInterface.get_1(l_colorInteger)
            l_color := l_colorCacheable.getColor_0()
            if ((((l_color.getRed_0() < GraphicsAnalysisUtil.f_MAX) && (l_color.getGreen_0() < GraphicsAnalysisUtil.f_MAX)) && (l_color.getBlue_0() < GraphicsAnalysisUtil.f_MAX))) {
            } else {
                return Float(JR.i32(l_index - l_min_x.intValue_0()))
            }
        }
        return 0.0
    }
}


