; Generated Code Do Not Modify
; package taghelpers

class ViewHelper extends JObject {
    static jinterfaces := " TransformInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_componentInterface := JNull
    f_NO_TYPE := 0

    initFields_ViewHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        this.f_NO_TYPE := 0
    }
    jinit_ViewHelper_2(l_hashMap, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_ViewHelper()
        this.f_componentInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_hashMap, l_pageContext)
        return this
    }
    getTypeId_0() {
        return this.f_NO_TYPE
    }
    view_0() {
        try {
            return this.f_componentInterface.view_0()
        } catch Any as jcaughtN70738e {
            jcaughtN70738 := JR.caught(jcaughtN70738e)
            if (JR.instanceOf(jcaughtN70738, "Exception")) {
                l_e := jcaughtN70738
            l_error := "Failed to View: "
            if ((this.f_componentInterface != JNull)) {
                l_error := (JR.str(l_error) . JR.getClass(this.f_componentInterface).getName_0())
            } else {
                l_error := (JR.str(l_error) . "Unknown")
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70738
            }
        }
    }
    toXmlDoc_0() {
        try {
            throw JR.throwable(Exception().jinit_Exception_1(("Hmm: " . JR.str(this.f_componentInterface.getTransformDocumentInterface_0().getDoc_0()))))
        } catch Any as jcaughtN71098e {
            jcaughtN71098 := JR.caught(jcaughtN71098e)
            if (JR.instanceOf(jcaughtN71098, "Exception")) {
                l_e := jcaughtN71098
            l_error := "Failed to View: "
            if ((this.f_componentInterface != JNull)) {
                l_error := (JR.str(l_error) . JR.getClass(this.f_componentInterface).getName_0())
            } else {
                l_error := (JR.str(l_error) . "Unknown")
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71098
            }
        }
    }
    getViewObject_0() {
        return this.f_componentInterface
    }
    getTransformInfoInterface_0() {
        return this.f_componentInterface.getTransformInfoInterface_0()
    }
    getTransformDocumentInterface_0() {
        return JNull
    }
    setTransformDocumentInterface_1(l_viewDocumentInterface) {
        return
    }
}


