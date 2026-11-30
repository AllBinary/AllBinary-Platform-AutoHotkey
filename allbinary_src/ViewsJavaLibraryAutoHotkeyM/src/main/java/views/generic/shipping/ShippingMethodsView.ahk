; Generated Code Do Not Modify
; package views.generic.shipping

class ShippingMethodsView extends HttpStoreComponentView {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_shippingMethods := JNull
    f_storeFrontInterface := JNull

    initFields_ShippingMethodsView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ShippingMethodsView_1(l_transformInfoInterface) {
        this.jinit_HttpStoreComponentView_1(l_transformInfoInterface)
        this.initFields_ShippingMethodsView()
        this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0())
        this.f_shippingMethods := ShippingMethods().jinit_ShippingMethods_2(this.f_abeClientInformation, this.f_storeFrontInterface)
        return this
    }
    toXmlNode_1(l_document) {
        try {
            l_shippingMethodsNode := l_document.createElement_1(ShippingMethodsData.f_SHIPPINGMETHODSORDERSUMMARIES)
            l_order := this.getWeblisketSession_0().getOrder_0()
            l_basket := this.getWeblisketSession_0().getOrder_0().getBasket_0()
            l_shippingAddressesEntityInterface := ShippingAddressesEntityFactory.getInstance_0().getInstance_1(this.getWeblisketSession_0().getUserName_0())
            l_streetAddress := l_shippingAddressesEntityInterface.getDefault_0()
            l_shippingVector := this.f_shippingMethods.get_0()
            l_size := l_shippingVector.size_0()
            l_index := 0
            jforN73755 := true
            while ((jforN73755 ? (jforN73755 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_shippingMethodNode := l_document.createElement_1(ShippingMethodsData.f_SHIPPINGMETHODORDERSUMMARY)
                l_shipping := l_shippingVector.get_1(l_index)
                l_shippingView := l_shipping
                l_shippingMethodNode.appendChild_1(l_shippingView.toXmlNode_1(l_document))
                l_shippingCost := l_shipping.getCost_1(l_order)
                l_subTotal := l_basket.getSubTotal_0()
                l_taxRate := TaxFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, this.f_storeFrontInterface).getTaxRate_2(l_streetAddress, this.f_storeFrontInterface)
                l_tax := Money().jinit_Money_0()
                l_total := Money().jinit_Money_0()
                l_total.add_1(l_shippingCost.toString_0())
                l_total.add_1(l_subTotal.toString_0())
                l_tax.add_1(l_total.toString_0())
                l_tax.multiply_1(l_taxRate)
                l_total.add_1(l_tax.toString_0())
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodsData.f_SHIPPINGCOST, l_shippingCost.toString_0()))
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodsData.f_TAXRATE, l_taxRate.toString_0()))
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodsData.f_SUBTOTAL, l_subTotal.toString_0()))
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodsData.f_TAX, l_tax.toString_0()))
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ShippingMethodsData.f_TOTAL, l_total.toString_0()))
                l_shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, EntryData.getInstance_0().f_DEFAULT, this.f_shippingMethods.getDefault_0().getName_0()))
                l_shippingMethodsNode.appendChild_1(l_shippingMethodNode)
            }
            return l_shippingMethodsNode
        } catch Any as jcaughtN73377e {
            jcaughtN73377 := JR.caught(jcaughtN73377e)
            if (JR.instanceOf(jcaughtN73377, "Exception")) {
                l_e := jcaughtN73377
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGINGERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_FAILURE, this, "toXmlNode", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN73377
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
        } catch Any as jcaughtN75359e {
            jcaughtN75359 := JR.caught(jcaughtN75359e)
            if (JR.instanceOf(jcaughtN75359, "Exception")) {
                l_e := jcaughtN75359
            l_error := "Failed to view ShippingMethods"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "view()", l_e)
            }
            return l_error
            } else {
                throw jcaughtN75359
            }
        }
    }
}


