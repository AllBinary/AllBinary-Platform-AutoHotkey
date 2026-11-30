; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class LimitCommandsVisitor extends Visitor {
    f_isNotSmallDisplay := false

    initFields_LimitCommandsVisitor() {
    }
    jinit_LimitCommandsVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_LimitCommandsVisitor()
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        this.f_isNotSmallDisplay := (((l_displayInfo.isPortrait_0() && (l_displayInfo.getLastHeight_0() > ScreenInfo.getInstance_0().f_SMALL_WIDTH))) || (((!l_displayInfo.isPortrait_0()) && (l_displayInfo.getLastHeight_0() > ScreenInfo.getInstance_0().f_SMALL_HEIGHT))))
        return this
    }
    visit_1(l_anyType) {
        l_command := l_anyType
        l_booleanFactory := BooleanFactory.getInstance_0()
        if ((((this.f_isNotSmallDisplay || (l_command.getPriority_0() == 1)) || (JR.eq(l_command, GameCommandsFactory.getInstance_0().f_EXIT_COMMAND))) || (JR.eq(l_command, GameCommandsFactory.getInstance_0().f_EXIT_WITHOUT_PROGRESS_COMMAND)))) {
            return l_booleanFactory.f_TRUE
        } else {
            return l_booleanFactory.f_FALSE
        }
    }
}


