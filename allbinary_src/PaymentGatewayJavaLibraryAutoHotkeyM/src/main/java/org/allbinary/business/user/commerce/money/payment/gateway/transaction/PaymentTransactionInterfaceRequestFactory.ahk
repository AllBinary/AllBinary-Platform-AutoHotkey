; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

class PaymentTransactionInterfaceRequestFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PaymentTransactionInterfaceRequestFactory")
            return
        PaymentTransactionInterfaceRequestFactory.f_instance := PaymentTransactionInterfaceRequestFactory().jinit_PaymentTransactionInterfaceRequestFactory_0()
    }

    initFields_PaymentTransactionInterfaceRequestFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    static getInstance_0() {
        return PaymentTransactionInterfaceRequestFactory.f_instance
    }
    jinit_PaymentTransactionInterfaceRequestFactory_0() {
        this.jinit_JObject_0()
        this.initFields_PaymentTransactionInterfaceRequestFactory()
        return this
    }
    getInstance_1(l_transformInfoInterface) {
        try {
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_pageContext := l_httpTransformInfoInterface.getPageContext_0()
            l_httpServletRequest := l_pageContext.getRequest_0()
            l_command := l_httpServletRequest.getParameter_1(GLOBALS2.f_ADMINCOMMAND)
            if (((l_command != JNull) && (l_command.compareTo_1(GLOBALS2.f_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                return this.generateFromTestData_1(l_transformInfoInterface)
            } else {
                l_propertiesHashMap := l_httpTransformInfoInterface.getPropertiesHashMap_0()
                l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_propertiesHashMap, l_pageContext)
                l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_weblisketSession.getStoreName_0())
                l_order := l_weblisketSession.getOrder_0()
                l_orderId := l_order.getId_0()
                l_orderHistoryEntityInterface := OrderHistoryEntityFactory.getInstance_0()
                l_orderReview := l_orderHistoryEntityInterface.getOrder_1(l_orderId)
                l_orderPaymentInfo := l_orderReview.getPaymentInfo_0()
                l_orderPaymentInfo.setTransactionType_1(TransactionTypeFactory.getInstance_0().f_SALE.toString_0())
                l_orderPaymentInfo.setTenderType_1(TenderTypeFactory.getInstance_0().f_CREDITCARD.toString_0())
                l_orderReview.setPaymentInfo_1(l_orderPaymentInfo)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENT)) {
                    this.f_logUtil.putF_3(l_orderReview.getId_0(), this, "getPaymentTransactionInterface()")
                }
                l_paymentTransactionInterface := PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(l_orderReview)
                return l_paymentTransactionInterface
            }
        } catch Any as jcaughtN75995e {
            jcaughtN75995 := JR.caught(jcaughtN75995e)
            if (JR.instanceOf(jcaughtN75995, "Exception")) {
                l_e := jcaughtN75995
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getPaymentTransactionInterface()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN75995
            }
        }
    }
    generateFromTestData_1(l_transformInfoInterface) {
        try {
            l_httpTransformInfoInterface := l_transformInfoInterface
            l_propertiesHashMap := l_httpTransformInfoInterface.getPropertiesHashMap_0()
            l_pageContext := l_httpTransformInfoInterface.getPageContext_0()
            l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_propertiesHashMap, l_pageContext)
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_weblisketSession.getStoreName_0())
            l_httpServletRequest := l_pageContext.getRequest_0()
            l_gatewayName := l_weblisketSession.getPaymentMethod_0()
            if (StringValidationUtil.getInstance_0().isEmpty_1(l_gatewayName)) {
                l_gatewayName := l_httpServletRequest.getParameter_1(PaymentGatewayData.f_NAME.toString_0())
            }
            l_transactionType := l_httpServletRequest.getParameter_1(PaymentData.f_TRANSACTIONTYPE)
            l_tenderType := l_httpServletRequest.getParameter_1(PaymentData.f_TENDERTYPE)
            l_payment := Payment().jinit_Payment_0()
            l_payment.setTransactionType_1(l_transactionType)
            l_payment.setTenderType_1(l_tenderType)
            l_orderReview := OrderHistory().jinit_OrderHistory_1(Basket().jinit_Basket_0())
            l_orderReview.setStoreName_1(l_storeFrontInterface.getName_0())
            l_orderReview.setPaymentMethod_1(l_gatewayName)
            l_orderReview.setUserName_1("testing")
            l_orderId := l_httpServletRequest.getParameter_1("orderNumber")
            if (((l_orderId == JNull) || (l_orderId.compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) == 0))) {
                l_orderId := OrderIdGenerator().jinit_OrderIdGenerator_0().getNext_0()
                l_orderReview.setId_1(l_orderId)
                l_account := l_httpServletRequest.getParameter_1("account")
                l_expirationDate := l_httpServletRequest.getParameter_1("expirationDate")
                l_checkNumber := l_httpServletRequest.getParameter_1("checkNumber")
                l_driversLicense := l_httpServletRequest.getParameter_1("driversLicense")
                l_magneticInkCheckReader := l_httpServletRequest.getParameter_1("magneticInkCheckReader")
                l_aba := l_httpServletRequest.getParameter_1("aba")
                l_accountType := l_httpServletRequest.getParameter_1("accountType")
                l_name := l_httpServletRequest.getParameter_1("name")
                l_payment.setName_1(l_name)
                l_payment.setNumber_1(l_account)
                l_payment.setExpiration_1(l_expirationDate)
                l_payment.setCheckNumber_1(l_checkNumber)
                l_payment.setDriversLicense_1(l_driversLicense)
                l_payment.setMagneticInkCheckReader_1(l_magneticInkCheckReader)
                l_payment.setAba_1(l_aba)
                l_payment.setAccountType_1(l_accountType)
                l_street := l_httpServletRequest.getParameter_1("street")
                l_city := l_httpServletRequest.getParameter_1("city")
                l_state := l_httpServletRequest.getParameter_1("state")
                l_zip := l_httpServletRequest.getParameter_1("zip")
                l_streetAddress := StreetAddress().jinit_StreetAddress_0()
                l_streetAddress.setName_1(l_name)
                l_streetAddress.setStreet_1(l_street)
                l_streetAddress.setCity_1(l_city)
                l_streetAddress.setState_1(l_state)
                l_streetAddress.setCode_1(l_zip)
                l_email := l_httpServletRequest.getParameter_1("email")
                l_amount := l_httpServletRequest.getParameter_1("amount")
                l_orderReview.setTotal_1(Money().jinit_Money_1(l_amount))
                l_orderReview.setBillingAddress_1(l_streetAddress)
            } else {
                l_orderReview.setId_1(l_orderId)
            }
            l_orderReview.setPaymentInfo_1(l_payment)
            l_paymentTransactionInterface := PaymentTransactionInterfaceFactory.getInstance_0().getInstance_1(l_orderReview)
            return l_paymentTransactionInterface
        } catch Any as jcaughtN77272e {
            jcaughtN77272 := JR.caught(jcaughtN77272e)
            if (JR.instanceOf(jcaughtN77272, "Exception")) {
                l_e := jcaughtN77272
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_PAYMENTERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generatePaymentTransactionInterfaceFromTestData()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN77272
            }
        }
    }
}


