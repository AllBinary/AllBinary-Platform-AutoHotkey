; Generated Code Do Not Modify
; package views.admin.storefront

class StoreFrontComponent extends HttpStoreComponentView {
    f_logUtil := JNull
    f_newStoreFrontInterface := JNull

    initFields_StoreFrontComponent() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontComponent_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_StoreFrontComponent()
        this.f_newStoreFrontInterface := StoreFront().jinit_StoreFront_1(this.getPageContext_0().getRequest_0())
        if ((this.f_newStoreFrontInterface.getName_0() == JNull)) {
            this.f_newStoreFrontInterface.setName_1(this.getWeblisketSession_0().getStoreName_0())
        }
        return this
    }
    view_0() {
        try {
            return super.view_0()
        } catch Any as jcaughtN71122e {
            jcaughtN71122 := JR.caught(jcaughtN71122e)
            if (JR.instanceOf(jcaughtN71122, "Exception")) {
                l_e := jcaughtN71122
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71122
            }
        }
    }
}


