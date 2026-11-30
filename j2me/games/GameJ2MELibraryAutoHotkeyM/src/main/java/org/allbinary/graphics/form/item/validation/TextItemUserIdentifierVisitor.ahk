; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item.validation

class TextItemUserIdentifierVisitor extends Visitor {
    f_logUtil := JNull

    initFields_TextItemUserIdentifierVisitor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TextItemUserIdentifierVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_TextItemUserIdentifierVisitor()
        return this
    }
    visit_1(l_anyType) {
        l_value := l_anyType
        if ((l_value.length_0() < 2)) {
            l_charValue := l_value.charAt_1(0)
            l_stringValidationUtil := StringValidationUtil.getInstance_0()
            if (l_stringValidationUtil.isNumber_1(l_value)) {
                return BooleanFactory.getInstance_0().f_TRUE
            } else if (this.isLetter_1(l_charValue)) {
                return BooleanFactory.getInstance_0().f_TRUE
            } else {
                try {
                    TextNotificationUtil.getInstance_0().fireError_1("Only Letters & Numbers Allowed")
                } catch Any as jcaughtN68721e {
                    jcaughtN68721 := JR.caught(jcaughtN68721e)
                    if (JR.instanceOf(jcaughtN68721, "Exception")) {
                        l_e := jcaughtN68721
                    l_commonStrings := CommonStrings.getInstance_0()
                    this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_VISIT, l_e)
                    } else {
                        throw jcaughtN68721
                    }
                }
                return BooleanFactory.getInstance_0().f_FALSE
            }
        } else {
            return BooleanFactory.getInstance_0().f_FALSE
        }
    }
    isLetter_1(l_charValue) {
        l_value := l_charValue
        return ((((l_value > 64) && (l_value < 91))) || (((l_value > 96) && (l_value < 123))))
    }
}


