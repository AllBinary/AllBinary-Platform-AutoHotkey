; Generated Code Do Not Modify
; package org.allbinary.animation

class VectorAnimationUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "VectorAnimationUtil")
            return
        VectorAnimationUtil.f_instance := VectorAnimationUtil().jinit_VectorAnimationUtil_0()
    }

    initFields_VectorAnimationUtil() {
    }
    static getInstance_0() {
        return VectorAnimationUtil.f_instance
    }
    jinit_VectorAnimationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_VectorAnimationUtil()
        return this
    }
    toAnimationArrayFromListOfPointListWithPointsPerFrame_2(l_vector, l_pointsPerFrame) {
        l_size := l_vector.size_0()
        l_points := JR.newArray3(l_size, l_pointsPerFrame, 2, 0)
        l_nextBasicArrayList := JNull
        l_framePoints := JNull
        l_index := 0
        jforN66686 := true
        while ((jforN66686 ? (jforN66686 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextBasicArrayList := l_vector.f_objectArray[l_index + 1]
            l_framePoints := this.toFrameArrayFromPointBasicArrayList_1(l_nextBasicArrayList)
            l_pointIndex := 0
            jforN66790 := true
            while ((jforN66790 ? (jforN66790 := false, true) : (l_pointIndex++, true)) && ((l_pointIndex < l_framePoints.Length))) {
                l_points[l_index + 1][l_pointIndex + 1][1] := l_framePoints[l_pointIndex + 1][1]
                l_points[l_index + 1][l_pointIndex + 1][2] := l_framePoints[l_pointIndex + 1][2]
            }
        }
        return l_points
    }
    toAnimationArrayFromListOfPointList_1(l_vector) {
        l_size := l_vector.size_0()
        l_points := JR.newArray3(l_size, 0, 0, 0)
        l_nextBasicArrayList := JNull
        l_framePoints := JNull
        l_index := 0
        jforN67383 := true
        while ((jforN67383 ? (jforN67383 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextBasicArrayList := l_vector.f_objectArray[l_index + 1]
            l_framePoints := this.toFrameArrayFromPointBasicArrayList_1(l_nextBasicArrayList)
            l_points[l_index + 1] := JR.newArray2(l_framePoints.Length, 2, 0)
            l_pointIndex := 0
            jforN67555 := true
            while ((jforN67555 ? (jforN67555 := false, true) : (l_pointIndex++, true)) && ((l_pointIndex < l_framePoints.Length))) {
                l_points[l_index + 1][l_pointIndex + 1][1] := l_framePoints[l_pointIndex + 1][1]
                l_points[l_index + 1][l_pointIndex + 1][2] := l_framePoints[l_pointIndex + 1][2]
            }
        }
        return l_points
    }
    toFrameArrayFromPointBasicArrayList_1(l_list) {
        l_points := JR.newArray2(l_list.size_0(), 2, 0)
        l_size := l_list.size_0()
        l_index := 0
        jforN68053 := true
        while ((jforN68053 ? (jforN68053 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextPoint := l_list.f_objectArray[l_index + 1]
            l_points[l_index + 1][1] := l_nextPoint.getX_0()
            l_points[l_index + 1][2] := l_nextPoint.getY_0()
        }
        return l_points
    }
}


