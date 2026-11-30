; Generated Code Do Not Modify
; package org.allbinary.logic.io

class AbFileOutputStream extends FileOutputStream {

    initFields_AbFileOutputStream() {
    }
    static createFromAbFile_1(l_file) {
        return AbFileOutputStream().jinit_AbFileOutputStream_2(l_file.getPath_0(), false)
    }
    static createFromAbFileAppend_2(l_file, l_append) {
        return AbFileOutputStream().jinit_AbFileOutputStream_2(l_file.getPath_0(), l_append)
    }
    static createFromFilePath_1(l_name) {
        return AbFileOutputStream().jinit_AbFileOutputStream_2(l_name, false)
    }
    static createFromFilePathAppend_2(l_name, l_append) {
        return AbFileOutputStream().jinit_AbFileOutputStream_2(l_name, l_append)
    }
    jinit_AbFileOutputStream_2(l_name, l_append) {
        this.jinit_FileOutputStream_2(l_name, l_append)
        this.initFields_AbFileOutputStream()
        return this
    }
}


