; Generated Code Do Not Modify
; package org.allbinary.animation

class PathParser extends JObject {

    initFields_PathParser() {
    }

    jinit_PathParser_0() {
        this.jinit_JObject_0()
        this.initFields_PathParser()
        return this
    }
    static tokenize_1(l_d) {
        l_tokens := BasicArrayListD().jinit_BasicArrayListD_0()
        l_sb := StringBuffer().jinit_StringBuffer_0()
        l_i := 0
        jforN67753 := true
        while ((jforN67753 ? (jforN67753 := false, true) : (l_i++, true)) && ((l_i < l_d.length_0()))) {
            l_c := l_d.charAt_1(l_i)
            if ((((((l_c == 32) || (l_c == 44)) || (l_c == 9)) || (l_c == 10)) || (l_c == 13))) {
                if ((l_sb.length_0() > 0)) {
                    l_tokens.add_1(l_sb.toString_0())
                    l_sb.setLength_1(0)
                }
            } else if (((((((((((l_c == 77) || (l_c == 109)) || (l_c == 76)) || (l_c == 108)) || (l_c == 86)) || (l_c == 118)) || (l_c == 67)) || (l_c == 99)) || (l_c == 90)) || (l_c == 122))) {
                if ((l_sb.length_0() > 0)) {
                    l_tokens.add_1(l_sb.toString_0())
                    l_sb.setLength_1(0)
                }
                l_tokens.add_1(JString.valueOf_1(JR.charString(l_c)))
            } else {
                l_sb.append_1(JR.charString(l_c))
            }
        }
        if ((l_sb.length_0() > 0)) {
            l_tokens.add_1(l_sb.toString_0())
        }
        l_res := JR.newArray(l_tokens.size_0(), JNull)
        l_tokens.toArrayType_1(l_res)
        return l_res
    }
    static parsePath_4(l_d, l_outX, l_outY, l_maxPoints) {
        l_tokens := PathParser.tokenize_1(l_d)
        l_count := [0]
        l_fixedPoint := FixedPoint.getInstance_0()
        l_curX := 0
        l_curY := 0
        l_startX := 0
        l_startY := 0
        l_idx := 0
        while ((l_idx < l_tokens.Length)) {
            l_tok := l_tokens[(l_idx++) + 1]
            l_cmd := l_tok.charAt_1(0)
            if (((l_cmd == 77) || (l_cmd == 109))) {
                l_x := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_y := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                if ((l_cmd == 109)) {
                    l_x := JR.i32(l_x + l_curX)
                    l_y := JR.i32(l_y + l_curY)
                }
                l_curX := l_x
                l_curY := l_y
                l_startX := l_x
                l_startY := l_y
                l_outX[l_count[1] + 1] := l_curX
                l_outY[l_count[1] + 1] := l_curY
                l_count[1]++
            } else if (((l_cmd == 76) || (l_cmd == 108))) {
                l_x := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_y := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                if ((l_cmd == 108)) {
                    l_x := JR.i32(l_x + l_curX)
                    l_y := JR.i32(l_y + l_curY)
                }
                l_curX := l_x
                l_curY := l_y
                l_outX[l_count[1] + 1] := l_curX
                l_outY[l_count[1] + 1] := l_curY
                l_count[1]++
            } else if (((l_cmd == 86) || (l_cmd == 118))) {
                l_y := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                if ((l_cmd == 118)) {
                    l_y := JR.i32(l_y + l_curY)
                }
                l_curY := l_y
                l_outX[l_count[1] + 1] := l_curX
                l_outY[l_count[1] + 1] := l_curY
                l_count[1]++
            } else if (((l_cmd == 67) || (l_cmd == 99))) {
                l_x1 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_y1 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_x2 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_y2 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_x3 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                l_y3 := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                if ((l_cmd == 99)) {
                    l_x1 := JR.i32(l_x1 + l_curX)
                    l_y1 := JR.i32(l_y1 + l_curY)
                    l_x2 := JR.i32(l_x2 + l_curX)
                    l_y2 := JR.i32(l_y2 + l_curY)
                    l_x3 := JR.i32(l_x3 + l_curX)
                    l_y3 := JR.i32(l_y3 + l_curY)
                }
                PGUtil.getInstance_0().flattenCubicBezier_12(l_curX, l_curY, l_x1, l_y1, l_x2, l_y2, l_x3, l_y3, l_outX, l_outY, l_count, l_maxPoints)
                l_curX := l_x3
                l_curY := l_y3
            } else if (((l_cmd == 90) || (l_cmd == 122))) {
                l_curX := l_startX
                l_curY := l_startY
                l_outX[l_count[1] + 1] := l_curX
                l_outY[l_count[1] + 1] := l_curY
                l_count[1]++
            }
            while (((l_idx < l_tokens.Length) && (!PathParser.isCommand_1(l_tokens[l_idx + 1])))) {
                if (((((l_cmd == 77) || (l_cmd == 109)) || (l_cmd == 76)) || (l_cmd == 108))) {
                    l_x := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                    l_y := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                    if (((l_cmd == 109) || (l_cmd == 108))) {
                        l_x := JR.i32(l_x + l_curX)
                        l_y := JR.i32(l_y + l_curY)
                    }
                    l_curX := l_x
                    l_curY := l_y
                    l_outX[l_count[1] + 1] := l_curX
                    l_outY[l_count[1] + 1] := l_curY
                    l_count[1]++
                } else if (((l_cmd == 86) || (l_cmd == 118))) {
                    l_y := l_fixedPoint.toFixed_1(Double.parseDouble_1(l_tokens[(l_idx++) + 1]))
                    if ((l_cmd == 118)) {
                        l_y := JR.i32(l_y + l_curY)
                    }
                    l_curY := l_y
                    l_outX[l_count[1] + 1] := l_curX
                    l_outY[l_count[1] + 1] := l_curY
                    l_count[1]++
                }
            }
        }
        return l_count[1]
    }
    static isCommand_1(l_tok) {
        l_c := l_tok.charAt_1(0)
        return ("MmLlVvCcZz".indexOf_1(JR.charString(l_c)) >= 0)
    }
}


