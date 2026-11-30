; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorMirrorGenerator extends JObject {
    f_logUtil := JNull
    f_vectorAnimationUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VectorMirrorGenerator")
            return
        VectorMirrorGenerator.f_instance := VectorMirrorGenerator().jinit_VectorMirrorGenerator_0()
    }

    initFields_VectorMirrorGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_vectorAnimationUtil := VectorAnimationUtil.getInstance_0()
    }
    static getInstance_0() {
        return VectorMirrorGenerator.f_instance
    }
    jinit_VectorMirrorGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_VectorMirrorGenerator()
        return this
    }
    getInstance_2_intAAA_int(l_points, l_width) {
        try {
            l_pointFactory := PointFactory.getInstance_0()
            l_pointBasicArrayList := JNull
            l_nextPoints := JNull
            l_size2 := 0
            l_size := l_points.Length
            l_pointsBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(l_size)
            l_frame := 0
            jforN68716 := true
            while ((jforN68716 ? (jforN68716 := false, true) : (l_frame++, true)) && ((l_frame < l_size))) {
                l_nextPoints := l_points[l_frame + 1]
                l_size2 := l_nextPoints.Length
                l_pointBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(l_size2)
                l_index := 0
                jforN68834 := true
                while ((jforN68834 ? (jforN68834 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
                    l_pointBasicArrayList.add_1(l_pointFactory.createXY_2(l_nextPoints[l_index + 1][1], l_nextPoints[l_index + 1][2]))
                }
                l_pointsBasicArrayList.add_1(l_pointBasicArrayList)
            }
            l_index := 0
            jforN69103 := true
            while ((jforN69103 ? (jforN69103 := false, true) : (l_index++, true)) && ((l_index < l_points.Length))) {
                l_pointsBasicArrayList.add_1(this.getInstance_2(l_pointsBasicArrayList.f_objectArray[l_index + 1], l_width))
            }
            l_newPoints := this.f_vectorAnimationUtil.toAnimationArrayFromListOfPointList_1(l_pointsBasicArrayList)
            return l_newPoints
        } catch Any as jcaughtN68472e {
            jcaughtN68472 := JR.caught(jcaughtN68472e)
            if (JR.instanceOf(jcaughtN68472, "Exception")) {
                l_e := jcaughtN68472
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            return NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
            } else {
                throw jcaughtN68472
            }
        }
    }
    getInstance_2_BasicArrayList_int(l_pointBasicArrayList, l_width) {
        l_graphicsPipe := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(l_pointBasicArrayList)
        l_graphicsPipe.createMatrix_0()
        l_graphicsPipe.mirror_1(l_width)
        return l_graphicsPipe.getMatrix_0()
    }
    getInstance_2(a1, a2) {
        if (JR.isArr(a1) && JR.isInt(a2))
            return this.getInstance_2_intAAA_int(a1, a2)
        if (JR.isA(a1, "BasicArrayList") && JR.isInt(a2))
            return this.getInstance_2_BasicArrayList_int(a1, a2)
        return this.getInstance_2_intAAA_int(a1, a2)
    }
}


