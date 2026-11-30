; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea

class WorkAreaJTreeJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_rootTreeNode := JNull
    f_workAreaJTree := JNull
    f_highlightedBasicArrayList := JNull
    f_copyJMenuItem := JNull
    f_deleteJMenuItem := JNull
    f_itemJPopupMenu := JNull
    f_itemJScrollPane1 := JNull
    f_rotateJMenuItem := JNull
    f_workAreaPropertiesJPanel := JNull

    initFields_WorkAreaJTreeJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_WorkAreaJTreeJPanel_1(l_workAreaName) {
        this.jinit_JPanel_0()
        this.initFields_WorkAreaJTreeJPanel()
        this.initComponents_0()
        this.f_rootTreeNode := DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(l_workAreaName)
        this.f_workAreaPropertiesJPanel.removeAll_0()
        this.updateTree_0()
        this.f_highlightedBasicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    add_1(l_treeNode) {
        this.f_rootTreeNode.add_1(l_treeNode)
    }
    updateTree_0() {
        this.f_workAreaJTree := JTree().jinit_JTree_1(this.f_rootTreeNode)
        this.f_workAreaJTree.addMouseListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(this))
        this.f_workAreaPropertiesJPanel.removeAll_0()
        this.f_workAreaPropertiesJPanel.add_1(this.f_workAreaJTree)
    }
    getNode_1_TreePathA(l_treePathArray) {
        l_basicArrayList := BasicArrayListD().jinit_BasicArrayListD_0()
        if ((l_treePathArray != JNull)) {
            l_index := 0
            jforN73712 := true
            while ((jforN73712 ? (jforN73712 := false, true) : (l_index++, true)) && ((l_index < l_treePathArray.Length))) {
                l_basicArrayList.add_1(this.getNode_1(l_treePathArray[l_index + 1]))
            }
        }
        return l_basicArrayList
    }
    getNode_1_TreePath(l_treePath) {
        if ((l_treePath != JNull)) {
            l_obj := l_treePath.getPath_0()
            if ((l_obj != JNull)) {
                l_node := l_obj[JR.i32(l_obj.Length - 1) + 1]
                return l_node
            }
        }
        return JNull
    }
    deselectAll_0() {
        l_size := this.f_highlightedBasicArrayList.size_0()
        this.f_logUtil.putF_3(("size: " . JR.str(l_size)), this, "deselectAll")
        l_index := 0
        jforN74262 := true
        while ((jforN74262 ? (jforN74262 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_node := this.f_highlightedBasicArrayList.get_1(l_index)
            MyGraphicItemEventService.fire_1(MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.f_DESELECT, l_node)))
        }
        this.f_highlightedBasicArrayList.clear_0()
    }
    selectGraphicItem_1(l_node) {
        this.f_highlightedBasicArrayList.add_1(l_node)
        MyGraphicItemEventService.fire_1(MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.f_SELECT, l_node)))
    }
    removeGraphicItem_1(l_node) {
        MyGraphicItemEventService.fire_1(MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.f_DELETE, l_node)))
    }
    removeCanvas_1(l_node) {
        MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_DELETE, l_node)))
    }
    remove_1(l_treePath) {
        l_node := this.getNode_1(l_treePath)
        if ((l_node != JNull)) {
            if (JR.instanceOf(l_node.getUserObject_0(), "CanvasTreeLabel")) {
                this.removeCanvas_1(l_node)
            } else {
                this.removeGraphicItem_1(l_node)
            }
        }
        l_parent := l_node.getParent_0()
        l_parent.remove_1(l_node)
    }
    copy_0() {
        l_treePath := this.f_workAreaJTree.getSelectionPath_0()
        this.copy_1(l_treePath)
        this.updateTree_0()
        this.expand_0()
        this.repaint_0()
    }
    copy_1(l_treePath) {
        l_node := this.getNode_1(l_treePath)
        if ((l_node != JNull)) {
            if (JR.instanceOf(l_node.getUserObject_0(), "CanvasTreeLabel")) {
                MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_DUPLICATE, l_node)))
            } else {
                MyGraphicItemEventService.fire_1(MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.f_DUPLICATE, l_node)))
            }
        }
    }
    rotate_2(l_treePath, l_angle) {
        l_node := this.getNode_1(l_treePath)
        if ((l_node != JNull)) {
            if (JR.instanceOf(l_node.getUserObject_0(), "CanvasTreeLabel")) {
                MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_3(MyCanvasEventService.f_ROTATE, l_angle, l_node)))
            } else {
                MyGraphicItemEventService.fire_1(MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_3(MyGraphicItemEventService.f_ROTATE, l_angle, l_node)))
            }
        }
    }
    getRootTreeNode_0() {
        return this.f_rootTreeNode
    }
    expand_0() {
        this.f_workAreaJTree.expandRow_1(0)
        this.f_workAreaJTree.expandRow_1(1)
    }
    expand_1(l_treePath) {
        this.f_workAreaJTree.expandPath_1(l_treePath)
    }
    initComponents_0() {
        this.f_itemJPopupMenu := JPopupMenu().jinit_JPopupMenu_0()
        this.f_deleteJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_copyJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_rotateJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_itemJScrollPane1 := JScrollPane().jinit_JScrollPane_0()
        this.f_workAreaPropertiesJPanel := JPanel().jinit_JPanel_0()
        this.f_itemJPopupMenu.addPopupMenuListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(this))
        this.f_deleteJMenuItem.setText_1("Delete")
        this.f_deleteJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(this))
        this.f_itemJPopupMenu.add_1(this.f_deleteJMenuItem)
        this.f_copyJMenuItem.setText_1("Copy")
        this.f_copyJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(this))
        this.f_itemJPopupMenu.add_1(this.f_copyJMenuItem)
        this.f_rotateJMenuItem.setText_1("Rotate 45*")
        this.f_rotateJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(this))
        this.f_itemJPopupMenu.add_1(this.f_rotateJMenuItem)
        this.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
        this.f_workAreaPropertiesJPanel.addMouseListener_1(WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(this))
        this.f_workAreaPropertiesJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_itemJScrollPane1.setViewportView_1(this.f_workAreaPropertiesJPanel)
        this.add_1(this.f_itemJScrollPane1)
    }
    rotateJMenuItemMousePressed_1(l_evt) {
        try {
            l_treePath := this.f_workAreaJTree.getSelectionPath_0()
            this.rotate_2(l_treePath, 45)
            this.updateTree_0()
            this.expand_0()
            this.repaint_0()
        } catch Any as jcaughtN77224e {
            jcaughtN77224 := JR.caught(jcaughtN77224e)
            if (JR.instanceOf(jcaughtN77224, "Exception")) {
                l_e := jcaughtN77224
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "rotateJMenuItemMousePressed", l_e)
            } else {
                throw jcaughtN77224
            }
        }
    }
    workAreaJTreeMousePressed_1(l_evt) {
        try {
            l_selectedTreePathArray := this.f_workAreaJTree.getSelectionPaths_0()
            l_list := this.getNode_1(l_selectedTreePathArray)
            if ((l_list.size_0() > 0)) {
                if ((JR.eq(((l_evt.getModifiers_0() & l_evt.f_BUTTON3_MASK)), l_evt.f_BUTTON3_MASK))) {
                    l_index := 0
                    jforN77726 := true
                    while ((jforN77726 ? (jforN77726 := false, true) : (l_index++, true)) && ((l_index < l_selectedTreePathArray.Length))) {
                        l_defaultMutableTreeNode := l_list.get_1(l_index)
                        if (JR.instanceOf(l_defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel")) {
                            this.f_itemJPopupMenu.show_3(this, l_evt.getX_0(), l_evt.getY_0())
                        } else {
                            this.f_itemJPopupMenu.show_3(this, l_evt.getX_0(), l_evt.getY_0())
                        }
                    }
                }
                if ((JR.eq(((l_evt.getModifiers_0() & l_evt.f_BUTTON1_MASK)), l_evt.f_BUTTON1_MASK))) {
                    this.deselectAll_0()
                    l_index := 0
                    jforN78130 := true
                    while ((jforN78130 ? (jforN78130 := false, true) : (l_index++, true)) && ((l_index < l_selectedTreePathArray.Length))) {
                        l_defaultMutableTreeNode := l_list.get_1(l_index)
                        if (JR.instanceOf(l_defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel")) {
                            MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_SELECT, l_defaultMutableTreeNode)))
                        } else {
                            this.selectGraphicItem_1(l_defaultMutableTreeNode)
                        }
                    }
                }
            }
        } catch Any as jcaughtN77515e {
            jcaughtN77515 := JR.caught(jcaughtN77515e)
            if (JR.instanceOf(jcaughtN77515, "Exception")) {
                l_e := jcaughtN77515
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "workAreaJTreeMousePressed", l_e)
            } else {
                throw jcaughtN77515
            }
        }
    }
    itemJPopupMenuPopupMenuWillBecomeInvisible_1(l_evt) {
    }
    itemJPopupMenuPopupMenuWillBecomeVisible_1(l_evt) {
    }
    copyJMenuItemMousePressed_1(l_evt) {
        try {
            this.copy_0()
        } catch Any as jcaughtN78727e {
            jcaughtN78727 := JR.caught(jcaughtN78727e)
            if (JR.instanceOf(jcaughtN78727, "Exception")) {
                l_e := jcaughtN78727
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "copyJMenuItemMousePressed", l_e)
            } else {
                throw jcaughtN78727
            }
        }
    }
    deleteJMenuItemMousePressed_1(l_evt) {
        try {
            l_selectedTreePathArray := this.f_workAreaJTree.getSelectionPaths_0()
            l_index := 0
            jforN78971 := true
            while ((jforN78971 ? (jforN78971 := false, true) : (l_index++, true)) && ((l_index < l_selectedTreePathArray.Length))) {
                l_treePath := l_selectedTreePathArray[l_index + 1]
                this.remove_1(l_treePath)
                this.updateTree_0()
                this.expand_0()
                this.repaint_0()
            }
        } catch Any as jcaughtN78912e {
            jcaughtN78912 := JR.caught(jcaughtN78912e)
            if (JR.instanceOf(jcaughtN78912, "Exception")) {
                l_e := jcaughtN78912
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "deleteJMenuItemMousePressed", l_e)
            } else {
                throw jcaughtN78912
            }
        }
    }
    workAreaPropertiesJPanelMousePressed_1(l_evt) {
    }
    getNode_1(a1) {
        if (JR.isArr(a1))
            return this.getNode_1_TreePathA(a1)
        if (JR.isA(a1, "TreePath"))
            return this.getNode_1_TreePath(a1)
        return this.getNode_1_TreePathA(a1)
    }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 extends MouseAdapter {
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.workAreaJTreeMousePressed_1(l_evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 extends JObject {
    static jinterfaces := " PopupMenuListener "
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        popupMenuCanceled_1(l_evt) {
        }
        popupMenuWillBecomeInvisible_1(l_evt) {
            this.f_jouter.itemJPopupMenuPopupMenuWillBecomeInvisible_1(l_evt)
        }
        popupMenuWillBecomeVisible_1(l_evt) {
            this.f_jouter.itemJPopupMenuPopupMenuWillBecomeVisible_1(l_evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 extends MouseAdapter {
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.deleteJMenuItemMousePressed_1(l_evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 extends MouseAdapter {
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.copyJMenuItemMousePressed_1(l_evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 extends MouseAdapter {
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.rotateJMenuItemMousePressed_1(l_evt)
        }
}

class WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 extends MouseAdapter {
    f_jouter := JNull

    initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5() {
    }
        jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.workAreaPropertiesJPanelMousePressed_1(l_evt)
        }
}


