; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class RequestParams extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_map := JNull
    f_KEY := JNull
    f_VALUE := JNull

    initFields_RequestParams() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_KEY := "Key: "
        this.f_VALUE := " Value: "
    }
    jinit_RequestParams_0() {
        this.jinit_JObject_0()
        this.initFields_RequestParams()
        this.f_logUtil.putF_3("New RequestParams Size: 0", this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    jinit_RequestParams_1_HttpServletRequest(l_request) {
        this.jinit_JObject_0()
        this.initFields_RequestParams()
        this.f_map := l_request.getParameterMap_0()
        this.f_logUtil.putF_3(("RequestParams Size: " . JR.str(this.getMap_0().keySet_0().size_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    jinit_RequestParams_1_PageContext(l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_RequestParams()
        this.f_map := l_pageContext.getRequest_0().getParameterMap_0()
        this.f_logUtil.putF_3(("Request Params Size: " . JR.str(this.getMap_0().keySet_0().size_0())), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    setMap_1(l_map) {
        this.f_map := l_map
    }
    getMap_0() {
        return this.f_map
    }
    toXmlNode_1(l_document) {
        try {
            l_node := l_document.createElement_1(RequestData.f_REQUEST)
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_keys := this.f_map.keySet_0()
            l_keyArray := l_keys.toArray_0()
            l_size := l_keyArray.Length
            l_i := 0
            jforN70383 := true
            while ((jforN70383 ? (jforN70383 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_key := l_keyArray[l_i + 1]
                l_values := this.f_map.get_1(l_key)
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_KEY)
                l_stringBuffer.append_1(l_key)
                l_stringBuffer.append_1(this.f_VALUE)
                l_stringBuffer.append_1(l_values[1])
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "toXmlNode(document)")
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_4(l_document, RequestData.f_PARAMETER, JString.newString_1(l_key), JString.newString_1(l_values[1])))
            }
            return l_node
        } catch Any as jcaughtN70106e {
            jcaughtN70106 := JR.caught(jcaughtN70106e)
            if (JR.instanceOf(jcaughtN70106, "Exception")) {
                l_e := jcaughtN70106
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode(document)", l_e)
            return JNull
            } else {
                throw jcaughtN70106
            }
        }
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_keys := this.f_map.keySet_0()
        l_keyArray := l_keys.toArray_0()
        l_size := l_keyArray.Length
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_i := 0
        jforN71336 := true
        while ((jforN71336 ? (jforN71336 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_key := l_keyArray[l_i + 1]
            l_values := this.f_map.get_1(l_key)
            l_hashMap.put_2(JString.newString_1(l_key), JString.newString_1(l_values[1]))
        }
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1("RequestParams: ")
        l_stringBuffer.append_1(this.f_map.toString_0())
        l_stringBuffer.append_1("`ntoHashMap: ")
        l_stringBuffer.append_1(l_hashMap.toString_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "toHashMap()")
        return l_hashMap
    }
    jinit_RequestParams_1(a1) {
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_RequestParams_1_HttpServletRequest(a1)
        if (JR.isA(a1, "PageContext"))
            return this.jinit_RequestParams_1_PageContext(a1)
        return this.jinit_RequestParams_1_HttpServletRequest(a1)
    }
}


