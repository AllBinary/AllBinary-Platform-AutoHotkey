; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class ThrustAIVisitor extends Visitor {
    f_logUtil := JNull
    f_TRUE := JNull

    initFields_ThrustAIVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_TRUE := BooleanFactory.getInstance_0().f_TRUE
    }
    jinit_ThrustAIVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_ThrustAIVisitor()
        return this
    }
    visit_1(l_anyType) {
        try {
            l_basicAI := l_anyType
            l_basicAI.processKeyAI_1(Canvas.f_UP)
        } catch Any as jcaughtN75425e {
            jcaughtN75425 := JR.caught(jcaughtN75425e)
            if (JR.instanceOf(jcaughtN75425, "Exception")) {
                l_e := jcaughtN75425
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_VISIT, l_e)
            } else {
                throw jcaughtN75425
            }
        }
        return this.f_TRUE
    }
}


