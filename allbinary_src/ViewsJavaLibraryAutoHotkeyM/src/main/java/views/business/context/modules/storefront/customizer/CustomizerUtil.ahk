; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer

class CustomizerUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CustomizerUtil")
            return
        CustomizerUtil.f_instance := CustomizerUtil().jinit_CustomizerUtil_0()
    }

    initFields_CustomizerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return CustomizerUtil.f_instance
    }
    jinit_CustomizerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_CustomizerUtil()
        return this
    }
    getTransformInfoInterfaceToCustomize_2(l_customizerTransformInfoInterface, l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_customizerTransformInfoInterface.getName_0()), this, "getTransformInfoInterfaceToCustomize()")
        }
        l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
        l_viewName := l_transformInfoInterface.getName_0()
        l_httpTransformInfoInterface := l_customizerTransformInfoInterface
        l_customizedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewName, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
        return l_customizedTransformInfoInterface
    }
    getTransformInfoObjectConfigComponentNodesToCustomize_2(l_customizerTransformInfoInterface, l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_customizerTransformInfoInterface.getName_0()), this, "getTransformInfoObjectConfigComponentNodesToCustomize()")
        }
        l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
        l_viewName := l_transformInfoInterface.getName_0()
        l_httpTransformInfoInterface := l_customizerTransformInfoInterface
        l_customizedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewName, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
        return this.getTransformInfoObjectConfigComponentNodes_1(l_customizedTransformInfoInterface)
    }
    getTransformInfoObjectConfigComponentNodes_1(l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "getTransformInfoObjectConfigComponentNodes()")
        }
        l_transformInfoObjectConfigInterface := l_transformInfoInterface.getObjectConfigInterface_0()
        return l_transformInfoObjectConfigInterface.getTransforms_0()
    }
    getTransformInfoObjectConfigGroupComponentNodes_1(l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "getTransformInfoObjectConfigComponentNodes()")
        }
        l_transformInfoObjectConfigInterface := l_transformInfoInterface.getObjectConfigInterface_0()
        return l_transformInfoObjectConfigInterface.getGroupTransforms_0()
    }
    insert_2(l_transformInfoInterface, l_domNodeInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "insert()")
        }
        l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
        l_allViewsToBeModified := this.getTransformInfoObjectConfigGroupComponentNodes_1(l_transformInfoInterface)
        l_document := DomDocumentHelper.create_0()
        l_document.appendChild_1(l_domNodeInterface.toXmlNode_1(l_document))
        l_documentString := XmlDocumentHelper.toString_1(l_document)
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_stringBuffer.append_1("Total Views For Modification: ")
            l_stringBuffer.appendint_1(l_allViewsToBeModified.size_0())
            l_stringBuffer.append_1(" New Xml/Data: ")
            l_stringBuffer.append_1(l_documentString)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
        }
        l_transformInfoInterface.setData_1(l_documentString)
        l_size := l_allViewsToBeModified.size_0()
        l_index := 0
        jforN75563 := true
        while ((jforN75563 ? (jforN75563 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_transformInfo := l_allViewsToBeModified.get_1(l_index)
            l_viewNameOfViewToBeModified := l_transformInfo.getName_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(l_transformInfoInterface.getName_0())
                l_stringBuffer.append_1(" is modifying view: ")
                l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
            }
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_specifiedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewNameOfViewToBeModified, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
            if ((l_specifiedTransformInfoInterface == JNull)) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1(l_transformInfoInterface.getName_0())
                    l_stringBuffer.append_1(" is unable to add data to view: ")
                    l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                    l_stringBuffer.append_1(" since it does not exist")
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
                }
            } else {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(((l_transformInfoInterface.getName_0() . " is adding data to view: ") . l_viewNameOfViewToBeModified), this, "insert()")
                }
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1(l_viewNameOfViewToBeModified)
                    l_stringBuffer.append_1(" is changing data in ")
                    l_stringBuffer.append_1(l_specifiedTransformInfoInterface.getDataFilePath_0().toString_0())
                    l_stringBuffer.append_1(" to the following data:`n")
                    l_stringBuffer.append_1(l_documentString)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "insert()")
                }
                this.write_2(l_specifiedTransformInfoInterface, l_documentString)
            }
        }
    }
    write_2(l_specifiedTransformInfoInterface, l_documentString) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_specifiedTransformInfoInterface.getName_0()), this, "write()")
        }
        l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
        l_specifiedTransformInfoInterface.setData_1(l_documentString)
        l_transformInfoEntityInterface.update_1(l_specifiedTransformInfoInterface.toHashMap_0())
    }
    getViewDataForComponentsInObjectConfig_1(l_transformInfoInterface) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "getViewDataForComponentsInObjectConfig()")
        }
        l_transformInfoObjectConfigInterface := l_transformInfoInterface.getObjectConfigInterface_0()
        l_allViewsToBeModified := l_transformInfoObjectConfigInterface.getGroupTransforms_0()
        l_transformInfoEntityInterface := TransformInfoEntityBuilder.getInstance_0()
        l_size := l_allViewsToBeModified.size_0()
        l_index := 0
        jforN77622 := true
        while ((jforN77622 ? (jforN77622 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_nextTransformInfoInterface := l_allViewsToBeModified.get_1(l_index)
            l_viewNameOfViewToBeModified := l_nextTransformInfoInterface.getName_0()
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_specifiedTransformInfoInterface := l_transformInfoEntityInterface.get_3(l_viewNameOfViewToBeModified, l_httpTransformInfoInterface.getPropertiesHashMap_0(), l_httpTransformInfoInterface.getPageContext_0())
            return l_specifiedTransformInfoInterface.getDataDocument_0()
        }
        throw JR.throwable(Exception().jinit_Exception_1("No Components Specified in ObjectConfig"))
    }
}


