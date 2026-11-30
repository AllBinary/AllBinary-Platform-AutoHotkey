; Generated Code Do Not Modify
; package org.allbinary.game.layer

class SteeringVisitor extends Visitor {
    f_list := JNull

    initFields_SteeringVisitor() {
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    jinit_SteeringVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_SteeringVisitor()
        return this
    }
    getList_0() {
        return this.f_list
    }
}


