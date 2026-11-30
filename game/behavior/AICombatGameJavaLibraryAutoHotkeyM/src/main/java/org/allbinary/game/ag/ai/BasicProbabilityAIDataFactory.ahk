; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class BasicProbabilityAIDataFactory extends JObject {

    initFields_BasicProbabilityAIDataFactory() {
    }

    jinit_BasicProbabilityAIDataFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicProbabilityAIDataFactory()
        return this
    }
    getInstance_0() {
        l_likelyhoodIntegerArray := JR.newArray2(JR.i32(Canvas.f_KEY_NUM9 + 1), 2, JNull)
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_likelyhoodIntegerArray[Canvas.f_UP + 1][1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_likelyhoodIntegerArray[Canvas.f_UP + 1][2] := l_smallIntegerSingletonFactory.getAt_1(10)
        l_likelyhoodIntegerArray[Canvas.f_DOWN + 1][1] := l_smallIntegerSingletonFactory.getAt_1(10)
        l_likelyhoodIntegerArray[Canvas.f_DOWN + 1][2] := l_smallIntegerSingletonFactory.getAt_1(14)
        l_likelyhoodIntegerArray[Canvas.f_LEFT + 1][1] := l_smallIntegerSingletonFactory.getAt_1(14)
        l_likelyhoodIntegerArray[Canvas.f_LEFT + 1][2] := l_smallIntegerSingletonFactory.getAt_1(18)
        l_likelyhoodIntegerArray[Canvas.f_RIGHT + 1][1] := l_smallIntegerSingletonFactory.getAt_1(18)
        l_likelyhoodIntegerArray[Canvas.f_RIGHT + 1][2] := l_smallIntegerSingletonFactory.getAt_1(22)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM7 + 1][1] := l_smallIntegerSingletonFactory.getAt_1(22)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM7 + 1][2] := l_smallIntegerSingletonFactory.getAt_1(26)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM9 + 1][1] := l_smallIntegerSingletonFactory.getAt_1(26)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM9 + 1][2] := l_smallIntegerSingletonFactory.getAt_1(30)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM1 + 1][1] := l_smallIntegerSingletonFactory.getAt_1(30)
        l_likelyhoodIntegerArray[Canvas.f_KEY_NUM1 + 1][2] := l_smallIntegerSingletonFactory.getAt_1(40)
        l_repeatLikelyhoodIntegerArray := JR.newArray(JR.i32(Canvas.f_KEY_NUM9 + 1), JNull)
        l_repeatLikelyhoodIntegerArray[Canvas.f_UP + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_DOWN + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_LEFT + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_RIGHT + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_KEY_NUM7 + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_KEY_NUM9 + 1] := l_smallIntegerSingletonFactory.getAt_1(0)
        l_repeatLikelyhoodIntegerArray[Canvas.f_KEY_NUM1 + 1] := l_smallIntegerSingletonFactory.getAt_1(10)
        l_inputProbability := InputProbability().jinit_InputProbability_4(l_likelyhoodIntegerArray, l_repeatLikelyhoodIntegerArray, 42, NoTimeDelayHelper.f_SINGLETON)
        return l_inputProbability.toHashtable_0()
    }
}


