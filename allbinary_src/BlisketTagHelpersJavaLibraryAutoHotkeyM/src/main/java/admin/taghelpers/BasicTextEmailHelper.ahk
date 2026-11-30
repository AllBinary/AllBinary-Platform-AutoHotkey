; Generated Code Do Not Modify
; package admin.taghelpers

class BasicTextEmailHelper extends TagHelper {
    f_abeClientInformation := JNull
    f_hashMap := JNull
    f_pageContext := JNull

    initFields_BasicTextEmailHelper() {
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_BasicTextEmailHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_BasicTextEmailHelper()
        this.f_pageContext := l_pageContext
        this.f_hashMap := l_hashMap
        return this
    }
    send_0() {
        l_adminEmailSubject := this.f_hashMap.get_1("Subject")
        l_adminEmailTextBody := this.f_hashMap.get_1("Body")
        l_adminBasicEmailInfo := AdminEmailInfo().jinit_AdminEmailInfo_2(l_adminEmailSubject, l_adminEmailTextBody)
        l_adminEmailInfo := EmailInfo().jinit_EmailInfo_1(l_adminBasicEmailInfo)
        l_adminUserEmailEventHandler := AdminUserEmailEventHandlerSingletons.getInstance_0().getInstance_2(this.f_abeClientInformation, UserEmailEventNameData.f_INSTALLER)
        l_adminUserEmailEventHandler.receiveEmailInfo_2(UserEmailEventNameData.f_INSTALLER, l_adminEmailInfo)
    }
}


