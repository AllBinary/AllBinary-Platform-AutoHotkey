; Generated Code Do Not Modify
; package admin.taghelpers

class BasketHelper extends TagHelper {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull
    f_MAX := 0

    initFields_BasketHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_MAX := 200
    }
    jinit_BasketHelper_2(l_hashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_BasketHelper()
        this.f_propertiesHashMap := l_hashMap
        this.f_pageContext := l_pageContext
        l_storeName := this.f_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        }
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        return this
    }
    isBasketEmpty_0() {
        try {
            l_basket := this.f_weblisketSession.getOrder_0().getBasket_0()
            if ((l_basket.getNumberOfItems_0().intValue_0() <= 0)) {
                return true
            } else {
                return false
            }
        } catch Any as jcaughtN71095e {
            jcaughtN71095 := JR.caught(jcaughtN71095e)
            if (JR.instanceOf(jcaughtN71095, "Exception")) {
                l_e := jcaughtN71095
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isBasketEmpty()", l_e)
            }
            return true
            } else {
                throw jcaughtN71095
            }
        }
    }
}


