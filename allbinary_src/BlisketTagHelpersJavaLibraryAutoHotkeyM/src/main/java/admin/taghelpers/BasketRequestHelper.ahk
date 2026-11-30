; Generated Code Do Not Modify
; package admin.taghelpers

class BasketRequestHelper extends TagHelper {
    f_logUtil := JNull
    f_basicItemData := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull
    f_request := JNull
    f_id := JNull
    f_num := JNull
    f_MAX := 0

    initFields_BasketRequestHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_basicItemData := BasicItemData.getInstance_0()
        this.f_MAX := 200
    }
    jinit_BasketRequestHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_BasketRequestHelper()
        this.f_propertiesHashMap := l_propertiesHashMap
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        l_storeName := l_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((l_storeName != JNull)) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        } else {
            this.f_storeFrontInterface := StoreFront().jinit_StoreFront_0()
        }
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_propertiesHashMap, l_pageContext)
        this.getFormData_0()
        return this
    }
    getFormData_0() {
        this.f_id := this.f_request.getParameter_1(this.f_basicItemData.f_ID)
        this.f_num := this.f_request.getParameter_1(BasketData.f_ITEMTOTALINBASKET)
    }
    addItemToBasket_0() {
        try {
            if (((this.f_id != JNull) && (this.f_num != JNull))) {
                l_basket := this.f_weblisketSession.getOrder_0().getBasket_0()
                if ((InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.f_id) == JNull)) {
                    return false
                }
                l_basket.addItem_2(this.f_id, this.f_num)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfully added item to Basket", this, "addItemToBasket()")
            }
            return true
        } catch Any as jcaughtN73014e {
            jcaughtN73014 := JR.caught(jcaughtN73014e)
            if (JR.instanceOf(jcaughtN73014, "Exception")) {
                l_e := jcaughtN73014
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "addItemToBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN73014
            }
        }
    }
    removeItemFromBasket_0() {
        try {
            if ((this.f_id != JNull)) {
                l_basket := this.f_weblisketSession.getOrder_0().getBasket_0()
                l_basket.removeItem_1(this.f_id)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfully removed item from Basket", this, "removeItemFromBasket()")
            }
            return true
        } catch Any as jcaughtN73583e {
            jcaughtN73583 := JR.caught(jcaughtN73583e)
            if (JR.instanceOf(jcaughtN73583, "Exception")) {
                l_e := jcaughtN73583
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removeItemFromBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN73583
            }
        }
    }
    adjustBasket_0() {
        try {
            l_basket := this.f_weblisketSession.getOrder_0().getBasket_0()
            if (((this.f_id != JNull) && (this.f_num != JNull))) {
                l_basket.adjustItem_2(this.f_id, this.f_num)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3("Successfull Adjusted Basket", this, "adjustBasket()")
            }
            return true
        } catch Any as jcaughtN74035e {
            jcaughtN74035 := JR.caught(jcaughtN74035e)
            if (JR.instanceOf(jcaughtN74035, "Exception")) {
                l_e := jcaughtN74035
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "adjustBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN74035
            }
        }
    }
}


