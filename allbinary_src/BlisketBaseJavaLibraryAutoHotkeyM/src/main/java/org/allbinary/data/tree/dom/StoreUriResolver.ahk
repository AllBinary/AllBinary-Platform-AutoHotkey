; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class StoreUriResolver extends JObject {
    static jinterfaces := " URIResolver "
    f_logUtil := JNull
    f_uriResolverStrings := JNull
    f_basicURIResolver := JNull
    f_parentTransformInfoInterface := JNull

    initFields_StoreUriResolver() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_uriResolverStrings := URIResolverStrings.getInstance_0()
    }
    jinit_StoreUriResolver_2(l_parentTransformInfoInterface, l_basicURIResolver) {
        this.jinit_JObject_0()
        this.initFields_StoreUriResolver()
        this.f_parentTransformInfoInterface := l_parentTransformInfoInterface
        this.f_basicURIResolver := l_basicURIResolver
        return this
    }
    resolve_2(l_href, l_base) {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_transformInfoHttpStoreInterface := this.f_parentTransformInfoInterface
            l_stringBuffer.append_1(URLGLOBALS.getMainPath_0()).append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH).append_1(l_transformInfoHttpStoreInterface.getStoreName_0()).append_1(AbPathData.getInstance_0().f_SEPARATOR).append_1(l_href)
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
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_uriResolverStrings.f_RESOLVE)
            }
            return StreamSource().jinit_StreamSource_1(CryptFileReader().jinit_CryptFileReader_2(TransformInfoTemplateData.getInstance_0().f_UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance_0().f_ENCRYPTED_EXTENSION).getInputStream_1(l_fileAbPath))
        } catch Any as jcaughtN70595e {
            jcaughtN70595 := JR.caught(jcaughtN70595e)
            if (JR.instanceOf(jcaughtN70595, "TransformerException")) {
                l_e := jcaughtN70595
            throw JR.throwable(l_e)
            } else if (JR.instanceOf(jcaughtN70595, "Exception")) {
                l_e := jcaughtN70595
            throw JR.throwable(TransformerException().jinit_TransformerException_1(l_e))
            } else {
                throw jcaughtN70595
            }
        }
    }
    toString_0() {
        try {
            return ((URLGLOBALS.getMainPath_0() . FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH) . "{Store Name if Any}/{import url}")
        } catch Any as jcaughtN71830e {
            jcaughtN71830 := JR.caught(jcaughtN71830e)
            if (JR.instanceOf(jcaughtN71830, "Exception")) {
                l_e := jcaughtN71830
            return "StoreUriResolver - Does not work without webapp path should be changed"
            } else {
                throw jcaughtN71830
            }
        }
    }
}


