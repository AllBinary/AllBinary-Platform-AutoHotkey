; Generated Code Do Not Modify
; package views.generic.order

class ValidationView extends OrderView {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull

    initFields_ValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ValidationView_1(l_transformInfoInterface) {
        this.jinit_OrderView_1(l_transformInfoInterface)
        this.initFields_ValidationView()
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if ((JR.eq(this.f_order.isIdValid_0(), false))) {
                return false
            } else {
                this.f_orderHistory := OrderHistoryFactory.getInstance_1(this.f_order.getId_0())
                if (((this.f_orderHistory == JNull) || (JR.eq(this.f_orderHistory.isValid_0(), false)))) {
                    return false
                }
                l_orderItems := OrderItemsEntity().jinit_OrderItemsEntity_0()
                this.f_basketReview := l_orderItems.getBasketReview_1(this.f_order.getId_0())
                if (((this.f_basketReview == JNull) || (JR.eq(this.f_basketReview.isValid_0(), false)))) {
                    return false
                }
            }
            return l_valid
        } catch Any as jcaughtN74198e {
            jcaughtN74198 := JR.caught(jcaughtN74198e)
            if (JR.instanceOf(jcaughtN74198, "Exception")) {
                l_e := jcaughtN74198
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN74198
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((JR.eq(this.f_order.isIdValid_0(), false))) {
                l_stringBuffer.append_1(this.f_order.getIdValidationInfo_0())
            } else {
                this.f_orderHistory := OrderHistoryFactory.getInstance_1(this.f_order.getId_0())
                if (((this.f_orderHistory == JNull) || (JR.eq(this.f_orderHistory.isValid_0(), false)))) {
                    l_stringBuffer.append_1("Order History data error for: ")
                    l_stringBuffer.append_1(this.f_order.getId_0())
                    l_stringBuffer.append_1("<br />")
                }
                l_orderItems := OrderItemsEntity().jinit_OrderItemsEntity_0()
                this.f_basketReview := l_orderItems.getBasketReview_1(this.f_order.getId_0())
                if ((this.f_basketReview == JNull)) {
                    l_stringBuffer.append_1("Order Items data error - does not exist for: ")
                    l_stringBuffer.append_1(this.f_order.getId_0())
                    l_stringBuffer.append_1("<br />")
                } else if ((JR.eq(this.f_basketReview.isValid_0(), false))) {
                    l_stringBuffer.append_1("Order Items data error - not valid for: ")
                    l_stringBuffer.append_1(this.f_order.getId_0())
                    l_stringBuffer.append_1("<br />")
                }
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN74891e {
            jcaughtN74891 := JR.caught(jcaughtN74891e)
            if (JR.instanceOf(jcaughtN74891, "Exception")) {
                l_e := jcaughtN74891
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN74891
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


