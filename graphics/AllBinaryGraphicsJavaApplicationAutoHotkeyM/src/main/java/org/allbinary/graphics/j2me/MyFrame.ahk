; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me

class MyFrame extends JFrame {
    static jinterfaces := " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_guiLog := JNull
    f_xslHelper := JNull
    f_JAVA_TEMPLATE := JNull
    f_SAVEEXTENSION := JNull
    f_JAVAEXTENSION := JNull
    f_fileJDialog := JNull
    f_rotateJDialog := JNull
    f_animateJButton := JNull
    f_autoDamageJMenuItem := JNull
    f_autoExplodeJMenuItem := JNull
    f_autoGrowJMenuItem := JNull
    f_autoRotateGenerationJMenuItem := JNull
    f_autoSheildMenuItem := JNull
    f_autoShrinkJMenuItem := JNull
    f_centerJMenuItem := JNull
    f_copyJMenuItem1 := JNull
    f_exitJMenuItem := JNull
    f_explodeAllJMenuItem := JNull
    f_exportJMenuItem1 := JNull
    f_fileJMenu := JNull
    f_frameJMenu := JNull
    f_generateJMenu := JNull
    f_insertAfterJMenuItem := JNull
    f_insertBeforeJMenuItem := JNull
    f_jButton1 := JNull
    f_jButton2 := JNull
    f_jButton3 := JNull
    f_jButton4 := JNull
    f_jButton41 := JNull
    f_jButton5 := JNull
    f_jMenu1 := JNull
    f_jMenuItem1 := JNull
    f_jPanel1 := JNull
    f_jTabbedPane := JNull
    f_jToolBar1 := JNull
    f_mainJPanel := JNull
    f_menuJMenuBar := JNull
    f_newJMenuItem := JNull
    f_nextFrameJMenuItem := JNull
    f_objectJMenu := JNull
    f_openJButton := JNull
    f_openJMenuItem := JNull
    f_playJButton := JNull
    f_previousFrameJMenuItem := JNull
    f_removeJMenuItem := JNull
    f_saveAsJMenuItem := JNull
    f_saveJButton := JNull
    f_saveJMenuItem := JNull
    f_statusJPanel := JNull
    f_stopJjButton := JNull
    f_viewJMenu := JNull
    f_zoomInJMenuItem := JNull
    f_zoomOutJMenuItem := JNull
    static f_MAXWORKAREAS := 10
    static f_numberOfWorkAreas := 0
    static f_PATH := "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
    static f_SAVE_PATH := JNull
    static f_TEMPLATE_EXPORT_PATH := JNull
    static f_statusJLabel := JNull

    static __New() {
        if (this.Prototype.__Class != "MyFrame")
            return
        MyFrame.f_SAVE_PATH := (MyFrame.f_PATH . "/save")
        MyFrame.f_TEMPLATE_EXPORT_PATH := (MyFrame.f_PATH . "/templates/export")
    }

    initFields_MyFrame() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_guiLog := GuiLog.getInstance_0()
        this.f_xslHelper := XslHelper.getInstance_0()
        this.f_JAVA_TEMPLATE := "svgExport.xsl"
        this.f_SAVEEXTENSION := ".gxml"
        this.f_JAVAEXTENSION := ".javax"
    }
    jinit_MyFrame_0() {
        this.jinit_JFrame_0()
        this.initFields_MyFrame()
        this.initComponents_0()
        this.setSize_1(Dimension().jinit_Dimension_2(550, 400))
        this.f_mainJPanel.setSize_1(Dimension().jinit_Dimension_2(550, 400))
        this.f_jTabbedPane.setSize_1(Dimension().jinit_Dimension_2(550, 400))
        this.f_fileJDialog := FileJDialog().jinit_FileJDialog_0()
        this.f_fileJDialog.addFinishedListener_1(this)
        this.f_rotateJDialog := RotateJDialog().jinit_RotateJDialog_2(this, false)
        return this
    }
    initComponents_0() {
        this.f_jToolBar1 := JToolBar().jinit_JToolBar_0()
        this.f_jButton2 := JButton().jinit_JButton_0()
        this.f_saveJButton := JButton().jinit_JButton_0()
        this.f_jButton1 := JButton().jinit_JButton_0()
        this.f_openJButton := JButton().jinit_JButton_0()
        this.f_jButton3 := JButton().jinit_JButton_0()
        this.f_jButton4 := JButton().jinit_JButton_0()
        this.f_jButton41 := JButton().jinit_JButton_0()
        this.f_jButton5 := JButton().jinit_JButton_0()
        this.f_animateJButton := JButton().jinit_JButton_0()
        this.f_playJButton := JButton().jinit_JButton_0()
        this.f_stopJjButton := JButton().jinit_JButton_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_mainJPanel := JPanel().jinit_JPanel_0()
        this.f_jTabbedPane := JTabbedPane().jinit_JTabbedPane_0()
        this.f_statusJPanel := JPanel().jinit_JPanel_0()
        MyFrame.f_statusJLabel := JLabel().jinit_JLabel_0()
        this.f_menuJMenuBar := JMenuBar().jinit_JMenuBar_0()
        this.f_fileJMenu := JMenu().jinit_JMenu_0()
        this.f_newJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_openJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_saveJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_saveAsJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_exportJMenuItem1 := JMenuItem().jinit_JMenuItem_0()
        this.f_exitJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_viewJMenu := JMenu().jinit_JMenu_0()
        this.f_zoomInJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_zoomOutJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_objectJMenu := JMenu().jinit_JMenu_0()
        this.f_explodeAllJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_frameJMenu := JMenu().jinit_JMenu_0()
        this.f_previousFrameJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_nextFrameJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_removeJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_copyJMenuItem1 := JMenuItem().jinit_JMenuItem_0()
        this.f_insertAfterJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_insertBeforeJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_generateJMenu := JMenu().jinit_JMenu_0()
        this.f_centerJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_autoDamageJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_autoExplodeJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_autoGrowJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_jMenuItem1 := JMenuItem().jinit_JMenuItem_0()
        this.f_autoRotateGenerationJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_autoSheildMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_autoShrinkJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_jMenu1 := JMenu().jinit_JMenu_0()
        this.addWindowListener_1(MyFrame_MyFrame_Anon_initComponents_1().jinit_MyFrame_MyFrame_Anon_initComponents_1_1(this))
        this.f_jButton2.setText_1("New")
        this.f_jButton2.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_2().jinit_MyFrame_MyFrame_Anon_initComponents_2_1(this))
        this.f_jToolBar1.add_1(this.f_jButton2)
        this.f_saveJButton.setText_1("Save")
        this.f_saveJButton.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_3().jinit_MyFrame_MyFrame_Anon_initComponents_3_1(this))
        this.f_jToolBar1.add_1(this.f_saveJButton)
        this.f_jButton1.setText_1("Export")
        this.f_jButton1.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_4().jinit_MyFrame_MyFrame_Anon_initComponents_4_1(this))
        this.f_jToolBar1.add_1(this.f_jButton1)
        this.f_openJButton.setText_1("Open")
        this.f_openJButton.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_5().jinit_MyFrame_MyFrame_Anon_initComponents_5_1(this))
        this.f_jToolBar1.add_1(this.f_openJButton)
        this.f_jButton3.setText_1("Copy")
        this.f_jToolBar1.add_1(this.f_jButton3)
        this.f_jButton4.setText_1("Insert Before")
        this.f_jToolBar1.add_1(this.f_jButton4)
        this.f_jButton41.setText_1("Insert After")
        this.f_jToolBar1.add_1(this.f_jButton41)
        this.f_jButton5.setText_1("Delete")
        this.f_jToolBar1.add_1(this.f_jButton5)
        this.f_animateJButton.setText_1("AnimateEdit")
        this.f_jToolBar1.add_1(this.f_animateJButton)
        this.f_playJButton.setText_1("Play")
        this.f_playJButton.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_6().jinit_MyFrame_MyFrame_Anon_initComponents_6_1(this))
        this.f_jToolBar1.add_1(this.f_playJButton)
        this.f_stopJjButton.setText_1("Stop")
        this.f_stopJjButton.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_7().jinit_MyFrame_MyFrame_Anon_initComponents_7_1(this))
        this.f_jToolBar1.add_1(this.f_stopJjButton)
        this.getContentPane_0().add_2(this.f_jToolBar1, BorderLayout.f_NORTH)
        this.f_jPanel1.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_mainJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_jTabbedPane.setMinimumSize_1(Dimension().jinit_Dimension_2(550, 400))
        this.f_jTabbedPane.addChangeListener_1(MyFrame_MyFrame_Anon_initComponents_8().jinit_MyFrame_MyFrame_Anon_initComponents_8_1(this))
        this.f_mainJPanel.add_1(this.f_jTabbedPane)
        this.f_jPanel1.add_1(this.f_mainJPanel)
        this.getContentPane_0().add_2(this.f_jPanel1, BorderLayout.f_CENTER)
        this.f_statusJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        MyFrame.f_statusJLabel.setText_1("Status Bar")
        this.f_statusJPanel.add_1(MyFrame.f_statusJLabel)
        this.getContentPane_0().add_2(this.f_statusJPanel, BorderLayout.f_SOUTH)
        this.f_fileJMenu.setText_1("File")
        this.f_fileJMenu.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_9().jinit_MyFrame_MyFrame_Anon_initComponents_9_1(this))
        this.f_newJMenuItem.setText_1("New")
        this.f_newJMenuItem.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_10().jinit_MyFrame_MyFrame_Anon_initComponents_10_1(this))
        this.f_fileJMenu.add_1(this.f_newJMenuItem)
        this.f_openJMenuItem.setText_1("Open")
        this.f_openJMenuItem.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_11().jinit_MyFrame_MyFrame_Anon_initComponents_11_1(this))
        this.f_fileJMenu.add_1(this.f_openJMenuItem)
        this.f_saveJMenuItem.setText_1("Save")
        this.f_saveJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_12().jinit_MyFrame_MyFrame_Anon_initComponents_12_1(this))
        this.f_fileJMenu.add_1(this.f_saveJMenuItem)
        this.f_saveAsJMenuItem.setText_1("SaveAs")
        this.f_fileJMenu.add_1(this.f_saveAsJMenuItem)
        this.f_exportJMenuItem1.setText_1("Export")
        this.f_exportJMenuItem1.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_13().jinit_MyFrame_MyFrame_Anon_initComponents_13_1(this))
        this.f_fileJMenu.add_1(this.f_exportJMenuItem1)
        this.f_exitJMenuItem.setText_1("Exit")
        this.f_exitJMenuItem.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_14().jinit_MyFrame_MyFrame_Anon_initComponents_14_1(this))
        this.f_fileJMenu.add_1(this.f_exitJMenuItem)
        this.f_menuJMenuBar.add_1(this.f_fileJMenu)
        this.f_viewJMenu.setText_1("View")
        this.f_zoomInJMenuItem.setText_1("Zoom In")
        this.f_zoomInJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_15().jinit_MyFrame_MyFrame_Anon_initComponents_15_1(this))
        this.f_viewJMenu.add_1(this.f_zoomInJMenuItem)
        this.f_zoomOutJMenuItem.setText_1("Zoom Out")
        this.f_zoomOutJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_16().jinit_MyFrame_MyFrame_Anon_initComponents_16_1(this))
        this.f_viewJMenu.add_1(this.f_zoomOutJMenuItem)
        this.f_menuJMenuBar.add_1(this.f_viewJMenu)
        this.f_objectJMenu.setText_1("Objects")
        this.f_explodeAllJMenuItem.setText_1("Explode All")
        this.f_explodeAllJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_17().jinit_MyFrame_MyFrame_Anon_initComponents_17_1(this))
        this.f_objectJMenu.add_1(this.f_explodeAllJMenuItem)
        this.f_menuJMenuBar.add_1(this.f_objectJMenu)
        this.f_frameJMenu.setText_1("Frame")
        this.f_frameJMenu.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_18().jinit_MyFrame_MyFrame_Anon_initComponents_18_1(this))
        this.f_previousFrameJMenuItem.setText_1("Previous")
        this.f_frameJMenu.add_1(this.f_previousFrameJMenuItem)
        this.f_nextFrameJMenuItem.setText_1(CommonLabels.getInstance_0().f_NEXT)
        this.f_frameJMenu.add_1(this.f_nextFrameJMenuItem)
        this.f_removeJMenuItem.setText_1("Remove")
        this.f_frameJMenu.add_1(this.f_removeJMenuItem)
        this.f_copyJMenuItem1.setText_1("Copy")
        this.f_frameJMenu.add_1(this.f_copyJMenuItem1)
        this.f_insertAfterJMenuItem.setText_1("Ins After")
        this.f_frameJMenu.add_1(this.f_insertAfterJMenuItem)
        this.f_insertBeforeJMenuItem.setText_1("Ins Before")
        this.f_frameJMenu.add_1(this.f_insertBeforeJMenuItem)
        this.f_menuJMenuBar.add_1(this.f_frameJMenu)
        this.f_generateJMenu.setText_1("Generate")
        this.f_centerJMenuItem.setText_1("Center")
        this.f_centerJMenuItem.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_19().jinit_MyFrame_MyFrame_Anon_initComponents_19_1(this))
        this.f_generateJMenu.add_1(this.f_centerJMenuItem)
        this.f_autoDamageJMenuItem.setText_1("Damage")
        this.f_generateJMenu.add_1(this.f_autoDamageJMenuItem)
        this.f_autoExplodeJMenuItem.setText_1("Explode")
        this.f_autoExplodeJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_20().jinit_MyFrame_MyFrame_Anon_initComponents_20_1(this))
        this.f_generateJMenu.add_1(this.f_autoExplodeJMenuItem)
        this.f_autoGrowJMenuItem.setText_1("Grow")
        this.f_generateJMenu.add_1(this.f_autoGrowJMenuItem)
        this.f_jMenuItem1.setText_1("Mirror")
        this.f_jMenuItem1.addActionListener_1(MyFrame_MyFrame_Anon_initComponents_21().jinit_MyFrame_MyFrame_Anon_initComponents_21_1(this))
        this.f_generateJMenu.add_1(this.f_jMenuItem1)
        this.f_autoRotateGenerationJMenuItem.setText_1("Rotate")
        this.f_autoRotateGenerationJMenuItem.addMouseListener_1(MyFrame_MyFrame_Anon_initComponents_22().jinit_MyFrame_MyFrame_Anon_initComponents_22_1(this))
        this.f_generateJMenu.add_1(this.f_autoRotateGenerationJMenuItem)
        this.f_autoSheildMenuItem.setText_1("Shield")
        this.f_generateJMenu.add_1(this.f_autoSheildMenuItem)
        this.f_autoShrinkJMenuItem.setText_1("Shrink")
        this.f_generateJMenu.add_1(this.f_autoShrinkJMenuItem)
        this.f_menuJMenuBar.add_1(this.f_generateJMenu)
        this.f_jMenu1.setText_1("Help")
        this.f_menuJMenuBar.add_1(this.f_jMenu1)
        this.setJMenuBar_1(this.f_menuJMenuBar)
        this.pack_0()
    }
    explodeAllJMenuItemMousePressed_1(l_evt) {
        try {
            MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_EXPLODE, JNull)))
        } catch Any as jcaughtN88308e {
            jcaughtN88308 := JR.caught(jcaughtN88308e)
            if (JR.instanceOf(jcaughtN88308, "Exception")) {
                l_e := jcaughtN88308
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "explodeAllJMenuItemMousePressed", l_e)
            } else {
                throw jcaughtN88308
            }
        }
    }
    autoExplodeJMenuItemMousePressed_1(l_evt) {
        try {
            MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_AUTOEXPLODE, JNull)))
        } catch Any as jcaughtN88562e {
            jcaughtN88562 := JR.caught(jcaughtN88562e)
            if (JR.instanceOf(jcaughtN88562, "Exception")) {
                l_e := jcaughtN88562
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "autoExplodeJMenuItemMousePressed", l_e)
            } else {
                throw jcaughtN88562
            }
        }
    }
    stopJjButtonMousePressed_1(l_evt) {
        this.getSelectedWorkArea_0().stop_0()
    }
    playJButtonMousePressed_1(l_evt) {
        this.getSelectedWorkArea_0().play_0()
    }
    autoRotateGenerationJMenuItemMousePressed_1(l_evt) {
        this.f_rotateJDialog.setVisible_1(true)
    }
    zoomOutJMenuItemMousePressed_1(l_evt) {
        this.getSelectedWorkArea_0().changeZoom_1(JR.i32(-(1)))
    }
    zoomInJMenuItemMousePressed_1(l_evt) {
        this.getSelectedWorkArea_0().changeZoom_1(1)
    }
    openJMenuItemActionPerformed_1(l_evt) {
        this.openGraphics_0()
    }
    exportJMenuItem1ActionPerformed_1(l_evt) {
        this.export_0()
    }
    saveJMenuItemMousePressed_1(l_evt) {
        this.save_0()
    }
    jTabbedPaneStateChanged_1(l_evt) {
        this.updateSelectedWorkArea_0()
    }
    frameJMenuActionPerformed_1(l_evt) {
    }
    exitJMenuItemActionPerformed_1(l_evt) {
        System.exit_1(0)
    }
    newJMenuItemActionPerformed_1(l_evt) {
        this.newGraphics_0()
    }
    fileJMenuActionPerformed_1(l_evt) {
    }
    exitForm_1(l_evt) {
        System.exit_1(0)
    }
    openJButtonActionPerformed_1(l_evt) {
        this.openGraphics_0()
    }
    jButton2ActionPerformed_1(l_evt) {
        this.newGraphics_0()
    }
    centerJMenuItemActionPerformed_1(l_evt) {
        try {
            MyCanvasEventService.fire_1(MyCanvasEvent().jinit_MyCanvasEvent_1(MyCanvasEventSource().jinit_MyCanvasEventSource_2(MyCanvasEventService.f_CENTER, JNull)))
        } catch Any as jcaughtN90146e {
            jcaughtN90146 := JR.caught(jcaughtN90146e)
            if (JR.instanceOf(jcaughtN90146, "Exception")) {
                l_e := jcaughtN90146
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "centerJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN90146
            }
        }
    }
    saveJButtonActionPerformed_1(l_evt) {
        this.save_0()
    }
    jButton1ActionPerformed_1(l_evt) {
        this.export_0()
    }
    jMenuItem1ActionPerformed_1(l_evt) {
        try {
            this.getSelectedWorkArea_0().autoMirror_0()
        } catch Any as jcaughtN90524e {
            jcaughtN90524 := JR.caught(jcaughtN90524e)
            if (JR.instanceOf(jcaughtN90524, "Exception")) {
                l_e := jcaughtN90524
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "centerJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN90524
            }
        }
    }
    onFiles_1(l_files) {
        try {
            this.f_logUtil.putF_3(("Reading: " . JR.str(l_files)), this, "onFiles")
            l_index := 0
            jforN90761 := true
            while ((jforN90761 ? (jforN90761 := false, true) : (l_index++, true)) && ((l_index < l_files.Length))) {
                l_document := DomHelper.getInstance_0().createDocument_1(l_files[l_index + 1])
                l_workAreaJPanel := WorkAreaJPanel().jinit_WorkAreaJPanel_2(WorkAreaDom().jinit_WorkAreaDom_1(l_document), this.getSize_0())
                l_workAreaJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
                this.add_1(l_workAreaJPanel)
            }
            this.f_fileJDialog.setVisible_1(false)
        } catch Any as jcaughtN90703e {
            jcaughtN90703 := JR.caught(jcaughtN90703e)
            if (JR.instanceOf(jcaughtN90703, "Exception")) {
                l_e := jcaughtN90703
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onFiles", l_e)
            } else {
                throw jcaughtN90703
            }
        }
    }
    newGraphics_0() {
        try {
            l_newName := ("graphic" . JR.str(MyFrame.f_numberOfWorkAreas))
            l_dim := this.getSize_0()
            l_newDialog := NewWorkAreaJDialog().jinit_NewWorkAreaJDialog_4(this, false, l_dim, l_newName)
        } catch Any as jcaughtN91256e {
            jcaughtN91256 := JR.caught(jcaughtN91256e)
            if (JR.instanceOf(jcaughtN91256, "Exception")) {
                l_e := jcaughtN91256
            if (LOGGING.contains_1(LOGGING.f_MENUEVENT)) {
                this.f_guiLog.put_4(this.f_commonStrings.f_EXCEPTION, this, "newJMenuItemActionPerformed", l_e)
            }
            } else {
                throw jcaughtN91256
            }
        }
    }
    openGraphics_0() {
        try {
            this.f_logUtil.putF_3("Starting", this, "openImageJMenuItemActionPerformed")
            this.f_fileJDialog.setVisible_1(true)
        } catch Any as jcaughtN91585e {
            jcaughtN91585 := JR.caught(jcaughtN91585e)
            if (JR.instanceOf(jcaughtN91585, "Exception")) {
                l_e := jcaughtN91585
            if (LOGGING.contains_1(LOGGING.f_MENUEVENT)) {
                this.f_guiLog.put_4(this.f_commonStrings.f_EXCEPTION, this, "open", l_e)
            }
            } else {
                throw jcaughtN91585
            }
        }
    }
    export_0() {
        try {
            l_workAreaJPanel := this.f_jTabbedPane.getSelectedComponent_0()
            l_file := JFile().jinit_JFile_1((((MyFrame.f_SAVE_PATH . "/") . l_workAreaJPanel.getName_0()) . this.f_JAVAEXTENSION))
            l_document := l_workAreaJPanel.toDocument_0()
            this.f_logUtil.putF_3(("Export: " . DomHelper.getInstance_0().toString_1(l_document)), this, "exportJMenuItem1ActionPerformed")
            this.f_xslHelper.export_3(l_file, ((MyFrame.f_TEMPLATE_EXPORT_PATH . "/") . this.f_JAVA_TEMPLATE), l_document)
        } catch Any as jcaughtN91826e {
            jcaughtN91826 := JR.caught(jcaughtN91826e)
            if (JR.instanceOf(jcaughtN91826, "Exception")) {
                l_e := jcaughtN91826
            if (LOGGING.contains_1(LOGGING.f_MENUEVENT)) {
                this.f_guiLog.put_4(this.f_commonStrings.f_EXCEPTION, this, "export", l_e)
            }
            } else {
                throw jcaughtN91826
            }
        }
    }
    save_0() {
        try {
            l_workAreaJPanel := this.f_jTabbedPane.getSelectedComponent_0()
            DomHelper.getInstance_0().save_2(JFile().jinit_JFile_1((((MyFrame.f_SAVE_PATH . "/") . l_workAreaJPanel.getName_0()) . this.f_SAVEEXTENSION)), l_workAreaJPanel.toDocument_0())
        } catch Any as jcaughtN92360e {
            jcaughtN92360 := JR.caught(jcaughtN92360e)
            if (JR.instanceOf(jcaughtN92360, "Exception")) {
                l_e := jcaughtN92360
            if (LOGGING.contains_1(LOGGING.f_MENUEVENT)) {
                this.f_guiLog.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_SAVE, l_e)
            }
            } else {
                throw jcaughtN92360
            }
        }
    }
    onHashMap_1(l_hashMap) {
        l_angleIncrementInteger := l_hashMap.get_1(JInteger.valueOf_1(0))
        l_totalRotationInteger := l_hashMap.get_1(JInteger.valueOf_1(1))
        this.getSelectedWorkArea_0().autoRotate_2(l_angleIncrementInteger.intValue_0(), l_totalRotationInteger.intValue_0())
    }
    getSelectedWorkArea_0() {
        return this.f_jTabbedPane.getSelectedComponent_0()
    }
    updateSelectedWorkArea_0() {
        l_numberOfTabs := this.f_jTabbedPane.getTabCount_0()
        l_index := 0
        jforN93111 := true
        while ((jforN93111 ? (jforN93111 := false, true) : (l_index++, true)) && ((l_index < l_numberOfTabs))) {
            l_workAreaJPanel := this.f_jTabbedPane.getComponentAt_1(l_index)
            l_workAreaJPanel.deselect_0()
        }
        l_workAreaJPanel := this.f_jTabbedPane.getSelectedComponent_0()
        if ((l_workAreaJPanel != JNull)) {
            l_workAreaJPanel.select_0()
        }
    }
    add_1(l_newCanvasInterface) {
        try {
            MyFrame.f_numberOfWorkAreas++
            if ((MyFrame.f_numberOfWorkAreas == MyFrame.f_MAXWORKAREAS)) {
                throw JR.throwable(Exception().jinit_Exception_0())
            }
            this.f_jTabbedPane.addTab_2(l_newCanvasInterface.getName_0(), l_newCanvasInterface)
            this.f_jTabbedPane.setSelectedComponent_1(l_newCanvasInterface)
            l_animationThread := JThread().jinit_JThread_1(l_newCanvasInterface)
            l_animationThread.start_0()
            this.updateSelectedWorkArea_0()
        } catch Any as jcaughtN93405e {
            jcaughtN93405 := JR.caught(jcaughtN93405e)
            if (JR.instanceOf(jcaughtN93405, "Exception")) {
                l_e := jcaughtN93405
            if (LOGGING.contains_1(LOGGING.f_GRAPHICSCREATION)) {
                this.f_guiLog.put_4(this.f_commonStrings.f_EXCEPTION, this, "addNewCanvas", l_e)
            }
            } else {
                throw jcaughtN93405
            }
        }
    }
    keyPressed_1(l_keyEvent) {
        this.getSelectedWorkArea_0().keyPressed_1(l_keyEvent)
    }
    keyReleased_1(l_keyEvent) {
    }
    keyTyped_1(l_keyEvent) {
    }
    static main_1(l_args) {
        try {
            AngleFactory.getInstance_0()
            SmallIntegerSingletonFactory.getInstance_0().init_0()
            MyFrame().jinit_MyFrame_0().show_0()
        } catch Any as jcaughtN94062e {
            jcaughtN94062 := JR.caught(jcaughtN94062e)
            if (JR.instanceOf(jcaughtN94062, "Exception")) {
                l_e := jcaughtN94062
            l_logUtil := LogUtil.getInstance_0()
            l_logUtil.put_4(CommonStrings.getInstance_0().f_EXCEPTION, JNull, "main", l_e)
            } else {
                throw jcaughtN94062
            }
        }
    }
}

class MyFrame_MyFrame_Anon_initComponents_1 extends WindowAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_1() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_1_1(l_jouter) {
            this.jinit_WindowAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        windowClosing_1(l_evt) {
            this.f_jouter.exitForm_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_2() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton2ActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_3() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.saveJButtonActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_4() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jButton1ActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_5() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.openJButtonActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_6 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_6() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_6_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.playJButtonMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_7 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_7() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_7_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.stopJjButtonMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ChangeListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_8() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        stateChanged_1(l_evt) {
            this.f_jouter.jTabbedPaneStateChanged_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_9 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_9() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_9_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_9()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.fileJMenuActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_10 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_10() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_10_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_10()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.newJMenuItemActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_11 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_11() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_11_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_11()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.openJMenuItemActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_12 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_12() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_12_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_12()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.saveJMenuItemMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_13 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_13() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_13_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_13()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.exportJMenuItem1ActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_14 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_14() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_14_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_14()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.exitJMenuItemActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_15 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_15() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_15_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_15()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.zoomInJMenuItemMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_16 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_16() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_16_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_16()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.zoomOutJMenuItemMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_17 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_17() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_17_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_17()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.explodeAllJMenuItemMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_18 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_18() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_18_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_18()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.frameJMenuActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_19 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_19() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_19_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_19()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.centerJMenuItemActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_20 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_20() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_20_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_20()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.autoExplodeJMenuItemMousePressed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_21 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_21() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_21_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_21()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.jMenuItem1ActionPerformed_1(l_evt)
        }
}

class MyFrame_MyFrame_Anon_initComponents_22 extends MouseAdapter {
    f_jouter := JNull

    initFields_MyFrame_MyFrame_Anon_initComponents_22() {
    }
        jinit_MyFrame_MyFrame_Anon_initComponents_22_1(l_jouter) {
            this.jinit_MouseAdapter_0()
            this.initFields_MyFrame_MyFrame_Anon_initComponents_22()
            this.f_jouter := l_jouter
            return this
        }
        mousePressed_1(l_evt) {
            this.f_jouter.autoRotateGenerationJMenuItemMousePressed_1(l_evt)
        }
}


