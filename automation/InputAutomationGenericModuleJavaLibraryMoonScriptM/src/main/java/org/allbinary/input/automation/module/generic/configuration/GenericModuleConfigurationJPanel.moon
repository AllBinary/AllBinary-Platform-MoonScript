-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.input.automation.module.generic.configuration
GenericModuleConfigurationJPanel = {}
package.loaded['org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel'] = GenericModuleConfigurationJPanel
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GenericProfile = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile')
GenericProfileDataWorkerType = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType')
GenericProfiles = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles')
GenericProfileActions = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions')
GenericProfileActionsJPanel = java_lazy('org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
GridLayout = java_lazy('java.awt.GridLayout')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
ButtonGroup = java_lazy('javax.swing.ButtonGroup')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
JRadioButton = java_lazy('javax.swing.JRadioButton')
JScrollPane = java_lazy('javax.swing.JScrollPane')
JTabbedPane = java_lazy('javax.swing.JTabbedPane')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ListSelectionEvent = java_lazy('javax.swing.event.ListSelectionEvent')
ListSelectionListener = java_lazy('javax.swing.event.ListSelectionListener')
GenericModuleConfigurationInterface = require('org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
GenericModuleConfigurationJPanel.__index = GenericModuleConfigurationJPanel
GenericModuleConfigurationJPanel.className = 'GenericModuleConfigurationJPanel'
GenericModuleConfigurationJPanel.javaClassName = 'org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel'
setmetatable(GenericModuleConfigurationJPanel, {__index: JPanel})
GenericModuleConfigurationJPanel.java_implements = ' GenericModuleConfigurationInterface '
GenericModuleConfigurationJPanel.java_interfaces = ->
  return {GenericModuleConfigurationInterface}
GenericModuleConfigurationJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil_pGenericModuleConfigurationJPanel = StringUtil.getInstance()
  self.commonStrings_pGenericModuleConfigurationJPanel = CommonStrings.getInstance()
  if self.genericProfiles_pGenericModuleConfigurationJPanel == nil
    self.genericProfiles_pGenericModuleConfigurationJPanel = nil
  if self.selectedGenericProfile_pGenericModuleConfigurationJPanel == nil
    self.selectedGenericProfile_pGenericModuleConfigurationJPanel = nil
  if self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel == nil
    self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel = nil
  if self.buttonGroup2_pGenericModuleConfigurationJPanel == nil
    self.buttonGroup2_pGenericModuleConfigurationJPanel = nil
  if self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel == nil
    self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel = nil
  if self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel == nil
    self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel = nil
  if self.deleteProfileJButton_pGenericModuleConfigurationJPanel == nil
    self.deleteProfileJButton_pGenericModuleConfigurationJPanel = nil
  if self.genericJTabbedPane_pGenericModuleConfigurationJPanel == nil
    self.genericJTabbedPane_pGenericModuleConfigurationJPanel = nil
  if self.genericProfilesJList_pGenericModuleConfigurationJPanel == nil
    self.genericProfilesJList_pGenericModuleConfigurationJPanel = nil
  if self.genericProfilesJPanel_pGenericModuleConfigurationJPanel == nil
    self.genericProfilesJPanel_pGenericModuleConfigurationJPanel = nil
  if self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel == nil
    self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel = nil
  if self.jLabel1_pGenericModuleConfigurationJPanel == nil
    self.jLabel1_pGenericModuleConfigurationJPanel = nil
  if self.jLabel2_pGenericModuleConfigurationJPanel == nil
    self.jLabel2_pGenericModuleConfigurationJPanel = nil
  if self.jLabel3_pGenericModuleConfigurationJPanel == nil
    self.jLabel3_pGenericModuleConfigurationJPanel = nil
  if self.jPanel1_pGenericModuleConfigurationJPanel == nil
    self.jPanel1_pGenericModuleConfigurationJPanel = nil
  if self.newProfileJButton_pGenericModuleConfigurationJPanel == nil
    self.newProfileJButton_pGenericModuleConfigurationJPanel = nil
  if self.newProfileJDialog_pGenericModuleConfigurationJPanel == nil
    self.newProfileJDialog_pGenericModuleConfigurationJPanel = nil
  if self.newProfileNameJLabel_pGenericModuleConfigurationJPanel == nil
    self.newProfileNameJLabel_pGenericModuleConfigurationJPanel = nil
  if self.newProfileNameJTextField_pGenericModuleConfigurationJPanel == nil
    self.newProfileNameJTextField_pGenericModuleConfigurationJPanel = nil
  if self.okNewProfileJButton_pGenericModuleConfigurationJPanel == nil
    self.okNewProfileJButton_pGenericModuleConfigurationJPanel = nil
  if self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel == nil
    self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel = nil
  if self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel == nil
    self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel = nil
  return
GenericModuleConfigurationJPanel._jinit = (self) ->
  java_super_init(JPanel, self)
  GenericModuleConfigurationJPanel._init_fields(self)
  self\initComponents()
  self\setGenericProfiles(GenericProfiles.new(GenericProfiles.DEFAULT_FILE))
  self\selectFirstElement()
  return self
GenericModuleConfigurationJPanel.new = (...) ->
  self = setmetatable({}, GenericModuleConfigurationJPanel)
  GenericModuleConfigurationJPanel._jinit(self, ...)
  return self
GenericModuleConfigurationJPanel.initComponents = =>
  self.newProfileJDialog_pGenericModuleConfigurationJPanel = JDialog.new()
  self.okNewProfileJButton_pGenericModuleConfigurationJPanel = JButton.new()
  self.newProfileNameJLabel_pGenericModuleConfigurationJPanel = JLabel.new()
  self.newProfileNameJTextField_pGenericModuleConfigurationJPanel = JTextField.new()
  self.buttonGroup2_pGenericModuleConfigurationJPanel = ButtonGroup.new()
  self.genericJTabbedPane_pGenericModuleConfigurationJPanel = JTabbedPane.new()
  self.genericProfilesJPanel_pGenericModuleConfigurationJPanel = JPanel.new()
  self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel = JScrollPane.new()
  self.genericProfilesJList_pGenericModuleConfigurationJPanel = JList.new()
  self.newProfileJButton_pGenericModuleConfigurationJPanel = JButton.new()
  self.deleteProfileJButton_pGenericModuleConfigurationJPanel = JButton.new()
  self.jPanel1_pGenericModuleConfigurationJPanel = JPanel.new()
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel = JRadioButton.new()
  self.jLabel1_pGenericModuleConfigurationJPanel = JLabel.new()
  self.jLabel2_pGenericModuleConfigurationJPanel = JLabel.new()
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel = JRadioButton.new()
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel = JCheckBox.new()
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel = JCheckBox.new()
  self.jLabel3_pGenericModuleConfigurationJPanel = JLabel.new()
  self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel = JPanel.new()
  self.newProfileJDialog_pGenericModuleConfigurationJPanel\setMinimumSize(Dimension.new(250, 150))
  self.newProfileJDialog_pGenericModuleConfigurationJPanel\setResizable(false)
  self.okNewProfileJButton_pGenericModuleConfigurationJPanel\setText('Ok')
  jm_fn_3 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okNewProfileJButtonActionPerformed and self or java_outer_self)\okNewProfileJButtonActionPerformed(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_4, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okNewProfileJButton_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_3)())
  self.newProfileNameJLabel_pGenericModuleConfigurationJPanel\setText('New Profile Name')
  newProfileJDialogLayout = GroupLayout.new(self.newProfileJDialog_pGenericModuleConfigurationJPanel\getContentPane())
  self.newProfileJDialog_pGenericModuleConfigurationJPanel\getContentPane()\setLayout(newProfileJDialogLayout)
  newProfileJDialogLayout\setHorizontalGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(80, 80, 80)\addComponent(self.newProfileNameJLabel_pGenericModuleConfigurationJPanel))\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(30, 30, 30)\addComponent(self.newProfileNameJTextField_pGenericModuleConfigurationJPanel, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE))\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(100, 100, 100)\addComponent(self.okNewProfileJButton_pGenericModuleConfigurationJPanel)))\addContainerGap(35, require('java.lang.Short').MAX_VALUE)))
  newProfileJDialogLayout\setVerticalGroup(newProfileJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(newProfileJDialogLayout\createSequentialGroup()\addGap(10, 10, 10)\addComponent(self.newProfileNameJLabel_pGenericModuleConfigurationJPanel)\addGap(16, 16, 16)\addComponent(self.newProfileNameJTextField_pGenericModuleConfigurationJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addGap(20, 20, 20)\addComponent(self.okNewProfileJButton_pGenericModuleConfigurationJPanel)))
  self\setLayout(GridLayout.new(1, 0))
  self\setMinimumSize(Dimension.new(400, 300))
  self\setPreferredSize(Dimension.new(700, 700))
  self.genericJTabbedPane_pGenericModuleConfigurationJPanel\setToolTipText(self.stringUtil_pGenericModuleConfigurationJPanel.EMPTY_STRING)
  self.genericJTabbedPane_pGenericModuleConfigurationJPanel\setMinimumSize(Dimension.new(800, 600))
  self.genericProfilesJPanel_pGenericModuleConfigurationJPanel\setMinimumSize(Dimension.new(400, 300))
  self.genericProfilesJPanel_pGenericModuleConfigurationJPanel\setPreferredSize(Dimension.new(0, 0))
  jm_fn_5 = ->
    java_outer_self = self
    o = ListSelectionListener.new and ListSelectionListener.new() or setmetatable({}, {__index: ListSelectionListener})
    o.valueChanged = (evt) =>
      (self.genericProfilesJListValueChanged and self or java_outer_self)\genericProfilesJListValueChanged(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
    java_overload(o, 'valueChanged', 1, jm_fn_6, 'ClassOrInterfaceType:ListSelectionEvent')
    return o
  self.genericProfilesJList_pGenericModuleConfigurationJPanel\addListSelectionListener((jm_fn_5)())
  self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel\setViewportView(self.genericProfilesJList_pGenericModuleConfigurationJPanel)
  self.newProfileJButton_pGenericModuleConfigurationJPanel\setText('New')
  self.newProfileJButton_pGenericModuleConfigurationJPanel\setToolTipText('Creates a new profile')
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.newProfileJButtonActionPerformed and self or java_outer_self)\newProfileJButtonActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.newProfileJButton_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_7)())
  self.deleteProfileJButton_pGenericModuleConfigurationJPanel\setText('Delete')
  self.deleteProfileJButton_pGenericModuleConfigurationJPanel\setToolTipText('Deletes the selected profile')
  jm_fn_9 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.deleteProfileJButtonActionPerformed and self or java_outer_self)\deleteProfileJButtonActionPerformed(evt)
      return
    jm_fn_10 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.deleteProfileJButton_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_9)())
  self.jPanel1_pGenericModuleConfigurationJPanel\setPreferredSize(Dimension.new(1000, 100))
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setText('Screen Captures')
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setToolTipText('Records the screen into memory for logical processing')
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.screenCaptureJRadioButtonActionPerformed and self or java_outer_self)\screenCaptureJRadioButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_11)())
  self.jLabel1_pGenericModuleConfigurationJPanel\setText('Profile Options')
  self.jLabel2_pGenericModuleConfigurationJPanel\setText('Process From:')
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setText('Saved Images')
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setToolTipText('Loads images from files for logical processing.  Usually for debugging your profile actions')
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.savedCaptureJRadioButtonActionPerformed and self or java_outer_self)\savedCaptureJRadioButtonActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_13)())
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setText('Motion Analysis')
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setToolTipText('Uses image comparison and contraints to locate moving objects')
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.captureMotionAnalysisJCheckBoxActionPerformed and self or java_outer_self)\captureMotionAnalysisJCheckBoxActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_15)())
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setText('Comparison')
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setToolTipText('Compares the last two input images for multi image logic')
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_17 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.captureComparisonJCheckBoxActionPerformed and self or java_outer_self)\captureComparisonJCheckBoxActionPerformed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_18, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\addActionListener((jm_fn_17)())
  self.jLabel3_pGenericModuleConfigurationJPanel\setText('Image Processing:')
  self.jLabel3_pGenericModuleConfigurationJPanel\setToolTipText('Turns on/off various extended image processing')
  jPanel1Layout = GroupLayout.new(self.jPanel1_pGenericModuleConfigurationJPanel)
  self.jPanel1_pGenericModuleConfigurationJPanel\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel)\addComponent(self.jLabel1_pGenericModuleConfigurationJPanel)\addComponent(self.jLabel2_pGenericModuleConfigurationJPanel)\addComponent(self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel)\addComponent(self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel)\addComponent(self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel)\addComponent(self.jLabel3_pGenericModuleConfigurationJPanel))\addContainerGap(22, require('java.lang.Short').MAX_VALUE)))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addComponent(self.jLabel1_pGenericModuleConfigurationJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel2_pGenericModuleConfigurationJPanel)\addGap(7, 7, 7)\addComponent(self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel3_pGenericModuleConfigurationJPanel)\addGap(7, 7, 7)\addComponent(self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel)\addContainerGap(106, require('java.lang.Short').MAX_VALUE)))
  genericProfilesJPanelLayout = GroupLayout.new(self.genericProfilesJPanel_pGenericModuleConfigurationJPanel)
  self.genericProfilesJPanel_pGenericModuleConfigurationJPanel\setLayout(genericProfilesJPanelLayout)
  genericProfilesJPanelLayout\setHorizontalGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addComponent(self.newProfileJButton_pGenericModuleConfigurationJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.deleteProfileJButton_pGenericModuleConfigurationJPanel))\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addComponent(self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1_pGenericModuleConfigurationJPanel, GroupLayout.DEFAULT_SIZE, 119, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  genericProfilesJPanelLayout\setVerticalGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(genericProfilesJPanelLayout\createSequentialGroup()\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.newProfileJButton_pGenericModuleConfigurationJPanel)\addComponent(self.deleteProfileJButton_pGenericModuleConfigurationJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(genericProfilesJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jPanel1_pGenericModuleConfigurationJPanel, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE)\addComponent(self.genericProfilesJScrollPane_pGenericModuleConfigurationJPanel, GroupLayout.DEFAULT_SIZE, 246, require('java.lang.Short').MAX_VALUE))))
  self.genericJTabbedPane_pGenericModuleConfigurationJPanel\addTab('Profiles', self.genericProfilesJPanel_pGenericModuleConfigurationJPanel)
  blankGenericProfileActionsJPanelLayout = GroupLayout.new(self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel)
  self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel\setLayout(blankGenericProfileActionsJPanelLayout)
  blankGenericProfileActionsJPanelLayout\setHorizontalGroup(blankGenericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE))
  blankGenericProfileActionsJPanelLayout\setVerticalGroup(blankGenericProfileActionsJPanelLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 275, require('java.lang.Short').MAX_VALUE))
  self.genericJTabbedPane_pGenericModuleConfigurationJPanel\addTab('Actions', self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel)
  self\add(self.genericJTabbedPane_pGenericModuleConfigurationJPanel)
  return
java_overload(GenericModuleConfigurationJPanel, 'initComponents', 0, nil, '')
GenericModuleConfigurationJPanel.savedCaptureJRadioButtonActionPerformed = (evt) =>
  jm_fn_19 = ->
    if self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\isSelected()
      self.logUtil\putF('Selected', self, 'savedCaptureJRadioButtonActionPerformed')
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SAVED_CAPTURE)
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(false)
      self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'savedCaptureJRadioButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'savedCaptureJRadioButtonActionPerformed', 1, jm_fn_20, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.screenCaptureJRadioButtonActionPerformed = (evt) =>
  jm_fn_21 = ->
    if self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\isSelected()
      self.logUtil\putF('Selected', self, 'screenCaptureJRadioButtonActionPerformed')
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.SAVED_CAPTURE)
      self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(false)
      self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_21)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'screenCaptureJRadioButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'screenCaptureJRadioButtonActionPerformed', 1, jm_fn_22, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.captureMotionAnalysisJCheckBoxActionPerformed = (evt) =>
  jm_fn_23 = ->
    if self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\isSelected()
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.MOTION)
    else
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.MOTION)
    self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_23)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'captureMotionAnalysisJCheckBoxActionPerformed', 1, jm_fn_24, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.captureComparisonJCheckBoxActionPerformed = (evt) =>
  jm_fn_25 = ->
    if self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\isSelected()
      self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.COMPARISON)
    else
      self\getSelectedGenericProfile()\remove(GenericProfileDataWorkerType.COMPARISON)
    self\getGenericProfiles()\save()
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'captureComparisonJCheckBoxActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'captureComparisonJCheckBoxActionPerformed', 1, jm_fn_26, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.updateProfileUI = (profileNameString) =>
  self\getBlankGenericProfileActionsJPanel()\removeAll()
  if not rawequal(profileNameString, nil)
    genericProfileActionsJPanel = GenericProfileActionsJPanel.new()
    self\setSelectedGenericProfile(self\getGenericProfiles()\get(profileNameString))
    self\getSelectedGenericProfile()\setGenericProfileActions(GenericProfileActions.new(genericProfileActionsJPanel, profileNameString))
    genericProfileActionsJPanel\setGenericProfileActions(self\getSelectedGenericProfile()\getGenericProfileActions())
    genericProfileActionsJPanel\selectFirstElement()
    layout = self\getBlankGenericProfileActionsJPanel()\getLayout()
    layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 395, require('java.lang.Short').MAX_VALUE)\addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGap(0, 256, require('java.lang.Short').MAX_VALUE)\addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    self\updateProfileOptions()
    self.logUtil\putF('Setting Configuration Profile JPanel', self, 'updateProfileUI')
  else
    self.logUtil\putF('Null Configuration Profile', self, 'updateProfileUI')
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(GenericModuleConfigurationJPanel, 'updateProfileUI', 1, jm_fn_27, 'ClassOrInterfaceType:String')
GenericModuleConfigurationJPanel.selectFirstElement = =>
  self.genericProfilesJList_pGenericModuleConfigurationJPanel\setModel(self\getGenericProfiles()\getDefaultListModelHelper()\getListModel())
  if self.genericProfilesJList_pGenericModuleConfigurationJPanel\getModel()\getSize() > 0
    self.genericProfilesJList_pGenericModuleConfigurationJPanel\setSelectedValue(self.genericProfilesJList_pGenericModuleConfigurationJPanel\getModel()\getElementAt(0), true)
    self\updateProfileUI(self.genericProfilesJList_pGenericModuleConfigurationJPanel\getModel()\getElementAt(0))
  return
java_overload(GenericModuleConfigurationJPanel, 'selectFirstElement', 0, nil, '')
GenericModuleConfigurationJPanel.updateProfileOptions = =>
  self.logUtil\putF(self.commonStrings_pGenericModuleConfigurationJPanel.START, self, 'updateProfileOptions')
  genericProfile = self\getSelectedGenericProfile()
  vector = genericProfile\getGenericProfileDataWorkerTypeVector()
  self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(false)
  self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(false)
  self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setSelected(false)
  self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setSelected(false)
  size = vector\size()
  for index = 0, size - 1
    genericProfileDataWorkerType = vector\get(index)
    self.logUtil\putF(require('allbinary_java').to_string(genericProfile\getName()) .. ' has GenericProfileDataWorkerType: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(genericProfileDataWorkerType)), self, 'updateProfileOptions')
    if rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE)
      self.logUtil\putF('Screen Capture Selected', self, 'updateProfileOptions')
      self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE)
      self.logUtil\putF('Saved Capture Selected', self, 'updateProfileOptions')
      self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON)
      self.logUtil\putF('Checking Comparison Box', self, 'updateProfileOptions')
      self.captureComparisonJCheckBox_pGenericModuleConfigurationJPanel\setSelected(true)
    elseif rawequal(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION)
      self.logUtil\putF('Checking Motion Box', self, 'updateProfileOptions')
      self.captureMotionAnalysisJCheckBox_pGenericModuleConfigurationJPanel\setSelected(true)
  if (not (self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\isSelected())) and (not (self.savedCaptureJRadioButton_pGenericModuleConfigurationJPanel\isSelected()))
    self.screenCaptureJRadioButton_pGenericModuleConfigurationJPanel\setSelected(true)
    self\getSelectedGenericProfile()\add(GenericProfileDataWorkerType.SCREEN_CAPTURE)
  self.logUtil\putF(self.commonStrings_pGenericModuleConfigurationJPanel.END, self, 'updateProfileOptions')
  return
java_overload(GenericModuleConfigurationJPanel, 'updateProfileOptions', 0, nil, '')
GenericModuleConfigurationJPanel.getBlankGenericProfileActionsJPanel = =>
  return self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel
java_overload(GenericModuleConfigurationJPanel, 'getBlankGenericProfileActionsJPanel', 0, nil, '')
GenericModuleConfigurationJPanel.setBlankGenericProfileActionsJPanel = (blankGenericProfileActionsJPanel) =>
  self.blankGenericProfileActionsJPanel_pGenericModuleConfigurationJPanel = blankGenericProfileActionsJPanel
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPanel'))
  java_overload(GenericModuleConfigurationJPanel, 'setBlankGenericProfileActionsJPanel', 1, jm_fn_28, 'ClassOrInterfaceType:JPanel')
GenericModuleConfigurationJPanel.getGenericProfiles = =>
  return self.genericProfiles_pGenericModuleConfigurationJPanel
java_overload(GenericModuleConfigurationJPanel, 'getGenericProfiles', 0, nil, '')
GenericModuleConfigurationJPanel.setGenericProfiles = (genericProfiles) =>
  self.genericProfiles_pGenericModuleConfigurationJPanel = genericProfiles
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfiles'))
  java_overload(GenericModuleConfigurationJPanel, 'setGenericProfiles', 1, jm_fn_29, 'ClassOrInterfaceType:GenericProfiles')
GenericModuleConfigurationJPanel.getSelectedGenericProfile = =>
  return self.selectedGenericProfile_pGenericModuleConfigurationJPanel
java_overload(GenericModuleConfigurationJPanel, 'getSelectedGenericProfile', 0, nil, '')
GenericModuleConfigurationJPanel.setSelectedGenericProfile = (selectedGenericProfile) =>
  self.selectedGenericProfile_pGenericModuleConfigurationJPanel = selectedGenericProfile
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GenericProfile'))
  java_overload(GenericModuleConfigurationJPanel, 'setSelectedGenericProfile', 1, jm_fn_30, 'ClassOrInterfaceType:GenericProfile')
GenericModuleConfigurationJPanel.genericProfilesJListValueChanged = (evt) =>
  jm_fn_31 = ->
    profileNameString = self.genericProfilesJList_pGenericModuleConfigurationJPanel\getSelectedValue()
    self\updateProfileUI(profileNameString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_31)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'genericProfilesJListValueChanged', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ListSelectionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'genericProfilesJListValueChanged', 1, jm_fn_32, 'ClassOrInterfaceType:ListSelectionEvent')
GenericModuleConfigurationJPanel.deleteProfileJButtonActionPerformed = (evt) =>
  jm_fn_33 = ->
    anyType = self.genericProfilesJList_pGenericModuleConfigurationJPanel\getSelectedValues()
    for index = 0, (anyType.n or (#anyType)) - 1
      nextSelectedValueString = anyType[index + 1]
      self\getGenericProfiles()\remove(nextSelectedValueString)
    self\selectFirstElement()
    return
  try_ok, try_error, try_value = pcall(jm_fn_33)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'deleteProfileJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'deleteProfileJButtonActionPerformed', 1, jm_fn_34, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.okNewProfileJButtonActionPerformed = (evt) =>
  jm_fn_35 = ->
    newProfileName = self.newProfileNameJTextField_pGenericModuleConfigurationJPanel\getText()
    self\getGenericProfiles()\add(newProfileName)
    self.genericProfilesJList_pGenericModuleConfigurationJPanel\setModel(self\getGenericProfiles()\getDefaultListModelHelper()\getListModel())
    self.genericProfilesJList_pGenericModuleConfigurationJPanel\setSelectedValue(newProfileName, true)
    self.newProfileJDialog_pGenericModuleConfigurationJPanel\setVisible(false)
    self\updateProfileUI(newProfileName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_35)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pGenericModuleConfigurationJPanel.EXCEPTION, self, 'okNewProfileJButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'okNewProfileJButtonActionPerformed', 1, jm_fn_36, 'ClassOrInterfaceType:ActionEvent')
GenericModuleConfigurationJPanel.newProfileJButtonActionPerformed = (evt) =>
  self.newProfileJDialog_pGenericModuleConfigurationJPanel\setVisible(true)
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(GenericModuleConfigurationJPanel, 'newProfileJButtonActionPerformed', 1, jm_fn_37, 'ClassOrInterfaceType:ActionEvent')
return GenericModuleConfigurationJPanel

