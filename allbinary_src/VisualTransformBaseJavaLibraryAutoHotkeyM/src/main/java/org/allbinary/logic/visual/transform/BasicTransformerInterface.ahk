; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform

class BasicTransformerInterface extends JObject {
    static jinterfaces := " CompositeTransformInfoInterface "

    jinit_BasicTransformerInterface_0() {
        return this
    }
    setInputStream_1(l_inputStream) {
        throw JR.abstractMethod("setInputStream")
    }
    setURIResolver_1(l_uriResolver) {
        throw JR.abstractMethod("setURIResolver")
    }
    getStreamSource_0() {
        throw JR.abstractMethod("getStreamSource")
    }
    getInputStream_0() {
        throw JR.abstractMethod("getInputStream")
    }
    getURIResolver_0() {
        throw JR.abstractMethod("getURIResolver")
    }
    translate_1(l_xmlDocumentStr) {
        throw JR.abstractMethod("translate")
    }
}


