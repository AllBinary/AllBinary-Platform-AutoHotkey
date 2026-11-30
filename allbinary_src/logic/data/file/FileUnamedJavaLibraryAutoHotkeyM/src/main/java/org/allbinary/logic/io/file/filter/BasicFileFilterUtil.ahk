; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.filter

class BasicFileFilterUtil extends JObject {

    initFields_BasicFileFilterUtil() {
    }
    jinit_BasicFileFilterUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicFileFilterUtil()
        return this
    }
    static getInstance_1(l_extension) {
        l_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_vector.add_1(l_extension)
        l_includeFileExtensionsBooleanFileVisitor := IncludeFileExtensionsBooleanFileVisitor().jinit_IncludeFileExtensionsBooleanFileVisitor_1(l_vector)
        return VisitorFileFilter().jinit_VisitorFileFilter_1(l_includeFileExtensionsBooleanFileVisitor)
    }
}


