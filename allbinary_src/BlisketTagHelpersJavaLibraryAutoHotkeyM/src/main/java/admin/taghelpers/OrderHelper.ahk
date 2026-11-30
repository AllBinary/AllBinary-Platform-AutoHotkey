; Generated Code Do Not Modify
; package admin.taghelpers

class OrderHelper extends TagHelper {
    f_logUtil := JNull
    f_weblisketSession := JNull
    f_storeFrontInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull
    f_request := JNull

    initFields_OrderHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_OrderHelper_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_TagHelper_0()
        this.initFields_OrderHelper()
        this.f_propertiesHashMap := l_propertiesHashMap
        this.f_pageContext := l_pageContext
        this.f_request := l_pageContext.getRequest_0()
        l_storeName := l_propertiesHashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_storeName))) {
            this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        }
        this.f_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(this.f_propertiesHashMap, this.f_pageContext)
        return this
    }
    setPaymentGateway_0() {
        try {
            l_paymentGatewayBoolean := false
            l_orderInterface := this.f_weblisketSession.getOrder_0()
            l_requestPaymentGateway := this.f_request.getParameter_1(PaymentGatewayData.f_NAME.toString_0())
            if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_requestPaymentGateway))) {
                this.f_weblisketSession.setPaymentMethod_1(l_requestPaymentGateway)
                l_orderInterface.setPaymentMethod_1(l_requestPaymentGateway)
                l_paymentGatewayBoolean := true
            }
            l_paymentGatewayEntityInterface := PaymentGatewayEntityFactory.getInstance_0()
            l_paymentTypeVector := l_paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(this.f_weblisketSession.getStoreName_0())
            if ((l_paymentTypeVector.size_0() == 1)) {
                l_paymentType := l_paymentTypeVector.get_1(0)
                l_paymentGatewayInterface := l_paymentGatewayEntityInterface.getPaymentGatewayInterface_2(this.f_weblisketSession.getStoreName_0(), l_paymentType)
                l_paymentGateway := l_paymentGatewayInterface.getName_0()
                this.f_weblisketSession.setPaymentMethod_1(l_paymentGateway)
                l_orderInterface.setPaymentMethod_1(l_paymentGateway)
                l_paymentGatewayBoolean := true
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Successfully set PaymentGateway Order: ")
                l_stringBuffer.append_1(l_orderInterface.getId_0())
                l_stringBuffer.append_1(" to: ")
                l_stringBuffer.append_1(l_orderInterface.getPaymentMethod_0())
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "setPaymentGateway()")
            }
            return l_paymentGatewayBoolean
        } catch Any as jcaughtN75914e {
            jcaughtN75914 := JR.caught(jcaughtN75914e)
            if (JR.instanceOf(jcaughtN75914, "Exception")) {
                l_e := jcaughtN75914
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Failed to set PaymentGateway for Order: ")
                try {
                    l_orderInterface := this.f_weblisketSession.getOrder_0()
                    if ((l_orderInterface != JNull)) {
                        l_stringBuffer.append_1(l_orderInterface.getId_0())
                        l_stringBuffer.append_1(" to: ")
                        l_stringBuffer.append_1(l_orderInterface.getPaymentMethod_0())
                    }
                } catch Any as jcaughtN77128e {
                    jcaughtN77128 := JR.caught(jcaughtN77128e)
                    if (JR.instanceOf(jcaughtN77128, "Exception")) {
                        l_ex := jcaughtN77128
                    l_stringBuffer.append_1(" Exception Getting")
                    } else {
                        throw jcaughtN77128
                    }
                }
                this.f_logUtil.put_4(l_stringBuffer.toString_0(), this, "setPaymentGateway()", l_e)
            }
            return false
            } else {
                throw jcaughtN75914
            }
        }
    }
    process_0() {
        try {
            l_order := this.f_weblisketSession.getOrder_0()
            l_order.setStoreName_1(this.f_storeFrontInterface.getName_0())
            l_result := OrderProcessorUtil.getInstance_0().process_2(this.f_weblisketSession.getUserName_0(), l_order)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGS)) {
                this.f_logUtil.putF_3(("Successfully Processed Order: " . l_result), this, "processOrder()")
            }
            return l_result
        } catch Any as jcaughtN77508e {
            jcaughtN77508 := JR.caught(jcaughtN77508e)
            if (JR.instanceOf(jcaughtN77508, "Exception")) {
                l_e := jcaughtN77508
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Failed to Process Order: ")
            try {
                l_stringBuffer.append_1(this.f_weblisketSession.getOrder_0().getId_0())
            } catch Any as jcaughtN77910e {
                jcaughtN77910 := JR.caught(jcaughtN77910e)
                if (JR.instanceOf(jcaughtN77910, "Exception")) {
                    l_ex := jcaughtN77910
                l_stringBuffer.append_1(" Exception Getting Id")
                } else {
                    throw jcaughtN77910
                }
            }
            l_error := l_stringBuffer.toString_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            }
            return l_error
            } else {
                throw jcaughtN77508
            }
        }
    }
}


