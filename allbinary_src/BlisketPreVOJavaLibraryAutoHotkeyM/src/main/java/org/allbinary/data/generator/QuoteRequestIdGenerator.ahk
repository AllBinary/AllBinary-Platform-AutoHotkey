; Generated Code Do Not Modify
; package org.allbinary.data.generator

class QuoteRequestIdGenerator extends UniqueIdGenerator {
    f_IDFILE := JNull

    initFields_QuoteRequestIdGenerator() {
        this.f_IDFILE := "quoterequestId"
    }
    jinit_QuoteRequestIdGenerator_0() {
        this.jinit_UniqueIdGenerator_0()
        this.initFields_QuoteRequestIdGenerator()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getMainPath_0())
        l_stringBuffer.append_1(PATH_GLOBALS.getInstance_0().f_INIT_PATH)
        l_stringBuffer.append_1(this.f_IDFILE)
        l_stringBuffer.append_1(UniqueIdGenerator.f_EXT)
        super.setFile_2(l_stringBuffer.toString_0(), this.f_IDFILE)
        return this
    }
}


