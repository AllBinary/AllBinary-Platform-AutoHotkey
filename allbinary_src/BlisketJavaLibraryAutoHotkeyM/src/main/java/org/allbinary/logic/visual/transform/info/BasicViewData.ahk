; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class BasicViewData extends JObject {
    f_GENERICDIR := JNull
    f_USERDIR := JNull
    f_ADDRESSDIR := JNull
    f_BILLINGADDRESSDIR := JNull
    f_SHIPPINGADDRESSDIR := JNull
    f_COMMERCEDIR := JNull
    f_INVENTORYDIR := JNull
    f_BASKETDIR := JNull
    f_ITEMDIR := JNull
    f_MONEYDIR := JNull
    f_SHIPPINGDIR := JNull
    f_ORDERDIR := JNull
    f_ORDEREMAILDIR := JNull
    f_ORDERHISTORYDIR := JNull
    f_ORDERREVIEWDIR := JNull
    f_PAYMENTDIR := JNull
    f_GENERATIONDIR := JNull
    f_PRODUCTSDIR := JNull
    f_IGNOREXMLXSL := JNull
    f_REVIEWORDERVIEWXSL := JNull
    f_ORDERVIEWXSL := JNull
    f_INVENTORYXSL := JNull
    f_BASKETXSL := JNull
    f_CHECKOUTBASKETXSL := JNull
    f_MINIBASKETXSL := JNull
    f_BILLINGADDRESSCHANGEFORMXSL := JNull
    f_BILLINGADDRESSINPUTFORMXSL := JNull
    f_BILLINGADDRESSVIEWXSL := JNull
    f_SHIPPINGADDRESSCHANGEFORMXSL := JNull
    f_SHIPPINGADDRESSINPUTFORMXSL := JNull
    f_SHIPPINGADDRESSVIEWXSL := JNull
    f_NEWTAXADDRESSXSL := JNull
    f_EDITTAXADDRESSXSL := JNull
    f_SHIPPINGMETHODSXSL := JNull
    f_ORDERCUSTOMEREMAILVIEWXSL := JNull
    f_ORDERMANAGEREMAILVIEWXSL := JNull
    f_EDITCUSTOMERXSL := JNull
    f_ORDERHISTORYXSL := JNull
    f_PAYMENTVIEWXSL := JNull
    f_SUMMARYXSL := JNull
    f_PAYMENTGATEWAYOPTIONSXSL := JNull
    f_MAKEPAYMENTVIEWXSL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicViewData")
            return
        BasicViewData.f_instance := BasicViewData().jinit_BasicViewData_0()
    }

    initFields_BasicViewData() {
        this.f_GENERICDIR := "generic/"
        this.f_USERDIR := (this.f_GENERICDIR . "user/")
        this.f_ADDRESSDIR := (this.f_USERDIR . "address/")
        this.f_BILLINGADDRESSDIR := (this.f_ADDRESSDIR . "billing/")
        this.f_SHIPPINGADDRESSDIR := (this.f_ADDRESSDIR . "shipping/")
        this.f_COMMERCEDIR := (this.f_USERDIR . "commerce/")
        this.f_INVENTORYDIR := (this.f_COMMERCEDIR . "inventory/")
        this.f_BASKETDIR := (this.f_INVENTORYDIR . "basket/")
        this.f_ITEMDIR := (this.f_INVENTORYDIR . "item/")
        this.f_MONEYDIR := (this.f_COMMERCEDIR . "money/")
        this.f_SHIPPINGDIR := (this.f_COMMERCEDIR . "shipping/")
        this.f_ORDERDIR := (this.f_INVENTORYDIR . "order/")
        this.f_ORDEREMAILDIR := (this.f_ORDERDIR . "email/")
        this.f_ORDERHISTORYDIR := (this.f_ORDERDIR . "history/")
        this.f_ORDERREVIEWDIR := (this.f_ORDERDIR . "review/")
        this.f_PAYMENTDIR := (this.f_MONEYDIR . "payment/")
        this.f_GENERATIONDIR := (this.f_GENERICDIR . "generation/")
        this.f_PRODUCTSDIR := (this.f_GENERICDIR . "products/")
        this.f_IGNOREXMLXSL := (this.f_GENERICDIR . "ignoreXmlView.xsl")
        this.f_REVIEWORDERVIEWXSL := (this.f_ORDERREVIEWDIR . "reviewOrderView.xsl")
        this.f_ORDERVIEWXSL := this.f_REVIEWORDERVIEWXSL
        this.f_INVENTORYXSL := (this.f_INVENTORYDIR . "inventory.xsl")
        this.f_BASKETXSL := (this.f_BASKETDIR . "basket.xsl")
        this.f_CHECKOUTBASKETXSL := (this.f_BASKETDIR . "staticBasket.xsl")
        this.f_MINIBASKETXSL := (this.f_BASKETDIR . "miniBasket.xsl")
        this.f_BILLINGADDRESSCHANGEFORMXSL := (this.f_BILLINGADDRESSDIR . "billingAddressChangeForm.xsl")
        this.f_BILLINGADDRESSINPUTFORMXSL := (this.f_BILLINGADDRESSDIR . "billingAddressInputForm.xsl")
        this.f_BILLINGADDRESSVIEWXSL := (this.f_BILLINGADDRESSDIR . "billingAddressView.xsl")
        this.f_SHIPPINGADDRESSCHANGEFORMXSL := (this.f_SHIPPINGADDRESSDIR . "shippingAddressChangeForm.xsl")
        this.f_SHIPPINGADDRESSINPUTFORMXSL := (this.f_SHIPPINGADDRESSDIR . "shippingAddressInputForm.xsl")
        this.f_SHIPPINGADDRESSVIEWXSL := (this.f_SHIPPINGADDRESSDIR . "shippingAddressView.xsl")
        this.f_NEWTAXADDRESSXSL := (this.f_SHIPPINGADDRESSDIR . "newTaxAddressView.xsl")
        this.f_EDITTAXADDRESSXSL := (this.f_SHIPPINGADDRESSDIR . "editTaxAddressView.xsl")
        this.f_SHIPPINGMETHODSXSL := (this.f_SHIPPINGDIR . "shippingMethods.xsl")
        this.f_ORDERCUSTOMEREMAILVIEWXSL := (this.f_ORDEREMAILDIR . "orderCustomerEmailView.xsl")
        this.f_ORDERMANAGEREMAILVIEWXSL := (this.f_ORDEREMAILDIR . "orderManagerEmailView.xsl")
        this.f_EDITCUSTOMERXSL := (this.f_USERDIR . "editCustomerInputForm.xsl")
        this.f_ORDERHISTORYXSL := (this.f_ORDERHISTORYDIR . "orderHistory.xsl")
        this.f_PAYMENTVIEWXSL := (this.f_PAYMENTDIR . "paymentView.xsl")
        this.f_SUMMARYXSL := (this.f_ITEMDIR . "summary/summary.xsl")
        this.f_PAYMENTGATEWAYOPTIONSXSL := (this.f_PAYMENTDIR . "paymentGatewayOptions.xsl")
        this.f_MAKEPAYMENTVIEWXSL := ((this.f_PAYMENTDIR . "invoice/") . "makePayment.xsl")
    }
    static getInstance_0() {
        return BasicViewData.f_instance
    }
    jinit_BasicViewData_0() {
        this.jinit_JObject_0()
        this.initFields_BasicViewData()
        return this
    }
}


