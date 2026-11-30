; Generated Code Do Not Modify
; package org.allbinary.logic.java

class FileExtensionData extends JObject {
    f_DOT_JAVA_SOURCE := JNull
    f_JAVA_SOURCE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileExtensionData")
            return
        FileExtensionData.f_instance := FileExtensionData().jinit_FileExtensionData_0()
    }

    initFields_FileExtensionData() {
        this.f_DOT_JAVA_SOURCE := ".java"
        this.f_JAVA_SOURCE := "java"
    }
    static getInstance_0() {
        return FileExtensionData.f_instance
    }
    jinit_FileExtensionData_0() {
        this.jinit_JObject_0()
        this.initFields_FileExtensionData()
        return this
    }
}


