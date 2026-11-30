; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorExplosionGenerator extends JObject {
    f_RANDOM := JNull
    f_ROTATION := JNull
    f_vectorAnimationUtil := JNull
    f_randomRotationFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VectorExplosionGenerator")
            return
        VectorExplosionGenerator.f_instance := VectorExplosionGenerator().jinit_VectorExplosionGenerator_0()
    }

    initFields_VectorExplosionGenerator() {
        this.f_RANDOM := VectorExplosionType().jinit_VectorExplosionType_0()
        this.f_ROTATION := VectorExplosionType().jinit_VectorExplosionType_0()
        this.f_vectorAnimationUtil := VectorAnimationUtil.getInstance_0()
        this.f_randomRotationFactory := RandomRotationFactory.getInstance_0()
    }
    static getInstance_0() {
        return VectorExplosionGenerator.f_instance
    }
    jinit_VectorExplosionGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_VectorExplosionGenerator()
        return this
    }
    createList_3(l_list, l_howMuch, l_type) {
        l_point := JNull
        l_size := l_list.size_0()
        l_points := JR.newArray2(l_size, 2, 0)
        l_index := 0
        jforN67418 := true
        while ((jforN67418 ? (jforN67418 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_point := l_list.f_objectArray[l_index + 1]
            l_points[l_index + 1][1] := l_point.getX_0()
            l_points[l_index + 1][2] := l_point.getY_0()
        }
        return this.createListFromPoints_4(l_list, l_points, l_howMuch, l_type)
    }
    getInstance_3(l_points, l_howMuch, l_type) {
        l_pointsBasicArrayList := this.getInstanceStartFrame_4(l_points, l_howMuch, l_type, true)
        l_tempBasicArrayList := l_pointsBasicArrayList.f_objectArray[1]
        l_newPoints := this.f_vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2(l_pointsBasicArrayList, l_tempBasicArrayList.size_0())
        return l_newPoints
    }
    getInstanceStartFrame_4(l_points, l_howMuch, l_type, l_startFrame) {
        try {
            l_pointsBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(l_howMuch)
            l_pointsBasicArrayList.add_1(this.createPointsBasicArrayList_1(l_points))
            l_frameIndex := 0
            l_tempBasicArrayList := JNull
            l_pointBasicArrayList := JNull
            while ((l_frameIndex < l_howMuch)) {
                l_tempBasicArrayList := l_pointsBasicArrayList.f_objectArray[l_frameIndex + 1]
                l_pointBasicArrayList := this.createListFromPoints_4(l_tempBasicArrayList, l_points, l_howMuch, l_type)
                l_pointsBasicArrayList.add_1(l_pointBasicArrayList)
                l_frameIndex++
            }
            if ((!l_startFrame)) {
                l_pointsBasicArrayList.removeAt_1(0)
            }
            return l_pointsBasicArrayList
        } catch Any as jcaughtN68197e {
            jcaughtN68197 := JR.caught(jcaughtN68197e)
            if (JR.instanceOf(jcaughtN68197, "Exception")) {
                l_e := jcaughtN68197
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68197
            }
        }
    }
    createListFromPoints_4(l_tempBasicArrayList, l_points, l_howMuch, l_type) {
        l_index := 0
        l_pointBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        l_sectionBasicArrayList := JNull
        while ((l_index < l_points.Length)) {
            l_sectionBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
            while ((!JR.eq(l_points[l_index + 1][1], 1000))) {
                l_sectionBasicArrayList.add_1(l_tempBasicArrayList.f_objectArray[l_index + 1])
                l_index++
                if ((l_index >= l_points.Length)) {
                    break
                }
            }
            l_sectionBasicArrayList := RandomTranslation.getInstance_2(l_sectionBasicArrayList, l_howMuch)
            if ((JR.eq(l_type, this.f_ROTATION))) {
                l_sectionBasicArrayList := this.f_randomRotationFactory.getInstanceList_2(l_sectionBasicArrayList, l_howMuch)
            }
            l_size := l_sectionBasicArrayList.size_0()
            l_index2 := 0
            jforN69383 := true
            while ((jforN69383 ? (jforN69383 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
                l_pointBasicArrayList.add_1(l_sectionBasicArrayList.f_objectArray[l_index2 + 1])
            }
            if ((l_index >= l_points.Length)) {
                break
            } else if ((JR.eq(l_points[l_index + 1][1], 1000))) {
                l_pointBasicArrayList.add_1(l_tempBasicArrayList.f_objectArray[l_index + 1])
                l_index++
            }
        }
        return l_pointBasicArrayList
    }
    createPointsBasicArrayList_1(l_points) {
        if ((l_points.Length == 0)) {
            throw JR.throwable(Exception().jinit_Exception_1("Not Points Provided"))
        }
        l_firstPointBasicArrayList := BasicArrayListS().jinit_BasicArrayListS_1(l_points.Length)
        l_pointFactory := PointFactory.getInstance_0()
        l_index := 0
        jforN70032 := true
        while ((jforN70032 ? (jforN70032 := false, true) : (l_index++, true)) && ((l_index < l_points.Length))) {
            l_firstPointBasicArrayList.add_1(l_pointFactory.createXY_2(l_points[l_index + 1][1], l_points[l_index + 1][2]))
        }
        return l_firstPointBasicArrayList
    }
}


