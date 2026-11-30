; Generated Code Do Not Modify
; package org.allbinary.graphics.pipeline

class RandomRotationFactory extends JObject {
    f_myRandomFactory := JNull
    f_angleFactory := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "RandomRotationFactory")
            return
        RandomRotationFactory.f_instance := RandomRotationFactory().jinit_RandomRotationFactory_0()
    }

    initFields_RandomRotationFactory() {
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
        this.f_angleFactory := AngleFactory.getInstance_0()
    }

    jinit_RandomRotationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RandomRotationFactory()
        return this
    }
    static getInstance_0() {
        return RandomRotationFactory.f_instance
    }
    getInstanceList_2(l_vector, l_howMuch) {
        l_graphicsPipe := BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(l_vector)
        l_graphicsPipe.createMatrix_0()
        l_graphicsPipe.rotateToAngle_1(this.f_angleFactory.getAt_1(this.getNextRandomAngle_1(l_howMuch)))
        return l_graphicsPipe.getMatrix_0()
    }
    getNextRandomAngle_1(l_howMuch) {
        return this.f_myRandomFactory.getNextInt_1(JR.i32(l_howMuch * 10))
    }
}


