; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class FileUploadData extends JObject {
    f_FILE := JNull
    f_UPLOAD_TO_FILE_PATH := JNull
    f_FILE_DATA := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileUploadData")
            return
        FileUploadData.f_instance := FileUploadData().jinit_FileUploadData_0()
    }

    initFields_FileUploadData() {
        this.f_FILE := "download_file_permissions.xml"
        this.f_UPLOAD_TO_FILE_PATH := "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
        this.f_FILE_DATA := "FILE_UPLOAD_FILE_DATA"
    }

    jinit_FileUploadData_0() {
        this.jinit_JObject_0()
        this.initFields_FileUploadData()
        return this
    }
    static getInstance_0() {
        return FileUploadData.f_instance
    }
}


