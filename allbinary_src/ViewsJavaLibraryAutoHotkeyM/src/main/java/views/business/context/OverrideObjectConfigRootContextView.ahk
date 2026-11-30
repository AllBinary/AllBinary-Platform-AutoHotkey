; Generated Code Do Not Modify
; package views.business.context

class OverrideObjectConfigRootContextView extends HttpStoreComponentView {
    f_logUtil := JNull

    initFields_OverrideObjectConfigRootContextView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OverrideObjectConfigRootContextView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_OverrideObjectConfigRootContextView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "OverrideObjectRootContextView()")
        }
        return this
    }
    view_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("View Name: " . this.getTransformInfoInterface_0().getName_0()), this, "view()")
            }
            l_rootTransformInfoInterface := TransformInfoHttp().jinit_TransformInfoHttp_1(this.getTransformInfoInterface_0())
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.getTransformInfoInterface_0().getStoreName_0())
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_nameStart := l_stringBuffer.toString_0()
            if ((this.getTransformInfoInterface_0().getName_0().indexOf_1(GeneratorTransformInfoData.f_NAME) > 0)) {
                l_rootTransformInfoInterface.setName_1((l_nameStart . GeneratorTransformInfoData.f_NAME))
            } else if ((this.getTransformInfoInterface_0().getName_0().indexOf_1(RootTransformInfoData.f_NAME) > 0)) {
                l_rootTransformInfoInterface.setName_1((l_nameStart . RootTransformInfoData.f_NAME))
            } else {
                throw JR.throwable(Exception().jinit_Exception_1("Override Currently Not Supported"))
            }
            l_overrideObjectConfigDocument := this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Retrieved OverrideObjectConfig: " . XmlDocumentHelper.toString_1(l_overrideObjectConfigDocument)), this, "view()")
            }
            l_transformFactory := TransformFactory.getInstance_0()
            l_rootComponentInterface := l_transformFactory.getInstance_3(this.f_abeClientInformation, l_rootTransformInfoInterface.getName_0(), l_rootTransformInfoInterface)
            l_transformTemplateInterface := l_rootComponentInterface
            l_componentInterface := l_transformFactory.getInstance_3(this.f_abeClientInformation, l_transformTemplateInterface.getName_0(), l_rootComponentInterface.getTransformInfoInterface_0())
            l_transformInfoObjectConfigInterface := TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_componentInterface.getTransformInfoInterface_0(), l_overrideObjectConfigDocument)
            l_componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(l_transformInfoObjectConfigInterface)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Set OverrideObjectConfig: " . l_componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0().toString_0()), this, "view()")
            }
            return l_componentInterface.view_0()
        } catch Any as jcaughtN71134e {
            jcaughtN71134 := JR.caught(jcaughtN71134e)
            if (JR.instanceOf(jcaughtN71134, "Exception")) {
                l_e := jcaughtN71134
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71134
            }
        }
    }
}


