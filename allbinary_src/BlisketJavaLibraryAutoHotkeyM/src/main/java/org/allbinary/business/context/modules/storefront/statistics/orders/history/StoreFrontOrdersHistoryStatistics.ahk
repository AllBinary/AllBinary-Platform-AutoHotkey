; Generated Code Do Not Modify
; package org.allbinary.business.context.modules.storefront.statistics.orders.history

class StoreFrontOrdersHistoryStatistics extends JObject {
    static jinterfaces := " StoreFrontOrdersHistoryStatisticsInterface "
    f_numberOfOrdersLong := JNull
    f_subTotalMoney := JNull
    f_shippingCostMoney := JNull
    f_taxesMoney := JNull
    f_totalMoney := JNull

    initFields_StoreFrontOrdersHistoryStatistics() {
    }
    jinit_StoreFrontOrdersHistoryStatistics_1(l_storeFrontInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreFrontOrdersHistoryStatistics()
        this.f_subTotalMoney := Money().jinit_Money_0()
        this.f_shippingCostMoney := Money().jinit_Money_0()
        this.f_taxesMoney := Money().jinit_Money_0()
        this.f_totalMoney := Money().jinit_Money_0()
        l_orderHistoryEntityInterface := OrderHistoryEntityFactory.getInstance_0()
        l_orderHistoryInterfaceVector := l_orderHistoryEntityInterface.getStoreOrders_1(l_storeFrontInterface)
        l_numberOfOrders := 0
        l_orderHistoryInterface := JNull
        l_size := l_orderHistoryInterfaceVector.size_0()
        l_index := 0
        jforN71046 := true
        while ((jforN71046 ? (jforN71046 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_orderHistoryInterface := l_orderHistoryInterfaceVector.get_1(l_index)
            l_numberOfOrders := (l_numberOfOrders + 1)
            this.f_subTotalMoney.add_1(l_orderHistoryInterface.getSubTotal_0())
            this.f_shippingCostMoney.add_1(l_orderHistoryInterface.getShippingCost_0())
            this.f_taxesMoney.add_1(l_orderHistoryInterface.getTaxes_0())
            this.f_totalMoney.add_1(l_orderHistoryInterface.getTotal_0())
        }
        this.f_numberOfOrdersLong := l_numberOfOrders
        return this
    }
    getNumberOfOrders_0() {
        return this.f_numberOfOrdersLong
    }
    getSubTotal_0() {
        return this.f_subTotalMoney
    }
    getShippingCost_0() {
        return this.f_shippingCostMoney
    }
    getTaxes_0() {
        return this.f_taxesMoney
    }
    getTotal_0() {
        return this.f_totalMoney
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_storeFrontOrdersHistoryStatisticsData := StoreFrontOrdersHistoryStatisticsData.getInstance_0()
        l_hashMap.put_2(l_storeFrontOrdersHistoryStatisticsData.f_NUMBEROFORDERS, this.getNumberOfOrders_0().toString_0())
        l_hashMap.put_2(l_storeFrontOrdersHistoryStatisticsData.f_SUBTOTAL, this.getSubTotal_0().toString_0())
        l_hashMap.put_2(l_storeFrontOrdersHistoryStatisticsData.f_SHIPPINGCOST, this.getShippingCost_0().toString_0())
        l_hashMap.put_2(l_storeFrontOrdersHistoryStatisticsData.f_TAXES, this.getTaxes_0().toString_0())
        l_hashMap.put_2(l_storeFrontOrdersHistoryStatisticsData.f_TOTAL, this.getTotal_0().toString_0())
        return l_hashMap
    }
    toVector_0() {
        return JNull
    }
    getKey_0() {
        return JNull
    }
}


