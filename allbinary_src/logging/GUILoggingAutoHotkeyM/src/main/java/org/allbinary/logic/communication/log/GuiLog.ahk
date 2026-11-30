; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class GuiLog extends JObject {
    f_logFormatUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GuiLog")
            return
        GuiLog.f_instance := GuiLog().jinit_GuiLog_0()
    }

    initFields_GuiLog() {
        this.f_logFormatUtil := LogFormatUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return GuiLog.f_instance
    }
    jinit_GuiLog_0() {
        this.jinit_JObject_0()
        this.initFields_GuiLog()
        return this
    }
    showDialog_1(l_msg) {
        l_error := JDialog().jinit_JDialog_0()
        l_size := JR.i32(l_msg.length_0() * 9)
        l_x := l_size
        if ((l_x > 550)) {
            l_x := 550
        }
        l_error.getContentPane_0().setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        if ((l_size > 255)) {
            l_y := 550
            l_error.setSize_2(l_x, l_y)
            l_error.getContentPane_0().add_1(JScrollPane().jinit_JScrollPane_1(JTextArea().jinit_JTextArea_1(l_msg)))
        } else if ((l_size > 0)) {
            l_y := 50
            l_error.setSize_2(l_x, l_y)
            l_error.getContentPane_0().add_1(JScrollPane().jinit_JScrollPane_1(JLabel().jinit_JLabel_1(l_msg)))
        }
        l_error.show_0()
    }
    put_3_String_Any_String(l_specialMessage, l_anyType, l_functionName) {
        return this.put_4(l_specialMessage, l_anyType, l_functionName, JNull)
    }
    put_4_String_Any_String_Exception(l_specialMessage, l_anyType, l_functionName, l_exception) {
        try {
            l_data := this.f_logFormatUtil.get_4(l_specialMessage, JR.getClass(l_anyType).getName_0(), l_functionName, l_exception)
            this.showDialog_1(l_data)
            System.f_out.println_1(l_data)
            return l_data
        } catch Any as jcaughtN68890e {
            jcaughtN68890 := JR.caught(jcaughtN68890e)
            if (JR.instanceOf(jcaughtN68890, "Exception")) {
                l_e := jcaughtN68890
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, "put", l_e)
            return "Logging Error"
            } else {
                throw jcaughtN68890
            }
        }
    }
    put_3_String_String_String(l_specialMessage, l_className, l_functionName) {
        return this.put_4(l_specialMessage, l_className, l_functionName, JNull)
    }
    put_4_String_String_String_Exception(l_specialMessage, l_className, l_functionName, l_exception) {
        try {
            l_data := this.f_logFormatUtil.get_4(l_specialMessage, l_className, l_functionName, l_exception)
            this.showDialog_1(l_data)
            System.f_out.println_1(l_data)
            return l_data
        } catch Any as jcaughtN69411e {
            jcaughtN69411 := JR.caught(jcaughtN69411e)
            if (JR.instanceOf(jcaughtN69411, "Exception")) {
                l_e := jcaughtN69411
            PreLogUtil.putOE_4(this.f_commonStrings.f_EXCEPTION, this, "put", l_e)
            return "Logging Error"
            } else {
                throw jcaughtN69411
            }
        }
    }
    put_3(a1, a2, a3) {
        if (JR.isStr(a1) && JR.isStr(a2) && JR.isStr(a3))
            return this.put_3_String_String_String(a1, a2, a3)
        if (JR.isStr(a1) && JR.isStr(a3))
            return this.put_3_String_Any_String(a1, a2, a3)
        return this.put_3_String_String_String(a1, a2, a3)
    }
    put_4(a1, a2, a3, a4) {
        if (JR.isStr(a1) && JR.isStr(a2) && JR.isStr(a3) && JR.isA(a4, "Exception"))
            return this.put_4_String_String_String_Exception(a1, a2, a3, a4)
        if (JR.isStr(a1) && JR.isStr(a3) && JR.isA(a4, "Exception"))
            return this.put_4_String_Any_String_Exception(a1, a2, a3, a4)
        return this.put_4_String_String_String_Exception(a1, a2, a3, a4)
    }
}


