; Generated Code Do Not Modify
; package org.allbinary.logic.io

class AbFileInputStream extends FileInputStream {

    initFields_AbFileInputStream() {
    }
    jinit_AbFileInputStream_1(l_name) {
        this.jinit_FileInputStream_1(l_name)
        this.initFields_AbFileInputStream()
        return this
    }
    static createFromAbFile_1(l_file) {
        return AbFileInputStream().jinit_AbFileInputStream_1(AbFileNativeUtil.get_1(l_file).getPath_0())
    }
    static createFromFile_1(l_file) {
        return AbFileInputStream().jinit_AbFileInputStream_1(l_file.getPath_0())
    }
}


