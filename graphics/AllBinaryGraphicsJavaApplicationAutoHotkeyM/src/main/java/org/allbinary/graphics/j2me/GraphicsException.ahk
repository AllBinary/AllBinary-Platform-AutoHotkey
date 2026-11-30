; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me

class GraphicsException extends Exception {
    f_logUtil := JNull
    f_guiLog := JNull

    initFields_GraphicsException() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_guiLog := GuiLog.getInstance_0()
    }
    jinit_GraphicsException_3_String_Any_String(l_msg, l_obj, l_method) {
        this.jinit_Exception_1(l_msg)
        this.initFields_GraphicsException()
        try {
            this.f_guiLog.showDialog_1(l_msg)
            this.f_logUtil.put_4(l_msg, l_obj, l_method, this)
        } catch Any as jcaughtN67553e {
            jcaughtN67553 := JR.caught(jcaughtN67553e)
            if (JR.instanceOf(jcaughtN67553, "Exception")) {
                l_e := jcaughtN67553
            } else {
                throw jcaughtN67553
            }
        }
        return this
    }
    jinit_GraphicsException_3_String_String_String(l_msg, l_className, l_method) {
        this.jinit_Exception_1(l_msg)
        this.initFields_GraphicsException()
        try {
            this.f_guiLog.showDialog_1(l_msg)
            this.f_logUtil.put_4(l_msg, l_className, l_method, this)
        } catch Any as jcaughtN67771e {
            jcaughtN67771 := JR.caught(jcaughtN67771e)
            if (JR.instanceOf(jcaughtN67771, "Exception")) {
                l_e := jcaughtN67771
            } else {
                throw jcaughtN67771
            }
        }
        return this
    }
    jinit_GraphicsException_3(a1, a2, a3) {
        if (JR.isStr(a1) && JR.isStr(a2) && JR.isStr(a3))
            return this.jinit_GraphicsException_3_String_String_String(a1, a2, a3)
        if (JR.isStr(a1) && JR.isStr(a3))
            return this.jinit_GraphicsException_3_String_Any_String(a1, a2, a3)
        return this.jinit_GraphicsException_3_String_String_String(a1, a2, a3)
    }
}


