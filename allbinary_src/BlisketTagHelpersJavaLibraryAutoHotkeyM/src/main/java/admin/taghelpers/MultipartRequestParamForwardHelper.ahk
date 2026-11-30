; Generated Code Do Not Modify
; package admin.taghelpers

class MultipartRequestParamForwardHelper extends JObject {
    f_logUtil := JNull
    f_pageContext := JNull
    f_requestMapInterface := JNull
    f_page := JNull
    f_command := JNull
    f_paramVector := JNull

    initFields_MultipartRequestParamForwardHelper() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_MultipartRequestParamForwardHelper_5(l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_MultipartRequestParamForwardHelper()
        this.f_pageContext := l_pageContext
        this.f_page := l_page
        this.f_command := l_command
        this.f_paramVector := l_paramVector
        this.f_requestMapInterface := InventoryItemViewParentTagHelper.getInstance_0().getRequestMapInterface_1(l_parentHelperTag)
        return this
    }
    forward_0() {
        try {
            if (this.shouldForward_0()) {
                l_params := this.getParams_0()
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1(this.f_page)
                l_stringBuffer.append_1(l_params)
                this.f_pageContext.forward_1(l_stringBuffer.toString_0())
            }
        } catch Any as jcaughtN70361e {
            jcaughtN70361 := JR.caught(jcaughtN70361e)
            if (JR.instanceOf(jcaughtN70361, "Exception")) {
                l_e := jcaughtN70361
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "forward()", l_e)
            }
            } else {
                throw jcaughtN70361
            }
        }
    }
    getParams_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_AMP := l_commonSeps.f_AMPERSAND
        l_QUESTION := l_commonSeps.f_QUESTION
        l_EQUALS := l_commonSeps.f_EQUALS
        l_hashMap := this.f_requestMapInterface.getRequestHashMap_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_size := this.f_paramVector.size_0()
        l_index := 0
        jforN71149 := true
        while ((jforN71149 ? (jforN71149 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_key := this.f_paramVector.get_1(l_index)
            l_value := l_hashMap.get_1(l_key)
            if ((l_index != 0)) {
                l_stringBuffer.append_1(l_AMP)
            } else {
                l_stringBuffer.append_1(l_QUESTION)
            }
            l_stringBuffer.append_1(l_key)
            l_stringBuffer.append_1(l_EQUALS)
            l_stringBuffer.append_1(l_value)
        }
        return l_stringBuffer.toString_0()
    }
    shouldForward_0() {
        l_hashMap := this.f_requestMapInterface.getRequestHashMap_0()
        l_requestCommand := l_hashMap.get_1(GLOBALS2.f_ADMINCOMMAND)
        if ((StringValidationUtil.getInstance_0().isEmpty_1(this.f_command) || (((!StringValidationUtil.getInstance_0().isEmpty_1(l_requestCommand)) && (this.f_command.compareTo_1(l_requestCommand) == 0))))) {
            return true
        }
        return false
    }
}


