; Generated Code Do Not Modify
; package views.admin.inventory.listings

class ProductListingFactory extends JObject {

    initFields_ProductListingFactory() {
    }
    jinit_ProductListingFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ProductListingFactory()
        return this
    }
    static getInstance_1(l_searchRequest) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return ProductListing().jinit_ProductListing_1(l_searchRequest)
        } catch Any as jcaughtN70455e {
            jcaughtN70455 := JR.caught(jcaughtN70455e)
            if (JR.instanceOf(jcaughtN70455, "Exception")) {
                l_e := jcaughtN70455
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "ProductListingFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN70455
            }
        }
    }
}


