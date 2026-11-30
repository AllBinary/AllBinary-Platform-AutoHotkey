; Generated Code Do Not Modify
; package org.allbinary.graphics.pipeline

class BasicGraphicsPipeline extends JObject {
    f_pointBasicArrayList := JNull
    f_noDecimalTrigTable := JNull

    initFields_BasicGraphicsPipeline() {
        this.f_noDecimalTrigTable := NoDecimalTrigTable.getInstance_0()
    }
    jinit_BasicGraphicsPipeline_1(l_points) {
        this.jinit_JObject_0()
        this.initFields_BasicGraphicsPipeline()
        this.f_pointBasicArrayList := l_points
        return this
    }
    setInitMatrix_1(l_points) {
        this.f_pointBasicArrayList := l_points
    }
    createMatrix_0() {
    }
    translate_2(l_x, l_y) {
        l_newBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := this.f_pointBasicArrayList.size_0()
        l_pointFactory := PointFactory.getInstance_0()
        l_secondPoint := JNull
        l_index := 0
        jforN67192 := true
        while ((jforN67192 ? (jforN67192 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_secondPoint := this.f_pointBasicArrayList.f_objectArray[l_index + 1]
            if ((l_secondPoint.getX_0() != 1000)) {
                l_newBasicArrayList.add_1(l_pointFactory.createXY_2(JR.i32(l_secondPoint.getX_0() + l_x), JR.i32(l_secondPoint.getY_0() + l_y)))
            } else {
                l_newBasicArrayList.add_1(l_secondPoint)
            }
        }
        this.f_pointBasicArrayList := l_newBasicArrayList
    }
    rotateToAngle_1(l_angle) {
        this.rotate_1(l_angle.getValue_0())
    }
    rotate_1(l_angle) {
        l_newBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_secondPoint := JNull
        l_y := 0
        l_secondX := 0
        l_secondY := 0
        l_point := JNull
        l_pointFactory := PointFactory.getInstance_0()
        l_size := this.f_pointBasicArrayList.size_0()
        l_sin := 0
        l_cos := 0
        l_index := 0
        jforN68040 := true
        while ((jforN68040 ? (jforN68040 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_secondPoint := this.f_pointBasicArrayList.f_objectArray[l_index + 1]
            if ((l_secondPoint.getX_0() != 1000)) {
                l_sin := this.f_noDecimalTrigTable.sin_1(l_angle)
                l_cos := this.f_noDecimalTrigTable.cos_1(l_angle)
                l_y := (l_secondPoint.getY_0() * l_sin)
                l_secondX := (((l_secondPoint.getX_0() * l_cos)) - l_y)
                l_secondY := (((l_secondPoint.getX_0() * l_sin)) + ((l_secondPoint.getY_0() * l_cos)))
                l_point := l_pointFactory.createXY_2(JR.idiv(JR.i32(l_secondX), 10000), JR.idiv(JR.i32(l_secondY), 10000))
                l_newBasicArrayList.add_1(l_point)
            } else {
                l_newBasicArrayList.add_1(l_secondPoint)
            }
        }
        this.f_pointBasicArrayList := l_newBasicArrayList
    }
    mirror_1(l_width) {
        l_pointFactory := PointFactory.getInstance_0()
        l_halfWidth := ((l_width >> ((1) & 31)))
        l_newBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_secondPoint := JNull
        l_newX := 0
        l_point := JNull
        l_size := this.f_pointBasicArrayList.size_0()
        l_index := 0
        jforN69022 := true
        while ((jforN69022 ? (jforN69022 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_secondPoint := this.f_pointBasicArrayList.f_objectArray[l_index + 1]
            if ((l_secondPoint.getX_0() != 1000)) {
                l_newX := 0
                if ((l_secondPoint.getX_0() > l_halfWidth)) {
                    l_newX := JR.i32(l_halfWidth - (JR.i32(l_secondPoint.getX_0() - l_halfWidth)))
                } else {
                    l_newX := JR.i32(l_halfWidth + (JR.i32(l_halfWidth - l_secondPoint.getX_0())))
                }
                l_point := l_pointFactory.createXY_2(l_newX, l_secondPoint.getY_0())
                l_newBasicArrayList.add_1(l_point)
            } else {
                l_newBasicArrayList.add_1(l_secondPoint)
            }
        }
        this.f_pointBasicArrayList := l_newBasicArrayList
    }
    getMatrix_0() {
        return this.f_pointBasicArrayList
    }
}


