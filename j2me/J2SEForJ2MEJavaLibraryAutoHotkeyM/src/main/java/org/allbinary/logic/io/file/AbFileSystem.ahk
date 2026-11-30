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
        l_file := JFile().jinit_JFile_1(l_path)
        return (l_file.isDirectory_0() || l_file.isFile_0())
    }
    isDirectory_1(l_path) {
        return JFile().jinit_JFile_1(l_path).isDirectory_0()
    }
    getFilesAsStringArrayForPath_1(l_currentDirPath) {
        l_file := JFile().jinit_JFile_1(l_currentDirPath)
        if (l_file.exists_0()) {
            return l_file.list_0()
        } else {
            return StringUtil.getInstance_0().getArrayInstance_0()
        }
    }
    readAsString_1(l_fileName) {
        l_bytes := JR.newArray(1000000, 0)
        return this.readAsString_2(l_fileName, l_bytes)
    }
    readAsString_2(l_fileName, l_bytes) {
        l_closeable := NullUtil.getInstance_0().f_NULL_OBJECT
        try {
            l_idFile := FileInputStream().jinit_FileInputStream_1(l_fileName)
            l_closeable := l_idFile
            l_size := l_idFile.read_1(l_bytes)
            if ((l_size > 0)) {
                return JString.newString_3(l_bytes, 0, l_size)
            }
        } catch Any as jcaughtN70604e {
            jcaughtN70604 := JR.caught(jcaughtN70604e)
            if (JR.instanceOf(jcaughtN70604, "Exception")) {
                l_e := jcaughtN70604
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "readAsString", l_e)
            } else {
                throw jcaughtN70604
            }
        } finally {
            this.close_1(l_closeable)
        }
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    close_1(l_closeable) {
        try {
            if ((l_closeable != JNull)) {
                l_inputStream := (l_closeable)
                l_inputStream.close_0()
            }
            return true
        } catch Any as jcaughtN71060e {
            jcaughtN71060 := JR.caught(jcaughtN71060e)
            if (JR.instanceOf(jcaughtN71060, "Exception")) {
                l_e := jcaughtN71060
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_CLOSE, l_e)
            return false
            } else {
                throw jcaughtN71060
            }
        }
    }
    static main_1(l_args) {
        l_isDirectory := AbFileSystem.getInstance_0().isDirectory_1("c:")
        System.f_out.println_1(("isDirectory: " . JR.boolString(l_isDirectory)))
    }
}


