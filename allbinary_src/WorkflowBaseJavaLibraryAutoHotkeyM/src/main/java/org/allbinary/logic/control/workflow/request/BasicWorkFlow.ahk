; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow.request

class BasicWorkFlow extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_workFlowDoc := JNull
    f_workFlowName := JNull
    f_storeName := JNull

    initFields_BasicWorkFlow() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_BasicWorkFlow_0() {
        this.jinit_JObject_0()
        this.initFields_BasicWorkFlow()
        this.f_workFlowName := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_workFlowDoc := DomDocumentHelper.create_0()
        l_workFlowNode := this.f_workFlowDoc.createElement_1(WorkFlowData.getInstance_0().f_WORKFLOW)
        this.f_workFlowDoc.appendChild_1(l_workFlowNode)
        return this
    }
    jinit_BasicWorkFlow_2(l_hashMap, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_BasicWorkFlow()
        l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        this.f_storeName := l_weblisketSession.getStoreName_0()
        l_requestHashMap := RequestParams().jinit_RequestParams_1(l_pageContext).toHashMap_0()
        this.f_workFlowName := l_requestHashMap.get_1(WorkFlowData.getInstance_0().f_NAME)
        this.f_workFlowDoc := DomDocumentHelper.create_1(l_requestHashMap.get_1(WorkFlowData.getInstance_0().f_DATA))
        return this
    }
    jinit_BasicWorkFlow_1(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_BasicWorkFlow()
        this.f_workFlowName := l_hashMap.get_1(WorkFlowData.getInstance_0().f_NAME)
        this.f_storeName := l_hashMap.get_1(StoreFrontData.getInstance_0().f_NAME)
        this.f_workFlowDoc := DomDocumentHelper.create_1(l_hashMap.get_1(WorkFlowData.getInstance_0().f_DATA))
        return this
    }
    getName_0() {
        return this.f_workFlowName
    }
    getStoreName_0() {
        return this.f_storeName
    }
    getKey_0() {
        return this.getName_0()
    }
    toVector_0() {
        l_values := BasicArrayListD().jinit_BasicArrayListD_0()
        l_values.add_1(this.f_workFlowName)
        l_values.add_1(this.f_storeName)
        l_values.add_1(XmlDocumentHelper.toString_1(this.f_workFlowDoc))
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_values.add_1(l_time)
        l_values.add_1(l_time)
        return l_values
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(WorkFlowData.getInstance_0().f_NAME, this.f_workFlowName)
        l_hashMap.put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
        l_hashMap.put_2(WorkFlowData.getInstance_0().f_DATA, XmlDocumentHelper.toString_1(this.f_workFlowDoc))
        l_calendar := Calendar.getInstance_0()
        l_time := JString.newString_1(l_calendar.getTimeInMillis_0().toString_0())
        l_hashMap.put_2(EntryData.getInstance_0().f_LASTMODIFIED, l_time)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        try {
            l_hashMap := this.toHashMap_0()
            l_keySet := l_hashMap.keySet_0()
            l_node := l_document.createElement_1(WorkFlowData.getInstance_0().f_WORKFLOW)
            l_nameArray := l_keySet.toArray_0()
            l_size := l_nameArray.Length
            l_index := 0
            jforN74807 := true
            while ((jforN74807 ? (jforN74807 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_name := l_nameArray[l_index + 1]
                l_value := l_hashMap.get_1(l_name)
                l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, l_name, l_value))
            }
            return l_node
        } catch Any as jcaughtN74547e {
            jcaughtN74547 := JR.caught(jcaughtN74547e)
            if (JR.instanceOf(jcaughtN74547, "Exception")) {
                l_e := jcaughtN74547
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlNode()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN74547
            }
        }
    }
    toXmlDoc_0() {
        try {
            return this.f_workFlowDoc
        } catch Any as jcaughtN75315e {
            jcaughtN75315 := JR.caught(jcaughtN75315e)
            if (JR.instanceOf(jcaughtN75315, "Exception")) {
                l_e := jcaughtN75315
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "toXmlDoc()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN75315
            }
        }
    }
    isValid_0() {
        try {
            l_returnBoolean := true
            if ((this.f_workFlowName == JNull)) {
                l_returnBoolean := false
            }
            return l_returnBoolean
        } catch Any as jcaughtN75532e {
            jcaughtN75532 := JR.caught(jcaughtN75532e)
            if (JR.instanceOf(jcaughtN75532, "Exception")) {
                l_e := jcaughtN75532
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN75532
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            if ((this.f_workFlowName == JNull)) {
                l_stringBuffer.append_1("No WorkFlow name specified.")
            }
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN75869e {
            jcaughtN75869 := JR.caught(jcaughtN75869e)
            if (JR.instanceOf(jcaughtN75869, "Exception")) {
                l_e := jcaughtN75869
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Getting Validation Info"
            } else {
                throw jcaughtN75869
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
}


