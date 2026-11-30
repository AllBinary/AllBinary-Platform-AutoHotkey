; Generated Code Do Not Modify
; package org.allbinary.logic.io

class BufferedLineReader extends JObject {
    f_tmpIn := JNull

    initFields_BufferedLineReader() {
    }
    jinit_BufferedLineReader_1(l_file) {
        this.jinit_JObject_0()
        this.initFields_BufferedLineReader()
        this.f_tmpIn := BufferedReader().jinit_BufferedReader_1(FileReader().jinit_FileReader_1(AbFileNativeUtil.get_1(l_file)))
        return this
    }
    readUpToLines_1(l_readAheadIndex) {
    }
    readLine_0() {
        return this.f_tmpIn.readLine_0()
    }
    ready_0() {
        return this.f_tmpIn.ready_0()
    }
    getSize_0() {
        return 0
    }
    getCurrent_0() {
        return 0
    }
}


