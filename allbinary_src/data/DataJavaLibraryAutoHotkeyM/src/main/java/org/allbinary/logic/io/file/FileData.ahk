; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileData extends JObject {
    f_NAME := JNull
    f_ISFILE := JNull
    f_ISDIRECTORY := JNull
    f_ISHIDDEN := JNull
    f_ISABSOLUTE := JNull
    f_ROOT_NAME := JNull
    f_PATH := JNull
    f_ABSOLUTE_PATH := JNull
    f_CANONICAL_PATH := JNull
    f_PARENT := JNull
    f_MINLEN := 0
    f_MAXLEN := 0
    f_MAXIMAGEFILESIZE := 0
    f_MINIMAGEFILESIZE := 0
    f_MAXDOWNLOADABLEFILESIZE := 0
    f_MINDOWNLOADABLEFILESIZE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileData")
            return
        FileData.f_instance := FileData().jinit_FileData_0()
    }

    initFields_FileData() {
        this.f_NAME := "FILE_NAME"
        this.f_ISFILE := "FILE_ISFILE"
        this.f_ISDIRECTORY := "FILE_ISDIRECTORY"
        this.f_ISHIDDEN := "FILE_ISHIDDEN"
        this.f_ISABSOLUTE := "FILE_ISABSOLUTE"
        this.f_ROOT_NAME := "FILE_ROOT_NAME"
        this.f_PATH := "FILE_PATH"
        this.f_ABSOLUTE_PATH := "FILE_ABSOLUTE_PATH"
        this.f_CANONICAL_PATH := "FILE_CANONICAL_PATH"
        this.f_PARENT := "FILE_PARENT"
        this.f_MINLEN := 1
        this.f_MAXLEN := 120
        this.f_MAXIMAGEFILESIZE := 1048576
        this.f_MINIMAGEFILESIZE := 32
        this.f_MAXDOWNLOADABLEFILESIZE := JR.i32(1048576 * 20)
        this.f_MINDOWNLOADABLEFILESIZE := 1
    }
    static getInstance_0() {
        return FileData.f_instance
    }
    jinit_FileData_0() {
        this.jinit_JObject_0()
        this.initFields_FileData()
        return this
    }
}


