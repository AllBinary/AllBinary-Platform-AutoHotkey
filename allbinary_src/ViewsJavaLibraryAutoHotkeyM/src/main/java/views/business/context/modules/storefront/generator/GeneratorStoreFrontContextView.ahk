; Generated Code Do Not Modify
; package views.business.context.modules.storefront.generator

class GeneratorStoreFrontContextView extends HttpStoreComponentView {
    f_logUtil := JNull

    initFields_GeneratorStoreFrontContextView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GeneratorStoreFrontContextView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_GeneratorStoreFrontContextView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    view_1(l_group) {
        l_result := TransformsGeneratorUtil.getInstance_0().generateComponentsFromObjectConfig_3(this.f_abeClientInformation, this.getTransformInfoInterface_0(), l_group)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPEXTRAOUTPUT)) {
            return l_result
        } else {
            return StringUtil.getInstance_0().f_EMPTY_STRING
        }
    }
    view_0() {
        try {
            return this.view_1(TransformInfosData.getInstance_0().f_ALL)
        } catch Any as jcaughtN70187e {
            jcaughtN70187 := JR.caught(jcaughtN70187e)
            if (JR.instanceOf(jcaughtN70187, "Exception")) {
                l_e := jcaughtN70187
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70187
            }
        }
    }
}


