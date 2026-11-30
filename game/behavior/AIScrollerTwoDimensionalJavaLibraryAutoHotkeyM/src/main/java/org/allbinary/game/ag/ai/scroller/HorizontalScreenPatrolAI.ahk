; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai.scroller

class HorizontalScreenPatrolAI extends BasicAI {
    f_keyDirection := 0
    f_displayInfoSingleton := JNull
    f_firingX := 0
    f_firedIndex := 0
    f_MAX_FIRE := 0
    f_timeDelayHelper := JNull
    f_secondaryPlayerQueue := JNull
    f_sound_0 := JNull
    static f_SOUND_5 := JNull

    static __New() {
        if (this.Prototype.__Class != "HorizontalScreenPatrolAI")
            return
        HorizontalScreenPatrolAI.f_SOUND_5 := SmallIntegerSingletonFactory.getInstance_0().getAt_1(433)
    }

    initFields_HorizontalScreenPatrolAI() {
        this.f_keyDirection := Canvas.f_LEFT
        this.f_displayInfoSingleton := DisplayInfoSingleton.getInstance_0()
        this.f_firingX := this.f_displayInfoSingleton.getLastHalfWidth_0()
        this.f_firedIndex := 0
        this.f_MAX_FIRE := 28
        this.f_timeDelayHelper := TimeDelayHelper().jinit_TimeDelayHelper_1(240)
        this.f_secondaryPlayerQueue := SecondaryPlayerQueueFactory.getInstance_0()
    }
    jinit_HorizontalScreenPatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) {
        this.jinit_BasicAI_2(l_ownerLayerInterface, l_gameInput)
        this.initFields_HorizontalScreenPatrolAI()
        this.f_sound_0 := l_hashtable.get_1(HorizontalScreenPatrolAI.f_SOUND_5)
        if ((this.f_sound_0 == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("No Sound Provided!!"))
        }
        return this
    }
    processAI_1(l_allBinaryLayerManager) {
        super.processKeyAI_1(this.f_keyDirection)
        if (this.f_timeDelayHelper.isTimeTNT_0()) {
            l_layerInterface := this.getOwnerLayerInterface_0()
            l_currentOwnerLayerX := l_layerInterface.getXP_0()
            if ((l_currentOwnerLayerX < JR.i32(-(l_layerInterface.getWidth_0())))) {
                l_y := MyRandomFactory.getInstance_0().getAbsoluteNextIntAllowZero_1(50)
                l_layerInterface.setPosition_3(JR.i32(JR.i32(this.f_displayInfoSingleton.getLastWidth_0() + l_layerInterface.getWidth_0()) + 50), l_y, l_layerInterface.getZP_0())
                this.f_firedIndex := 0
                this.f_firingX := JR.i32(this.f_displayInfoSingleton.getLastHalfWidth_0() + MyRandomFactory.getInstance_0().getNextInt_1(this.f_displayInfoSingleton.getLastHalfWidth_0()))
                this.f_secondaryPlayerQueue.add_1(this.f_sound_0)
            }
            if (((l_currentOwnerLayerX < this.f_firingX) && (l_currentOwnerLayerX > JR.i32(-(l_layerInterface.getWidth_0()))))) {
                super.processKeyAI_1(Canvas.f_KEY_NUM1)
                l_gameLayerManager := l_allBinaryLayerManager
                l_FIRE := ((JR.i32(l_gameLayerManager.getGameInfo_0().getCurrentLevel_0() + 12)) >> ((2) & 31))
                if ((l_FIRE > this.f_MAX_FIRE)) {
                    l_FIRE := this.f_MAX_FIRE
                }
                if ((this.f_firedIndex > l_FIRE)) {
                    this.f_firedIndex := 0
                    this.f_firingX := JInteger.f_MIN_VALUE
                }
                this.f_firedIndex++
            }
        }
    }
    nextDirection_0() {
    }
}


