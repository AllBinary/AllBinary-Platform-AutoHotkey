; Generated Code Do Not Modify
; package admin.tags

class BasketTag extends CustomTagSupport {
    f_logUtil := JNull
    f_command := JNull
    f_storeName := JNull
    f_propertiesHashMap := JNull

    initFields_BasketTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasketTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_BasketTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    isBasketEmpty_0() {
        try {
            l_anyType := BasketHelperFactory().jinit_BasketHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("isBasketEmpty", JNull)
            l_emptyBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_emptyBoolean.booleanValue_0()
        } catch Any as jcaughtN70781e {
            jcaughtN70781 := JR.caught(jcaughtN70781e)
            if (JR.instanceOf(jcaughtN70781, "LicensingException")) {
                l_e := jcaughtN70781
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70781, "Exception")) {
                l_e := jcaughtN70781
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "isBasketEmpty()", l_e)
            }
            return true
            } else {
                throw jcaughtN70781
            }
        }
    }
    addItemToBasket_0() {
        try {
            l_anyType := BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("addItemToBasket", JNull)
            l_emptyBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_emptyBoolean.booleanValue_0()
        } catch Any as jcaughtN71253e {
            jcaughtN71253 := JR.caught(jcaughtN71253e)
            if (JR.instanceOf(jcaughtN71253, "LicensingException")) {
                l_e := jcaughtN71253
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71253, "Exception")) {
                l_e := jcaughtN71253
            l_error := "Failed to add item from Basket"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "addItemToBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN71253
            }
        }
    }
    removeItemFromBasket_0() {
        try {
            l_anyType := BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("removeItemFromBasket", JNull)
            l_emptyBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_emptyBoolean.booleanValue_0()
        } catch Any as jcaughtN71756e {
            jcaughtN71756 := JR.caught(jcaughtN71756e)
            if (JR.instanceOf(jcaughtN71756, "LicensingException")) {
                l_e := jcaughtN71756
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN71756, "Exception")) {
                l_e := jcaughtN71756
            l_error := "Failed to remove item from Basket"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "removeItemFromBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN71756
            }
        }
    }
    adjustBasket_0() {
        try {
            l_anyType := BasketRequestHelperFactory().jinit_BasketRequestHelperFactory_0().getInstance_2(this.f_propertiesHashMap, this.f_pageContext)
            l_method := JR.getClass(l_anyType).getMethod_2("adjustBasket", JNull)
            l_emptyBoolean := l_method.invoke_2(l_anyType, JNull)
            return l_emptyBoolean.booleanValue_0()
        } catch Any as jcaughtN72259e {
            jcaughtN72259 := JR.caught(jcaughtN72259e)
            if (JR.instanceOf(jcaughtN72259, "LicensingException")) {
                l_e := jcaughtN72259
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN72259, "Exception")) {
                l_e := jcaughtN72259
            l_error := "Failed to Adjust Basket"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "adjustBasket()", l_e)
            }
            return false
            } else {
                throw jcaughtN72259
            }
        }
    }
    doStartTag_0() {
        try {
            if ((this.f_command != JNull)) {
                this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
                this.f_propertiesHashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
                if ((this.f_command.compareTo_1(BasketData.f_INSERT) == 0)) {
                    if ((!this.addItemToBasket_0())) {
                        this.f_pageContext.getOut_0().println_1("Item is not currently being sold.<p/>")
                    }
                } else if ((this.f_command.compareTo_1(BasketData.f_DELETE) == 0)) {
                    this.removeItemFromBasket_0()
                } else if ((this.f_command.compareTo_1(BasketData.f_ADJUST) == 0)) {
                    this.adjustBasket_0()
                } else if ((this.f_command.compareTo_1(BasketData.f_ISEMPTY) == 0)) {
                    if (this.isBasketEmpty_0()) {
                        return this.f_EVAL_BODY_INCLUDE
                    } else {
                        return JR.getStatic(BasketTag, "f_SKIP_BODY")
                    }
                }
            }
            return JR.getStatic(BasketTag, "f_SKIP_BODY")
        } catch Any as jcaughtN72762e {
            jcaughtN72762 := JR.caught(jcaughtN72762e)
            if (JR.instanceOf(jcaughtN72762, "LicensingException")) {
                l_e := jcaughtN72762
            AbResponseHandler.sendJspTagLicensingRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BasketTag, "f_SKIP_BODY")
            } else if (JR.instanceOf(jcaughtN72762, "Exception")) {
                l_e := jcaughtN72762
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BasketTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN72762
            }
        }
    }
}


