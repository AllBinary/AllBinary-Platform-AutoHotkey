; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class AbFileSystem extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbFileSystem")
            return
        AbFileSystem.f_instance := AbFileSystem().jinit_AbFileSystem_0()
    }

    initFields_AbFileSystem() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }

    jinit_AbFileSystem_0() {
        this.jinit_JObject_0()
        this.initFields_AbFileSystem()
        return this
    }
    static getInstance_0() {
        return AbFileSystem.f_instance
    }
    isDirectoryOrFile_1(l_path) {
        return false
    }
    isDirectory_1(l_path) {
        return false
    }
    getFilesAsStringArrayForPath_1(l_currentDirPath) {
        return StringUtil.getInstance_0().getArrayInstance_0()
    }
    readAsString_1(l_fileName) {
        l_bytes := JR.newArray(1000000, 0)
        return this.readAsString_2(l_fileName, l_bytes)
    }
    readAsString_2(l_fileName, l_bytes) {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    close_1(l_closeable) {
        try {
            if ((l_closeable != JNull)) {
                l_inputStream := (l_closeable)
                l_inputStream.close_0()
            }
            return true
        } catch Any as jcaughtN69538e {
            jcaughtN69538 := JR.caught(jcaughtN69538e)
            if (JR.instanceOf(jcaughtN69538, "Exception")) {
                l_e := jcaughtN69538
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CLOSE, l_e)
            return false
            } else {
                throw jcaughtN69538
            }
        }
    }
}


