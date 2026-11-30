; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order

class Order extends JObject {
    static jinterfaces := " OrderInterface Serializable "
    f_basket := JNull
    f_paymentMethod := JNull
    f_shippingType := JNull
    f_storeName := JNull
    f_special := JNull
    f_id := JNull
    f_userComment := JNull
    f_userCancelComment := JNull
    f_storeComment := JNull
    f_storeCancelComment := JNull

    initFields_Order() {
    }
    jinit_Order_1(l_basket) {
        this.jinit_JObject_0()
        this.initFields_Order()
        this.f_basket := l_basket
        this.f_id := JNull
        this.f_shippingType := StringUtil.getInstance_0().f_EMPTY_STRING
        return this
    }
    jinit_Order_6(l_storeName, l_basket, l_id, l_shippingType, l_special, l_paymentMethod) {
        this.jinit_JObject_0()
        this.initFields_Order()
        this.f_storeName := l_storeName
        this.f_basket := l_basket
        this.f_id := l_id
        this.f_shippingType := l_shippingType
        this.f_special := l_special
        this.f_paymentMethod := l_paymentMethod
        return this
    }
    isIdValid_0() {
        if (((((this.getId_0() == JNull) || (this.getId_0().compareTo_1(StringUtil.getInstance_0().f_EMPTY_STRING) == 0)) || (this.getId_0().length_0() > OrderHistoryData.f_MAXIDLEN)) || (!StringValidationUtil.getInstance_0().isNumber_1(this.getId_0())))) {
            return false
        }
        return true
    }
    isValid_0() {
        return true
    }
    getIdValidationInfo_0() {
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        if (((((this.getId_0() == JNull) || (this.getId_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getId_0().length_0() > OrderHistoryData.f_MAXIDLEN)) || (!StringValidationUtil.getInstance_0().isNumber_1(this.getId_0())))) {
            return (("Please enter a valid order Id < " . JR.str(OrderHistoryData.f_MAXIDLEN)) . " digits in length.<br>")
        }
        return l_EMPTY_STRING
    }
    setShippingMethod_1(l_shippingType) {
        this.f_shippingType := l_shippingType
    }
    setPaymentMethod_1(l_value) {
        this.f_paymentMethod := l_value
    }
    setSpecial_1(l_special) {
        this.f_special := l_special
    }
    setId_1(l_value) {
        this.f_id := l_value
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
    }
    setUserComments_1(l_value) {
        this.f_userComment := l_value
    }
    setUserCancelComments_1(l_value) {
        this.f_userCancelComment := l_value
    }
    setStoreComments_1(l_value) {
        this.f_storeComment := l_value
    }
    setStoreCancelComments_1(l_value) {
        this.f_storeCancelComment := l_value
    }
    getBasket_0() {
        return this.f_basket
    }
    getShippingMethod_0() {
        return this.f_shippingType
    }
    getPaymentMethod_0() {
        return this.f_paymentMethod
    }
    getSpecial_0() {
        return this.f_special
    }
    getId_0() {
        return this.f_id
    }
    getStoreName_0() {
        return this.f_storeName
    }
    getUserComments_0() {
        return this.f_userComment
    }
    getUserCancelComments_0() {
        return this.f_userCancelComment
    }
    getStoreComments_0() {
        return this.f_storeComment
    }
    getStoreCancelComments_0() {
        return this.f_storeCancelComment
    }
    reviewOrder_1(l_paymentMethod) {
        return "Create your own Order.reviewOrder"
    }
    viewOrder_1(l_paymentMethod) {
        return "Create your own Order.viewOrder"
    }
    emailOrder_3(l_userName, l_paymentMethod, l_storeFrontInterface) {
        return "Create your own Order.emailOrder"
    }
    toHashMapOrder_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(PaymentData.f_METHOD, this.f_paymentMethod)
        l_hashMap.put_2(ShippingMethodData.f_NAME, this.f_shippingType)
        l_hashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
        l_hashMap.put_2(EntryData.getInstance_0().f_SPECIAL, this.f_special)
        l_hashMap.put_2(OrderData.f_ID, this.f_id)
        l_hashMap.put_2(OrderData.f_CUSTOMERCOMMENT, this.f_userComment)
        l_hashMap.put_2(OrderData.f_CUSTOMERCANCELCOMMENT, this.f_userCancelComment)
        l_hashMap.put_2(OrderData.f_STORECOMMENT, this.f_storeComment)
        l_hashMap.put_2(OrderData.f_STORECANCELCOMMENT, this.f_storeCancelComment)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMapOrder_0()
        l_keySet := l_hashMap.keySet_0()
        l_keyArray := l_keySet.toArray_0()
        l_size := l_keyArray.Length
        l_node := l_document.createElement_1(OrderData.f_ORDER)
        l_i := 0
        jforN73843 := true
        while ((jforN73843 ? (jforN73843 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_name := l_keyArray[l_i + 1]
            l_value := l_hashMap.get_1(l_name)
            l_value := StringUtil.getInstance_0().getNonNull_1(l_value)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        return l_node
    }
}


