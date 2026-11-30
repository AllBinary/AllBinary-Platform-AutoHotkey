; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money

class Money extends JObject {
    f_units := JNull
    f_DEFAULT_CURRENCY := JNull

    initFields_Money() {
        this.f_DEFAULT_CURRENCY := "USD"
    }
    jinit_Money_1_Money(l_money) {
        this.jinit_JObject_0()
        this.initFields_Money()
        this.f_units := l_money.getUnits_0()
        return this
    }
    jinit_Money_0() {
        this.jinit_JObject_0()
        this.initFields_Money()
        this.f_units := 0
        return this
    }
    jinit_Money_1_String(l_usDollarStr) {
        this.jinit_JObject_0()
        this.initFields_Money()
        if (((l_usDollarStr != JNull) && StringValidationUtil.getInstance_0().isNumber_1(l_usDollarStr))) {
            this.f_units := this.convertUsdToUnits_1(l_usDollarStr)
        }
        return this
    }
    jinit_Money_1_long(l_units) {
        this.jinit_JObject_0()
        this.initFields_Money()
        this.f_units := l_units
        return this
    }
    isValid_0() {
        if ((((this.f_units != JNull) && (this.f_units.longValue_0() > 0)) && (this.f_units.longValue_0() < Long.f_MAX_VALUE))) {
            return true
        } else {
            return false
        }
    }
    add_1_Money(l_moreMoney) {
        this.add_1(l_moreMoney.toString_0())
    }
    add_1_String(l_usDollarStr) {
        this.f_units := (this.f_units.longValue_0() + this.convertUsdToUnits_1(l_usDollarStr))
    }
    subtract_1(l_usDollarStr) {
        this.f_units := (this.f_units.longValue_0() - this.convertUsdToUnits_1(l_usDollarStr))
    }
    multiply_1_Float(l_multiplier) {
        this.f_units := JR.f32(JR.f32(JR.f32(this.f_units.longValue_0()) * l_multiplier.floatValue_0())).longValue_0()
    }
    multiply_1_int(l_multiplier) {
        this.f_units := (this.f_units.longValue_0() * l_multiplier)
    }
    convertUnitsTo_1(l_currency) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        if ((l_currency.compareTo_1(this.f_DEFAULT_CURRENCY) == 0)) {
            l_dollar := JR.ldiv(this.f_units.longValue_0(), 100)
            l_cents := (this.f_units.longValue_0() - ((l_dollar * 100)))
            l_stringBuffer.append_1(l_dollar.toString_0())
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
            if ((l_cents < 10)) {
                l_stringBuffer.append_1(CommonPhoneStrings.getInstance_0().f_ZERO)
            }
            l_stringBuffer.append_1(l_cents.toString_0())
        }
        return l_stringBuffer.toString_0()
    }
    convertUsdToUnits_1(l_usDollarStr) {
        l_localUnit := 0
        l_index := l_usDollarStr.indexOf_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
        l_stringUtil := StringUtil.getInstance_0()
        l_dollarStr := l_stringUtil.f_EMPTY_STRING
        l_centsStr := l_stringUtil.f_EMPTY_STRING
        if ((l_index < 1)) {
            l_dollarStr := JString.newString_1(l_usDollarStr)
            l_centsStr := "00"
        } else {
            l_dollarStr := JString.newString_1(l_usDollarStr.substring_2(0, l_index))
            l_centsStr := JString.newString_1(l_usDollarStr.substring_1(JR.i32(l_index + 1)))
        }
        l_localUnit := (l_dollarStr.longValue_0() * 100).longValue_0()
        l_localUnit := (l_localUnit + l_centsStr.longValue_0())
        return l_localUnit
    }
    getUnits_0() {
        return this.f_units.longValue_0()
    }
    getUnitsLong_0() {
        return this.f_units
    }
    toString_0() {
        return JString.newString_1(this.convertUnitsTo_1(this.f_DEFAULT_CURRENCY))
    }
    add_1(a1) {
        if (JR.isStr(a1))
            return this.add_1_String(a1)
        if (JR.isA(a1, "Money"))
            return this.add_1_Money(a1)
        return this.add_1_String(a1)
    }
    multiply_1(a1) {
        if (JR.isInt(a1))
            return this.multiply_1_int(a1)
        if (JR.isNum(a1))
            return this.multiply_1_Float(a1)
        return this.multiply_1_int(a1)
    }
    jinit_Money_1(a1) {
        if (JR.isInt(a1))
            return this.jinit_Money_1_long(a1)
        if (JR.isStr(a1))
            return this.jinit_Money_1_String(a1)
        if (JR.isA(a1, "Money"))
            return this.jinit_Money_1_Money(a1)
        return this.jinit_Money_1_long(a1)
    }
}


