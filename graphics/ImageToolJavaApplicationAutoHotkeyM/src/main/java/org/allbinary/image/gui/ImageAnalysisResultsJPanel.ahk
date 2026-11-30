; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ImageAnalysisResultsJPanel extends JPanel {
    f_avgBlueJTextField := JNull
    f_avgGreenJTextField := JNull
    f_avgRedJTextField := JNull
    f_jComboBox1 := JNull
    f_jLabel1 := JNull
    f_jLabel10 := JNull
    f_jLabel11 := JNull
    f_jLabel12 := JNull
    f_jLabel13 := JNull
    f_jLabel2 := JNull
    f_jLabel3 := JNull
    f_jLabel4 := JNull
    f_jLabel5 := JNull
    f_jLabel6 := JNull
    f_jLabel7 := JNull
    f_jLabel8 := JNull
    f_jLabel9 := JNull
    f_matchingPixelsJTextField := JNull
    f_maxBlueJTextField := JNull
    f_maxGreenJTextField := JNull
    f_maxRedJTextField := JNull
    f_minBlueJTextField := JNull
    f_minGreenJTextField := JNull
    f_minRedJTextField := JNull
    f_percentMatchingJTextField := JNull
    f_totalPixelsJTextField := JNull

    initFields_ImageAnalysisResultsJPanel() {
    }
    jinit_ImageAnalysisResultsJPanel_1(l_imageAnalysisResultsArray) {
        this.jinit_JPanel_0()
        this.initFields_ImageAnalysisResultsJPanel()
        this.initComponents_0()
        l_imageAnalysisResults := l_imageAnalysisResultsArray[1]
        this.updateImageColorRangeResults_1(l_imageAnalysisResults)
        return this
    }
    initComponents_0() {
        this.f_jLabel1 := JLabel().jinit_JLabel_0()
        this.f_jLabel2 := JLabel().jinit_JLabel_0()
        this.f_jLabel3 := JLabel().jinit_JLabel_0()
        this.f_percentMatchingJTextField := JTextField().jinit_JTextField_0()
        this.f_totalPixelsJTextField := JTextField().jinit_JTextField_0()
        this.f_matchingPixelsJTextField := JTextField().jinit_JTextField_0()
        this.f_jComboBox1 := JComboBox().jinit_JComboBox_0()
        this.f_jLabel4 := JLabel().jinit_JLabel_0()
        this.f_jLabel5 := JLabel().jinit_JLabel_0()
        this.f_jLabel6 := JLabel().jinit_JLabel_0()
        this.f_jLabel7 := JLabel().jinit_JLabel_0()
        this.f_avgRedJTextField := JTextField().jinit_JTextField_0()
        this.f_avgGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_avgBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_minGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel8 := JLabel().jinit_JLabel_0()
        this.f_jLabel9 := JLabel().jinit_JLabel_0()
        this.f_jLabel10 := JLabel().jinit_JLabel_0()
        this.f_minRedJTextField := JTextField().jinit_JTextField_0()
        this.f_minBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel11 := JLabel().jinit_JLabel_0()
        this.f_jLabel12 := JLabel().jinit_JLabel_0()
        this.f_jLabel13 := JLabel().jinit_JLabel_0()
        this.f_maxRedJTextField := JTextField().jinit_JTextField_0()
        this.f_maxGreenJTextField := JTextField().jinit_JTextField_0()
        this.f_maxBlueJTextField := JTextField().jinit_JTextField_0()
        this.f_jLabel1.setText_1("Matching Pixels:")
        this.f_jLabel2.setText_1("Total Pixels:")
        this.f_jLabel3.setText_1("Percent Matching:")
        this.f_percentMatchingJTextField.setEditable_1(false)
        this.f_totalPixelsJTextField.setEditable_1(false)
        this.f_matchingPixelsJTextField.setEditable_1(false)
        this.f_jComboBox1.setModel_1(DefaultComboBoxModel().jinit_DefaultComboBoxModel_1([CommonPhoneStrings.getInstance_0().f_ONE]))
        this.f_jComboBox1.setEnabled_1(false)
        this.f_jLabel4.setText_1("Image:")
        this.f_jLabel5.setText_1("Average Red:")
        this.f_jLabel6.setText_1("Average Green:")
        this.f_jLabel7.setText_1("Average Blue:")
        this.f_avgRedJTextField.setEditable_1(false)
        this.f_avgGreenJTextField.setEditable_1(false)
        this.f_avgBlueJTextField.setEditable_1(false)
        this.f_minGreenJTextField.setEditable_1(false)
        this.f_jLabel8.setText_1("Min Red:")
        this.f_jLabel9.setText_1("Min Green:")
        this.f_jLabel10.setText_1("Min Blue:")
        this.f_minRedJTextField.setEditable_1(false)
        this.f_minBlueJTextField.setEditable_1(false)
        this.f_jLabel11.setText_1("Max Red:")
        this.f_jLabel12.setText_1("Max Green:")
        this.f_jLabel13.setText_1("Max Blue:")
        this.f_maxRedJTextField.setEditable_1(false)
        this.f_maxGreenJTextField.setEditable_1(false)
        this.f_maxBlueJTextField.setEditable_1(false)
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jLabel3).addComponent_1(this.f_jLabel2).addComponent_1(this.f_jLabel1).addComponent_1(this.f_jLabel5).addComponent_1(this.f_jLabel6).addComponent_1(this.f_jLabel7).addComponent_1(this.f_jLabel4)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_jComboBox1, GroupLayout.f_PREFERRED_SIZE, 81, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_avgBlueJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE).addComponent_4(this.f_avgGreenJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE).addComponent_4(this.f_avgRedJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE).addComponent_4(this.f_totalPixelsJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE).addComponent_4(this.f_percentMatchingJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE).addComponent_4(this.f_matchingPixelsJTextField, GroupLayout.f_DEFAULT_SIZE, 81, Short.f_MAX_VALUE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_1(this.f_jLabel12).addComponent_1(this.f_jLabel13).addComponent_1(this.f_jLabel8).addComponent_1(this.f_jLabel9).addComponent_1(this.f_jLabel10).addComponent_1(this.f_jLabel11)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addComponent_4(this.f_minRedJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_maxGreenJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_minGreenJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_minBlueJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_maxRedJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_maxBlueJTextField, GroupLayout.f_PREFERRED_SIZE, 82, GroupLayout.f_PREFERRED_SIZE)).addContainerGap_2(18, Short.f_MAX_VALUE)))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGroup_1(l_layout.createSequentialGroup_0().addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel4).addComponent_4(this.f_jComboBox1, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel1).addComponent_4(this.f_matchingPixelsJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel8).addComponent_4(this.f_minRedJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel2).addComponent_4(this.f_totalPixelsJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel9).addComponent_4(this.f_minGreenJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel3).addComponent_4(this.f_percentMatchingJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel10).addComponent_4(this.f_minBlueJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel5).addComponent_4(this.f_avgRedJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel11).addComponent_4(this.f_maxRedJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel6).addComponent_4(this.f_avgGreenJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_4(this.f_maxGreenJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel12)).addPreferredGap_1(LayoutStyle.f_ComponentPlacement.f_RELATED).addGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_BASELINE).addComponent_1(this.f_jLabel7).addComponent_4(this.f_avgBlueJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE).addComponent_1(this.f_jLabel13).addComponent_4(this.f_maxBlueJTextField, GroupLayout.f_PREFERRED_SIZE, GroupLayout.f_DEFAULT_SIZE, GroupLayout.f_PREFERRED_SIZE))))
    }
    updateImageColorRangeResults_1(l_imageAnalysisResults) {
        l_imageColorRangeResults := l_imageAnalysisResults.getImageColorRangeResults_0()
        this.f_matchingPixelsJTextField.setText_1(l_imageColorRangeResults.getMatchingPixelsChecked_0().toString_0())
        this.f_totalPixelsJTextField.setText_1(l_imageColorRangeResults.getTotalPixelsChecked_0().toString_0())
        this.f_percentMatchingJTextField.setText_1(JR.f32(l_imageColorRangeResults.getPercent_0()).toString_0())
        l_imageColorResults := l_imageAnalysisResults.getImageColorResults_0()
        this.f_avgRedJTextField.setText_1(JR.f32(l_imageColorResults.getColorAverage_0().getAvgRed_0()).toString_0())
        this.f_avgGreenJTextField.setText_1(JR.f32(l_imageColorResults.getColorAverage_0().getAvgGreen_0()).toString_0())
        this.f_avgBlueJTextField.setText_1(JR.f32(l_imageColorResults.getColorAverage_0().getAvgBlue_0()).toString_0())
        this.f_minRedJTextField.setText_1(l_imageColorResults.getColorRange_0().getMinRed_0().toString_0())
        this.f_minGreenJTextField.setText_1(l_imageColorResults.getColorRange_0().getMinGreen_0().toString_0())
        this.f_minBlueJTextField.setText_1(l_imageColorResults.getColorRange_0().getMinBlue_0().toString_0())
        this.f_maxRedJTextField.setText_1(l_imageColorResults.getColorRange_0().getMaxRed_0().toString_0())
        this.f_maxGreenJTextField.setText_1(l_imageColorResults.getColorRange_0().getMaxGreen_0().toString_0())
        this.f_maxBlueJTextField.setText_1(l_imageColorResults.getColorRange_0().getMaxBlue_0().toString_0())
    }
}


