; Generated Code Do Not Modify
; package views

class HttpComponentView extends TransformInfoHttpComposite {
    static jinterfaces := " TransformInterface "
    f_logUtil := JNull
    f_abeClientInformation := JNull
    f_domNodeInterfaceVector := JNull
    f_transformDocumentInterface := JNull
    f_NO_TYPE := 0

    initFields_HttpComponentView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
        this.f_NO_TYPE := 0
    }
    jinit_HttpComponentView_1(l_transformInfoInterface) {
        this.jinit_TransformInfoHttpComposite_1(l_transformInfoInterface)
        this.initFields_HttpComponentView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_domNodeInterfaceVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.setTransformDocumentInterface_1(TransformHttpRequestDocumentFactory.getInstance_2(this.getPageContext_0(), this.getWeblisketSession_0()))
        return this
    }
    getTypeId_0() {
        return this.f_NO_TYPE
    }
    getTransformDocumentInterface_0() {
        return this.f_transformDocumentInterface
    }
    setTransformDocumentInterface_1(l_transformDocumentInterface) {
        this.f_transformDocumentInterface := l_transformDocumentInterface
    }
    addDomNodeInterface_1(l_domNodeInterface) {
        this.f_domNodeInterfaceVector.add_1(l_domNodeInterface)
    }
    toXmlDoc_0() {
        try {
            l_size := this.f_domNodeInterfaceVector.size_0()
            l_index := 0
            jforN72450 := true
            while ((jforN72450 ? (jforN72450 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_domNodeInterface := this.f_domNodeInterfaceVector.get_1(l_index)
                this.f_transformDocumentInterface.getBaseNode_0().appendChild_1(l_domNodeInterface.toXmlNode_1(this.f_transformDocumentInterface.getDoc_0()))
            }
            return this.getTransformDocumentInterface_0().getDoc_0()
        } catch Any as jcaughtN72393e {
            jcaughtN72393 := JR.caught(jcaughtN72393e)
            if (JR.instanceOf(jcaughtN72393, "Exception")) {
                l_e := jcaughtN72393
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlDoc()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72393
            }
        }
    }
    getDoc_0() {
        l_document := this.getTransformInfoInterface_0().getDataDocument_0()
        l_node := DomNodeHelper.getFirstChildElement_1(l_document)
        if ((l_node != JNull)) {
            l_dataNode := this.getTransformDocumentInterface_0().getDoc_0().importNode_2(l_node, true)
            if ((l_dataNode != JNull)) {
                this.getTransformDocumentInterface_0().getBaseNode_0().appendChild_1(l_dataNode)
            }
        }
        return this.getTransformDocumentInterface_0().getDoc_0()
    }
    view_0() {
        try {
            this.toXmlDoc_0()
            l_success := XmlDocumentHelper.toString_1(this.getDoc_0())
            l_result := BasicTransformer().jinit_BasicTransformer_2(this.f_abeClientInformation, this.getTransformInfoInterface_0()).translate_1(l_success)
            return l_result
        } catch Any as jcaughtN73228e {
            jcaughtN73228 := JR.caught(jcaughtN73228e)
            if (JR.instanceOf(jcaughtN73228, "Exception")) {
                l_e := jcaughtN73228
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73228
            }
        }
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


