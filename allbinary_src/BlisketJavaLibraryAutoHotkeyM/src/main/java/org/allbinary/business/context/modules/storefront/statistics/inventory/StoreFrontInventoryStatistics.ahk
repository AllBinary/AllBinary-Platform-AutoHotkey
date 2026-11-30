; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.inventory

class StoreFrontInventoryStatistics extends JObject {
    static jinterfaces := " StoreFrontInventoryStatisticsInterface "
    f_totalNumberOfItems := 0
    f_totalInventorySaleValueMoney := JNull

    initFields_StoreFrontInventoryStatistics() {
    }
    jinit_StoreFrontInventoryStatistics_1(l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontInventoryStatistics()
        this.f_totalInventorySaleValueMoney := Money().jinit_Money_0()
        l_inventoryEntityInterface := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
        l_itemVector := l_inventoryEntityInterface.getItems_1(l_storeFrontInterface)
        l_size := l_itemVector.size_0()
        l_index := 0
        jforN69910 := true
        while ((jforN69910 ? (jforN69910 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_itemInterface := l_itemVector.get_1(l_index)
            l_numberInStock := JInteger.valueOf_1(l_itemInterface.getNumber_0()).intValue_0()
            this.f_totalNumberOfItems := (this.f_totalNumberOfItems + l_numberInStock)
            l_itemPriceMoney := l_itemInterface.getPrice_0()
            l_itemPriceMoney.multiply_1(l_numberInStock)
            this.f_totalInventorySaleValueMoney.add_1(l_itemPriceMoney.toString_0())
        }
        return this
    }
    getNumber_0() {
        return this.f_totalNumberOfItems
    }
    getTotal_0() {
        return this.f_totalInventorySaleValueMoney
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(StoreFrontInventoryStatisticsData.getInstance_0().f_NUMBEROFITEMS, this.getNumber_0().toString_0())
        l_hashMap.put_2(StoreFrontInventoryStatisticsData.getInstance_0().f_TOTALVALUE, this.getTotal_0().toString_0())
        return l_hashMap
    }
    toVector_0() {
        return JNull
    }
    getKey_0() {
        return JNull
    }
}


