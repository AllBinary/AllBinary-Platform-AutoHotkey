; Generated Code Do Not Modify
; package views.admin.customizers

class CustomizersView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_customizersVector := JNull

    initFields_CustomizersView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CustomizersView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_CustomizersView()
        this.f_customizersVector := TransformInfoEntityBuilder.getInstance_0().getNames_1(this.getWeblisketSession_0().getStoreName_0())
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(TransformTemplateCustomizersData.f_NAME)
            l_unsortedCustomizerViewVector := BasicArrayListD().jinit_BasicArrayListD_0()
            l_size := this.f_customizersVector.size_0()
            l_index := 0
            jforN73158 := true
            while ((jforN73158 ? (jforN73158 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_viewName := this.f_customizersVector.get_1(l_index)
                if (((((l_viewName.indexOf_1(CustomizerTransformInfoData.f_NAME) > 0) && (l_viewName.indexOf_1(GLOBALS2.f_EDIT) > 0)) && (l_viewName.indexOf_1(BodyData.getInstance_0().f_VIEWNAMEKEY) > 0)) && (l_viewName.indexOf_1(TitleData.getInstance_0().f_VIEWNAMEKEY) > 0))) {
                    l_unsortedCustomizerViewVector.add_1(l_viewName)
                }
            }
            l_objectArray := l_unsortedCustomizerViewVector.toArray_0()
            Arrays.sort_2(l_objectArray, StringComparator().jinit_StringComparator_0())
            l_index := 0
            jforN73680 := true
            while ((jforN73680 ? (jforN73680 := false, true) : (l_index++, true)) && ((l_index < l_objectArray.Length))) {
                l_viewName := l_objectArray[l_index + 1]
                l_viewNameNode := ModDomHelper.createNameValueNodes_4(l_document, TransformTemplateCustomizerData.f_NAME, l_viewName, TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(l_viewName, this.getWeblisketSession_0().getStoreName_0()))
                l_node.appendChild_1(l_viewNameNode)
            }
            return l_node
        } catch Any as jcaughtN72986e {
            jcaughtN72986 := JR.caught(jcaughtN72986e)
            if (JR.instanceOf(jcaughtN72986, "Exception")) {
                l_e := jcaughtN72986
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72986
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN74294e {
            jcaughtN74294 := JR.caught(jcaughtN74294e)
            if (JR.instanceOf(jcaughtN74294, "Exception")) {
                l_e := jcaughtN74294
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74294
            }
        }
    }
}


