; Generated Code Do Not Modify
; package org.allbinary.data.generator

class UniqueIdGenerator extends JObject {
    static jinterfaces := " IdGeneratorInterface "
    f_logUtil := JNull
    f_newFile := JNull
    f_id := 0
    static f_EXT := ".unq"

    initFields_UniqueIdGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_id := 0
    }
    jinit_UniqueIdGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_UniqueIdGenerator()
        return this
    }
    initialize_1(l_value) {
        try {
            this.f_newFile.createNewFile_0()
            l_idData := DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(this.f_newFile)
            l_idData.writeLong_1(l_value)
        } catch Any as jcaughtN72764e {
            jcaughtN72764 := JR.caught(jcaughtN72764e)
            if (JR.instanceOf(jcaughtN72764, "Exception")) {
                l_e := jcaughtN72764
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "initialize", l_e)
            }
            } else {
                throw jcaughtN72764
            }
        }
    }
    setFile_2(l_filePathName, l_name) {
        this.f_newFile := AbFile.createAbFile_1(l_filePathName)
    }
    getNext_0() {
        l_idData := JNull
        l_idOutData := JNull
        try {
            l_idFile := AbFileInputStream.createFromAbFile_1(this.f_newFile)
            l_idData := AbDataInputStream().jinit_AbDataInputStream_1(l_idFile)
            this.f_id := l_idData.readLong_0()
            l_idOutFile := AbFileOutputStream.createFromAbFile_1(this.f_newFile)
            l_idOutData := AbDataOutputStream().jinit_AbDataOutputStream_1(l_idOutFile)
            l_idOutData.writeLong_1((this.f_id + 1))
            l_idLong := this.f_id
            return l_idLong.toString_0()
        } catch Any as jcaughtN73353e {
            jcaughtN73353 := JR.caught(jcaughtN73353e)
            if (JR.instanceOf(jcaughtN73353, "Exception")) {
                l_e := jcaughtN73353
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_IDLOGGING)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getNext", l_e)
            }
            return "Error"
            } else {
                throw jcaughtN73353
            }
        } finally {
            StreamUtil.getInstance_0().close_1(l_idData)
            StreamUtil.getInstance_0().close_1(l_idOutData)
        }
    }
}


