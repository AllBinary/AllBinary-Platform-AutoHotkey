; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorRotationGenerator extends JObject {
    f_logUtil := JNull
    f_vectorAnimationUtil := JNull
    f_angleFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VectorRotationGenerator")
            return
        VectorRotationGenerator.f_instance := VectorRotationGenerator().jinit_VectorRotationGenerator_0()
    }

    initFields_VectorRotationGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_vectorAnimationUtil := VectorAnimationUtil.getInstance_0()
        this.f_angleFactory := AngleFactory.getInstance_0()
    }
    static getInstance_0() {
        return VectorRotationGenerator.f_instance
    }
    jinit_VectorRotationGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_VectorRotationGenerator()
        return this
    }
    getInstance_1(l_vectorRotationInfo) {
        return this.getInstanceFrames_4(l_vectorRotationInfo.getWidth_0(), l_vectorRotationInfo.getHeight_0(), l_vectorRotationInfo.getPoints_0(), l_vectorRotationInfo.getTotalFrames_0())
    }
    getInstanceFrames_4(l_width, l_height, l_points, l_frames) {
        try {
            l_totalAngle := this.f_angleFactory.f_TOTAL_ANGLE
            l_angleIncrement := JR.idiv(l_totalAngle, l_frames)
            l_pointsBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(JR.idiv(l_totalAngle, l_angleIncrement))
            l_pointBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(l_points.Length)
            l_pointFactory := PointFactory.getInstance_0()
            l_size := l_points.Length
            l_index := 0
            jforN69318 := true
            while ((jforN69318 ? (jforN69318 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_pointBasicArrayList.add_1(l_pointFactory.createXY_2(l_points[l_index + 1][1], l_points[l_index + 1][2]))
            }
            l_index := 0
            while ((l_index < l_totalAngle)) {
                l_pointsBasicArrayList.add_1(this.getListAtAngle_4(l_width, l_height, l_pointBasicArrayList, this.f_angleFactory.getAt_1(l_index)))
                l_index := JR.i32(l_index + l_angleIncrement)
            }
            l_newPoints := this.f_vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2(l_pointsBasicArrayList, l_pointBasicArrayList.size_0())
            return l_newPoints
        } catch Any as jcaughtN69021e {
            jcaughtN69021 := JR.caught(jcaughtN69021e)
            if (JR.instanceOf(jcaughtN69021, "Exception")) {
                l_e := jcaughtN69021
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            return NullUtil.getInstance_0().f_NULL_INT_ARRAY_ARRAY_ARRAY
            } else {
                throw jcaughtN69021
            }
        }
    }
    getListAtAngle_4(l_width, l_height, l_pointBasicArrayList, l_angle) {
        l_graphicsPipe := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(l_pointBasicArrayList)
        l_graphicsPipe.createMatrix_0()
        l_graphicsPipe.translate_2(JR.i32(-(((l_width >> ((1) & 31))))), JR.i32(-(((l_height >> ((1) & 31))))))
        l_graphicsPipe.rotateToAngle_1(l_angle)
        l_graphicsPipe.translate_2(((l_width >> ((1) & 31))), ((l_height >> ((1) & 31))))
        return l_graphicsPipe.getMatrix_0()
    }
}


