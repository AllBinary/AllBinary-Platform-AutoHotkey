; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileWrapperUtil extends JObject {

    initFields_FileWrapperUtil() {
    }

    jinit_FileWrapperUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FileWrapperUtil()
        return this
    }
    static wrapFiles_1(l_files) {
        try {
            l_abFileArray := JR.newArray(l_files.Length, JNull)
            l_index := JR.i32(l_files.Length - 1)
            jforN67323 := true
            while ((jforN67323 ? (jforN67323 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
                l_abFileArray[l_index + 1] := AbFile().jinit_AbFile_1(l_files[l_index + 1])
            }
            return l_abFileArray
        } catch Any as jcaughtN67241e {
            jcaughtN67241 := JR.caught(jcaughtN67241e)
            if (JR.instanceOf(jcaughtN67241, "Exception")) {
                l_e := jcaughtN67241
            PreLogUtil.putSE_4("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", l_e)
            return JR.newArray(0, JNull)
            } else {
                throw jcaughtN67241
            }
        }
    }
    static wrapFile_1(l_file) {
        try {
            return AbFile().jinit_AbFile_1(l_file)
        } catch Any as jcaughtN67675e {
            jcaughtN67675 := JR.caught(jcaughtN67675e)
            if (JR.instanceOf(jcaughtN67675, "Exception")) {
                l_e := jcaughtN67675
            PreLogUtil.putSE_4("Exception Wrapping File", "FileWrapperUtil", "wrapFile", l_e)
            return AbFile.f_NULL_FILE
            } else {
                throw jcaughtN67675
            }
        }
    }
}


