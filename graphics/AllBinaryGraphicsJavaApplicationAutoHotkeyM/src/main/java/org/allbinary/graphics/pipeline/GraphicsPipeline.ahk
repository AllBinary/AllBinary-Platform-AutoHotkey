; Generated Code Do Not Modify
; package org.allbinary.graphics.pipeline

class GraphicsPipeline extends BasicGraphicsPipeline {

    initFields_GraphicsPipeline() {
    }
    jinit_GraphicsPipeline_1(l_points) {
        this.jinit_BasicGraphicsPipeline_1(l_points)
        this.initFields_GraphicsPipeline()
        return this
    }
    rotateTheta_1(l_aTheta) {
        l_newVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := this.f_pointBasicArrayList.size_0()
        l_index := 0
        jforN67015 := true
        while ((jforN67015 ? (jforN67015 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_secondPoint := this.f_pointBasicArrayList.get_1(l_index)
            l_secondX := (((Float(l_secondPoint.getX_0()) * Math.cos_1(l_aTheta))) - ((Float(l_secondPoint.getY_0()) * Math.sin_1(l_aTheta))))
            l_secondY := (((Float(l_secondPoint.getX_0()) * Math.sin_1(l_aTheta))) + ((Float(l_secondPoint.getY_0()) * Math.cos_1(l_aTheta))))
            l_point := PointFactory.getInstance_0().createXY_2((JR.d2i(l_secondX)), (JR.d2i(l_secondY)))
            l_newVector.add_1(l_point)
        }
        this.f_pointBasicArrayList := l_newVector
    }
}


