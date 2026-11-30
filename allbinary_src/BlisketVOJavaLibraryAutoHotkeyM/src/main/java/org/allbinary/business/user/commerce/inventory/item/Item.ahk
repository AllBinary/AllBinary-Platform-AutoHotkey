; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.item

class Item extends BasicItem {
    static jinterfaces := " OrderItemInterface "
    f_group := JNull
    f_tax := JNull
    f_shippingType := JNull
    f_shippingCost := JNull
    f_shippedDate := JNull
    f_shippingAddress := JNull
    f_special := JNull

    initFields_Item() {
    }
    jinit_Item_1(l_itemHashMap) {
        this.jinit_BasicItem_1(l_itemHashMap)
        this.initFields_Item()
        this.setData_1(l_itemHashMap)
        return this
    }
    jinit_Item_0() {
        this.jinit_BasicItem_0()
        this.initFields_Item()
        l_EMPTY := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_group := l_EMPTY
        this.f_tax := l_EMPTY
        this.f_shippingType := l_EMPTY
        this.f_shippingCost := l_EMPTY
        this.f_shippingAddress := StreetAddress().jinit_StreetAddress_0()
        return this
    }
    setData_1(l_itemHashMap) {
        this.f_group := l_itemHashMap.get_1(ShippingMethodData.f_GROUP)
        this.f_tax := l_itemHashMap.get_1(OrderHistoryData.f_TAX)
        this.f_shippingType := l_itemHashMap.get_1(ShippingMethodData.f_NAME)
        this.f_shippingCost := l_itemHashMap.get_1(ShippingMethodData.f_COST)
        this.f_shippedDate := l_itemHashMap.get_1(OrderHistoryData.f_SHIPPEDDATE)
        l_itemHashMap.put_2(StreetAddressData.f_NAME, l_itemHashMap.get_1(ShippingAddressData.f_NAME))
        l_itemHashMap.put_2(StreetAddressData.f_STREET, l_itemHashMap.get_1(ShippingAddressData.f_STREET))
        l_itemHashMap.put_2(StreetAddressData.f_CITY, l_itemHashMap.get_1(ShippingAddressData.f_CITY))
        l_itemHashMap.put_2(StreetAddressData.f_STATE, l_itemHashMap.get_1(ShippingAddressData.f_STATE))
        l_itemHashMap.put_2(StreetAddressData.f_CODE, l_itemHashMap.get_1(ShippingAddressData.f_CODE))
        l_itemHashMap.put_2(StreetAddressData.f_COUNTRY, l_itemHashMap.get_1(ShippingAddressData.f_COUNTRY))
        this.f_shippingAddress := StreetAddress().jinit_StreetAddress_1(l_itemHashMap)
    }
    setGroup_1(l_value) {
        this.f_group := l_value
    }
    setTax_1(l_value) {
        this.f_tax := l_value
    }
    setShippingType_1(l_value) {
        this.f_shippingType := l_value
    }
    setShippingCost_1(l_value) {
        this.f_shippingCost := l_value
    }
    setShippingAddress_1(l_value) {
        this.f_shippingAddress := l_value
    }
    setSpecial_1(l_value) {
        this.f_special := l_value
    }
    getGroup_0() {
        return this.f_group
    }
    getTax_0() {
        return this.f_tax
    }
    getShippingType_0() {
        return this.f_shippingType
    }
    getShippingCost_0() {
        return this.f_shippingCost
    }
    getShippingAddress_0() {
        return this.f_shippingAddress
    }
    getSpecial_0() {
        return this.f_special
    }
    toHashMap_0() {
        l_hashMap := super.toHashMap_0()
        l_hashMap.put_2(ShippingMethodData.f_GROUP, this.f_group)
        l_hashMap.put_2(OrderHistoryData.f_TAX, this.f_tax)
        l_hashMap.put_2(ShippingMethodData.f_NAME, this.f_shippingType)
        l_hashMap.put_2(ShippingMethodData.f_COST, this.f_shippingCost)
        l_hashMap.put_2(OrderHistoryData.f_SHIPPEDDATE, this.f_shippedDate)
        l_hashMap.put_2(EntryData.getInstance_0().f_SPECIAL, this.f_special)
        return l_hashMap
    }
}


