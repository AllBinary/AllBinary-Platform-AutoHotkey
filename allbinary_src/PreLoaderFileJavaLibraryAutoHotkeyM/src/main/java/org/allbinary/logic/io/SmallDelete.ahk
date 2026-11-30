; Generated Code Do Not Modify
; package org.allbinary.logic.io

class SmallDelete extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_fileName := JNull
    f_string := JNull

    initFields_SmallDelete() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_SmallDelete_1(l_fileName) {
        this.jinit_JObject_0()
        this.initFields_SmallDelete()
        this.f_fileName := l_fileName
        this.f_string := AbFileSystem.getInstance_0().readAsString_1(l_fileName)
        return this
    }
    deleteAtStart_2(l_start, l_end) {
        try {
            l_beginIndex := 0
            l_endIndex := 0
            l_beginIndex := this.f_string.indexOf_1(l_start)
            l_endIndex := this.f_string.indexOf_1(l_end)
            if ((((((l_endIndex > l_beginIndex) && (l_beginIndex >= 0)) && (l_endIndex >= 0)) && (l_beginIndex < 10)) && (l_endIndex < 525))) {
                l_text := this.f_string.substring_2(l_endIndex, this.f_string.length_0())
                l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
                l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
                l_idOutData.writeBytes_1(l_text)
                return true
            }
            return false
        } catch Any as jcaughtN68991e {
            jcaughtN68991 := JR.caught(jcaughtN68991e)
            if (JR.instanceOf(jcaughtN68991, "Exception")) {
                l_e := jcaughtN68991
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "deleteAtStart", l_e)
            }
            return false
            } else {
                throw jcaughtN68991
            }
        }
    }
    deleteBetween_3(l_start, l_end, l_newText) {
        try {
            l_beginIndex := 0
            l_endIndex := 0
            l_beginIndex := this.f_string.indexOf_1(l_start)
            l_endIndex := this.f_string.indexOf_1(l_end)
            if ((((((l_endIndex > l_beginIndex) && (l_beginIndex >= 0)) && (l_endIndex >= 0)) && (l_beginIndex < 50)) && (l_endIndex < 425))) {
                l_newStart := this.f_string.substring_2(0, l_beginIndex)
                l_text := this.f_string.substring_2(JR.i32(l_endIndex + l_end.length_0()), this.f_string.length_0())
                l_idFile := FileOutputStream().jinit_FileOutputStream_1(this.f_fileName)
                l_idOutData := DataOutputStream().jinit_DataOutputStream_1(l_idFile)
                l_idOutData.writeBytes_1(((l_newStart . l_newText) . l_text))
                return true
            }
            return false
        } catch Any as jcaughtN69717e {
            jcaughtN69717 := JR.caught(jcaughtN69717e)
            if (JR.instanceOf(jcaughtN69717, "Exception")) {
                l_e := jcaughtN69717
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "deleteAtStart", l_e)
            }
            return false
            } else {
                throw jcaughtN69717
            }
        }
    }
}


