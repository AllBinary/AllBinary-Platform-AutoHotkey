; Generated Code Do Not Modify
; package org.allbinary.animation

class PolygonRasterizer extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PolygonRasterizer")
            return
        PolygonRasterizer.f_instance := PolygonRasterizer().jinit_PolygonRasterizer_0()
    }

    initFields_PolygonRasterizer() {
    }

    jinit_PolygonRasterizer_0() {
        this.jinit_JObject_0()
        this.initFields_PolygonRasterizer()
        return this
    }
    static getInstance_0() {
        return PolygonRasterizer.f_instance
    }
    getPixelBuffer_6(l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height) {
        l_pointCount := PathParser.parsePath_4(l_svgPath, l_pathX, l_pathY, l_pathX.Length)
        l_i := 0
        jforN66176 := true
        while ((jforN66176 ? (jforN66176 := false, true) : (l_i++, true)) && ((l_i < l_pixelBuffer.Length))) {
            l_pixelBuffer[l_i + 1] := JR.i32(0xFFFFFFFF)
        }
        PolygonRasterizer.getInstance_0().fillPolygon_7(l_pathX, l_pathY, l_pointCount, l_pixelBuffer, l_width, l_height, JR.i32(0xFFFF00FF))
        return l_pixelBuffer
    }
    fillPolygon_7(l_polyX, l_polyY, l_numPoints, l_buffer, l_width, l_height, l_colorRGB) {
        if ((l_numPoints < 3)) {
            return
        }
        l_fixedPoint := FixedPoint.getInstance_0()
        l_x := JR.newArray(l_numPoints, 0)
        l_y := JR.newArray(l_numPoints, 0)
        l_minY := l_height
        l_maxY := 0
        l_i := 0
        jforN66787 := true
        while ((jforN66787 ? (jforN66787 := false, true) : (l_i++, true)) && ((l_i < l_numPoints))) {
            l_x[l_i + 1] := l_fixedPoint.toInt_1(l_polyX[l_i + 1])
            l_y[l_i + 1] := l_fixedPoint.toInt_1(l_polyY[l_i + 1])
            if ((l_y[l_i + 1] < l_minY)) {
                l_minY := l_y[l_i + 1]
            }
            if ((l_y[l_i + 1] > l_maxY)) {
                l_maxY := l_y[l_i + 1]
            }
        }
        if ((l_minY < 0)) {
            l_minY := 0
        }
        if ((l_maxY >= l_height)) {
            l_maxY := JR.i32(l_height - 1)
        }
        l_scanlineX := JR.newArray(l_numPoints, 0)
        l_scanY := l_minY
        jforN67305 := true
        while ((jforN67305 ? (jforN67305 := false, true) : (l_scanY++, true)) && ((l_scanY <= l_maxY))) {
            l_intersectCount := 0
            l_i := 0
            jforN67340 := true
            while ((jforN67340 ? (jforN67340 := false, true) : (l_i++, true)) && ((l_i < l_numPoints))) {
                l_next := Mod((JR.i32(l_i + 1)), l_numPoints)
                l_x1 := l_x[l_i + 1]
                l_y1 := l_y[l_i + 1]
                l_x2 := l_x[l_next + 1]
                l_y2 := l_y[l_next + 1]
                if (((((l_y1 < l_scanY) && (l_y2 >= l_scanY))) || (((l_y2 < l_scanY) && (l_y1 >= l_scanY))))) {
                    if ((l_y2 != l_y1)) {
                        l_interX := JR.i32(l_x1 + JR.idiv(JR.i32((JR.i32(l_scanY - l_y1)) * (JR.i32(l_x2 - l_x1))), (JR.i32(l_y2 - l_y1))))
                        l_scanlineX[(l_intersectCount++) + 1] := l_interX
                    }
                }
            }
            l_i := 0
            jforN67942 := true
            while ((jforN67942 ? (jforN67942 := false, true) : (l_i++, true)) && ((l_i < JR.i32(l_intersectCount - 1)))) {
                l_j := JR.i32(l_i + 1)
                jforN67950 := true
                while ((jforN67950 ? (jforN67950 := false, true) : (l_j++, true)) && ((l_j < l_intersectCount))) {
                    if ((l_scanlineX[l_i + 1] > l_scanlineX[l_j + 1])) {
                        l_temp := l_scanlineX[l_i + 1]
                        l_scanlineX[l_i + 1] := l_scanlineX[l_j + 1]
                        l_scanlineX[l_j + 1] := l_temp
                    }
                }
            }
            l_i := 0
            jforN68301 := true
            while ((jforN68301 ? (jforN68301 := false, true) : (l_i := JR.i32(l_i + 2), true)) && ((l_i < l_intersectCount))) {
                if ((JR.i32(l_i + 1) >= l_intersectCount)) {
                    break
                }
                l_startX := l_scanlineX[l_i + 1]
                l_endX := l_scanlineX[JR.i32(l_i + 1) + 1]
                if ((l_startX < 0)) {
                    l_startX := 0
                }
                if ((l_endX >= l_width)) {
                    l_endX := JR.i32(l_width - 1)
                }
                l_rowOffset := JR.i32(l_scanY * l_width)
                l_pixelX := l_startX
                jforN68586 := true
                while ((jforN68586 ? (jforN68586 := false, true) : (l_pixelX++, true)) && ((l_pixelX <= l_endX))) {
                    l_buffer[JR.i32(l_rowOffset + l_pixelX) + 1] := l_colorRGB
                }
            }
        }
    }
    main_1(l_args) {
        l_width := 100
        l_height := 100
        l_pathX := JR.newArray(200, 0)
        l_pathY := JR.newArray(200, 0)
        l_pixelBuffer := JR.newArray(JR.i32(l_width * l_height), 0)
        l_svgPath := "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer.getInstance_0().getPixelBuffer_6(l_svgPath, l_pathX, l_pathY, l_pixelBuffer, l_width, l_height)
    }
}


