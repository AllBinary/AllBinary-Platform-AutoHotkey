; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order

class OrderHistory extends Order {
    static jinterfaces := " OrderHistoryInterface "
    f_userName := JNull
    f_shippingAddress := JNull
    f_billingAddress := JNull
    f_payment := JNull
    f_shipDate := JNull
    f_orderDate := JNull
    f_transDate := JNull
    f_cancelDate := JNull
    f_status := JNull
    f_subTotal := JNull
    f_shippingCost := JNull
    f_taxes := JNull
    f_total := JNull

    initFields_OrderHistory() {
    }
    jinit_OrderHistory_1(l_basketInterface) {
        this.jinit_Order_1(l_basketInterface)
        this.initFields_OrderHistory()
        return this
    }
    jinit_OrderHistory_2_BasketInterface_OrderHistory(l_basketInterface, l_orderHistory) {
        this.jinit_Order_6(l_orderHistory.getStoreName_0(), l_basketInterface, l_orderHistory.getId_0(), l_orderHistory.getShippingMethod_0(), l_orderHistory.getSpecial_0(), l_orderHistory.getPaymentMethod_0())
        this.initFields_OrderHistory()
        this.f_userName := l_orderHistory.getUserName_0()
        this.f_shippingAddress := l_orderHistory.getShippingAddress_0()
        this.f_billingAddress := l_orderHistory.getBillingAddress_0()
        this.f_payment := l_orderHistory.getPaymentInfo_0()
        this.f_shipDate := l_orderHistory.getShipDate_0()
        this.f_orderDate := l_orderHistory.getOrderDate_0()
        this.f_transDate := l_orderHistory.getTransDate_0()
        this.f_cancelDate := l_orderHistory.getCancelDate_0()
        this.f_status := l_orderHistory.getStatus_0()
        this.f_subTotal := l_orderHistory.getSubTotal_0()
        this.f_shippingCost := l_orderHistory.getShippingCost_0()
        this.f_taxes := l_orderHistory.getTaxes_0()
        this.f_total := l_orderHistory.getTotal_0()
        super.setUserComments_1(l_orderHistory.getUserComments_0())
        super.setUserCancelComments_1(l_orderHistory.getUserCancelComments_0())
        super.setStoreComments_1(l_orderHistory.getStoreComments_0())
        super.setStoreCancelComments_1(l_orderHistory.getStoreCancelComments_0())
        return this
    }
    jinit_OrderHistory_2_BasketInterface_HashMap(l_basketInterface, l_orderHistoryHashMap) {
        this.jinit_Order_6(l_orderHistoryHashMap.get_1(StoreFrontData.getInstance_0().f_NAME), l_basketInterface, l_orderHistoryHashMap.get_1(OrderData.f_ID), l_orderHistoryHashMap.get_1(ShippingMethodData.f_NAME), l_orderHistoryHashMap.get_1(EntryData.getInstance_0().f_SPECIAL), l_orderHistoryHashMap.get_1(PaymentData.f_METHOD))
        this.initFields_OrderHistory()
        this.f_shippingAddress := StreetAddress().jinit_StreetAddress_6(l_orderHistoryHashMap.get_1(ShippingAddressData.f_NAME), l_orderHistoryHashMap.get_1(ShippingAddressData.f_STREET), l_orderHistoryHashMap.get_1(ShippingAddressData.f_CITY), l_orderHistoryHashMap.get_1(ShippingAddressData.f_STATE), l_orderHistoryHashMap.get_1(ShippingAddressData.f_CODE), l_orderHistoryHashMap.get_1(ShippingAddressData.f_COUNTRY))
        this.f_billingAddress := StreetAddress().jinit_StreetAddress_6(l_orderHistoryHashMap.get_1(BillingAddressData.f_NAME), l_orderHistoryHashMap.get_1(BillingAddressData.f_STREET), l_orderHistoryHashMap.get_1(BillingAddressData.f_CITY), l_orderHistoryHashMap.get_1(BillingAddressData.f_STATE), l_orderHistoryHashMap.get_1(BillingAddressData.f_CODE), l_orderHistoryHashMap.get_1(BillingAddressData.f_COUNTRY))
        this.f_payment := Payment().jinit_Payment_1(l_orderHistoryHashMap)
        this.f_userName := l_orderHistoryHashMap.get_1(UserData.f_USERNAME)
        this.f_orderDate := l_orderHistoryHashMap.get_1(OrderHistoryData.f_ORDERDATE)
        this.f_shipDate := l_orderHistoryHashMap.get_1(OrderHistoryData.f_SHIPPEDDATE)
        this.f_transDate := l_orderHistoryHashMap.get_1(OrderHistoryData.f_TRANSDATE)
        this.f_cancelDate := l_orderHistoryHashMap.get_1(OrderHistoryData.f_CANCELDATE)
        this.f_status := l_orderHistoryHashMap.get_1(OrderHistoryData.f_STATUS)
        this.f_subTotal := Money().jinit_Money_1(l_orderHistoryHashMap.get_1(OrderHistoryData.f_SUBTOTAL))
        this.f_total := Money().jinit_Money_1(l_orderHistoryHashMap.get_1(OrderHistoryData.f_TOTAL))
        this.f_shippingCost := Money().jinit_Money_1(l_orderHistoryHashMap.get_1(OrderHistoryData.f_SHIPPINGCOST))
        this.f_taxes := Money().jinit_Money_1(l_orderHistoryHashMap.get_1(OrderHistoryData.f_TAX))
        super.setUserComments_1(l_orderHistoryHashMap.get_1(OrderData.f_CUSTOMERCOMMENT))
        super.setUserCancelComments_1(l_orderHistoryHashMap.get_1(OrderData.f_CUSTOMERCANCELCOMMENT))
        super.setStoreComments_1(l_orderHistoryHashMap.get_1(OrderData.f_STORECOMMENT))
        super.setStoreCancelComments_1(l_orderHistoryHashMap.get_1(OrderData.f_STORECANCELCOMMENT))
        return this
    }
    setUserName_1(l_value) {
        this.f_userName := l_value
    }
    setDefaultShippingAddress_1(l_shippingAddress) {
        this.f_shippingAddress := l_shippingAddress
    }
    setBillingAddress_1(l_billingAddress) {
        this.f_billingAddress := l_billingAddress
    }
    setPaymentInfo_1(l_payment) {
        this.f_payment := l_payment
    }
    setShipDate_1(l_value) {
        this.f_shipDate := l_value
    }
    setOrderDate_1(l_value) {
        this.f_orderDate := l_value
    }
    setTransDate_1(l_value) {
        this.f_transDate := l_value
    }
    setCancelDate_1(l_value) {
        this.f_cancelDate := l_value
    }
    setStatus_1(l_value) {
        this.f_status := l_value
    }
    setSubTotal_1(l_value) {
        this.f_subTotal := l_value
    }
    setShippingCost_1(l_value) {
        this.f_shippingCost := l_value
    }
    setTaxes_1(l_value) {
        this.f_taxes := l_value
    }
    setTotal_1(l_value) {
        this.f_total := l_value
    }
    getUserName_0() {
        return this.f_userName
    }
    getShippingAddress_0() {
        return this.f_shippingAddress
    }
    getBillingAddress_0() {
        return this.f_billingAddress
    }
    getPaymentInfo_0() {
        return this.f_payment
    }
    getShipDate_0() {
        return this.f_shipDate
    }
    getOrderDate_0() {
        return this.f_orderDate
    }
    getTransDate_0() {
        return this.f_transDate
    }
    getCancelDate_0() {
        return this.f_cancelDate
    }
    getStatus_0() {
        return this.f_status
    }
    getSubTotal_0() {
        return this.f_subTotal
    }
    getShippingCost_0() {
        return this.f_shippingCost
    }
    getTaxes_0() {
        return this.f_taxes
    }
    getTotal_0() {
        return this.f_total
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(UserData.f_USERNAME, this.f_userName)
        l_hashMap.put_2(OrderHistoryData.f_ORDERDATE, this.f_orderDate)
        l_hashMap.put_2(OrderHistoryData.f_SHIPPEDDATE, this.f_shipDate)
        l_hashMap.put_2(OrderHistoryData.f_TRANSDATE, this.f_transDate)
        l_hashMap.put_2(OrderHistoryData.f_CANCELDATE, this.f_cancelDate)
        l_hashMap.put_2(OrderHistoryData.f_ORDERDATEFORMATTED, Date().jinit_Date_1(this.f_orderDate.longValue_0()).toString_0())
        l_hashMap.put_2(OrderHistoryData.f_SHIPPEDDATEFORMATTED, Date().jinit_Date_1(this.f_shipDate.longValue_0()).toString_0())
        l_hashMap.put_2(OrderHistoryData.f_TRANSDATEFORMATTED, Date().jinit_Date_1(this.f_transDate.longValue_0()).toString_0())
        l_hashMap.put_2(OrderHistoryData.f_CANCELDATEFORMATTED, Date().jinit_Date_1(this.f_cancelDate.longValue_0()).toString_0())
        l_hashMap.put_2(OrderHistoryData.f_STATUS, this.f_status)
        l_hashMap.put_2(OrderHistoryData.f_SUBTOTAL, this.f_subTotal.toString_0())
        l_hashMap.put_2(OrderHistoryData.f_TOTAL, this.f_total.toString_0())
        l_hashMap.put_2(OrderHistoryData.f_SHIPPINGCOST, this.f_shippingCost.toString_0())
        l_hashMap.put_2(OrderHistoryData.f_TAX, this.f_taxes.toString_0())
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        l_keySet := l_hashMap.keySet_0()
        l_keyArray := l_keySet.toArray_0()
        l_size := l_keyArray.Length
        l_node := l_document.createElement_1(OrderHistoryData.f_ORDERHISTORY)
        l_node.appendChild_1(super.toXmlNode_1(l_document))
        l_billingAddressNode := l_document.createElement_1(BillingAddressData.f_BILLINGADDRESS)
        l_billingAddressNode.appendChild_1(this.f_billingAddress.toXmlNode_1(l_document))
        l_shippingAddressNode := l_document.createElement_1(ShippingAddressData.f_SHIPPINGADDRESS)
        l_shippingAddressNode.appendChild_1(this.f_shippingAddress.toXmlNode_1(l_document))
        l_node.appendChild_1(l_billingAddressNode)
        l_node.appendChild_1(l_shippingAddressNode)
        l_node.appendChild_1(this.f_payment.toXmlNode_1(l_document))
        l_i := 0
        jforN77793 := true
        while ((jforN77793 ? (jforN77793 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_name := l_keyArray[l_i + 1]
            l_value := l_hashMap.get_1(l_name)
            l_value := StringUtil.getInstance_0().getNonNull_1(l_value)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        return l_node
    }
    getPaymentMethod_0() {
        return super.getPaymentMethod_0()
    }
    jinit_OrderHistory_2(a1, a2) {
        if (JR.isA(a1, "BasketInterface") && JR.isA(a2, "OrderHistory"))
            return this.jinit_OrderHistory_2_BasketInterface_OrderHistory(a1, a2)
        if (JR.isA(a1, "BasketInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_OrderHistory_2_BasketInterface_HashMap(a1, a2)
        return this.jinit_OrderHistory_2_BasketInterface_OrderHistory(a1, a2)
    }
}


