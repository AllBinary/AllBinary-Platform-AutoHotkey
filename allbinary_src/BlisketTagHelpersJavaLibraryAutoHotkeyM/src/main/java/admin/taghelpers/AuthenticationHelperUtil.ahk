; Generated Code Do Not Modify
; package admin.taghelpers

class AuthenticationHelperUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AuthenticationHelperUtil")
            return
        AuthenticationHelperUtil.f_instance := AuthenticationHelperUtil().jinit_AuthenticationHelperUtil_0()
    }

    initFields_AuthenticationHelperUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_AuthenticationHelperUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AuthenticationHelperUtil()
        return this
    }
    static getInstance_0() {
        return AuthenticationHelperUtil.f_instance
    }
    isAuthorized_2(l_authenticationHelper, l_filePath) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START . l_filePath), this, "isAuthorized()")
        }
        l_endIndex := HttpRequestUtil.getInstance_0().getLastSeparatorIndex_1(l_filePath)
        l_fullPath := AbPath().jinit_AbPath_2((URLGLOBALS.getWebappPath_0() . l_filePath.substring_2(0, l_endIndex)), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_downloadFilePermissions := HttpFilePermissions().jinit_HttpFilePermissions_1(l_fullPath)
        l_userRoles := l_downloadFilePermissions.getUserRoles_0()
        l_userRole := l_authenticationHelper.getRole_0()
        l_basicUserRole := l_userRole.getBasicUserRole_0()
        if (l_userRoles.contains_1(l_basicUserRole)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("Authorized", this, "isAuthorized()")
            }
            return true
        } else {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Not Authorized: " . l_basicUserRole.toString_0()), this, "isAuthorized()")
            }
            return false
        }
    }
}


