; Generated Code Do Not Modify
; package org.allbinary.business.user.address

class StreetAddress extends JObject {
    f_logUtil := JNull
    f_id := JNull
    f_name := JNull
    f_street := JNull
    f_city := JNull
    f_state := JNull
    f_code := JNull
    f_country := JNull
    f_isDefault := false

    initFields_StreetAddress() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_isDefault := false
    }
    jinit_StreetAddress_0() {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        return this
    }
    jinit_StreetAddress_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        l_nameNode := DomSearchHelper.getNode_2(StreetAddressData.f_NAME, l_node.getChildNodes_0())
        this.f_name := DomNodeHelper.getTextNodeValue_1(l_nameNode)
        l_streetNode := DomSearchHelper.getNode_2(StreetAddressData.f_STREET, l_node.getChildNodes_0())
        this.f_street := DomNodeHelper.getTextNodeValue_1(l_streetNode)
        l_cityNode := DomSearchHelper.getNode_2(StreetAddressData.f_CITY, l_node.getChildNodes_0())
        this.f_city := DomNodeHelper.getTextNodeValue_1(l_cityNode)
        l_stateNode := DomSearchHelper.getNode_2(StreetAddressData.f_STATE, l_node.getChildNodes_0())
        this.f_state := DomNodeHelper.getTextNodeValue_1(l_stateNode)
        l_codeNode := DomSearchHelper.getNode_2(StreetAddressData.f_CODE, l_node.getChildNodes_0())
        this.f_code := DomNodeHelper.getTextNodeValue_1(l_codeNode)
        l_countryNode := DomSearchHelper.getNode_2(StreetAddressData.f_COUNTRY, l_node.getChildNodes_0())
        this.f_country := DomNodeHelper.getTextNodeValue_1(l_countryNode)
        this.log_0()
        return this
    }
    jinit_StreetAddress_1_StreetAddress(l_streetAddress) {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        this.f_id := l_streetAddress.getId_0()
        this.f_name := l_streetAddress.getName_0()
        this.f_street := l_streetAddress.getStreet_0()
        this.f_city := l_streetAddress.getCity_0()
        this.f_state := l_streetAddress.getState_0()
        this.f_code := l_streetAddress.getCode_0()
        this.f_country := l_streetAddress.getCountry_0()
        this.f_isDefault := l_streetAddress.isDefault_0()
        this.log_0()
        return this
    }
    jinit_StreetAddress_1_HttpServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        this.setId_1(l_request.getParameter_1(StreetAddressData.f_ID))
        this.setName_1(l_request.getParameter_1(StreetAddressData.f_NAME))
        this.setStreet_1(l_request.getParameter_1(StreetAddressData.f_STREET))
        this.setCity_1(l_request.getParameter_1(StreetAddressData.f_CITY))
        this.setState_1(l_request.getParameter_1(StreetAddressData.f_STATE))
        this.setCode_1(l_request.getParameter_1(StreetAddressData.f_CODE))
        this.setCountry_1(l_request.getParameter_1(StreetAddressData.f_COUNTRY))
        this.log_0()
        return this
    }
    jinit_StreetAddress_6(l_name, l_street, l_city, l_state, l_code, l_country) {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        this.f_name := l_name
        this.f_street := l_street
        this.f_city := l_city
        this.f_state := l_state
        this.f_code := l_code
        this.f_country := l_country
        this.log_0()
        return this
    }
    jinit_StreetAddress_1_HashMap(l_address) {
        this.jinit_JObject_0()
        this.initFields_StreetAddress()
        this.f_id := l_address.get_1(StreetAddressData.f_ID)
        this.f_name := l_address.get_1(StreetAddressData.f_NAME)
        this.f_street := l_address.get_1(StreetAddressData.f_STREET)
        this.f_city := l_address.get_1(StreetAddressData.f_CITY)
        this.f_state := l_address.get_1(StreetAddressData.f_STATE)
        this.f_code := l_address.get_1(StreetAddressData.f_CODE)
        this.f_country := l_address.get_1(StreetAddressData.f_COUNTRY)
        l_def := l_address.get_1(StreetAddressData.f_DEFAULT)
        if (((l_def != JNull) && (l_def.compareTo_1(StreetAddressData.f_DEFAULT) == 0))) {
            this.f_isDefault := true
        } else {
            this.f_isDefault := false
        }
        this.log_0()
        return this
    }
    log_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGING)) {
            this.f_logUtil.putF_3(("Created Address: `n" . JR.str(this.toHashMap_0())), this, "log")
        }
    }
    setId_1(l_id) {
        this.f_id := l_id
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    setStreet_1(l_value) {
        this.f_street := l_value
    }
    setCity_1(l_value) {
        this.f_city := l_value
    }
    setState_1(l_value) {
        this.f_state := l_value
    }
    setCode_1(l_value) {
        this.f_code := l_value
    }
    setCountry_1(l_value) {
        this.f_country := l_value
    }
    getName_0() {
        return this.f_name
    }
    getStreet_0() {
        return this.f_street
    }
    getCity_0() {
        return this.f_city
    }
    getState_0() {
        return this.f_state
    }
    getCode_0() {
        return this.f_code
    }
    getCountry_0() {
        return this.f_country
    }
    getId_0() {
        return this.f_id
    }
    isDefault_0() {
        return this.f_isDefault
    }
    isEmpty_0() {
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        if (((((((((((((this.getName_0() == JNull) && (this.getName_0().compareTo_1(l_EMPTY_STRING) == 0)) && (this.getStreet_0() == JNull)) && (this.getStreet_0().compareTo_1(l_EMPTY_STRING) == 0)) && (this.getCity_0() == JNull)) && (this.getCity_0().compareTo_1(l_EMPTY_STRING) == 0)) && (this.getState_0() == JNull)) && (this.getState_0().compareTo_1(l_EMPTY_STRING) == 0)) && (this.getCode_0() == JNull)) && (this.getCode_0().compareTo_1(l_EMPTY_STRING) == 0)) && (this.getCountry_0() == JNull)) && (this.getCountry_0().compareTo_1(l_EMPTY_STRING) == 0))) {
            return true
        }
        return false
    }
    isValid_0() {
        l_EMPTY_STRING := StringUtil.getInstance_0().f_EMPTY_STRING
        if (((((((((((((this.getName_0() == JNull) || (this.getName_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getStreet_0() == JNull)) || (this.getStreet_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getCity_0() == JNull)) || (this.getCity_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getState_0() == JNull)) || (this.getState_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getCode_0() == JNull)) || (this.getCode_0().compareTo_1(l_EMPTY_STRING) == 0)) || (this.getCountry_0() == JNull)) || (this.getCountry_0().compareTo_1(l_EMPTY_STRING) == 0))) {
            return false
        }
        return true
    }
    validationInfo_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Address Failed To Validate - All fields must contain data.<br></br>")
        l_stringValidationUtil := StringValidationUtil.getInstance_0()
        if ((!l_stringValidationUtil.isValidRequired_3(this.getName_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid name")
            l_stringBuffer.append_1("<br></br>")
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.getStreet_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid street")
            l_stringBuffer.append_1("<br></br>")
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.getCity_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid city")
            l_stringBuffer.append_1("<br></br>")
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.getState_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid state")
            l_stringBuffer.append_1("<br></br>")
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.getCode_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid zipcode")
            l_stringBuffer.append_1("<br></br>")
        }
        if ((!l_stringValidationUtil.isValidRequired_3(this.getCountry_0(), StreetAddressData.f_MIN, StreetAddressData.f_MAX))) {
            l_stringBuffer.append_1("Please enter a valid country")
            l_stringBuffer.append_1("<br></br>")
        }
        return l_stringBuffer.toString_0()
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(StreetAddressData.f_FORM)
            l_node.appendChild_1(this.toXmlNode_1(l_document))
            return l_node
        } catch Any as jcaughtN76876e {
            jcaughtN76876 := JR.caught(jcaughtN76876e)
            if (JR.instanceOf(jcaughtN76876, "Exception")) {
                l_e := jcaughtN76876
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLLOGGINGERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "toValidationInfoNode", l_e)
            }
            return JNull
            } else {
                throw jcaughtN76876
            }
        }
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(StreetAddressData.f_ID, this.f_id)
        l_hashMap.put_2(StreetAddressData.f_NAME, this.f_name)
        l_hashMap.put_2(StreetAddressData.f_STREET, this.f_street)
        l_hashMap.put_2(StreetAddressData.f_CITY, this.f_city)
        l_hashMap.put_2(StreetAddressData.f_STATE, this.f_state)
        l_hashMap.put_2(StreetAddressData.f_CODE, this.f_code)
        l_hashMap.put_2(StreetAddressData.f_COUNTRY, this.f_country)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_stringUtil := StringUtil.getInstance_0()
        l_hashMap := this.toHashMap_0()
        l_keySet := l_hashMap.keySet_0()
        l_keyArray := l_keySet.toArray_0()
        l_size := l_keyArray.Length
        l_node := l_document.createElement_1(StreetAddressData.f_ADDRESS)
        l_i := 0
        jforN77989 := true
        while ((jforN77989 ? (jforN77989 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_name := l_keyArray[l_i + 1]
            l_value := l_stringUtil.getNonNull_1(l_hashMap.get_1(l_name))
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
        }
        return l_node
    }
    jinit_StreetAddress_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_StreetAddress_1_Node(a1)
        if (JR.isA(a1, "StreetAddress"))
            return this.jinit_StreetAddress_1_StreetAddress(a1)
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_StreetAddress_1_HttpServletRequest(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_StreetAddress_1_HashMap(a1)
        return this.jinit_StreetAddress_1_Node(a1)
    }
}


