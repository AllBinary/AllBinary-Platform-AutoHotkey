; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea

class WorkAreaJPanel extends JPanel {
    static jinterfaces := " WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable "
    f_logUtil := JNull
    f_canvasJPanelList := JNull
    f_canvasHolderJPanel := JNull
    f_name := JNull
    f_selectedFrame := 0
    f_propertiesJPanel := JNull
    f_workAreaJTreeJPanel := JNull
    f_isPlaying := false
    f_innerJPanel := JNull
    static f_document := JNull

    initFields_WorkAreaJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_isPlaying := false
    }
    jinit_WorkAreaJPanel_4(l_name, l_dimension, l_x, l_y) {
        this.jinit_JPanel_0()
        this.initFields_WorkAreaJPanel()
        try {
            this.initComponents_0()
            this.f_name := l_name
            this.initMyComponents_1(l_dimension)
            this.f_workAreaJTreeJPanel := WorkAreaJTreeJPanel().jinit_WorkAreaJTreeJPanel_1(this.f_name)
            l_canvasJPanel := CanvasJPanel().jinit_CanvasJPanel_4(this.f_workAreaJTreeJPanel, this.getSize_0(), l_x, l_y)
            this.f_canvasJPanelList.add_1(l_canvasJPanel)
            this.f_selectedFrame := 0
            this.f_propertiesJPanel.set_1(this.f_workAreaJTreeJPanel)
            this.f_canvasHolderJPanel.add_1(l_canvasJPanel)
        } catch Any as jcaughtN78459e {
            jcaughtN78459 := JR.caught(jcaughtN78459e)
            if (JR.instanceOf(jcaughtN78459, "Exception")) {
                l_e := jcaughtN78459
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78459
            }
        }
        return this
    }
    jinit_WorkAreaJPanel_2(l_workAreaDom, l_dimension) {
        this.jinit_JPanel_0()
        this.initFields_WorkAreaJPanel()
        try {
            this.initComponents_0()
            this.f_name := l_workAreaDom.getName_0()
            this.initMyComponents_1(l_dimension)
            l_canvasNodeList := l_workAreaDom.getCanvasNodes_0()
            l_numberOfFrames := l_canvasNodeList.size_0()
            l_index := 0
            jforN79113 := true
            while ((jforN79113 ? (jforN79113 := false, true) : (l_index++, true)) && ((l_index < l_numberOfFrames))) {
                l_node := l_canvasNodeList.get_1(l_index)
                l_canvasJPanel := CanvasJPanel().jinit_CanvasJPanel_3(this.f_workAreaJTreeJPanel, this.getSize_0(), CanvasDom().jinit_CanvasDom_1(l_node))
                this.f_canvasJPanelList.add_1(l_canvasJPanel)
            }
            this.f_selectedFrame := 0
            this.f_canvasHolderJPanel.add_1(this.getCurrentFrame_0())
            this.f_propertiesJPanel.set_1(this.f_workAreaJTreeJPanel)
        } catch Any as jcaughtN78946e {
            jcaughtN78946 := JR.caught(jcaughtN78946e)
            if (JR.instanceOf(jcaughtN78946, "Exception")) {
                l_e := jcaughtN78946
            if (LOGGING.contains_1(LOGGING.f_LOADINGERROR)) {
                this.f_logUtil.put_4("Constructor Error", this, "WorkAreaJPanel", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78946
            }
        }
        return this
    }
    initMyComponents_1(l_dimension) {
        this.f_workAreaJTreeJPanel := WorkAreaJTreeJPanel().jinit_WorkAreaJTreeJPanel_1(this.f_name)
        this.f_canvasHolderJPanel := JPanel().jinit_JPanel_0()
        this.f_canvasHolderJPanel.setSize_1(l_dimension)
        this.f_canvasHolderJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        this.setSize_1(l_dimension)
        this.f_canvasJPanelList := LinkedList().jinit_LinkedList_0()
        l_gridBagLayout := GridBagLayout().jinit_GridBagLayout_0()
        l_gridBagConstraints := GridBagConstraints().jinit_GridBagConstraints_0()
        this.f_innerJPanel.setLayout_1(l_gridBagLayout)
        l_gridBagConstraints.f_gridx := 0
        l_gridBagConstraints.f_gridy := 0
        l_gridBagConstraints.f_gridwidth := 1
        l_gridBagConstraints.f_fill := GridBagConstraints.f_BOTH
        l_gridBagConstraints.f_weightx := 0.05
        l_gridBagConstraints.f_weighty := 0.05
        l_toolJPanel := ToolJPanel().jinit_ToolJPanel_0()
        l_gridBagLayout.setConstraints_2(l_toolJPanel, l_gridBagConstraints)
        this.f_innerJPanel.add_1(l_toolJPanel)
        l_gridBagConstraints := GridBagConstraints().jinit_GridBagConstraints_0()
        l_gridBagConstraints.f_gridx := 1
        l_gridBagConstraints.f_gridy := 0
        l_gridBagConstraints.f_gridwidth := 6
        l_gridBagConstraints.f_fill := GridBagConstraints.f_BOTH
        l_gridBagConstraints.f_weightx := 1
        l_gridBagConstraints.f_weighty := 1
        l_gridBagLayout.setConstraints_2(this.f_canvasHolderJPanel, l_gridBagConstraints)
        this.f_innerJPanel.add_1(this.f_canvasHolderJPanel)
        l_gridBagConstraints := GridBagConstraints().jinit_GridBagConstraints_0()
        l_gridBagConstraints.f_gridx := 8
        l_gridBagConstraints.f_gridy := 0
        l_gridBagConstraints.f_gridwidth := GridBagConstraints.f_REMAINDER
        l_gridBagConstraints.f_fill := GridBagConstraints.f_BOTH
        l_gridBagConstraints.f_weightx := 0.1
        l_gridBagConstraints.f_weighty := 0.1
        this.f_propertiesJPanel := PropertiesJPanel().jinit_PropertiesJPanel_0()
        l_gridBagLayout.setConstraints_2(this.f_propertiesJPanel, l_gridBagConstraints)
        this.f_innerJPanel.add_1(this.f_propertiesJPanel)
        MyCanvasEventService.addListener_1(this)
    }
    getCanvasHashMap_0() {
        l_canvasJPanelHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_size := this.f_canvasJPanelList.size_0()
        l_index := 0
        jforN81164 := true
        while ((jforN81164 ? (jforN81164 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_canvasJPanel := this.f_canvasJPanelList.get_1(l_index)
            l_canvasJPanelHashMap.put_2(l_canvasJPanel.getTreeNode_0(), l_index)
        }
        return l_canvasJPanelHashMap
    }
    play_0() {
        this.f_isPlaying := true
    }
    stop_0() {
        this.f_isPlaying := false
    }
    isPlaying_0() {
        return this.f_isPlaying
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    disableCanvas_0() {
        this.f_canvasHolderJPanel.removeAll_0()
    }
    enableCanvas_0() {
        this.f_canvasHolderJPanel.add_1(this.getCurrentFrame_0())
    }
    deselect_0() {
        super.setVisible_1(false)
    }
    select_0() {
        super.setVisible_1(true)
        if ((JR.eq(this.f_canvasHolderJPanel.getComponentCount_0(), 1))) {
            l_component := this.f_canvasHolderJPanel.getComponent_1(0)
            if ((l_component != JNull)) {
                l_component.repaint_0()
            }
        }
    }
    changeZoom_1(l_factor) {
        l_size := this.f_canvasJPanelList.size_0()
        l_index := 0
        jforN82112 := true
        while ((jforN82112 ? (jforN82112 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_canvasJPanel := this.f_canvasJPanelList.get_1(l_index)
            l_canvasJPanel.getGrid_0().setZoom_1(JR.i32(l_canvasJPanel.getGrid_0().getZoom_0() + l_factor))
        }
    }
    getCurrentFrame_0() {
        return this.f_canvasJPanelList.get_1(this.f_selectedFrame)
    }
    initDuplicate_1(l_newCanvasJPanel) {
        if ((l_newCanvasJPanel != JNull)) {
            this.f_canvasJPanelList.add_1(l_newCanvasJPanel)
            this.select_1(JR.i32(this.f_canvasJPanelList.size_0() - 1))
        }
    }
    duplicate_1_MutableTreeNode(l_treeNode) {
        l_canvasJPanelHashMap := this.getCanvasHashMap_0()
        if (l_canvasJPanelHashMap.containsKey_1(l_treeNode)) {
            l_frameInteger := l_canvasJPanelHashMap.get_1(l_treeNode)
            l_canvasJPanel := this.f_canvasJPanelList.get_1(l_frameInteger.intValue_0())
            this.initDuplicate_1(l_canvasJPanel.duplicate_0())
        }
    }
    autoRotate_2(l_increments, l_totalAngle) {
        l_incrementAngle := (JR.idiv(l_totalAngle, l_increments))
        l_index := 1
        jforN82968 := true
        while ((jforN82968 ? (jforN82968 := false, true) : (l_index++, true)) && ((l_index < l_increments))) {
            l_canvasJPanel := this.getCurrentFrame_0()
            l_newCanvasJPanel := l_canvasJPanel.duplicate_0()
            l_newCanvasJPanel.setAngle_1(JR.i32(l_incrementAngle * l_index))
            this.initDuplicate_1(l_newCanvasJPanel)
        }
    }
    explodeAll_0() {
        l_canvasJPanel := this.getCurrentFrame_0()
        l_canvasJPanel.explodeAll_0()
    }
    autoExplode_2(l_numberOfFrames, l_explodeType) {
        l_index := 1
        jforN83371 := true
        while ((jforN83371 ? (jforN83371 := false, true) : (l_index++, true)) && ((l_index < l_numberOfFrames))) {
            l_canvasJPanel := this.getCurrentFrame_0()
            l_newCanvasJPanel := l_canvasJPanel.duplicate_0()
            l_newCanvasJPanel.explode_2(JR.i32(l_index + 1), l_explodeType)
            this.initDuplicate_1(l_newCanvasJPanel)
        }
    }
    autoMirror_0() {
        l_canvasJPanel := this.getCurrentFrame_0()
        l_newCanvasJPanel := l_canvasJPanel.duplicate_0()
        l_newCanvasJPanel.mirror_0()
        this.initDuplicate_1(l_newCanvasJPanel)
    }
    select_1_int(l_index) {
        if ((l_index < this.f_canvasJPanelList.size_0())) {
            l_canvasJPanel := this.f_canvasJPanelList.get_1(l_index)
            if ((l_canvasJPanel != JNull)) {
                this.f_canvasHolderJPanel.removeAll_0()
                this.f_canvasHolderJPanel.add_1(l_canvasJPanel)
                this.f_selectedFrame := l_index
                l_canvasJPanel.changed_0()
                this.f_canvasHolderJPanel.repaint_0()
                l_canvasJPanel.repaint_0()
            }
        }
    }
    select_1_MutableTreeNode(l_treeNode) {
        l_canvasJPanelHashMap := this.getCanvasHashMap_0()
        l_frameInteger := l_canvasJPanelHashMap.get_1(l_treeNode)
        if ((l_frameInteger != JNull)) {
            this.select_1(l_frameInteger.intValue_0())
        }
    }
    static getDocument_0() {
        return WorkAreaJPanel.f_document
    }
    toDocument_0() {
        WorkAreaJPanel.f_document := DomHelper.getInstance_0().createDocument_0()
        l_workAreaNode := WorkAreaJPanel.f_document.createElement_1(WorkAreaDom.f_WORKAREA)
        l_nameNode := WorkAreaJPanel.f_document.createElement_1(WorkAreaDom.f_NAME_4)
        l_nameTextNode := WorkAreaJPanel.f_document.createTextNode_1(this.f_name)
        l_nameNode.appendChild_1(l_nameTextNode)
        l_framesNode := WorkAreaJPanel.f_document.createElement_1(WorkAreaDom.f_FRAMES)
        l_size := this.f_canvasJPanelList.size_0()
        l_index := 0
        jforN84861 := true
        while ((jforN84861 ? (jforN84861 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_canvasJPanel := this.f_canvasJPanelList.get_1(l_index)
            l_framesNode.appendChild_1(l_canvasJPanel.toDom_0())
        }
        l_workAreaNode.appendChild_1(l_nameNode)
        l_workAreaNode.appendChild_1(l_framesNode)
        WorkAreaJPanel.f_document.appendChild_1(l_workAreaNode)
        return WorkAreaJPanel.f_document
    }
    initComponents_0() {
        this.f_innerJPanel := JPanel().jinit_JPanel_0()
        this.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        this.f_innerJPanel.addKeyListener_1(WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1().jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(this))
        this.add_1(this.f_innerJPanel)
    }
    innerJPanelKeyReleased_1(l_evt) {
        StatusFactory.getInstance_0().setStatus_1("Key Pressed1")
    }
    innerJPanelKeyPressed_1(l_evt) {
        StatusFactory.getInstance_0().setStatus_1("Key Pressed2")
    }
    innerJPanelKeyTyped_1(l_evt) {
        StatusFactory.getInstance_0().setStatus_1("Key Pressed3")
    }
    keyPressed_1(l_keyEvent) {
        this.getCurrentFrame_0().keyPressed_1(l_keyEvent)
    }
    keyReleased_1(l_keyEvent) {
    }
    keyTyped_1(l_keyEvent) {
    }
    delete_1(l_evt) {
        l_canvasJPanelHashMap := this.getCanvasHashMap_0()
        if (l_canvasJPanelHashMap.containsKey_1(l_evt.getTreeNode_0())) {
            this.f_canvasHolderJPanel.removeAll_0()
            l_frameInt := l_canvasJPanelHashMap.get_1(l_evt.getTreeNode_0())
            this.f_canvasJPanelList.remove_1(l_frameInt.intValue_0())
            this.select_1(l_frameInt.intValue_0())
        }
    }
    duplicate_1_MyCanvasEvent(l_evt) {
        this.duplicate_1(l_evt.getTreeNode_0())
    }
    select_1_MyCanvasEvent(l_evt) {
        this.select_1(l_evt.getTreeNode_0())
        StatusFactory.getInstance_0().setStatus_1("Frame Selected")
    }
    rotate_1(l_evt) {
        l_canvasJPanelHashMap := this.getCanvasHashMap_0()
        l_treeNode := l_evt.getTreeNode_0()
        l_frameInt := l_canvasJPanelHashMap.get_1(l_evt.getTreeNode_0())
        l_canvasJPanel := this.f_canvasJPanelList.get_1(l_frameInt.intValue_0())
        if ((l_canvasJPanel != JNull)) {
            l_canvasJPanel.addAngle_1(l_evt.getAngle_0())
            this.select_1(l_frameInt.intValue_0())
        }
        StatusFactory.getInstance_0().setStatus_1("Canvas Rotated")
    }
    explode_1(l_evt) {
        this.explodeAll_0()
    }
    autoExplode_1(l_evt) {
        this.autoExplode_2(10, 0)
    }
    center_0() {
        l_canvasJPanel := this.getCurrentFrame_0()
        l_canvasJPanel.center_0()
    }
    center_1(l_evt) {
        this.center_0()
    }
    run_0() {
        try {
            while (true) {
                if (this.isPlaying_0()) {
                    l_size := this.f_canvasJPanelList.size_0()
                    l_index := 0
                    jforN87211 := true
                    while ((jforN87211 ? (jforN87211 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                        if ((!this.isPlaying_0())) {
                            break
                        }
                        this.select_1(l_index)
                        JThread.sleep_1(100)
                    }
                } else {
                    JThread.sleep_1(500)
                }
                JThread.sleep_1(250)
            }
        } catch Any as jcaughtN87093e {
            jcaughtN87093 := JR.caught(jcaughtN87093e)
            if (JR.instanceOf(jcaughtN87093, "Exception")) {
                l_e := jcaughtN87093
            } else {
                throw jcaughtN87093
            }
        }
    }
    duplicate_1(a1) {
        if (JR.isA(a1, "MutableTreeNode"))
            return this.duplicate_1_MutableTreeNode(a1)
        if (JR.isA(a1, "MyCanvasEvent"))
            return this.duplicate_1_MyCanvasEvent(a1)
        return this.duplicate_1_MutableTreeNode(a1)
    }
    select_1(a1) {
        if (JR.isInt(a1))
            return this.select_1_int(a1)
        if (JR.isA(a1, "MutableTreeNode"))
            return this.select_1_MutableTreeNode(a1)
        if (JR.isA(a1, "MyCanvasEvent"))
            return this.select_1_MyCanvasEvent(a1)
        return this.select_1_int(a1)
    }
}

class WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 extends KeyAdapter {
    f_jouter := JNull

    initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1() {
    }
        jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_KeyAdapter_0()
            this.initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        keyTyped_1(l_evt) {
            this.f_jouter.innerJPanelKeyTyped_1(l_evt)
        }
        keyPressed_1(l_evt) {
            this.f_jouter.innerJPanelKeyPressed_1(l_evt)
        }
        keyReleased_1(l_evt) {
            this.f_jouter.innerJPanelKeyReleased_1(l_evt)
        }
}


