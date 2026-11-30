; Generated Code Do Not Modify
; package org.allbinary.logic.io

class AbFileOutputStream extends OutputStream {
    f_fileOutputStream := JNull

    initFields_AbFileOutputStream() {
    }
    static createFromAbFile_1(l_file) {
        return AbFileOutputStream().jinit_AbFileOutputStream_1(FileOutputStream().jinit_FileOutputStream_1(AbFileNativeUtil.get_1(l_file)))
    }
    static createFromAbFileAppend_2(l_file, l_append) {
        return AbFileOutputStream().jinit_AbFileOutputStream_1(FileOutputStream().jinit_FileOutputStream_1(l_file.getPath_0()))
    }
    static createFromFilePath_1(l_name) {
        return AbFileOutputStream().jinit_AbFileOutputStream_1(FileOutputStream().jinit_FileOutputStream_1(l_name))
    }
    static createFromFilePathAppend_2(l_name, l_append) {
        return AbFileOutputStream().jinit_AbFileOutputStream_1(FileOutputStream().jinit_FileOutputStream_1(l_name))
    }
    jinit_AbFileOutputStream_1(l_fileOutputStream) {
        this.jinit_OutputStream_0()
        this.initFields_AbFileOutputStream()
        this.f_fileOutputStream := l_fileOutputStream
        return this
    }
    close_0() {
        this.f_fileOutputStream.close_0()
    }
    getChannel_0() {
        return this.f_fileOutputStream.getChannel_0()
    }
    write_1_byteA(l_buffer) {
        this.f_fileOutputStream.write_1(l_buffer)
    }
    write_3(l_buffer, l_offset, l_count) {
        this.f_fileOutputStream.write_3(l_buffer, l_offset, l_count)
    }
    write_1_int(l_b) {
        this.f_fileOutputStream.write_1(l_b)
    }
    write_1(a1) {
        if (JR.isInt(a1))
            return this.write_1_int(a1)
        if (JR.isArr(a1))
            return this.write_1_byteA(a1)
        return this.write_1_int(a1)
    }
}


