; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order

class OrderProcessorUtil extends JObject {
    f_ORDER_PROCESSED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OrderProcessorUtil")
            return
        OrderProcessorUtil.f_instance := OrderProcessorUtil().jinit_OrderProcessorUtil_0()
    }

    initFields_OrderProcessorUtil() {
        this.f_ORDER_PROCESSED := "Order Processed"
    }

    jinit_OrderProcessorUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OrderProcessorUtil()
        return this
    }
    static getInstance_0() {
        return OrderProcessorUtil.f_instance
    }
    process_2(l_userName, l_order) {
        l_orderItems := OrderItemsEntity().jinit_OrderItemsEntity_0()
        l_orderHistory := OrderHistoryEntity().jinit_OrderHistoryEntity_0()
        l_order.setId_1(OrderIdGenerator().jinit_OrderIdGenerator_0().getNext_0())
        l_orderItems.insert_2(l_userName, l_order)
        l_orderHistory.insert_2(l_userName, l_order)
        return this.f_ORDER_PROCESSED
    }
}


