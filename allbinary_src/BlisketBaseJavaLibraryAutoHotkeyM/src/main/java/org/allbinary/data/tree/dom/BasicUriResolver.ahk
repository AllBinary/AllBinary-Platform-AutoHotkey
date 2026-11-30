; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class BasicUriResolver extends JObject {
    static jinterfaces := " URIResolver "
    f_logUtil := JNull
    f_uriResolverStrings := JNull
    f_extension := JNull

    initFields_BasicUriResolver() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_uriResolverStrings := URIResolverStrings.getInstance_0()
    }
    jinit_BasicUriResolver_1(l_extension) {
        this.jinit_JObject_0()
        this.initFields_BasicUriResolver()
        this.f_extension := l_extension
        return this
    }
    getExtension_0() {
        return this.f_extension
    }
    resolve_2(l_href, l_base) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
            l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
            l_stringBuffer.append_1(l_href)
            l_abPath := AbFilePath().jinit_AbFilePath_1(l_stringBuffer.toString_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XMLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_ATTEMPT)
                l_stringBuffer.append_1(l_href)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_BASE)
                l_stringBuffer.append_1(l_base)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_NEW_PATH)
                l_stringBuffer.append_1(l_abPath.toString_0())
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_NOTE)
                l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_URL_GLOBAL)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_REQUIRED_EXTENSION)
                l_stringBuffer.append_1(this.f_extension)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_uriResolverStrings.f_RESOLVE)
            }
            return StreamSource().jinit_StreamSource_1(CryptFileReader().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION).getInputStream_1(l_abPath))
        } catch Any as jcaughtN69683e {
            jcaughtN69683 := JR.caught(jcaughtN69683e)
            if (JR.instanceOf(jcaughtN69683, "TransformerException")) {
                l_e := jcaughtN69683
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69683, "Exception")) {
                l_e := jcaughtN69683
            throw JR.throwable(TransformerException().jinit_TransformerException_1(l_e))
            } else {
                throw jcaughtN69683
            }
        }
    }
    toString_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
            l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
            l_stringBuffer.append_1(this.f_uriResolverStrings.f_IMPORT_URL)
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70815e {
            jcaughtN70815 := JR.caught(jcaughtN70815e)
            if (JR.instanceOf(jcaughtN70815, "Exception")) {
                l_e := jcaughtN70815
            return "BasicUriResolver - Does not work without webapp path should be changed"
            } else {
                throw jcaughtN70815
            }
        }
    }
}


