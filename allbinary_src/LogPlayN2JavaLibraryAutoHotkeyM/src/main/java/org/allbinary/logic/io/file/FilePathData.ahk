; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FilePathData extends JObject {
    f_SEPARATORCHAR := 0
    f_PATH_START := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FilePathData")
            return
        FilePathData.f_instance := FilePathData().jinit_FilePathData_0()
    }

    initFields_FilePathData() {
        this.f_SEPARATORCHAR := 92
        this.f_PATH_START := "\\"
    }
    static getInstance_0() {
        return FilePathData.f_instance
    }
    jinit_FilePathData_0() {
        this.jinit_JObject_0()
        this.initFields_FilePathData()
        return this
    }
}


