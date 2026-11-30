; Generated Code Do Not Modify
; package views.generic.basket.mini

class MiniBasketView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull

    initFields_MiniBasketView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MiniBasketView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_MiniBasketView()
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_basketInterface := this.getWeblisketSession_0().getOrder_0().getBasket_0()
            l_basketNode := l_document.createElement_1(BasketData.f_BASKET)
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
        } catch Any as jcaughtN70606e {
            jcaughtN70606 := JR.caught(jcaughtN70606e)
            if (JR.instanceOf(jcaughtN70606, "Exception")) {
                l_e := jcaughtN70606
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN70606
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
        } catch Any as jcaughtN71617e {
            jcaughtN71617 := JR.caught(jcaughtN71617e)
            if (JR.instanceOf(jcaughtN71617, "Exception")) {
                l_e := jcaughtN71617
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71617
            }
        }
    }
}


