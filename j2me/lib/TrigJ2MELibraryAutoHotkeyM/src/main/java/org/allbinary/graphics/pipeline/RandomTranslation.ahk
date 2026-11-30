; Generated Code Do Not Modify
; package org.allbinary.graphics.pipeline

class RandomTranslation extends JObject {

    initFields_RandomTranslation() {
    }

    jinit_RandomTranslation_0() {
        this.jinit_JObject_0()
        this.initFields_RandomTranslation()
        return this
    }
    static getInstance_2(l_vector, l_howMuch) {
        l_myRandomFactory := MyRandomFactory.getInstance_0()
        l_x := JR.i32(-(l_myRandomFactory.getNextInt_1(l_howMuch)))
        l_y := l_myRandomFactory.getNextInt_1(l_howMuch)
        l_graphicsPipe := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(l_vector)
        l_graphicsPipe.createMatrix_0()
        l_graphicsPipe.translate_2(l_x, l_y)
        return l_graphicsPipe.getMatrix_0()
    }
}


