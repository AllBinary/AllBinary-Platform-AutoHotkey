; Generated Code Do Not Modify
; package org.allbinary.logic.io

class AbFileInputStream extends InputStream {
    f_fileInputStream := JNull

    initFields_AbFileInputStream() {
    }
    jinit_AbFileInputStream_1(l_fileInputStream) {
        this.jinit_InputStream_0()
        this.initFields_AbFileInputStream()
        this.f_fileInputStream := l_fileInputStream
        return this
    }
    mark_1(l_readlimit) {
        this.f_fileInputStream.mark_1(l_readlimit)
    }
    markSupported_0() {
        return this.f_fileInputStream.markSupported_0()
    }
    reset_0() {
        this.f_fileInputStream.reset_0()
    }
    available_0() {
        return this.f_fileInputStream.available_0()
    }
    close_0() {
        this.f_fileInputStream.close_0()
    }
    getChannel_0() {
        return this.f_fileInputStream.getChannel_0()
    }
    read_0() {
        return this.f_fileInputStream.read_0()
    }
    read_1(l_b) {
        return this.f_fileInputStream.read_1(l_b)
    }
    read_3(l_buffer, l_offset, l_count) {
        return this.f_fileInputStream.read_3(l_buffer, l_offset, l_count)
    }
    skip_1(l_n) {
        return this.f_fileInputStream.skip_1(l_n)
    }
}


