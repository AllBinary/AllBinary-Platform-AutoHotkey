; Generated Code Do Not Modify
; package org.allbinary.animation.vector

class VectorCenterGenerator extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_minX := 0
    f_minY := 0
    f_maxX := 0
    f_maxY := 0
    f_dx := 0
    f_dy := 0
    f_width := 0
    f_height := 0

    initFields_VectorCenterGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_minX := JInteger.f_MAX_VALUE
        this.f_minY := JInteger.f_MAX_VALUE
        this.f_maxX := JInteger.f_MIN_VALUE
        this.f_maxY := JInteger.f_MIN_VALUE
        this.f_dx := 0
        this.f_dy := 0
    }
    jinit_VectorCenterGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_VectorCenterGenerator()
        return this
    }
    calculate_1(l_hashMap) {
        l_graphicItemArray := l_hashMap.keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN69951 := true
        while ((jforN69951 ? (jforN69951 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_hashMap.get_1(l_graphicItemArray[l_index + 1])
            if ((JR.eq(l_item.getName_0(), LinesGraphicItem.getStaticName_0()))) {
                this.getInstance_1(l_item.getPointsInterface_0().getPoints_0())
            }
        }
        this.f_logUtil.putF_3(((((((("minX: " . JR.str(this.f_minX)) . " minY: ") . JR.str(this.f_minY)) . " maxX: ") . JR.str(this.f_maxX)) . " maxY: ") . JR.str(this.f_maxY)), this, this.f_commonStrings.f_GET_INSTANCE)
        this.setWidth_1(JR.i32(this.f_maxX - this.f_minX))
        this.setHeight_1(JR.i32(this.f_maxY - this.f_minY))
        l_max := this.getWidth_0()
        if ((this.getHeight_0() > l_max)) {
            l_max := this.getHeight_0()
        }
        l_middle := JR.idiv(l_max, 2)
        l_commonLabels := CommonLabels.getInstance_0()
        l_s := StringMaker().jinit_StringMaker_0().append_1(l_commonLabels.f_WIDTH_LABEL).appendint_1(this.getWidth_0()).append_1(l_commonLabels.f_HEIGHT_LABEL).appendint_1(this.getHeight_0()).append_1(" max: ").appendint_1(l_max).append_1(" middle: ").appendint_1(l_middle).toString_0()
        this.f_logUtil.putF_3(l_s, this, this.f_commonStrings.f_GET_INSTANCE)
        l_currentMiddleX := JR.i32(this.f_minX + JR.idiv(this.getWidth_0(), 2))
        l_currentMiddleY := JR.i32(this.f_minY + JR.idiv(this.getHeight_0(), 2))
        this.f_dx := JR.i32(l_middle - l_currentMiddleX)
        this.f_dy := JR.i32(l_middle - l_currentMiddleY)
    }
    transform_1(l_hashMap) {
        this.calculate_1(l_hashMap)
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(" dx: ").appendint_1(this.f_dx).append_1(" dy: ").appendint_1(this.f_dy).toString_0(), this, this.f_commonStrings.f_GET_INSTANCE)
        l_graphicItemArray := l_hashMap.keySet_0().toArray_0()
        l_size := l_graphicItemArray.Length
        l_index := 0
        jforN71418 := true
        while ((jforN71418 ? (jforN71418 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_hashMap.get_1(l_graphicItemArray[l_index + 1])
            l_list := VectorCenterGenerator.translate_3(l_item.getPointsInterface_0().getPoints_0(), this.f_dx, this.f_dy)
            l_newPoints := Points().jinit_Points_0()
            l_newPoints.addPoints_1(l_list)
            l_item.setPointsInterface_1(l_newPoints)
        }
    }
    getInstance_1(l_pointVector) {
        try {
            l_size := l_pointVector.size_0()
            l_index := 0
            jforN71868 := true
            while ((jforN71868 ? (jforN71868 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_point := l_pointVector.get_1(l_index)
                if ((l_point.getX_0() < this.f_minX)) {
                    this.f_minX := l_point.getX_0()
                }
                if ((l_point.getX_0() > this.f_maxX)) {
                    this.f_maxX := l_point.getX_0()
                }
                if ((l_point.getY_0() < this.f_minY)) {
                    this.f_minY := l_point.getY_0()
                }
                if ((l_point.getY_0() > this.f_maxY)) {
                    this.f_maxY := l_point.getY_0()
                }
            }
        } catch Any as jcaughtN71814e {
            jcaughtN71814 := JR.caught(jcaughtN71814e)
            if (JR.instanceOf(jcaughtN71814, "Exception")) {
                l_e := jcaughtN71814
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71814
            }
        }
    }
    static translate_3(l_list, l_x, l_y) {
        l_graphicsPipe := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(l_list)
        l_graphicsPipe.createMatrix_0()
        l_graphicsPipe.translate_2(l_x, l_y)
        return l_graphicsPipe.getMatrix_0()
    }
    getWidth_0() {
        return this.f_width
    }
    setWidth_1(l_width) {
        this.f_width := l_width
    }
    getHeight_0() {
        return this.f_height
    }
    setHeight_1(l_height) {
        this.f_height := l_height
    }
}


