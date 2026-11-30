; Generated Code Do Not Modify
; package org.allbinary.game.layer

class LayerUtil extends JObject {
    static f_HASHTABLE := "Hashtable: "

    initFields_LayerUtil() {
    }

    jinit_LayerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_LayerUtil()
        return this
    }
    static toString_4(l_hashtable, l_x, l_y, l_z) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_positionStrings := PositionStrings.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(LayerUtil.f_HASHTABLE)
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_hashtable))
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_X_LABEL)
        l_stringBuffer.appendint_1(l_x)
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Y_LABEL)
        l_stringBuffer.appendint_1(l_y)
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(l_positionStrings.f_Z_LABEL)
        l_stringBuffer.appendint_1(l_z)
        return l_stringBuffer.toString_0()
    }
}


