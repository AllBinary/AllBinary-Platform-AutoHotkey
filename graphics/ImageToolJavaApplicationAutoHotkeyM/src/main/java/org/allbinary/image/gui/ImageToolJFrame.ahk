; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ImageToolJFrame extends JFrame {
    static jinterfaces := " FileJDialogListenerInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_fileJDialog := JNull
    f_imageProcessorInput := JNull
    f_analysisActionJDialog := JNull
    f_analyzeJMenuItem := JNull
    f_blueJLabel := JNull
    f_colorRangeJLabel := JNull
    f_createStripImageJMenuItem := JNull
    f_fileJMenu := JNull
    f_generateSpriteSplitterMenuItem := JNull
    f_generateRotationMenuItem := JNull
    f_generateMirrorSpriteMenuItem := JNull
    f_generateRotationSpriteJMenuItem := JNull
    f_greenJLabel := JNull
    f_jPanel1 := JNull
    f_mainJMenuBar := JNull
    f_maxBlueJTextField := JNull
    f_maxGreenJTextField := JNull
    f_maxJLabel := JNull
    f_maxRedJTextField := JNull
    f_minBlueJTextField := JNull
    f_minGreenJTextField := JNull
    f_minJLabel := JNull
    f_minRedJTextField := JNull
    f_mirrorJMenuItem := JNull
    f_okJButton := JNull
    f_openImageJMenuItem := JNull
    f_processingJMenu := JNull
    f_redJLabel := JNull
    f_scaleImagesJMenuItem := JNull
    f_canvasImagesJMenuItem := JNull
    f_createIconImagesJMenuItem := JNull
    f_titleJLabel := JNull
    static f_imageProcessorInputCompositeInterface := JNull

    initFields_ImageToolJFrame() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_ImageToolJFrame_0() {
        this.jinit_JFrame_0()
        this.initFields_ImageToolJFrame()
        this.initComponents_0()
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        this.setSize_2(640, 480)
        this.getMaxRedJTextField_0().setText_1("255")
        this.getMaxGreenJTextField_0().setText_1("255")
        this.getMaxBlueJTextField_0().setText_1("255")
        this.getMinRedJTextField_0().setText_1(l_commonPhoneStrings.f_ZERO)
        this.getMinGreenJTextField_0().setText_1(l_commonPhoneStrings.f_ZERO)
        this.getMinBlueJTextField_0().setText_1(l_commonPhoneStrings.f_ZERO)
        this.f_fileJDialog := FileJDialog().jinit_FileJDialog_0()
        this.f_fileJDialog.addFinishedListener_1(this)
        return this
    }
    initComponents_0() {
        this.f_analysisActionJDialog := JDialog().jinit_JDialog_0()
        this.f_titleJLabel := JLabel().jinit_JLabel_0()
        this.f_colorRangeJLabel := JLabel().jinit_JLabel_0()
        this.f_redJLabel := JLabel().jinit_JLabel_0()
        this.f_minJLabel := JLabel().jinit_JLabel_0()
        this.f_maxJLabel := JLabel().jinit_JLabel_0()
        this.f_greenJLabel := JLabel().jinit_JLabel_0()
        this.f_blueJLabel := JLabel().jinit_JLabel_0()
        this.f_minRedJTextField := JTextField().jinit_JTextField_0()
        this.f_maxRedJTextField := JTextField().jinit_JTextField_0()
        this.f_maxGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_minBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_maxBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_okJButton := JButton().jinit_JButton_0()
        this.f_minGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_jPanel1 := JPanel().jinit_JPanel_0()
        this.f_mainJMenuBar := JMenuBar().jinit_JMenuBar_0()
        this.f_fileJMenu := JMenu().jinit_JMenu_0()
        this.f_openImageJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_processingJMenu := JMenu().jinit_JMenu_0()
        this.f_analyzeJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_generateSpriteSplitterMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_generateRotationMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_generateMirrorSpriteMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_generateRotationSpriteJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_createStripImageJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_mirrorJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_scaleImagesJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_canvasImagesJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_createIconImagesJMenuItem := JMenuItem().jinit_JMenuItem_0()
        this.f_analysisActionJDialog.setMinimumSize_1(Dimension().jinit_Dimension_2(350, 250))
        this.f_titleJLabel.setText_1("              Color At Action Options            ")
        this.f_colorRangeJLabel.setText_1("Color Range")
        this.f_redJLabel.setText_1("Red:")
        this.f_minJLabel.setText_1("Minimum")
        this.f_maxJLabel.setText_1("Maximum")
        this.f_greenJLabel.setText_1("Green:")
        this.f_blueJLabel.setText_1("Blue:")
        this.f_okJButton.setText_1("OK")
        this.f_okJButton.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(this))
        l_analysisActionJDialogLayout := GroupLayout().jinit_GroupLayout_1(this.f_analysisActionJDialog.getContentPane_0())
        this.f_analysisActionJDialog.getContentPane_0().setLayout_1(l_analysisActionJDialogLayout)
        l_analysisActionJDialogLayout.setHorizontalGroup_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_analysisActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_analysisActionJDialogLayout.createSequentialGroup_0().add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(this.f_blueJLabel).add_1(this.f_greenJLabel).add_1(this.f_redJLabel).add_1(this.f_colorRangeJLabel)).add_3(29, 29, 29).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_5(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, this.f_minJLabel, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, 58, Short.f_MAX_VALUE).add_1(l_analysisActionJDialogLayout.createParallelGroup_2(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, false).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_minBlueJTextField).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_minGreenJTextField).add_5(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_minRedJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, 42, Short.f_MAX_VALUE).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_okJButton))).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, l_analysisActionJDialogLayout.createSequentialGroup_0().add_1(l_analysisActionJDialogLayout.createParallelGroup_2(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, false).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_maxRedJTextField).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, l_analysisActionJDialogLayout.createSequentialGroup_0().add_3(1, 1, 1).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(this.f_maxBlueJTextField).add_4(this.f_maxGreenJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, 43, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE)))).addPreferredGap_3(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED, 17, Short.f_MAX_VALUE)).add_5(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING, this.f_maxJLabel, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, 61, Short.f_MAX_VALUE)).addContainerGap_0()).add_2(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING, l_analysisActionJDialogLayout.createSequentialGroup_0().add_1(this.f_titleJLabel).add_3(25, 25, 25)))))
        l_analysisActionJDialogLayout.setVerticalGroup_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_LEADING).add_1(l_analysisActionJDialogLayout.createSequentialGroup_0().add_1(this.f_titleJLabel).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_1(this.f_minJLabel).add_1(this.f_colorRangeJLabel).add_1(this.f_maxJLabel)).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING).add_1(this.f_redJLabel).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_4(this.f_minRedJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).add_4(this.f_maxRedJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE))).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING).add_1(this.f_greenJLabel).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_4(this.f_minGreenJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).add_4(this.f_maxGreenJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE))).addPreferredGap_1(org.f_jdesktop.f_layout.f_LayoutStyle.f_RELATED).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_TRAILING).add_1(this.f_blueJLabel).add_1(l_analysisActionJDialogLayout.createParallelGroup_1(org.f_jdesktop.f_layout.f_GroupLayout.f_BASELINE).add_4(this.f_minBlueJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE).add_4(this.f_maxBlueJTextField, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, org.f_jdesktop.f_layout.f_GroupLayout.f_PREFERRED_SIZE))).add_3(16, 16, 16).add_1(this.f_okJButton).addContainerGap_2(org.f_jdesktop.f_layout.f_GroupLayout.f_DEFAULT_SIZE, Short.f_MAX_VALUE)))
        this.setDefaultCloseOperation_1(WindowConstants.f_EXIT_ON_CLOSE)
        this.getContentPane_0().setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.f_jPanel1.setLayout_1(GridLayout().jinit_GridLayout_2(1, 0))
        this.getContentPane_0().add_1(this.f_jPanel1)
        this.f_fileJMenu.setText_1("File")
        this.f_fileJMenu.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(this))
        this.f_openImageJMenuItem.setText_1("Open")
        this.f_openImageJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(this))
        this.f_fileJMenu.add_1(this.f_openImageJMenuItem)
        this.f_mainJMenuBar.add_1(this.f_fileJMenu)
        this.f_processingJMenu.setText_1("Processing")
        this.f_processingJMenu.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(this))
        this.f_analyzeJMenuItem.setText_1("Image Analyze")
        this.f_analyzeJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(this))
        this.f_processingJMenu.add_1(this.f_analyzeJMenuItem)
        this.f_generateMirrorSpriteMenuItem.setText_1("Mirror Sprite Generator")
        this.f_generateMirrorSpriteMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(this))
        this.f_processingJMenu.add_1(this.f_generateMirrorSpriteMenuItem)
        this.f_generateRotationSpriteJMenuItem.setText_1("Rotation Sprite Generator")
        this.f_generateRotationSpriteJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(this))
        this.f_processingJMenu.add_1(this.f_generateRotationSpriteJMenuItem)
        this.f_generateSpriteSplitterMenuItem.setText_1("Sprite Splitter Generator")
        this.f_generateSpriteSplitterMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(this))
        this.f_processingJMenu.add_1(this.f_generateSpriteSplitterMenuItem)
        this.f_generateRotationMenuItem.setText_1("Rotate Image Generator")
        this.f_generateRotationMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(this))
        this.f_processingJMenu.add_1(this.f_generateRotationMenuItem)
        this.f_createStripImageJMenuItem.setText_1("Multi Image Unifier")
        this.f_createStripImageJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(this))
        this.f_processingJMenu.add_1(this.f_createStripImageJMenuItem)
        this.f_mirrorJMenuItem.setText_1("Mirror Image(s)")
        this.f_mirrorJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(this))
        this.f_processingJMenu.add_1(this.f_mirrorJMenuItem)
        this.f_scaleImagesJMenuItem.setText_1("Scale Image(s)")
        this.f_scaleImagesJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(this))
        this.f_processingJMenu.add_1(this.f_scaleImagesJMenuItem)
        this.f_canvasImagesJMenuItem.setText_1("Canvas Image(s)")
        this.f_canvasImagesJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(this))
        this.f_processingJMenu.add_1(this.f_canvasImagesJMenuItem)
        this.f_createIconImagesJMenuItem.setText_1("Create Icon Image(s)")
        this.f_createIconImagesJMenuItem.addActionListener_1(ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(this))
        this.f_processingJMenu.add_1(this.f_createIconImagesJMenuItem)
        this.f_mainJMenuBar.add_1(this.f_processingJMenu)
        this.setJMenuBar_1(this.f_mainJMenuBar)
        this.pack_0()
    }
    createStripImageJMenuItemActionPerformed_1(l_evt) {
        try {
            l_imageUnifierJPanel := ImageUnifierJPanel().jinit_ImageUnifierJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_imageUnifierJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_imageUnifierJPanel
        } catch Any as jcaughtN79264e {
            jcaughtN79264 := JR.caught(jcaughtN79264e)
            if (JR.instanceOf(jcaughtN79264, "Exception")) {
                l_e := jcaughtN79264
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "createStripImageJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN79264
            }
        }
    }
    okJButtonActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "okJButtonActionPerformed")
            l_imageAnalysisResultsArray := ImageAnalysis.getInstance_0().process_2(this.f_imageProcessorInput.getBufferedImageArray_0(), this.getColorRangeInterface_0())
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(ImageAnalysisResultsJPanel().jinit_ImageAnalysisResultsJPanel_1(l_imageAnalysisResultsArray))
            this.f_jPanel1.updateUI_0()
            this.f_analysisActionJDialog.setVisible_1(false)
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := JNull
        } catch Any as jcaughtN79600e {
            jcaughtN79600 := JR.caught(jcaughtN79600e)
            if (JR.instanceOf(jcaughtN79600, "Exception")) {
                l_e := jcaughtN79600
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "okJButtonActionPerformed", l_e)
            } else {
                throw jcaughtN79600
            }
        }
    }
    processingJMenuActionPerformed_1(l_evt) {
    }
    openImageJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "openImageJMenuItemActionPerformed")
            this.f_fileJDialog.setVisible_1(true)
        } catch Any as jcaughtN80116e {
            jcaughtN80116 := JR.caught(jcaughtN80116e)
            if (JR.instanceOf(jcaughtN80116, "Exception")) {
                l_e := jcaughtN80116
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "openImageJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN80116
            }
        }
    }
    onFiles_1(l_files) {
        try {
            this.f_logUtil.putF_3((("Reading " . JR.str(l_files.Length)) . " files."), this, "onFiles")
            Arrays.sort_2(l_files, ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1().jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0())
            l_bufferedImageArray := JR.newArray(l_files.Length, JNull)
            l_index := 0
            jforN80545 := true
            while ((jforN80545 ? (jforN80545 := false, true) : (l_index++, true)) && ((l_index < l_files.Length))) {
                l_bufferedImageArray[l_index + 1] := ImageIO.read_1(l_files[l_index + 1])
                if ((l_bufferedImageArray[l_index + 1] == JNull)) {
                    throw JR.throwable(Exception().jinit_Exception_1(("Unable to read file: " . JR.str(l_files[l_index + 1].getPath_0()))))
                }
            }
            this.f_imageProcessorInput := ImageProcessorInput().jinit_ImageProcessorInput_2(l_files, l_bufferedImageArray)
            this.f_fileJDialog.setVisible_1(false)
            if ((ImageToolJFrame.f_imageProcessorInputCompositeInterface != JNull)) {
                ImageToolJFrame.f_imageProcessorInputCompositeInterface.setImageProcessorInput_1(this.f_imageProcessorInput)
            }
        } catch Any as jcaughtN80353e {
            jcaughtN80353 := JR.caught(jcaughtN80353e)
            if (JR.instanceOf(jcaughtN80353, "Exception")) {
                l_e := jcaughtN80353
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "onFiles", l_e)
            } else {
                throw jcaughtN80353
            }
        }
    }
    fileJMenuActionPerformed_1(l_evt) {
    }
    analyzeJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "analyzeJMenuItemActionPerformed")
            this.f_analysisActionJDialog.setVisible_1(true)
        } catch Any as jcaughtN81153e {
            jcaughtN81153 := JR.caught(jcaughtN81153e)
            if (JR.instanceOf(jcaughtN81153, "Exception")) {
                l_e := jcaughtN81153
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "analyzeJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN81153
            }
        }
    }
    generateRotationSpriteJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            l_spriteImageJPanel := RotationSpriteImageJPanel().jinit_RotationSpriteImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_spriteImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_spriteImageJPanel
        } catch Any as jcaughtN81390e {
            jcaughtN81390 := JR.caught(jcaughtN81390e)
            if (JR.instanceOf(jcaughtN81390, "Exception")) {
                l_e := jcaughtN81390
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateRotationSpriteJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN81390
            }
        }
    }
    generateSpriteSplitterMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            l_imageJPanel := SpriteSplitterImageJPanel().jinit_SpriteSplitterImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_imageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_imageJPanel
        } catch Any as jcaughtN81763e {
            jcaughtN81763 := JR.caught(jcaughtN81763e)
            if (JR.instanceOf(jcaughtN81763, "Exception")) {
                l_e := jcaughtN81763
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateRotationMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN81763
            }
        }
    }
    generateRotationMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed")
            l_rotationImageJPanel := RotationImageJPanel().jinit_RotationImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_rotationImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_rotationImageJPanel
        } catch Any as jcaughtN82136e {
            jcaughtN82136 := JR.caught(jcaughtN82136e)
            if (JR.instanceOf(jcaughtN82136, "Exception")) {
                l_e := jcaughtN82136
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateRotationMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN82136
            }
        }
    }
    scaleImagesJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "scaleImagesJMenuItemActionPerformed")
            l_resizeImageJPanel := ResizeImageJPanel().jinit_ResizeImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_resizeImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_resizeImageJPanel
        } catch Any as jcaughtN82509e {
            jcaughtN82509 := JR.caught(jcaughtN82509e)
            if (JR.instanceOf(jcaughtN82509, "Exception")) {
                l_e := jcaughtN82509
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN82509
            }
        }
    }
    createIconsJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "createIconsJMenuItemActionPerformed")
            l_createIconImagesJPanel := CreateIconImagesJPanel().jinit_CreateIconImagesJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_createIconImagesJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_createIconImagesJPanel
        } catch Any as jcaughtN82890e {
            jcaughtN82890 := JR.caught(jcaughtN82890e)
            if (JR.instanceOf(jcaughtN82890, "Exception")) {
                l_e := jcaughtN82890
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN82890
            }
        }
    }
    canvasImagesJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "canvasImagesJMenuItemActionPerformed")
            l_resizeImageJPanel := CanvasImageJPanel().jinit_CanvasImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_resizeImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_resizeImageJPanel
        } catch Any as jcaughtN83271e {
            jcaughtN83271 := JR.caught(jcaughtN83271e)
            if (JR.instanceOf(jcaughtN83271, "Exception")) {
                l_e := jcaughtN83271
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN83271
            }
        }
    }
    generateMirrorSpriteMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "generateMirrorSpriteJMenuItemActionPerformed")
            l_spriteImageJPanel := MirrorSpriteImageJPanel().jinit_MirrorSpriteImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_spriteImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_spriteImageJPanel
        } catch Any as jcaughtN83652e {
            jcaughtN83652 := JR.caught(jcaughtN83652e)
            if (JR.instanceOf(jcaughtN83652, "Exception")) {
                l_e := jcaughtN83652
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateMirrorSpriteJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN83652
            }
        }
    }
    mirrorJMenuItemActionPerformed_1(l_evt) {
        try {
            this.f_logUtil.putF_3("Starting", this, "generateMirrorJMenuItemActionPerformed")
            l_mirrorImageJPanel := MirrorImageJPanel().jinit_MirrorImageJPanel_1(this.f_imageProcessorInput)
            this.f_jPanel1.removeAll_0()
            this.f_jPanel1.add_1(l_mirrorImageJPanel)
            this.f_jPanel1.updateUI_0()
            ImageToolJFrame.f_imageProcessorInputCompositeInterface := l_mirrorImageJPanel
        } catch Any as jcaughtN84007e {
            jcaughtN84007 := JR.caught(jcaughtN84007e)
            if (JR.instanceOf(jcaughtN84007, "Exception")) {
                l_e := jcaughtN84007
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "generateMirrorJMenuItemActionPerformed", l_e)
            } else {
                throw jcaughtN84007
            }
        }
    }
    getColorRangeInterface_0() {
        l_colorRangeInterface := ColorRange().jinit_ColorRange_0()
        l_colorRangeInterface.setMinRed_1(this.getMinRedJTextField_0().getText_0().intValue_0())
        l_colorRangeInterface.setMaxRed_1(this.getMaxRedJTextField_0().getText_0().intValue_0())
        l_colorRangeInterface.setMinGreen_1(this.getMinGreenJTextField_0().getText_0().intValue_0())
        l_colorRangeInterface.setMaxGreen_1(this.getMaxGreenJTextField_0().getText_0().intValue_0())
        l_colorRangeInterface.setMinBlue_1(this.getMinBlueJTextField_0().getText_0().intValue_0())
        l_colorRangeInterface.setMaxBlue_1(this.getMaxBlueJTextField_0().getText_0().intValue_0())
        return l_colorRangeInterface
    }
    getMaxBlueJTextField_0() {
        return this.f_maxBlueJTextField
    }
    setMaxBlueJTextField_1(l_maxBlueJTextField) {
        this.f_maxBlueJTextField := this.f_maxBlueJTextField
    }
    getMaxGreenJTextField_0() {
        return this.f_maxGreenJTextField
    }
    setMaxGreenJTextField_1(l_maxGreenJTextField) {
        this.f_maxGreenJTextField := this.f_maxGreenJTextField
    }
    getMaxRedJTextField_0() {
        return this.f_maxRedJTextField
    }
    setMaxRedJTextField_1(l_maxRedJTextField) {
        this.f_maxRedJTextField := this.f_maxRedJTextField
    }
    getMinBlueJTextField_0() {
        return this.f_minBlueJTextField
    }
    setMinBlueJTextField_1(l_minBlueJTextField) {
        this.f_minBlueJTextField := this.f_minBlueJTextField
    }
    getMinGreenJTextField_0() {
        return this.f_minGreenJTextField
    }
    setMinGreenJTextField_1(l_minGreenJTextField) {
        this.f_minGreenJTextField := this.f_minGreenJTextField
    }
    getMinRedJTextField_0() {
        return this.f_minRedJTextField
    }
    setMinRedJTextField_1(l_minRedJTextField) {
        this.f_minRedJTextField := this.f_minRedJTextField
    }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.okJButtonActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.fileJMenuActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.openImageJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.processingJMenuActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.analyzeJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateMirrorSpriteMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateRotationSpriteJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateSpriteSplitterMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.generateRotationMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.createStripImageJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.mirrorJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.scaleImagesJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.canvasImagesJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            this.f_jouter.createIconsJMenuItemActionPerformed_1(l_evt)
        }
}

class ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 extends JObject {
    static jinterfaces := " Comparator "

    initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1() {
    }
        jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0() {
            this.jinit_JObject_0()
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1()
            return this
        }
        compare_2(l_file1, l_file2) {
            l_fileNameIndexValue1 := this.extractIndexNumberIfAnyFromFileName_1(l_file1.getName_0())
            l_fileNameIndexValue2 := this.extractIndexNumberIfAnyFromFileName_1(l_file2.getName_0())
            return JR.i32(l_fileNameIndexValue1 - l_fileNameIndexValue2)
        }
        extractIndexNumberIfAnyFromFileName_1(l_name) {
            l_i := 0
            try {
                l_start := JR.i32(l_name.lastIndexOf_1(JR.charString(95)) + 1)
                l_end := l_name.lastIndexOf_1(JR.charString(46))
                l_number := l_name.substring_2(l_start, l_end)
                l_i := JInteger.parseInt_1(l_number)
            } catch Any as jcaughtN89336e {
                jcaughtN89336 := JR.caught(jcaughtN89336e)
                if (JR.instanceOf(jcaughtN89336, "Exception")) {
                    l_e := jcaughtN89336
                l_i := 0
                } else {
                    throw jcaughtN89336
                }
            }
            return l_i
        }
}


