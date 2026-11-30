; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.money.payment

class Payment extends JObject {
    static jinterfaces := " PaymentInterface DomNodeInterface "
    f_name := JNull
    f_expiration := JNull
    f_encryption := JNull
    f_number := JNull
    f_id := JNull
    f_type := JNull
    f_tenderType := JNull
    f_transactionType := JNull
    f_aba := JNull
    f_account := JNull
    f_accountType := JNull
    f_authorizationCode := JNull
    f_checkNumber := JNull
    f_checkType := JNull
    f_driversLicense := JNull
    f_magneticInkCheckReader := JNull
    f_isDefault := false

    initFields_Payment() {
        this.f_isDefault := false
    }
    jinit_Payment_1_HashMap(l_payment) {
        this.jinit_JObject_0()
        this.initFields_Payment()
        this.f_name := l_payment.get_1(PaymentData.f_NAME)
        this.f_type := l_payment.get_1(PaymentData.f_TYPE)
        this.f_expiration := l_payment.get_1(PaymentData.f_EXPIRATION)
        this.f_encryption := l_payment.get_1(EntryData.getInstance_0().f_ENCRYPTION)
        this.f_number := SuperCrypt().jinit_SuperCrypt_1(this.f_encryption.intValue_0()).decrypt_1(l_payment.get_1(PaymentData.f_NUMBER))
        this.f_id := l_payment.get_1(PaymentData.f_ID)
        l_def := l_payment.get_1(EntryData.getInstance_0().f_DEFAULT)
        if (((l_def != JNull) && (l_def.compareTo_1(EntryData.getInstance_0().f_DEFAULT) == 0))) {
            this.f_isDefault := true
        } else {
            this.f_isDefault := false
        }
        this.f_tenderType := l_payment.get_1(PaymentData.f_TENDERTYPE)
        this.f_transactionType := l_payment.get_1(PaymentData.f_TRANSACTIONTYPE)
        this.f_aba := l_payment.get_1(PaymentData.f_ABA)
        this.f_account := l_payment.get_1(PaymentData.f_ACCOUNT)
        this.f_accountType := l_payment.get_1(PaymentData.f_ACCOUNTTYPE)
        this.f_authorizationCode := l_payment.get_1(PaymentData.f_AUTHORIZATIONCODE)
        this.f_checkNumber := l_payment.get_1(PaymentData.f_CHECKNUMBER)
        this.f_checkType := l_payment.get_1(PaymentData.f_CHECKTYPE)
        this.f_driversLicense := l_payment.get_1(PaymentData.f_DRIVERSLICENSE)
        this.f_magneticInkCheckReader := l_payment.get_1(PaymentData.f_MAGNETICINKCHECKREADER)
        return this
    }
    jinit_Payment_1_ServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_Payment()
        this.f_name := l_request.getParameter_1(PaymentData.f_NAME)
        this.f_type := l_request.getParameter_1(PaymentData.f_TYPE)
        this.f_expiration := l_request.getParameter_1(PaymentData.f_EXPIRATION)
        this.f_number := l_request.getParameter_1(PaymentData.f_NUMBER)
        this.f_tenderType := l_request.getParameter_1(PaymentData.f_TENDERTYPE)
        this.f_transactionType := l_request.getParameter_1(PaymentData.f_TRANSACTIONTYPE)
        this.f_aba := l_request.getParameter_1(PaymentData.f_ABA)
        this.f_account := l_request.getParameter_1(PaymentData.f_ACCOUNT)
        this.f_accountType := l_request.getParameter_1(PaymentData.f_ACCOUNTTYPE)
        this.f_authorizationCode := l_request.getParameter_1(PaymentData.f_AUTHORIZATIONCODE)
        this.f_checkNumber := l_request.getParameter_1(PaymentData.f_CHECKNUMBER)
        this.f_checkType := l_request.getParameter_1(PaymentData.f_CHECKTYPE)
        this.f_driversLicense := l_request.getParameter_1(PaymentData.f_DRIVERSLICENSE)
        this.f_magneticInkCheckReader := l_request.getParameter_1(PaymentData.f_MAGNETICINKCHECKREADER)
        return this
    }
    jinit_Payment_0() {
        this.jinit_JObject_0()
        this.initFields_Payment()
        return this
    }
    isValid_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_aFalse := false
        if (((this.f_name == JNull) || (this.f_name.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) {
            return l_aFalse
        }
        if (((this.f_type == JNull) || (this.f_type.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) {
            return l_aFalse
        }
        if (((this.f_expiration == JNull) || (this.f_expiration.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) {
            return l_aFalse
        }
        if (((this.f_number == JNull) || (this.f_number.compareTo_1(l_stringUtil.f_EMPTY_STRING) == 0))) {
            return l_aFalse
        }
        if ((this.f_number.length_0() > CreditCardType.f_MAXLEN)) {
            return l_aFalse
        }
        return true
    }
    setTenderType_1(l_value) {
        this.f_tenderType := l_value
    }
    setTransactionType_1(l_value) {
        this.f_transactionType := l_value
    }
    setAuthorizationCode_1(l_value) {
        this.f_authorizationCode := l_value
    }
    setCheckType_1(l_value) {
        this.f_checkType := l_value
    }
    setCheckNumber_1(l_value) {
        this.f_checkNumber := l_value
    }
    setDriversLicense_1(l_value) {
        this.f_driversLicense := l_value
    }
    setMagneticInkCheckReader_1(l_value) {
        this.f_magneticInkCheckReader := l_value
    }
    setAba_1(l_value) {
        this.f_aba := l_value
    }
    setAccountType_1(l_value) {
        this.f_accountType := l_value
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setType_1(l_value) {
        this.f_type := l_value
    }
    setExpiration_1(l_value) {
        this.f_expiration := l_value
    }
    setNumber_1(l_value) {
        this.f_number := l_value
    }
    getId_0() {
        return this.f_id
    }
    getName_0() {
        return this.f_name
    }
    getType_0() {
        return this.f_type
    }
    getExpiration_0() {
        return this.f_expiration
    }
    getEncryption_0() {
        return this.f_encryption
    }
    getNumber_0() {
        return this.f_number
    }
    getTenderType_0() {
        return this.f_tenderType
    }
    getTransactionType_0() {
        return this.f_transactionType
    }
    getAba_0() {
        return this.f_aba
    }
    getAccount_0() {
        return this.f_account
    }
    getAccountType_0() {
        return this.f_accountType
    }
    getAuthorizationCode_0() {
        return this.f_authorizationCode
    }
    getCheckNumber_0() {
        return this.f_checkNumber
    }
    getCheckType_0() {
        return this.f_checkType
    }
    getDriversLicense_0() {
        return this.f_driversLicense
    }
    getMagneticInkCheckReader_0() {
        return this.f_magneticInkCheckReader
    }
    getLastFour_0() {
        if (((this.f_number.length_0() > PaymentData.f_MIN) && (this.f_number.length_0() <= PaymentData.f_MAX))) {
            return this.f_number.substring_1(JR.i32(this.f_number.length_0() - 4))
        } else {
            return "Invalid #"
        }
    }
    isDefault_0() {
        return this.f_isDefault
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(PaymentData.f_NAME, this.f_name)
        l_hashMap.put_2(PaymentData.f_TYPE, this.f_type)
        l_hashMap.put_2(PaymentData.f_EXPIRATION, this.f_expiration)
        l_hashMap.put_2(PaymentData.f_NUMBER, this.getLastFour_0())
        l_hashMap.put_2(PaymentData.f_TENDERTYPE, this.f_tenderType)
        l_hashMap.put_2(PaymentData.f_TRANSACTIONTYPE, this.f_transactionType)
        l_hashMap.put_2(PaymentData.f_ABA, this.f_aba)
        l_hashMap.put_2(PaymentData.f_ACCOUNT, this.f_account)
        l_hashMap.put_2(PaymentData.f_ACCOUNTTYPE, this.f_accountType)
        l_hashMap.put_2(PaymentData.f_AUTHORIZATIONCODE, this.f_authorizationCode)
        l_hashMap.put_2(PaymentData.f_CHECKNUMBER, this.f_checkNumber)
        l_hashMap.put_2(PaymentData.f_DRIVERSLICENSE, this.f_driversLicense)
        l_hashMap.put_2(PaymentData.f_MAGNETICINKCHECKREADER, this.f_magneticInkCheckReader)
        if (this.f_isDefault) {
            l_hashMap.put_2(EntryData.getInstance_0().f_DEFAULT, EntryData.getInstance_0().f_DEFAULT)
        } else {
            l_hashMap.put_2(EntryData.getInstance_0().f_DEFAULT, StringUtil.getInstance_0().f_EMPTY_STRING)
        }
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        l_node := ModDomHelper.createNameValueNodes_3(l_document, PaymentData.f_PAYMENT, l_hashMap)
        return l_node
    }
    toXmlDoc_0() {
        return JNull
    }
    view_0() {
        return JNull
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    validationInfo_0() {
        return JNull
    }
    jinit_Payment_1(a1) {
        if (JR.isA(a1, "HashMap"))
            return this.jinit_Payment_1_HashMap(a1)
        if (JR.isA(a1, "ServletRequest"))
            return this.jinit_Payment_1_ServletRequest(a1)
        return this.jinit_Payment_1_HashMap(a1)
    }
}


