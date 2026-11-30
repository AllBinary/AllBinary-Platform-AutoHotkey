; Generated Code Do Not Modify
; package org.allbinary.logic.io

class LineReader extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_fileName := JNull
    f_string := JNull
    f_index := 0
    f_idFile := JNull
    f_idData := JNull

    initFields_LineReader() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_index := 0
    }
    jinit_LineReader_1(l_fileName) {
        this.jinit_JObject_0()
        this.initFields_LineReader()
        try {
            l_bytes := JR.newArray(100000, 0)
            this.f_fileName := l_fileName
            this.f_idFile := AbFileInputStream().jinit_AbFileInputStream_1(l_fileName)
            this.f_idFile.read_1(l_bytes)
            this.f_string := JString.newString_1(l_bytes)
        } catch Any as jcaughtN69265e {
            jcaughtN69265 := JR.caught(jcaughtN69265e)
            if (JR.instanceOf(jcaughtN69265, "Exception")) {
                l_e := jcaughtN69265
            this.f_logUtil.put_4(("File: " . l_fileName), this, "LineReader", l_e)
            if (true) {
            }
            } else {
                throw jcaughtN69265
            }
        }
        return this
    }
    hasNext_0() {
        try {
            l_nextIndex := this.f_string.indexOf_2(CommonSeps.getInstance_0().f_NEW_LINE, this.f_index)
            if ((l_nextIndex == JR.i32(-(1)))) {
                return false
            }
            return true
        } catch Any as jcaughtN69618e {
            jcaughtN69618 := JR.caught(jcaughtN69618e)
            if (JR.instanceOf(jcaughtN69618, "Exception")) {
                l_e := jcaughtN69618
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "hasNext", l_e)
            if (true) {
            }
            return false
            } else {
                throw jcaughtN69618
            }
        }
    }
    next_0() {
        try {
            l_nextIndex := this.f_string.indexOf_2(CommonSeps.getInstance_0().f_NEW_LINE, this.f_index)
            if ((l_nextIndex == JR.i32(-(1)))) {
                throw JR.throwable(Exception().jinit_Exception_1("next() should have been called first"))
            }
            l_temp := this.f_string.substring_2(this.f_index, l_nextIndex)
            this.f_index := JR.i32(l_nextIndex + 1)
            return l_temp
        } catch Any as jcaughtN69893e {
            jcaughtN69893 := JR.caught(jcaughtN69893e)
            if (JR.instanceOf(jcaughtN69893, "Exception")) {
                l_e := jcaughtN69893
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "next", l_e)
            if (true) {
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69893
            }
        }
    }
}


