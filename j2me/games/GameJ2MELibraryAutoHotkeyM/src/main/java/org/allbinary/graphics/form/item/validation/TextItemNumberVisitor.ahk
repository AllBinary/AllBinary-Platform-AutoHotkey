; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item.validation

class TextItemNumberVisitor extends Visitor {
    f_logUtil := JNull

    initFields_TextItemNumberVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TextItemNumberVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_TextItemNumberVisitor()
        return this
    }
    visit_1(l_anyType) {
        l_value := l_anyType
        if ((l_value.length_0() < 2)) {
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (l_stringValidationUtil.isNumber_1(l_value)) {
                return BooleanFactory.getInstance_0().f_TRUE
            } else {
                try {
                    TextNotificationUtil.getInstance_0().fireError_1("Numbers Only")
                } catch Any as jcaughtN68640e {
                    jcaughtN68640 := JR.caught(jcaughtN68640e)
                    if (JR.instanceOf(jcaughtN68640, "Exception")) {
                        l_e := jcaughtN68640
                    l_commonStrings := CommonStrings.getInstance_0()
                    this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_VISIT, l_e)
                    } else {
                        throw jcaughtN68640
                    }
                }
                return BooleanFactory.getInstance_0().f_FALSE
            }
        } else {
            return BooleanFactory.getInstance_0().f_FALSE
        }
    }
}


