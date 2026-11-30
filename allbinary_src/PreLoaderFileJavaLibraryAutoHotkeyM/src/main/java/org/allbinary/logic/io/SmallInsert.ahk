; Generated Code Do Not Modify
; package org.allbinary.logic.io

class SmallInsert extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_fileName := JNull
    f_string := JNull

    initFields_SmallInsert() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_SmallInsert_1(l_fileName) {
        this.jinit_JObject_0()
        this.initFields_SmallInsert()
        this.f_fileName := l_fileName
        this.f_string := AbFileSystem.getInstance_0().readAsString_1(l_fileName)
        return this
    }
    atBeginning_1(l_text) {
        try {
            l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
            l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
            l_idOutData.writeBytes_1((l_text . this.f_string))
            return true
        } catch Any as jcaughtN69215e {
            jcaughtN69215 := JR.caught(jcaughtN69215e)
            if (JR.instanceOf(jcaughtN69215, "Exception")) {
                l_e := jcaughtN69215
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insertAtBeginning", l_e)
            }
            return false
            } else {
                throw jcaughtN69215
            }
        }
    }
    after_2(l_text, l_after) {
        try {
            l_index := this.f_string.indexOf_1(l_after)
            if ((l_index < 0)) {
                System.f_out.println_1(((("No such start: " . l_after) . " in: ") . this.f_string))
                return false
            }
            l_index := JR.i32(l_index + l_after.length_0())
            l_start := this.f_string.substring_2(0, l_index)
            l_end := this.f_string.substring_2(JR.i32(l_index + 1), this.f_string.length_0())
            l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
            l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
            l_idOutData.writeBytes_1(((l_start . l_text) . l_end))
            l_idOutData.close_0()
            l_idFile.close_0()
            return true
        } catch Any as jcaughtN69596e {
            jcaughtN69596 := JR.caught(jcaughtN69596e)
            if (JR.instanceOf(jcaughtN69596, "Exception")) {
                l_e := jcaughtN69596
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "after", l_e)
            }
            return false
            } else {
                throw jcaughtN69596
            }
        }
    }
    atEnd_1(l_text) {
        try {
            l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
            l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
            l_idOutData.writeBytes_1((this.f_string . l_text))
            return true
        } catch Any as jcaughtN70398e {
            jcaughtN70398 := JR.caught(jcaughtN70398e)
            if (JR.instanceOf(jcaughtN70398, "Exception")) {
                l_e := jcaughtN70398
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "insertAtEnd", l_e)
            }
            return false
            } else {
                throw jcaughtN70398
            }
        }
    }
}


