; Generated Code Do Not Modify
; package views

class CustomUriTransformView extends JObject {
    static jinterfaces := " TransformInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_transformInfoInterface := JNull
    f_transformDocumentInterface := JNull
    f_NO_TYPE := 0

    initFields_CustomUriTransformView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        this.f_NO_TYPE := 0
    }
    jinit_CustomUriTransformView_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_CustomUriTransformView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.setTransformInfoInterface_1(l_transformInfoInterface)
        this.setTransformDocumentInterface_1(TransformDocumentFactory.getInstance_0())
        return this
    }
    getTypeId_0() {
        return this.f_NO_TYPE
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    setTransformInfoInterface_1(l_transformInfoInterface) {
        this.f_transformInfoInterface := l_transformInfoInterface
    }
    getTransformDocumentInterface_0() {
        return this.f_transformDocumentInterface
    }
    setTransformDocumentInterface_1(l_transformDocumentInterface) {
        this.f_transformDocumentInterface := l_transformDocumentInterface
    }
    toXmlDoc_0() {
        return this.f_transformDocumentInterface.getDoc_0()
    }
    getDoc_0() {
        l_document := this.getTransformInfoInterface_0().getDataDocument_0()
        l_dataNode := this.getTransformDocumentInterface_0().getDoc_0().importNode_2(l_document.getFirstChild_0(), true)
        if ((l_dataNode != JNull)) {
            this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(l_dataNode)
        }
        return this.getTransformDocumentInterface_0().getDoc_0()
    }
    view_0() {
        try {
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := TransformInfoCustomUriTransformer().jinit_TransformInfoCustomUriTransformer_2(this.f_abeClientInformation, this.getTransformInfoInterface_0()).translate_1(l_success)
            return l_result
        } catch Any as jcaughtN72059e {
            jcaughtN72059 := JR.caught(jcaughtN72059e)
            if (JR.instanceOf(jcaughtN72059, "Exception")) {
                l_e := jcaughtN72059
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72059
            }
        }
    }
}


