; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game

class MagicGameObject extends MeteredGameObject {
    static jinterfaces := " MagicGameObjectInterface "
    f_MP_LABEL := JNull

    initFields_MagicGameObject() {
        this.f_MP_LABEL := "MP:"
    }
    jinit_MagicGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y) {
        this.jinit_MeteredGameObject_4(l_bufferedImage, l_minX, l_maxX, l_y)
        this.initFields_MagicGameObject()
        return this
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_NEW_LINE)
        l_stringBuffer.append_1(this.f_MP_LABEL)
        l_stringBuffer.append_1(super.toString_0())
        return l_stringBuffer.toString_0()
    }
}


