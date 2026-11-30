; Generated Code Do Not Modify
; package views.business.context

class RootContextView extends HttpStoreComponentView {
    static jinterfaces := " TransformTemplateInterface "
    f_logUtil := JNull

    initFields_RootContextView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_RootContextView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_RootContextView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, "RootContextView()")
        }
        return this
    }
    view_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("View Name: " . this.getTransformInfoInterface_0().getName_0()), this, "view()")
            }
            l_viewName := this.getName_0()
            l_componentInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_viewName, this.getTransformInfoInterface_0())
            return l_componentInterface.view_0()
        } catch Any as jcaughtN70889e {
            jcaughtN70889 := JR.caught(jcaughtN70889e)
            if (JR.instanceOf(jcaughtN70889, "Exception")) {
                l_e := jcaughtN70889
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70889
            }
        }
    }
    getName_0() {
        try {
            l_objectConfig := NoTemplateTransformInfoObjectConfig().jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
            l_componentsVector := l_objectConfig.getTransforms_0()
            if ((l_componentsVector.size_0() == 0)) {
                throw JR.throwable(Exception().jinit_Exception_1("Template View Not Set - No Components"))
            }
            if ((l_componentsVector.size_0() > 1)) {
                throw JR.throwable(Exception().jinit_Exception_1(("To Many Root Template Views: " . JR.str(l_componentsVector.size_0()))))
            }
            l_transformInfoInterface := l_componentsVector.get_1(0)
            l_viewName := l_transformInfoInterface.getName_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Root Template With View Name: " . l_viewName), this, "getName()")
            }
            if (StringValidationUtil.getInstance_0().isEmpty_1(l_viewName)) {
                throw JR.throwable(Exception().jinit_Exception_1("Template View Not Set - No View Name"))
            }
            return l_viewName
        } catch Any as jcaughtN71376e {
            jcaughtN71376 := JR.caught(jcaughtN71376e)
            if (JR.instanceOf(jcaughtN71376, "Exception")) {
                l_e := jcaughtN71376
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getName()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71376
            }
        }
    }
}


