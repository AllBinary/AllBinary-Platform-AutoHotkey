; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class HttpFilePermissionsUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HttpFilePermissionsUtil")
            return
        HttpFilePermissionsUtil.f_instance := HttpFilePermissionsUtil().jinit_HttpFilePermissionsUtil_0()
    }

    initFields_HttpFilePermissionsUtil() {
    }

    jinit_HttpFilePermissionsUtil_0() {
        this.jinit_JObject_0()
        this.initFields_HttpFilePermissionsUtil()
        return this
    }
    static getInstance_0() {
        return HttpFilePermissionsUtil.f_instance
    }
    create_1(l_path) {
        l_file := AbFile.createAbFileFromAbPath_1(l_path)
        if ((!l_file.isFile_0())) {
            l_file.createNewFile_0()
        }
    }
}


