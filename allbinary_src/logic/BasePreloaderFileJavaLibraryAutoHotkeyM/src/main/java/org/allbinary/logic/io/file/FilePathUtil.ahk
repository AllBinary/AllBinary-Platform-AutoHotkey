; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FilePathUtil extends JObject {

    initFields_FilePathUtil() {
    }
    jinit_FilePathUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FilePathUtil()
        return this
    }
    static adjust_1(l_path) {
        l_abPathData := AbPathData.getInstance_0()
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        l_filePathData := FilePathData.getInstance_0()
        if (l_stringValidationUtil.isEmpty_1(l_path)) {
            return l_filePathData.f_PATH_START
        }
        l_path := l_path.replace_2(l_abPathData.f_SEPARATORCHAR, l_filePathData.f_SEPARATORCHAR)
        return l_path
    }
}


