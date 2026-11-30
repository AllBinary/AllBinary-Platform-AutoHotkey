; Generated Code Do Not Modify
; package org.allbinary.logic.io

class BufferedIOUtil extends JObject {

    initFields_BufferedIOUtil() {
    }

    jinit_BufferedIOUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BufferedIOUtil()
        return this
    }
    static copy_2(l_backupFile, l_backupFileBak) {
        l_line := StringUtil.getInstance_0().f_EMPTY_STRING
        l_tmpOut := BufferedWriter().jinit_BufferedWriter_1(FileWriter().jinit_FileWriter_1(AbFileNativeUtil.get_1(l_backupFileBak)))
        l_tmpIn := BufferedReader().jinit_BufferedReader_1(FileReader().jinit_FileReader_1(AbFileNativeUtil.get_1(l_backupFile)))
        while (l_tmpIn.ready_0()) {
            l_line := l_tmpIn.readLine_0()
            l_tmpOut.write_3(l_line, 0, l_line.length_0())
            l_tmpOut.newLine_0()
        }
        l_tmpOut.flush_0()
    }
}


