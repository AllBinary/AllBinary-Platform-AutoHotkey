; Generated Code Do Not Modify
; package org.allbinary.game.health

class HealthBarThreedAnimation extends HealthBarAnimation {
    f_rectangle := JNull
    f_basicColorFactory := JNull
    f_object3dProcessor := JNull

    initFields_HealthBarThreedAnimation() {
        this.f_basicColorFactory := BasicColorFactory.getInstance_0()
        this.f_object3dProcessor := Object3dProcessorUtil.getInstance_0().getInstanceObject3dProcessor_0()
    }
    jinit_HealthBarThreedAnimation_2(l_layerInterface, l_location) {
        this.jinit_HealthBarAnimation_2(l_layerInterface, l_location)
        this.initFields_HealthBarThreedAnimation()
        this.f_basicColor := this.f_basicColorFactory.f_GREEN
        this.f_colorP := this.f_basicColor.intValue_0()
        this.f_rectangle := Rectangle().jinit_Rectangle_5(0, 0, 1, 1, this.f_basicColor)
        this.f_rectangle.setDoubleSidedEnabled_1(true)
        this.f_rectangle.setNormalsEnabled_1(false)
        this.f_rectangle.setTexturesEnabled_1(false)
        return this
    }
    updateColor_0() {
        l_colorBufferList := this.f_rectangle.getVertices_0().getColor4BufferList_0()
        l_size := l_colorBufferList.size_0()
        l_index := l_size
        while ((((--l_index) >= 0))) {
            l_colorBufferList.set_2(l_index, this.f_basicColor)
        }
    }
    updateSize_0() {
        l_number3dBufferList := this.f_rectangle.getVertices_0().getPointsOnFacesNumber3dBufferList_0()
        l_width := this.f_x2
        l_height := (this.f_thickness * 2)
        l_segsH := 1
        l_segsW := 1
        l_row := 0
        l_col := 0
        l_w := JR.f32(JR.idiv(l_width, l_segsW))
        l_h := JR.f32(JR.idiv(l_height, l_segsH))
        l_width5 := JR.f32(JR.fdiv(JR.f32(l_width), JR.f32(2.0)))
        l_height5 := JR.f32(JR.fdiv(JR.f32(l_height), JR.f32(2.0)))
        l_index := 0
        l_row := 0
        jforN74052 := true
        while ((jforN74052 ? (jforN74052 := false, true) : (l_row++, true)) && ((l_row <= l_segsH))) {
            l_col := 0
            jforN74060 := true
            while ((jforN74060 ? (jforN74060 := false, true) : (l_col++, true)) && ((l_col <= l_segsW))) {
                l_number3dBufferList.set_4((l_index++), JR.f32(JR.f32(JR.f32(l_col) * l_w) - l_width5), JR.f32(JR.f32(JR.f32(l_row) * l_h) - l_height5), JR.f32(0.0))
            }
        }
    }
    onHealthChange_1(l_newX2) {
        super.onHealthChange_1(l_newX2)
        this.updateColor_0()
        this.updateSize_0()
    }
    paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) {
        l_openGLESGraphics := l_graphics
        l_gl := l_openGLESGraphics.getGl10_0()
        l_viewPosition := this.f_allbinaryLayer.getViewPosition_0()
        l_positionNumber3d := this.f_rectangle.getPosition_0()
        l_positionNumber3d.f_x := (-((JR.f32(l_viewPosition.getX_0()))))
        l_positionNumber3d.f_z := (-((JR.f32(l_viewPosition.getY_0()))))
        l_positionNumber3d.f_y := JR.f32(JR.i32(l_viewPosition.getZ_0() + this.f_allbinaryLayer.getHeight_0()))
        this.f_object3dProcessor.drawObject_2(l_gl, this.f_rectangle)
    }
}


