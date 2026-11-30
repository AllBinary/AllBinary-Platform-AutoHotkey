; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http

class AcceptableResponseUtil extends JObject {
    f_candidateVector := JNull
    f_tagNameVector := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AcceptableResponseUtil")
            return
        AcceptableResponseUtil.f_instance := AcceptableResponseUtil().jinit_AcceptableResponseUtil_0()
        TsUtil.getInstance_0().hashCode_1(AcceptableResponseFactory.getInstance_0().f_HTML)
    }

    initFields_AcceptableResponseUtil() {
        this.f_candidateVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_tagNameVector := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_AcceptableResponseUtil_0() {
        this.jinit_JObject_0()
        this.initFields_AcceptableResponseUtil()
        return this
    }
    static getInstance_0() {
        return AcceptableResponseUtil.f_instance
    }
    
    get_1(l_index) {
        return this.f_candidateVector.get_1(l_index)
    }
    getTagName_1(l_index) {
        return this.f_tagNameVector.get_1(l_index)
    }
    size_0() {
        return this.f_candidateVector.size_0()
    }
}


