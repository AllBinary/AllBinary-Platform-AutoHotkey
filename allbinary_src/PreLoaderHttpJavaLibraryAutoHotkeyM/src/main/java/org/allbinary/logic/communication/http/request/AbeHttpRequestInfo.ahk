; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class AbeHttpRequestInfo extends JObject {
    f_NAME := JNull
    f_abeHttpRequestInfoData := JNull
    f_commonSeps := JNull
    f_httpUserAgent := JNull
    f_remoteAddress := JNull
    f_remoteHost := JNull
    f_remoteHostByAddr := JNull
    f_remotePort := JNull
    f_requestedFilePath := JNull

    initFields_AbeHttpRequestInfo() {
        this.f_NAME := "AbeHttpRequestInfo"
        this.f_abeHttpRequestInfoData := AbeHttpRequestInfoData.getInstance_0()
        this.f_commonSeps := CommonSeps.getInstance_0()
    }
    jinit_AbeHttpRequestInfo_1_HashMap(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_AbeHttpRequestInfo()
        l_stringUtil := StringUtil.getInstance_0()
        this.f_httpUserAgent := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_HTTP_USER_AGENT))
        this.f_remoteAddress := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_REMOTE_ADDRESS))
        this.f_remoteHost := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_REMOTE_HOST))
        this.f_remoteHostByAddr := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_REMOTE_HOST_BY_ADDRESS))
        this.f_remotePort := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_REMOTE_PORT))
        this.f_requestedFilePath := l_stringUtil.getNonNull_1(l_hashMap.get_1(this.f_abeHttpRequestInfoData.f_REQUEST_FILE_PATH))
        return this
    }
    jinit_AbeHttpRequestInfo_1_HttpServletRequest(l_httpServletRequest) {
        this.jinit_JObject_0()
        this.initFields_AbeHttpRequestInfo()
        l_stringUtil := StringUtil.getInstance_0()
        this.f_httpUserAgent := l_stringUtil.f_EMPTY_STRING
        l_enumuration := l_httpServletRequest.getHeaderNames_0()
        while (l_enumuration.hasMoreElements_0()) {
            l_key := l_enumuration.nextElement_0()
            l_value := l_httpServletRequest.getHeader_1(l_key)
            if ((l_key.indexOf_1("user") >= 0)) {
                this.f_httpUserAgent := ((("key: " . l_key) . " value: ") . l_value)
            }
        }
        this.f_remoteHostByAddr := l_stringUtil.f_EMPTY_STRING
        this.f_remoteAddress := l_httpServletRequest.getRemoteAddr_0()
        this.f_remoteHost := l_httpServletRequest.getRemoteHost_0()
        this.f_requestedFilePath := l_httpServletRequest.getServletPath_0()
        this.f_remotePort := JInteger.toString_1(l_httpServletRequest.getRemotePort_0())
        return this
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_HTTP_USER_AGENT, this.f_httpUserAgent)
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_REMOTE_ADDRESS, this.f_remoteAddress)
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_REMOTE_HOST, this.f_remoteHost)
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_REMOTE_HOST_BY_ADDRESS, this.f_remoteHostByAddr)
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_REMOTE_PORT, this.f_remotePort)
        l_hashMap.put_2(this.f_abeHttpRequestInfoData.f_REQUEST_FILE_PATH, this.f_requestedFilePath)
        return l_hashMap
    }
    toVector_0() {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(this.f_httpUserAgent)
        l_vector.add_1(this.f_remoteAddress)
        l_vector.add_1(this.f_remoteHost)
        l_vector.add_1(this.f_remoteHostByAddr)
        l_vector.add_1(this.f_remotePort)
        l_vector.add_1(this.f_requestedFilePath)
        return l_vector
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(this.f_NAME).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_abeHttpRequestInfoData.f_HTTP_USER_AGENT).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_httpUserAgent).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_abeHttpRequestInfoData.f_REMOTE_ADDRESS).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_remoteAddress).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_abeHttpRequestInfoData.f_REMOTE_HOST).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_remoteHost).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_abeHttpRequestInfoData.f_REMOTE_HOST_BY_ADDRESS).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_remoteHostByAddr).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_abeHttpRequestInfoData.f_REMOTE_PORT).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_remotePort).append_1(this.f_commonSeps.f_SPACE).append_1(this.f_abeHttpRequestInfoData.f_REQUEST_FILE_PATH).append_1(this.f_commonSeps.f_COLON_SEP).append_1(this.f_requestedFilePath).toString_0()
    }
    jinit_AbeHttpRequestInfo_1(a1) {
        if (JR.isA(a1, "HashMap"))
            return this.jinit_AbeHttpRequestInfo_1_HashMap(a1)
        if (JR.isA(a1, "HttpServletRequest"))
            return this.jinit_AbeHttpRequestInfo_1_HttpServletRequest(a1)
        return this.jinit_AbeHttpRequestInfo_1_HashMap(a1)
    }
}


