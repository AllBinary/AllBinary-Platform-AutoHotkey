; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class LastKeyAIVisitor extends Visitor {
    f_logUtil := JNull
    f_TRUE := JNull

    initFields_LastKeyAIVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_TRUE := BooleanFactory.getInstance_0().f_TRUE
    }
    jinit_LastKeyAIVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_LastKeyAIVisitor()
        return this
    }
    visit_1(l_anyType) {
        try {
            l_basicAI := l_anyType
            l_key := l_basicAI.getLastKey_0()
            if ((l_key != JR.i32(-(1)))) {
                l_basicAI.processKeyAI_1(l_key)
            }
        } catch Any as jcaughtN68929e {
            jcaughtN68929 := JR.caught(jcaughtN68929e)
            if (JR.instanceOf(jcaughtN68929, "Exception")) {
                l_e := jcaughtN68929
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_VISIT, l_e)
            } else {
                throw jcaughtN68929
            }
        }
        return this.f_TRUE
    }
}


