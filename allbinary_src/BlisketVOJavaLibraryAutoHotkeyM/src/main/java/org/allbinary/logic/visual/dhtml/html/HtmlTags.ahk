; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html

class HtmlTags extends JObject {
    f_htmlTagVector := JNull

    initFields_HtmlTags() {
    }
    jinit_HtmlTags_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlTags()
        this.f_htmlTagVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    get_1(l_index) {
        return this.f_htmlTagVector.get_1(l_index)
    }
    add_1(l_htmlTag) {
        this.f_htmlTagVector.add_1(l_htmlTag)
    }
    size_0() {
        return this.f_htmlTagVector.size_0()
    }
}


