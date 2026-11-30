; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class HttpFilePermissions extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_file := JNull
    f_userRoles := JNull

    initFields_HttpFilePermissions() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_userRoles := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_HttpFilePermissions_1(l_fullPath) {
        this.jinit_JObject_0()
        this.initFields_HttpFilePermissions()
        this.f_file := AbFile.createAbFileFromAbPath_1(AbPath().jinit_AbPath_2(l_fullPath.toFileSystemString_0(), FileUploadData.getInstance_0().f_FILE))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
            this.f_logUtil.putF_3(("Loading Privileges: " . l_fullPath.toFileSystemString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        if (this.isFile_0()) {
            this.f_userRoles.add_1(BasicUserRoleFactory.getInstance_0().f_ADMINISTRATOR)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
            this.f_logUtil.putF_3(("User Roles: " . JR.str(this.f_userRoles)), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    isFile_0() {
        return this.f_file.isFile_0()
    }
    getUserRoles_0() {
        return this.f_userRoles
    }
}


