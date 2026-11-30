; Generated Code Do Not Modify
; package org.allbinary.input.automation

class InputAutomationJFrame extends JFrame {
    static jinterfaces := " InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_inputAutomationModuleConfigurations := JNull
    f_inputAutomationModuleFactory := JNull
    f_inputAutomationModuleInterface := JNull
    f_runnableInterface := JNull
    f_thread := JNull
    f_helpSet := JNull
    f_uri := JNull
    f_aboutJMenuItem := JNull
    f_automationModuleConfigurationJPanel := JNull
    f_gameRobotJTabbedPane := JNull
    f_helpJMenuItem := JNull
    f_inputAutomationModuleJList := JNull
    f_inputAutomationModuleJPanel := JNull
    f_jScrollPane1 := JNull
    f_mainJMenuBar := JNull
    f_modulesJMenuItem := JNull
    f_noModuleSelectedJDialog := JNull
    f_noModuleSelectedJLabel := JNull
    f_optionsJMenu := JNull
    f_processingJMenu := JNull
    f_startJMenuItem := JNull
    f_stopJMenuItem := JNull
    f_stopOnFocusJCheckBoxMenuItem := JNull
    f_subscriptionJMenuItem := JNull
    f_toolsJMenu := JNull
    f_updatesJMenuItem := JNull
    static f_INPUTAUTOMATION_JFRAME := JNull

    initFields_InputAutomationJFrame() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_0()
        this.f_uri := URI().jinit_URI_1("http://geocities.com/allbinary/")
    }
    jinit_InputAutomationJFrame_0() {
        this.jinit_JFrame_0()
        this.initFields_InputAutomationJFrame()
        this.initComponents_0()
        l_url := JR.getClass(this).getResource_1("/help/Help.hs")
        this.f_logUtil.putF_3(("URL: " . JR.str(l_url)), this, this.f_commonStrings.f_CONSTRUCTOR)
        this.f_helpSet := JavaHelpUtil.getInstance_0().getHelpSet_1(l_url)
        l_url := JR.getClass(this).getResource_1("/resources/allbinaryicon8bit.jpg")
        l_imageIcon := ImageIcon().jinit_ImageIcon_1(l_url)
        this.setIconImage_1(l_imageIcon.getImage_0())
        this.init_0()
        return this
    }
    helpSetAdded_1(l_helpSetEvent) {
        this.f_helpSet.add_1(l_helpSetEvent.getHelpSet_0())
    }
    helpSetRemoved_1(l_helpSetEvent) {
        this.f_helpSet.remove_1(l_helpSetEvent.getHelpSet_0())
    }
    init_0() {
        l_inputAutomationConfigurationFactory := InputAutomationConfigurationFactory.getInstance_0()
        l_inputAutomationConfigurationFactory.init_1(InputAutomationClientInformationFactory.getInstance_0())
        l_inputAutomationModuleConfigurationList := l_inputAutomationConfigurationFactory.f_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
        if ((l_inputAutomationModuleConfigurationList == JNull)) {
        } else {
            this.f_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_1(l_inputAutomationModuleConfigurationList)
        }
        this.f_inputAutomationModuleFactory := InputAutomationModuleFactoryFactory().jinit_InputAutomationModuleFactoryFactory_2(this.f_inputAutomationModuleConfigurations, this)
        (JListSwingWorker().jinit_JListSwingWorker_2(this.f_inputAutomationModuleJList, this.f_inputAutomationModuleFactory.getListModel_0())).execute_0()
        this.f_gameRobotJTabbedPane.setEnabledAt_2(1, false)
        this.f_gameRobotJTabbedPane.setSelectedIndex_1(0)
    }
    initComponents_0() {
        this.f_noModuleSelectedJDialog := JDialog().jinit_JDialog_0()
        this.f_noModuleSelectedJLabel := JLabel().jinit_JLabel_0()
        this.f_gameRobotJTabbedPane := JTabbedPane().jinit_JTabbedPane_0()
        this.f_inputAutomationModuleJPanel := JPanel().jinit_JPanel_0()
        this.f_jScrollPane1 := JScrollPane().jinit_JScrollPane_0()
        this.f_inputAutomationModuleJList := JList().jinit_JList_0()
        this.f_automationModuleConfigurationJPanel := JPanel().jinit_JPanel_0()
        this.f_mainJMenuBar := JMenuBar().jinit_JMenuBar_0()
        this.f_processingJMenu := JMenu().jinit_JMenu_0()
        this.f_startJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_stopJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_optionsJMenu := JMenu().jinit_JMenu_0()
        this.f_stopOnFocusJCheckBoxMenuItem := JCheckBoxMenuItem().jinit_JCheckBoxMenuItem_0()
        this.f_toolsJMenu := JMenu().jinit_JMenu_0()
        this.f_helpJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_updatesJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_subscriptionJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_modulesJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_aboutJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_noModuleSelectedJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(200, 100))
        this.f_noModuleSelectedJLabel.setText_1("Please Select A Module")
        l_noModuleSelectedJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_noModuleSelectedJDialog.getContentPane_0())
        this.f_noModuleSelectedJDialog.getContentPane_0().setLayout_1(l_noModuleSelectedJDialogLayout)
        l_noModuleSelectedJDialogLayout.setHorizontalGroup_1(l_noModuleSelectedJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_noModuleSelectedJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.f_noModuleSelectedJLabel).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        l_noModuleSelectedJDialogLayout.setVerticalGroup_1(l_noModuleSelectedJDialogLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_5(this.f_noModuleSelectedJLabel, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 48, Short.f_MAX_VALUE))
        this.setDefaultCloseOperation_1(WindowConstants.f_EXIT_ON_CLOSE)
        this.setMinimumSize_1(Dimension().jinit_Dimension_2(325, 215))
        this.setResizable_1(false)
        this.addWindowFocusListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1(this))
        this.addFocusListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1(this))
        this.f_gameRobotJTabbedPane.setMinimumSize_1(Dimension().jinit_Dimension_2(320, 200))
        this.f_inputAutomationModuleJList.setMinimumSize_1(Dimension().jinit_Dimension_2(200, 0))
        this.f_inputAutomationModuleJList.addListSelectionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1(this))
        this.f_jScrollPane1.setViewportView_1(this.f_inputAutomationModuleJList)
        l_inputAutomationModuleJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_inputAutomationModuleJPanel)
        this.f_inputAutomationModuleJPanel.setLayout_1(l_inputAutomationModuleJPanelLayout)
        l_inputAutomationModuleJPanelLayout.setHorizontalGroup_1(l_inputAutomationModuleJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(this.f_jScrollPane1, GroupLayout.f_PREFERRED_SIZE, 199, GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(367, Short.f_MAX_VALUE)))
        l_inputAutomationModuleJPanelLayout.setVerticalGroup_1(l_inputAutomationModuleJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(this.f_jScrollPane1, GroupLayout.f_PREFERRED_SIZE, 330, GroupLayout.f_PREFERRED_SIZE).addContainerGap_2(GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        this.f_gameRobotJTabbedPane.addTab_2("Modules", this.f_inputAutomationModuleJPanel)
        l_automationModuleConfigurationJPanelLayout := GroupLayout().jinit_GroupLayout_1(this.f_automationModuleConfigurationJPanel)
        this.f_automationModuleConfigurationJPanel.setLayout_1(l_automationModuleConfigurationJPanelLayout)
        l_automationModuleConfigurationJPanelLayout.setHorizontalGroup_1(l_automationModuleConfigurationJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 566, Short.f_MAX_VALUE))
        l_automationModuleConfigurationJPanelLayout.setVerticalGroup_1(l_automationModuleConfigurationJPanelLayout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 334, Short.f_MAX_VALUE))
        this.f_gameRobotJTabbedPane.addTab_2("Configuration", this.f_automationModuleConfigurationJPanel)
        this.f_processingJMenu.setText_1("Processing")
        this.f_processingJMenu.setToolTipText_1("Set module processing state")
        this.f_startJMenuItem.setText_1(this.f_commonStrings.f_START)
        this.f_startJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1(this))
        this.f_processingJMenu.add_1(this.f_startJMenuItem)
        this.f_stopJMenuItem.setText_1("Stop")
        this.f_stopJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1(this))
        this.f_processingJMenu.add_1(this.f_stopJMenuItem)
        this.f_mainJMenuBar.add_1(this.f_processingJMenu)
        this.f_optionsJMenu.setText_1("Options")
        this.f_optionsJMenu.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1(this))
        this.f_stopOnFocusJCheckBoxMenuItem.setSelected_1(true)
        this.f_stopOnFocusJCheckBoxMenuItem.setEnabled_1(false)
        this.f_stopOnFocusJCheckBoxMenuItem.setLabel_1("Stop Module On Focus")
        this.f_stopOnFocusJCheckBoxMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1(this))
        this.f_optionsJMenu.add_1(this.f_stopOnFocusJCheckBoxMenuItem)
        this.f_mainJMenuBar.add_1(this.f_optionsJMenu)
        this.f_toolsJMenu.setText_1("Help")
        this.f_helpJMenuItem.setText_1("Help")
        this.f_helpJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1(this))
        this.f_toolsJMenu.add_1(this.f_helpJMenuItem)
        this.f_updatesJMenuItem.setText_1("Updates")
        this.f_updatesJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1(this))
        this.f_toolsJMenu.add_1(this.f_updatesJMenuItem)
        this.f_subscriptionJMenuItem.setText_1("Subscription")
        this.f_subscriptionJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1(this))
        this.f_toolsJMenu.add_1(this.f_subscriptionJMenuItem)
        this.f_modulesJMenuItem.setText_1("Module Manager")
        this.f_modulesJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1(this))
        this.f_toolsJMenu.add_1(this.f_modulesJMenuItem)
        this.f_aboutJMenuItem.setText_1("About")
        this.f_aboutJMenuItem.addActionListener_1(InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1(this))
        this.f_toolsJMenu.add_1(this.f_aboutJMenuItem)
        this.f_mainJMenuBar.add_1(this.f_toolsJMenu)
        this.setJMenuBar_1(this.f_mainJMenuBar)
        l_layout := GroupLayout().jinit_GroupLayout_1(this.getContentPane_0())
        this.getContentPane_0().setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_5(this.f_gameRobotJTabbedPane, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 571, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_5(this.f_gameRobotJTabbedPane, GroupLayout.f_Alignment.f_TRAILING, GroupLayout.f_DEFAULT_SIZE, 359, Short.f_MAX_VALUE))
        this.pack_0()
    }
    subscriptionJMenuItemActionPerformed_1(l_evt) {
        try {
            Desktop.getDesktop_0().browse_1(this.f_uri)
        } catch Any as jcaughtN90434e {
            jcaughtN90434 := JR.caught(jcaughtN90434e)
            if (JR.instanceOf(jcaughtN90434, "Exception")) {
                l_e := jcaughtN90434
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "subscriptionJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN90434
            }
        }
    }
    updatesJMenuItemActionPerformed_1(l_evt) {
        try {
            Desktop.getDesktop_0().browse_1(this.f_uri)
        } catch Any as jcaughtN90646e {
            jcaughtN90646 := JR.caught(jcaughtN90646e)
            if (JR.instanceOf(jcaughtN90646, "Exception")) {
                l_e := jcaughtN90646
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "updatesJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN90646
            }
        }
    }
    aboutJMenuItemActionPerformed_1(l_evt) {
        l_textJDialog := BasicTextJDialog().jinit_BasicTextJDialog_1("Copyright (c) 2002-2007 AllBinary")
        l_textJDialog.setVisible_1(true)
        l_textJDialog.setLocationRelativeTo_1(this)
    }
    modulesJMenuItemActionPerformed_1(l_evt) {
        try {
            DesktopBundle().jinit_DesktopBundle_0().start_0()
        } catch Any as jcaughtN91025e {
            jcaughtN91025 := JR.caught(jcaughtN91025e)
            if (JR.instanceOf(jcaughtN91025, "Exception")) {
                l_e := jcaughtN91025
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "modulesJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN91025
            }
        }
    }
    helpJMenuItemActionPerformed_1(l_evt) {
        JavaHelpUtil.getInstance_0().show_1(this.f_helpSet)
    }
    stopOnFocusJCheckBoxMenuItemActionPerformed_1(l_evt) {
    }
    optionsJMenuActionPerformed_1(l_evt) {
    }
    formWindowLostFocus_1(l_evt) {
        this.f_logUtil.putF_3("Nothing", this, "focusLost")
    }
    formWindowGainedFocus_1(l_evt) {
        if (this.f_stopOnFocusJCheckBoxMenuItem.isSelected_0()) {
            this.f_logUtil.putF_3("Stopping", this, "focusGained")
            if ((this.f_runnableInterface != JNull)) {
                this.f_runnableInterface.setRunning_1(false)
            }
        }
    }
    formFocusLost_1(l_evt) {
    }
    formFocusGained_1(l_evt) {
    }
    inputAutomationModuleJListValueChanged_1(l_evt) {
        try {
            l_gameAutomationRobotModuleNameString := this.f_inputAutomationModuleJList.getSelectedValue_0()
            if ((l_gameAutomationRobotModuleNameString != JNull)) {
                this.f_inputAutomationModuleInterface := this.f_inputAutomationModuleFactory.getInstance_1(l_gameAutomationRobotModuleNameString)
                this.getAutomationModuleConfigurationJPanel_0().removeAll_0()
                l_layout := this.getAutomationModuleConfigurationJPanel_0().getLayout_0()
                l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 395, Short.f_MAX_VALUE).addComponent_4(this.f_inputAutomationModuleInterface.getConfigurationJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
                l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 256, Short.f_MAX_VALUE).addComponent_4(this.f_inputAutomationModuleInterface.getConfigurationJPanel_0(), GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))
                this.f_gameRobotJTabbedPane.setEnabledAt_2(1, true)
                this.f_logUtil.putF_3((("Setting Module: " . l_gameAutomationRobotModuleNameString) . " and Configuration JPanel"), this, "gameAutomationRobotModuleJListValueChanged")
            } else {
                this.f_logUtil.putF_3("Module name was null", this, "gameAutomationRobotModuleJListValueChanged")
                this.f_gameRobotJTabbedPane.setEnabledAt_2(1, false)
            }
        } catch Any as jcaughtN91869e {
            jcaughtN91869 := JR.caught(jcaughtN91869e)
            if (JR.instanceOf(jcaughtN91869, "Exception")) {
                l_e := jcaughtN91869
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "gameAutomationRobotModuleJListValueChanged", l_e)
            } else {
                throw jcaughtN91869
            }
        }
    }
    stopJMenuItemActionPerformed_1(l_evt) {
        if ((this.f_runnableInterface != JNull)) {
            this.f_runnableInterface.setRunning_1(false)
        } else {
            this.f_noModuleSelectedJDialog.setVisible_1(true)
            this.f_noModuleSelectedJDialog.setLocationRelativeTo_1(this)
        }
    }
    startJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "startJMenuItemActionPerformed")
            if ((this.f_inputAutomationModuleInterface != JNull)) {
                this.f_runnableInterface := this.f_inputAutomationModuleInterface.getInstance_0()
                if ((this.f_runnableInterface != JNull)) {
                    this.f_thread := JThread().jinit_JThread_1(this.f_runnableInterface)
                    this.f_thread.setPriority_1(JR.i32(JThread.f_MIN_PRIORITY + 1))
                    this.f_thread.start_0()
                } else {
                    this.f_logUtil.putF_3("Runnnable was null", this, "startJMenuItemActionPerformed")
                    this.f_noModuleSelectedJDialog.setVisible_1(true)
                    this.f_noModuleSelectedJDialog.setLocationRelativeTo_1(this)
                }
            } else {
                this.f_logUtil.putF_3("InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed")
                this.f_noModuleSelectedJDialog.setVisible_1(true)
                this.f_noModuleSelectedJDialog.setLocationRelativeTo_1(this)
            }
        } catch Any as jcaughtN92978e {
            jcaughtN92978 := JR.caught(jcaughtN92978e)
            if (JR.instanceOf(jcaughtN92978, "Exception")) {
                l_e := jcaughtN92978
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "startJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN92978
            }
        }
    }
    static getInstance_0() {
        return InputAutomationJFrame.f_INPUTAUTOMATION_JFRAME
    }
    static destroy_0() {
        InputAutomationJFrame.f_INPUTAUTOMATION_JFRAME.setVisible_1(false)
    }
    static create_1(l_inputAutomationBundleActivatorListenerInterface) {
        LogConfigTypeFactory.getInstance_0()
        l_appUrlGlobals := AppUrlGlobals().jinit_AppUrlGlobals_0()
        l_appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work_automation/automation/run/")
        URLGLOBALS.init_1(l_appUrlGlobals)
        WebappClassLoaderInfo.setLoader_1(JR.getClass(l_appUrlGlobals).getClassLoader_0())
        EventQueue.invokeLater_1(InputAutomationJFrame_InputAutomationJFrame_Anon_create_1().jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1(l_inputAutomationBundleActivatorListenerInterface))
    }
    static main_1(l_args) {
        InputAutomationJFrame.create_1(JNull)
    }
    getAutomationModuleConfigurationJPanel_0() {
        return this.f_automationModuleConfigurationJPanel
    }
    setAutomationModuleConfigurationJPanel_1(l_automationModuleConfigurationJPanel) {
        this.f_automationModuleConfigurationJPanel := l_automationModuleConfigurationJPanel
    }
    onAdd_1_InputAutomationRobotChangeEvent(l_inputAutomationRobotChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onAdd")
            InputRobotFactory.getInstance_0().add_1(l_inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        } catch Any as jcaughtN94263e {
            jcaughtN94263 := JR.caught(jcaughtN94263e)
            if (JR.instanceOf(jcaughtN94263, "Exception")) {
                l_e := jcaughtN94263
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onAdd", l_e)
            } else {
                throw jcaughtN94263
            }
        }
    }
    onRemove_1_InputAutomationRobotChangeEvent(l_inputAutomationRobotChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onRemove")
            InputRobotFactory.getInstance_0().add_1(l_inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        } catch Any as jcaughtN94525e {
            jcaughtN94525 := JR.caught(jcaughtN94525e)
            if (JR.instanceOf(jcaughtN94525, "Exception")) {
                l_e := jcaughtN94525
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onRemove", l_e)
            } else {
                throw jcaughtN94525
            }
        }
    }
    onAdd_1_InputAutomationConfigurationModuleChangeEvent(l_inputAutomationConfigurationChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onAdd")
            this.f_inputAutomationModuleConfigurations.add_1(l_inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
            this.init_0()
        } catch Any as jcaughtN94787e {
            jcaughtN94787 := JR.caught(jcaughtN94787e)
            if (JR.instanceOf(jcaughtN94787, "Exception")) {
                l_e := jcaughtN94787
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onAdd", l_e)
            } else {
                throw jcaughtN94787
            }
        }
    }
    onRemove_1_InputAutomationConfigurationModuleChangeEvent(l_inputAutomationConfigurationChangeEvent) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "onRemove")
            l_inputAutomationConfiguration := InputAutomationConfigurationFactory.getInstance_0().f_inputAutomationConfiguration
            l_inputAutomationModuleConfigurationList := l_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
            if ((l_inputAutomationModuleConfigurationList == JNull)) {
                l_logUtil := LogUtil.getInstance_0()
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.putF_3(("inputAutomationModuleConfigurationList: " . JR.str(l_inputAutomationModuleConfigurationList)), this, l_commonStrings.f_INIT)
                throw JR.throwable(Exception().jinit_Exception_0())
            }
            l_inputAutomationModuleConfigurations := InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_1(l_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0())
            l_inputAutomationModuleConfigurations.remove_1(l_inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
            this.init_0()
        } catch Any as jcaughtN95055e {
            jcaughtN95055 := JR.caught(jcaughtN95055e)
            if (JR.instanceOf(jcaughtN95055, "Exception")) {
                l_e := jcaughtN95055
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onRemove", l_e)
            } else {
                throw jcaughtN95055
            }
        }
    }
    onAdd_1(a1) {
        if (JR.isA(a1, "InputAutomationRobotChangeEvent"))
            return this.onAdd_1_InputAutomationRobotChangeEvent(a1)
        if (JR.isA(a1, "InputAutomationConfigurationModuleChangeEvent"))
            return this.onAdd_1_InputAutomationConfigurationModuleChangeEvent(a1)
        return this.onAdd_1_InputAutomationRobotChangeEvent(a1)
    }
    onRemove_1(a1) {
        if (JR.isA(a1, "InputAutomationRobotChangeEvent"))
            return this.onRemove_1_InputAutomationRobotChangeEvent(a1)
        if (JR.isA(a1, "InputAutomationConfigurationModuleChangeEvent"))
            return this.onRemove_1_InputAutomationConfigurationModuleChangeEvent(a1)
        return this.onRemove_1_InputAutomationRobotChangeEvent(a1)
    }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1 extends JObject {
    static jinterfaces := " WindowFocusListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        windowGainedFocus_1(l_evt) {
            this.f_jouter.formWindowGainedFocus_1(l_evt)
        }
        windowLostFocus_1(l_evt) {
            this.f_jouter.formWindowLostFocus_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2 extends FocusAdapter {
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2_1(l_jouter) {
            this.jinit_FocusAdapter_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        focusGained_1(l_evt) {
            this.f_jouter.formFocusGained_1(l_evt)
        }
        focusLost_1(l_evt) {
            this.f_jouter.formFocusLost_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ListSelectionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        valueChanged_1(l_evt) {
            this.f_jouter.inputAutomationModuleJListValueChanged_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.startJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.stopJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.optionsJMenuActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.stopOnFocusJCheckBoxMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.helpJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_9()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.updatesJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_10()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.subscriptionJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_11()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.modulesJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_initComponents_12()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.aboutJMenuItemActionPerformed_1(l_evt)
        }
}

class InputAutomationJFrame_InputAutomationJFrame_Anon_create_1 extends ARunnable {
    f_inputAutomationBundleActivatorListenerInterface := JNull

    initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1() {
    }
        jinit_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1_1(l_inputAutomationBundleActivatorListenerInterface) {
            this.jinit_ARunnable_0()
            this.initFields_InputAutomationJFrame_InputAutomationJFrame_Anon_create_1()
            this.f_inputAutomationBundleActivatorListenerInterface := l_inputAutomationBundleActivatorListenerInterface
            return this
        }
        run_0() {
            l_logUtil := LogUtil.getInstance_0()
            l_commonStrings := CommonStrings.getInstance_0()
            try {
                l_logUtil.putF_3("Running", this, l_commonStrings.f_RUN)
                InputAutomationJFrame.f_INPUTAUTOMATION_JFRAME := InputAutomationJFrame().jinit_InputAutomationJFrame_0()
                InputRobotFactory.getInstance_0().addListener_1(InputAutomationJFrame.getInstance_0())
                if ((this.f_inputAutomationBundleActivatorListenerInterface != JNull)) {
                    this.f_inputAutomationBundleActivatorListenerInterface.registerAsService_0()
                    this.f_inputAutomationBundleActivatorListenerInterface.useServices_0()
                }
                InputAutomationJFrame.f_INPUTAUTOMATION_JFRAME.setVisible_1(true)
            } catch Any as jcaughtN98828e {
                jcaughtN98828 := JR.caught(jcaughtN98828e)
                if (JR.instanceOf(jcaughtN98828, "Exception")) {
                    l_e := jcaughtN98828
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_RUN, l_e)
                } else {
                    throw jcaughtN98828
                }
            }
        }
}


