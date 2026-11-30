; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class AbTransformer extends JObject {
    static jinterfaces := " BasicTransformerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_transformInfoInterface := JNull
    f_inputStream := JNull
    f_uriResolver := JNull

    initFields_AbTransformer() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AbTransformer_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_AbTransformer()
        this.f_transformInfoInterface := l_transformInfoInterface
        return this
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    setInputStream_1(l_inputStream) {
        this.f_inputStream := l_inputStream
    }
    setURIResolver_1(l_uriResolver) {
        this.f_uriResolver := l_uriResolver
    }
    getInputStream_0() {
        return this.f_inputStream
    }
    getURIResolver_0() {
        return this.f_uriResolver
    }
    getStreamSource_0() {
        return StreamSource().jinit_StreamSource_1(this.getInputStream_0())
    }
    translate_1(l_xmlDocumentStr) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XMLLOGGING)) {
                this.f_logUtil.putF_3(("xml: `n" . l_xmlDocumentStr), this, "translate(String xmlDocumentStr)")
            }
            if ((this.getURIResolver_0() == JNull)) {
                throw JR.throwable(Exception().jinit_Exception_1("No URIResolver"))
            }
            l_result := XslHelper.getInstance_0().translate_3(this.getURIResolver_0(), StreamSource().jinit_StreamSource_1(this.getInputStream_0()), StreamSource().jinit_StreamSource_1(StringBufferInputStream().jinit_StringBufferInputStream_1(l_xmlDocumentStr)))
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_XSLLOGGING)) {
                this.f_logUtil.putF_3(("translated xml: " . l_result), this, "translate(String xmlDocumentStr)")
            }
            l_transformInfoObjectConfigGeneratorInterface := TransformInfoObjectConfigGeneratorFactory.getInstance_0().getInstance_1(this.getTransformInfoInterface_0())
            return l_transformInfoObjectConfigGeneratorInterface.process_1(l_result)
        } catch Any as jcaughtN71226e {
            jcaughtN71226 := JR.caught(jcaughtN71226e)
            if (JR.instanceOf(jcaughtN71226, "Exception")) {
                l_e := jcaughtN71226
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(this.f_transformInfoInterface.log_0(), this, "translate(document)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71226
            }
        }
    }
}


