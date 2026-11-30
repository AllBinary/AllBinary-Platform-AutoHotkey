; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class CustomUriResolver extends JObject {
    static jinterfaces := " URIResolver "
    f_logUtil := JNull
    f_uriResolverStrings := JNull
    f_path := JNull
    f_basicURIResolver := JNull

    initFields_CustomUriResolver() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_uriResolverStrings := URIResolverStrings.getInstance_0()
    }
    jinit_CustomUriResolver_2(l_path, l_basicURIResolver) {
        this.jinit_JObject_0()
        this.initFields_CustomUriResolver()
        this.f_path := l_path
        this.f_basicURIResolver := l_basicURIResolver
        return this
    }
    resolve_2(l_href, l_base) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_path)
            l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
            l_stringBuffer.append_1(l_href)
            l_fileAbPath := AbFilePath().jinit_AbFilePath_1(l_stringBuffer.toString_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XMLLOGGING)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_ATTEMPT)
                l_stringBuffer.append_1(l_href)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_BASE)
                l_stringBuffer.append_1(l_base)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_NEW_PATH)
                l_stringBuffer.append_1(l_fileAbPath.toString_0())
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_NOTE)
                l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_URL_GLOBAL)
                l_stringBuffer.append_1(this.f_uriResolverStrings.f_REQUIRED_EXTENSION)
                l_stringBuffer.append_1(this.f_basicURIResolver.getExtension_0())
            }
            return StreamSource().jinit_StreamSource_1(CryptFileReader().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION).getInputStream_1(l_fileAbPath))
        } catch Any as jcaughtN69782e {
            jcaughtN69782 := JR.caught(jcaughtN69782e)
            if (JR.instanceOf(jcaughtN69782, "TransformerException")) {
                l_e := jcaughtN69782
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN69782, "Exception")) {
                l_e := jcaughtN69782
            throw JR.throwable(TransformerException().jinit_TransformerException_1(l_e))
            } else {
                throw jcaughtN69782
            }
        }
    }
    toString_0() {
        return this.f_path
    }
}


