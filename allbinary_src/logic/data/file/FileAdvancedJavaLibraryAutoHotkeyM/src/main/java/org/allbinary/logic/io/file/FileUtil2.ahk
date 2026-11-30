; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileUtil2 extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_streamUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileUtil2")
            return
        FileUtil2.f_instance := FileUtil2().jinit_FileUtil2_0()
    }

    initFields_FileUtil2() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_streamUtil := StreamUtil.getInstance_0()
    }
    static getInstance_0() {
        return FileUtil2.f_instance
    }
    jinit_FileUtil2_0() {
        this.jinit_JObject_0()
        this.initFields_FileUtil2()
        return this
    }
    loadFileAsList_3(l_file, l_max, l_byteArray1) {
        l_inputStream := JNull
        try {
            l_inputStream := AbFileInputStream.createFromAbFile_1(l_file)
        } catch Any as jcaughtN70930e {
            jcaughtN70930 := JR.caught(jcaughtN70930e)
            if (JR.instanceOf(jcaughtN70930, "Exception")) {
                l_e := jcaughtN70930
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD, l_e)
            } else {
                throw jcaughtN70930
            }
        }
        return SimpleFileUtil.getInstance_0().loadFileAsList_3(l_inputStream, l_max, l_byteArray1)
    }
}


