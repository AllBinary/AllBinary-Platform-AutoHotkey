; Generated Code Do Not Modify
; package views.generic.basket

class BasketView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_request := JNull

    initFields_BasketView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasketView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_BasketView()
        this.f_request := this.getPageContext_0().getRequest_0()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_inventoryEntity := InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
            l_basketInterface := this.getWeblisketSession_0().getOrder_0().getBasket_0()
            l_basketNode := l_document.createElement_1(BasketData.f_BASKET)
            l_itemsAndNumberInBasket := l_basketInterface.getItems_0()
            l_numberOfResults := 1
            l_items := l_itemsAndNumberInBasket.keySet_0()
            l_productArray := l_items.toArray_0()
            l_size := l_productArray.Length
            l_index := 0
            jforN75324 := true
            while ((jforN75324 ? (jforN75324 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_product := JString.newString_1(l_productArray[l_index + 1])
                l_itemInterface := l_inventoryEntity.getItem_1(l_product)
                if ((l_itemInterface != JNull)) {
                    l_basicItemView := BasicItemView().jinit_BasicItemView_2(l_itemInterface, BasicArrayListD().jinit_BasicArrayListD_0())
                    l_node := l_basicItemView.toXmlNode_1(l_document)
                    l_numberInBasket := l_basketInterface.getNumberOf_1(l_product).toString_0()
                    l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, BasketData.f_ITEMTOTALINBASKET, l_numberInBasket))
                    l_itemPrice := l_itemInterface.getPrice_0()
                    l_itemTotal := Money().jinit_Money_1(l_itemPrice)
                    l_itemTotal.multiply_1(l_basketInterface.getNumberOf_1(l_product).intValue_0())
                    l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, BasketData.f_ITEMTOTAL, l_itemTotal.toString_0()))
                    l_basketNode.appendChild_1(l_node)
                } else {
                    this.f_logUtil.putF_3(("Product Failed: " . l_product), this, "toXmlNode")
                }
                l_numberOfResults++
            }
            l_totalNumberNode := l_document.createElement_1(SearchData.f_TOTAL_NUMBER_ITEMS)
            l_totalNumberTextNode := l_document.createTextNode_1(l_basketInterface.getNumberOfItems_0().toString_0())
            l_totalNumberNode.appendChild_1(l_totalNumberTextNode)
            l_totalWeightNode := l_document.createElement_1(BasketData.f_TOTALWEIGHT)
            l_totalWeightTextNode := l_document.createTextNode_1(l_basketInterface.getTotalWeight_0().toString_0())
            l_totalWeightNode.appendChild_1(l_totalWeightTextNode)
            l_subTotalNode := l_document.createElement_1(BasketData.f_SUBTOTAL)
            l_subTotalTextNode := l_document.createTextNode_1(l_basketInterface.getSubTotal_0().toString_0())
            l_subTotalNode.appendChild_1(l_subTotalTextNode)
            l_basketNode.appendChild_1(l_totalNumberNode)
            l_basketNode.appendChild_1(l_totalWeightNode)
            l_basketNode.appendChild_1(l_subTotalNode)
            return l_basketNode
        } catch Any as jcaughtN74935e {
            jcaughtN74935 := JR.caught(jcaughtN74935e)
            if (JR.instanceOf(jcaughtN74935, "Exception")) {
                l_e := jcaughtN74935
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN74935
            }
        }
    }
    addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this)
    }
    view_0() {
        try {
            this.addDomNodeInterfaces_0()
            return super.view_0()
        } catch Any as jcaughtN77030e {
            jcaughtN77030 := JR.caught(jcaughtN77030e)
            if (JR.instanceOf(jcaughtN77030, "Exception")) {
                l_e := jcaughtN77030
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN77030
            }
        }
    }
}


