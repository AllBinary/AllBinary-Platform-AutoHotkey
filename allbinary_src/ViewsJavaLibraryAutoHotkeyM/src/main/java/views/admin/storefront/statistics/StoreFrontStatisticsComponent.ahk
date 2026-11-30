; Generated Code Do Not Modify
; package views.admin.storefront.statistics

class StoreFrontStatisticsComponent extends HttpStoreComponentView {
    f_logUtil := JNull
    f_newStoreFrontInterface := JNull
    f_domNodeInterface := JNull

    initFields_StoreFrontStatisticsComponent() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreFrontStatisticsComponent_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_StoreFrontStatisticsComponent()
        this.f_newStoreFrontInterface := StoreFrontFactory.getInstance_1(l_transformInfoInterface.getStoreName_0())
        this.f_domNodeInterface := RealTimeStoreFrontStatisticsView().jinit_RealTimeStoreFrontStatisticsView_2(RealTimeStoreFrontStatistics().jinit_RealTimeStoreFrontStatistics_1(this.f_newStoreFrontInterface), this.getWeblisketSession_0().getRole_0())
        return this
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this.f_domNodeInterface)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN71413e {
            jcaughtN71413 := JR.caught(jcaughtN71413e)
            if (JR.instanceOf(jcaughtN71413, "Exception")) {
                l_e := jcaughtN71413
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71413
            }
        }
    }
}


