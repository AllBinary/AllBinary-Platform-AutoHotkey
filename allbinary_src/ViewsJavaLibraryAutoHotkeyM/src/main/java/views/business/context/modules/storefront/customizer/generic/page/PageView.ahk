; Generated Code Do Not Modify
; package views.business.context.modules.storefront.customizer.generic.page

class PageView extends HttpStoreComponentView {
    f_logUtil := JNull

    initFields_PageView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PageView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_PageView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    view_0() {
        try {
            return super.view_0()
        } catch Any as jcaughtN69650e {
            jcaughtN69650 := JR.caught(jcaughtN69650e)
            if (JR.instanceOf(jcaughtN69650, "Exception")) {
                l_e := jcaughtN69650
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN69650
            }
        }
    }
}


