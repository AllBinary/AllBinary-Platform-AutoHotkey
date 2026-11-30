; Generated Code Do Not Modify
; package views.business.context.modules.storefront.generator

class PreviewGeneratorStoreFrontContextView extends GeneratorStoreFrontContextView {
    f_logUtil := JNull

    initFields_PreviewGeneratorStoreFrontContextView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PreviewGeneratorStoreFrontContextView_1(l_transformInfoInterface) {
        this.jinit_GeneratorStoreFrontContextView_1(l_transformInfoInterface)
        this.initFields_PreviewGeneratorStoreFrontContextView()
        return this
    }
    view_0() {
        try {
            l_httpTransformInfoInterface := this.getTransformInfoInterface_0()
            l_httpTransformInfoInterface.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().f_PARTIAL, (CommonSeps.getInstance_0().f_SPACE . TransformInfosData.getInstance_0().f_PREVIEW))
            return this.view_1(TransformInfosData.getInstance_0().f_PREVIEW)
        } catch Any as jcaughtN69806e {
            jcaughtN69806 := JR.caught(jcaughtN69806e)
            if (JR.instanceOf(jcaughtN69806, "Exception")) {
                l_e := jcaughtN69806
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69806
            }
        }
    }
}


