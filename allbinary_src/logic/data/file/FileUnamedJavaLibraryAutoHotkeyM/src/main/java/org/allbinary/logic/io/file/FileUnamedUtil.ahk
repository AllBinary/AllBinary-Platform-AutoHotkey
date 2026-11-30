; Generated Code Do Not Modify
; package org.allbinary.logic.io.file

class FileUnamedUtil extends JObject {
    f_commonSeps := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FileUnamedUtil")
            return
        FileUnamedUtil.f_instance := FileUnamedUtil().jinit_FileUnamedUtil_0()
    }

    initFields_FileUnamedUtil() {
        this.f_commonSeps := CommonSeps.getInstance_0()
    }

    jinit_FileUnamedUtil_0() {
        this.jinit_JObject_0()
        this.initFields_FileUnamedUtil()
        return this
    }
    static getInstance_0() {
        return FileUnamedUtil.f_instance
    }
    process_1(l_string) {
        l_simplifiedString := l_string.toLowerCase_0()
        l_simplifiedString := l_simplifiedString.replace_2(this.f_commonSeps.f_SPACE, this.f_commonSeps.f_UNDERSCORE)
        l_simplifiedString := l_simplifiedString.replace_2(this.f_commonSeps.f_DASH, this.f_commonSeps.f_UNDERSCORE)
        return l_simplifiedString
    }
}


