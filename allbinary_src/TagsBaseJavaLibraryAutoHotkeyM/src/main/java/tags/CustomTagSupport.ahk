; Generated Code Do Not Modify
; package tags

class CustomTagSupport extends TagSupport {
    f_commonStrings := JNull
    f_tagStrings := JNull

    initFields_CustomTagSupport() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_tagStrings := TagStrings.getInstance_0()
    }

    jinit_CustomTagSupport_0() {
        this.jinit_TagSupport_0()
        this.initFields_CustomTagSupport()
        return this
    }
}


