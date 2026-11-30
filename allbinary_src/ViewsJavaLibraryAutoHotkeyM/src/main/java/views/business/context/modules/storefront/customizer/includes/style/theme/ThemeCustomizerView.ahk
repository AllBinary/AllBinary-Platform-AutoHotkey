; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.includes.style.theme

class ThemeCustomizerView extends HttpStoreComponentView {
    f_logUtil := JNull
    f_validationInterface := JNull

    initFields_ThemeCustomizerView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ThemeCustomizerView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_ThemeCustomizerView()
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_validationInterface)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN69796e {
            jcaughtN69796 := JR.caught(jcaughtN69796e)
            if (JR.instanceOf(jcaughtN69796, "Exception")) {
                l_e := jcaughtN69796
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69796
            }
        }
    }
}


