; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.css

class CssCustomizerView extends HttpStoreComponentView {
    f_logUtil := JNull
    f_styleValidationInterface := JNull

    initFields_CssCustomizerView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CssCustomizerView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_CssCustomizerView()
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_styleValidationInterface)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN69805e {
            jcaughtN69805 := JR.caught(jcaughtN69805e)
            if (JR.instanceOf(jcaughtN69805, "Exception")) {
                l_e := jcaughtN69805
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69805
            }
        }
    }
}


