; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class RandomPatrolAI extends BasePatrolAI {
    f_changedDirection := false

    initFields_RandomPatrolAI() {
        this.f_changedDirection := true
    }
    jinit_RandomPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
        this.initFields_RandomPatrolAI()
        this.updateRandomDistance_0()
        return this
    }
    updateRandomDistance_0() {
        this.f_currentDistance := MyRandomFactory.getInstance_0().getAbsoluteNextInt_1(this.f_maxDistance.intValue_0())
    }
    processAI_1(l_allBinaryLayerManager) {
        super.update_0()
        super.processKeyAI_1(this.f_keyDirection)
        if (this.f_changedDirection) {
            super.processKeyAI_1(Canvas.f_KEY_NUM1)
            this.updateRandomDistance_0()
            this.f_changedDirection := false
        }
    }
    nextDirection_0() {
        super.nextDirection_0()
        this.f_changedDirection := true
    }
}


