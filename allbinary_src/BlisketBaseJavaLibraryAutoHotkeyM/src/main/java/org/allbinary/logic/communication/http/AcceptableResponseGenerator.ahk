; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http

class AcceptableResponseGenerator extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AcceptableResponseGenerator")
            return
        AcceptableResponseGenerator.f_instance := AcceptableResponseGenerator().jinit_AcceptableResponseGenerator_0()
    }

    initFields_AcceptableResponseGenerator() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return AcceptableResponseGenerator.f_instance
    }
    jinit_AcceptableResponseGenerator_0() {
        this.jinit_JObject_0()
        this.initFields_AcceptableResponseGenerator()
        return this
    }
    get_1(l_httpServletRequest) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_acceptableResponseUtil := AcceptableResponseUtil.getInstance_0()
            l_acceptable := l_httpServletRequest.getHeader_1("accept")
            l_result := l_acceptableResponseUtil.getTagName_1(0)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTP)) {
                this.f_logUtil.putF_3(("Request Type: " . l_acceptable), this, l_commonStrings.f_GET)
            }
            if ((l_acceptable != JNull)) {
                l_size := l_acceptableResponseUtil.size_0()
                l_index := 0
                jforN68748 := true
                while ((jforN68748 ? (jforN68748 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                    if ((l_acceptable.compareTo_1(l_acceptableResponseUtil.get_1(l_index)) == 0)) {
                        l_result := l_acceptableResponseUtil.getTagName_1(l_index)
                    }
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTP)) {
                this.f_logUtil.putF_3(("Response Type: " . l_result), this, l_commonStrings.f_GET)
            }
            return l_result
        } catch Any as jcaughtN68410e {
            jcaughtN68410 := JR.caught(jcaughtN68410e)
            if (JR.instanceOf(jcaughtN68410, "Exception")) {
                l_e := jcaughtN68410
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN68410
            }
        }
    }
}


