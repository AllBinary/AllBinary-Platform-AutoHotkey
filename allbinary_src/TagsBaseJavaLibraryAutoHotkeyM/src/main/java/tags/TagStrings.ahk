; Generated Code Do Not Modify
; package tags

class TagStrings extends JObject {
    f_DO_START_TAG := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TagStrings")
            return
        TagStrings.f_instance := TagStrings().jinit_TagStrings_0()
    }

    initFields_TagStrings() {
        this.f_DO_START_TAG := "doStartTag"
    }

    jinit_TagStrings_0() {
        this.jinit_JObject_0()
        this.initFields_TagStrings()
        return this
    }
    static getInstance_0() {
        return TagStrings.f_instance
    }
}


