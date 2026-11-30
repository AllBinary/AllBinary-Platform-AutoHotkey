; Generated Code Do Not Modify
; package org.allbinary

class AndroidResources extends JObject {
    f_drawable := JNull
    f_id := JNull
    f_layout := JNull
    f_raw := JNull
    f_string := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AndroidResources")
            return
        AndroidResources.f_instance := AndroidResources().jinit_AndroidResources_0()
    }

    initFields_AndroidResources() {
        this.f_drawable := R_drawable().jinit_R_drawable_0()
        this.f_id := R_id().jinit_R_id_0()
        this.f_layout := R_layout().jinit_R_layout_0()
        this.f_raw := R_raw().jinit_R_raw_0()
        this.f_string := R_string().jinit_R_string_0()
    }

    jinit_AndroidResources_0() {
        this.jinit_JObject_0()
        this.initFields_AndroidResources()
        return this
    }
    static getInstance_0() {
        return AndroidResources.f_instance
    }
}


