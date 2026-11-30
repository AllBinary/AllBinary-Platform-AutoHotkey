; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class URIResolverStrings extends JObject {
    f_IMPORT_URL := JNull
    f_ATTEMPT := JNull
    f_BASE := JNull
    f_NEW_PATH := JNull
    f_NOTE := JNull
    f_URL_GLOBAL := JNull
    f_REQUIRED_EXTENSION := JNull
    f_RESOLVE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "URIResolverStrings")
            return
        URIResolverStrings.f_instance := URIResolverStrings().jinit_URIResolverStrings_0()
    }

    initFields_URIResolverStrings() {
        this.f_IMPORT_URL := "/{import url}"
        this.f_ATTEMPT := "attempt to use xsl:import: href="
        this.f_BASE := "`nBase= "
        this.f_NEW_PATH := "`nNew path= "
        this.f_NOTE := "`nNote: "
        this.f_URL_GLOBAL := " is a urlglobal"
        this.f_REQUIRED_EXTENSION := "`nRequired Extension: "
        this.f_RESOLVE := "resolve"
    }

    jinit_URIResolverStrings_0() {
        this.jinit_JObject_0()
        this.initFields_URIResolverStrings()
        return this
    }
    static getInstance_0() {
        return URIResolverStrings.f_instance
    }
}


