; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http

class AcceptableResponse extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_AcceptableResponse() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AcceptableResponse_3(l_candidate, l_tagName, l_index) {
        this.jinit_JObject_0()
        this.initFields_AcceptableResponse()
        this.f_logUtil.putF_3(l_tagName, this, this.f_commonStrings.f_CONSTRUCTOR)
        l_acceptableResponseUtil := AcceptableResponseUtil.getInstance_0()
        l_acceptableResponseUtil.f_candidateVector.addAt_2(l_index, l_candidate)
        l_acceptableResponseUtil.f_tagNameVector.addAt_2(l_index, l_tagName)
        return this
    }
}


