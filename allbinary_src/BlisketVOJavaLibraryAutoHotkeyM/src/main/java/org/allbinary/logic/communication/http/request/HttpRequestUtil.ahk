; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class HttpRequestUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HttpRequestUtil")
            return
        HttpRequestUtil.f_instance := HttpRequestUtil().jinit_HttpRequestUtil_0()
    }

    initFields_HttpRequestUtil() {
    }
    static getInstance_0() {
        return HttpRequestUtil.f_instance
    }
    jinit_HttpRequestUtil_0() {
        this.jinit_JObject_0()
        this.initFields_HttpRequestUtil()
        return this
    }
    getLastSeparatorIndex_1(l_requestPath) {
        l_beginIndex := l_requestPath.lastIndexOf_1(AbPathData.getInstance_0().f_SEPARATOR)
        if ((l_beginIndex < 0)) {
            l_beginIndex := l_requestPath.lastIndexOf_1("\")
        }
        return l_beginIndex
    }
    generateFileName_1(l_requestPath) {
        l_beginIndex := this.getLastSeparatorIndex_1(l_requestPath)
        if ((l_beginIndex < 0)) {
            return l_requestPath
        } else {
            return l_requestPath.substring_1(JR.i32(l_beginIndex + 1))
        }
    }
}


