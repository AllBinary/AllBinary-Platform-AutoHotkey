; Generated Code Do Not Modify
; package org.allbinary.vector

class PointsUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PointsUtil")
            return
        PointsUtil.f_instance := PointsUtil().jinit_PointsUtil_0()
    }

    initFields_PointsUtil() {
    }

    jinit_PointsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_PointsUtil()
        return this
    }
    static getInstance_0() {
        return PointsUtil.f_instance
    }
    adjustXY_3(l_points, l_x, l_y) {
        l_size := l_points.Length
        l_newPoints := JR.newArray3(l_size, 0, 0, 0)
        l_index := 0
        jforN66031 := true
        while ((jforN66031 ? (jforN66031 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_size2 := l_points[l_index + 1].Length
            l_newPoints[l_index + 1] := JR.newArray2(l_size2, 2, 0)
            l_index2 := 0
            jforN66157 := true
            while ((jforN66157 ? (jforN66157 := false, true) : (l_index2++, true)) && ((l_index2 < l_size2))) {
                if ((!JR.eq(l_points[l_index + 1][l_index2 + 1][1], 1000))) {
                    l_newPoints[l_index + 1][l_index2 + 1][1] := (l_points[l_index + 1][l_index2 + 1][1] + l_x)
                    l_newPoints[l_index + 1][l_index2 + 1][2] := (l_points[l_index + 1][l_index2 + 1][2] + l_y)
                } else {
                    l_newPoints[l_index + 1][l_index2 + 1][1] := 1000
                    l_newPoints[l_index + 1][l_index2 + 1][2] := 1000
                }
            }
        }
        return l_newPoints
    }
    adjust_2(l_points, l_both) {
        return this.adjust_3(l_points, l_both, l_both)
    }
    adjust_3(l_points, l_x, l_y) {
        l_newPoints := JR.newArray2(l_points.Length, 2, 0)
        l_index2 := 0
        jforN67008 := true
        while ((jforN67008 ? (jforN67008 := false, true) : (l_index2++, true)) && ((l_index2 < l_points.Length))) {
            if ((!JR.eq(l_points[l_index2 + 1][1], 1000))) {
                l_newPoints[l_index2 + 1][1] := (l_points[l_index2 + 1][1] + l_x)
                l_newPoints[l_index2 + 1][2] := (l_points[l_index2 + 1][2] + l_y)
            } else {
                l_newPoints[l_index2 + 1][1] := 1000
                l_newPoints[l_index2 + 1][2] := 1000
            }
        }
        return l_newPoints
    }
}


