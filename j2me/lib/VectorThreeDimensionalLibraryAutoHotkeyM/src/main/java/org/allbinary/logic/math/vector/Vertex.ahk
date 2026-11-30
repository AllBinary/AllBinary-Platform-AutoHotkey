; Generated Code Do Not Modify
; package org.allbinary.logic.math.vector

class Vertex extends JObject {
    f_x := JNull
    f_y := JNull
    f_z := JNull

    initFields_Vertex() {
        this.f_x := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_y := BasicDecimal().jinit_BasicDecimal_1(0)
        this.f_z := BasicDecimal().jinit_BasicDecimal_1(0)
    }
    jinit_Vertex_0() {
        this.jinit_JObject_0()
        this.initFields_Vertex()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_positionStrings := PositionStrings.getInstance_0()
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.append_1(this.f_x.toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.append_1(this.f_y.toString_0())
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.append_1(this.f_z.toString_0())
        return l_stringBuffer.toString_0()
    }
}


