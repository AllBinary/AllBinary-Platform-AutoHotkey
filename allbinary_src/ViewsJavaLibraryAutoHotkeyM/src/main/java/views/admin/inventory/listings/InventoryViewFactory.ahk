; Generated Code Do Not Modify
; package views.admin.inventory.listings

class InventoryViewFactory extends JObject {

    initFields_InventoryViewFactory() {
    }
    jinit_InventoryViewFactory_0() {
        this.jinit_JObject_0()
        this.initFields_InventoryViewFactory()
        return this
    }
    static getInstance_1(l_searchRequest) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return InventorySearch().jinit_InventorySearch_1(l_searchRequest)
        } catch Any as jcaughtN69570e {
            jcaughtN69570 := JR.caught(jcaughtN69570e)
            if (JR.instanceOf(jcaughtN69570, "Exception")) {
                l_e := jcaughtN69570
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "InventoryViewFactory", "getInstance(SearchRequest)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN69570
            }
        }
    }
}


