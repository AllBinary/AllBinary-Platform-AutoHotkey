; Generated Code Do Not Modify
; package views.generic.address.shipping

class AddTaxValidationView extends ShippingAddressView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_AddTaxValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_AddTaxValidationView_1(l_transformInfoInterface) {
        this.jinit_ShippingAddressView_1(l_transformInfoInterface)
        this.initFields_AddTaxValidationView()
        return this
    }
    isValid_0() {
        try {
            this.f_streetAddress := StreetAddress().jinit_StreetAddress_1(this.getRequest_0())
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0())
            l_taxInterface := TaxFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_storeFrontInterface)
            if ((l_taxInterface == JNull)) {
                return false
            }
            if ((JR.eq(l_taxInterface.isValid_2(this.f_streetAddress, l_storeFrontInterface), false))) {
                return false
            }
            l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
            l_streetAddressList := l_billingAddressesEntity.get_0()
            if ((l_streetAddressList == JNull)) {
                return false
            }
            l_size := l_streetAddressList.size_0()
            l_index := 0
            jforN75686 := true
            while ((jforN75686 ? (jforN75686 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_aStreetAddress := l_streetAddressList.get_1(l_index)
                if ((l_aStreetAddress.getName_0().compareTo_1(ShippingAddressData.f_TAX) == 0)) {
                    return false
                }
            }
            return true
        } catch Any as jcaughtN75156e {
            jcaughtN75156 := JR.caught(jcaughtN75156e)
            if (JR.instanceOf(jcaughtN75156, "Exception")) {
                l_e := jcaughtN75156
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN75156
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_storeFrontInterface := StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0())
            l_taxInterface := TaxFactory.getInstance_0().getInstance_2(this.f_abeClientInformation, l_storeFrontInterface)
            if ((l_taxInterface == JNull)) {
                l_stringBuffer.append_1("Unable to Load Tax Component<br/>")
            } else {
                if ((JR.eq(l_taxInterface.isValid_2(this.f_streetAddress, l_storeFrontInterface), false))) {
                    l_stringBuffer.append_1("Unable to validate address with Tax Component<br/>")
                }
            }
            l_billingAddressesEntity := ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0())
            l_streetAddressList := l_billingAddressesEntity.get_0()
            l_size := l_streetAddressList.size_0()
            l_index := 0
            jforN76644 := true
            while ((jforN76644 ? (jforN76644 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_aStreetAddress := l_streetAddressList.get_1(l_index)
                if ((l_aStreetAddress.getName_0().compareTo_1(ShippingAddressData.f_TAX) == 0)) {
                    l_stringBuffer.append_1("Not a valid tax location<br/>")
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN76147e {
            jcaughtN76147 := JR.caught(jcaughtN76147e)
            if (JR.instanceOf(jcaughtN76147, "Exception")) {
                l_e := jcaughtN76147
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to create validateInfo", this, "validationInfo()", l_e)
            }
            return "Error Creating ValidationInfo"
            } else {
                throw jcaughtN76147
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


