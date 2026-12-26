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
-- package org.allbinary.input.automation.actions.script.condition.processors.input
-- Lua's binary ~ (xor): MoonScript has no such operator
jm_bxor = (a, b) -> (a | b) & ~(a & b)
MouseActionScriptInputJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel'] = MouseActionScriptInputJPanel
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
InputEvent = java_lazy('java.awt.event.InputEvent')
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
ComboBoxModel = java_lazy('javax.swing.ComboBoxModel')
InputRobot = java_lazy('org.allbinary.input.automation.robot.InputRobot')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
TempInputRobotNames = java_lazy('org.allbinary.input.automation.robot.TempInputRobotNames')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JComboBox = java_lazy('javax.swing.JComboBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
MouseActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface')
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
MouseActionScriptInputJPanel.__index = MouseActionScriptInputJPanel
MouseActionScriptInputJPanel.className = 'MouseActionScriptInputJPanel'
MouseActionScriptInputJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel'
setmetatable(MouseActionScriptInputJPanel, {__index: JPanel})
MouseActionScriptInputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pMouseActionScriptInputJPanel = CommonStrings.getInstance()
  if self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel == nil
    self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel = nil
  if self.button1JCheckBox_pMouseActionScriptInputJPanel == nil
    self.button1JCheckBox_pMouseActionScriptInputJPanel = nil
  if self.button2JCheckBox_pMouseActionScriptInputJPanel == nil
    self.button2JCheckBox_pMouseActionScriptInputJPanel = nil
  if self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel == nil
    self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel = nil
  if self.inputTypeJLabel_pMouseActionScriptInputJPanel == nil
    self.inputTypeJLabel_pMouseActionScriptInputJPanel = nil
  if self.jLabel1_pMouseActionScriptInputJPanel == nil
    self.jLabel1_pMouseActionScriptInputJPanel = nil
  if self.jLabel2_pMouseActionScriptInputJPanel == nil
    self.jLabel2_pMouseActionScriptInputJPanel = nil
  if self.jLabel3_pMouseActionScriptInputJPanel == nil
    self.jLabel3_pMouseActionScriptInputJPanel = nil
  if self.jLabel4_pMouseActionScriptInputJPanel == nil
    self.jLabel4_pMouseActionScriptInputJPanel = nil
  if self.jLabel5_pMouseActionScriptInputJPanel == nil
    self.jLabel5_pMouseActionScriptInputJPanel = nil
  if self.jLabel6_pMouseActionScriptInputJPanel == nil
    self.jLabel6_pMouseActionScriptInputJPanel = nil
  if self.mouseActionJButton_pMouseActionScriptInputJPanel == nil
    self.mouseActionJButton_pMouseActionScriptInputJPanel = nil
  if self.mouseActionJDialog_pMouseActionScriptInputJPanel == nil
    self.mouseActionJDialog_pMouseActionScriptInputJPanel = nil
  if self.mouseDelayJTextField_pMouseActionScriptInputJPanel == nil
    self.mouseDelayJTextField_pMouseActionScriptInputJPanel = nil
  if self.mouseXJTextField_pMouseActionScriptInputJPanel == nil
    self.mouseXJTextField_pMouseActionScriptInputJPanel = nil
  if self.mouseYJTextField_pMouseActionScriptInputJPanel == nil
    self.mouseYJTextField_pMouseActionScriptInputJPanel = nil
  if self.okJButton_pMouseActionScriptInputJPanel == nil
    self.okJButton_pMouseActionScriptInputJPanel = nil
  if self.titleJLabel_pMouseActionScriptInputJPanel == nil
    self.titleJLabel_pMouseActionScriptInputJPanel = nil
  return
MouseActionScriptInputJPanel._jinit = (self, mouseActionScriptInputInterface) ->
  java_super_init(JPanel, self)
  MouseActionScriptInputJPanel._init_fields(self)
  self.logUtil\putF(CommonLabels.getInstance().START + mouseActionScriptInputInterface, self, self.commonStrings_pMouseActionScriptInputJPanel.CONSTRUCTOR)
  self\initComponents()
  self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel = mouseActionScriptInputInterface
  defaultComboBoxModel = DefaultComboBoxModel.new()
  defaultComboBoxModel\addElement(TempInputRobotNames.LOW_NAME)
  defaultComboBoxModel\addElement(TempInputRobotNames.SYS_NAME)
  defaultComboBoxModel\addElement(InputRobot.NAME)
  self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel\setModel(defaultComboBoxModel)
  self\set()
  return self
MouseActionScriptInputJPanel.new = (...) ->
  self = setmetatable({}, MouseActionScriptInputJPanel)
  MouseActionScriptInputJPanel._jinit(self, ...)
  return self
MouseActionScriptInputJPanel.set = =>
  inputTypeComboBoxModel = self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel\getModel()
  inputTypeComboBoxModel\setSelectedItem(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getInputRobotInterface()\getName())
  if not rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
    self.button1JCheckBox_pMouseActionScriptInputJPanel\setSelected(true)
  else
    self.button1JCheckBox_pMouseActionScriptInputJPanel\setSelected(false)
  if not rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
    self.button2JCheckBox_pMouseActionScriptInputJPanel\setSelected(true)
  else
    self.button2JCheckBox_pMouseActionScriptInputJPanel\setSelected(false)
  self.mouseDelayJTextField_pMouseActionScriptInputJPanel\setText(require('java.lang.Integer').toString(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getTime()))
  self.mouseXJTextField_pMouseActionScriptInputJPanel\setText(require('java.lang.Integer').toString(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getPoint().x))
  self.mouseYJTextField_pMouseActionScriptInputJPanel\setText(require('java.lang.Integer').toString(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getPoint().y))
  self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\log()
  return
java_overload(MouseActionScriptInputJPanel, 'set', 0, nil, '')
MouseActionScriptInputJPanel.updateInputType = =>
  comboBoxModel = self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setInputRobotInterface(InputRobotFactory.getInstance()\get(selectedItem))
  return
java_overload(MouseActionScriptInputJPanel, 'updateInputType', 0, nil, '')
MouseActionScriptInputJPanel.update = =>
  self\updateInputType()
  self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setTime(require('java.lang.Integer').valueOf(self.mouseDelayJTextField_pMouseActionScriptInputJPanel\getText()))
  self.logUtil\putF('Button State: ' .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks()), self, 'update')
  if self.button1JCheckBox_pMouseActionScriptInputJPanel\isSelected()
    if rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
      self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setButtonClicks(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() | InputEvent.BUTTON1_MASK)
      self.logUtil\putF('Button 1 Selected: ' .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks()), self, 'update')
  else
    if not rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON1_MASK), 0)
      self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setButtonClicks(jm_bxor(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks(), InputEvent.BUTTON1_MASK))
      self.logUtil\putF('Button 1 Deselected: ' .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks()), self, 'update')
  if self.button2JCheckBox_pMouseActionScriptInputJPanel\isSelected()
    if rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
      self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setButtonClicks(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() | InputEvent.BUTTON2_MASK)
      self.logUtil\putF('Button 2 Selected: ' .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks()), self, 'update')
  else
    if not rawequal((self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks() & InputEvent.BUTTON2_MASK), 0)
      self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\setButtonClicks(jm_bxor(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks(), InputEvent.BUTTON2_MASK))
      self.logUtil\putF('Button 2 Deselected: ' .. require('allbinary_java').to_string(self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getButtonClicks()), self, 'update')
  mouseXString = self.mouseXJTextField_pMouseActionScriptInputJPanel\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(mouseXString))) and StringValidationUtil.getInstance()\isNumber(mouseXString)
    do
      java_o = self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getPoint()
      java_o.x = require('java.lang.Integer').parseInt(mouseXString)
  mouseYString = self.mouseYJTextField_pMouseActionScriptInputJPanel\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(mouseYString))) and StringValidationUtil.getInstance()\isNumber(mouseYString)
    do
      java_o = self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\getPoint()
      java_o.y = require('java.lang.Integer').parseInt(mouseYString)
  self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel\log()
  return
java_overload(MouseActionScriptInputJPanel, 'update', 0, nil, '')
MouseActionScriptInputJPanel.getMouseActionJDialog = =>
  return self.mouseActionJDialog_pMouseActionScriptInputJPanel
java_overload(MouseActionScriptInputJPanel, 'getMouseActionJDialog', 0, nil, '')
MouseActionScriptInputJPanel.setMouseActionJDialog = (mouseActionJDialog) =>
  self.mouseActionJDialog_pMouseActionScriptInputJPanel = mouseActionJDialog
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(MouseActionScriptInputJPanel, 'setMouseActionJDialog', 1, jm_fn_3, 'ClassOrInterfaceType:JDialog')
MouseActionScriptInputJPanel.initComponents = =>
  self.mouseActionJDialog_pMouseActionScriptInputJPanel = JDialog.new()
  self.titleJLabel_pMouseActionScriptInputJPanel = JLabel.new()
  self.okJButton_pMouseActionScriptInputJPanel = JButton.new()
  self.jLabel2_pMouseActionScriptInputJPanel = JLabel.new()
  self.jLabel3_pMouseActionScriptInputJPanel = JLabel.new()
  self.button1JCheckBox_pMouseActionScriptInputJPanel = JCheckBox.new()
  self.button2JCheckBox_pMouseActionScriptInputJPanel = JCheckBox.new()
  self.jLabel4_pMouseActionScriptInputJPanel = JLabel.new()
  self.mouseXJTextField_pMouseActionScriptInputJPanel = JTextField.new()
  self.jLabel5_pMouseActionScriptInputJPanel = JLabel.new()
  self.mouseYJTextField_pMouseActionScriptInputJPanel = JTextField.new()
  self.inputTypeJLabel_pMouseActionScriptInputJPanel = JLabel.new()
  self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel = JComboBox.new()
  self.jLabel6_pMouseActionScriptInputJPanel = JLabel.new()
  self.mouseDelayJTextField_pMouseActionScriptInputJPanel = JTextField.new()
  self.mouseActionJButton_pMouseActionScriptInputJPanel = JButton.new()
  self.jLabel1_pMouseActionScriptInputJPanel = JLabel.new()
  self.mouseActionJDialog_pMouseActionScriptInputJPanel\setMinimumSize(Dimension.new(275, 185))
  self.titleJLabel_pMouseActionScriptInputJPanel\setText('Mouse Input Options')
  self.okJButton_pMouseActionScriptInputJPanel\setText('OK')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pMouseActionScriptInputJPanel\addActionListener((jm_fn_4)())
  self.jLabel2_pMouseActionScriptInputJPanel\setText('Buttons:')
  self.jLabel3_pMouseActionScriptInputJPanel\setText('Move To:')
  self.button1JCheckBox_pMouseActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ONE)
  self.button1JCheckBox_pMouseActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.button1JCheckBox_pMouseActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  self.button2JCheckBox_pMouseActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().TWO)
  self.button2JCheckBox_pMouseActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.button2JCheckBox_pMouseActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.button2JCheckBoxActionPerformed and self or java_outer_self)\button2JCheckBoxActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.button2JCheckBox_pMouseActionScriptInputJPanel\addActionListener((jm_fn_6)())
  self.jLabel4_pMouseActionScriptInputJPanel\setText('x:')
  self.mouseXJTextField_pMouseActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.jLabel5_pMouseActionScriptInputJPanel\setText('y:')
  self.mouseYJTextField_pMouseActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.inputTypeJLabel_pMouseActionScriptInputJPanel\setText('Input Type:')
  self.jLabel6_pMouseActionScriptInputJPanel\setText('Delay:')
  self.mouseDelayJTextField_pMouseActionScriptInputJPanel\setText('100')
  mouseActionJDialogLayout = GroupLayout.new(self.mouseActionJDialog_pMouseActionScriptInputJPanel\getContentPane())
  self.mouseActionJDialog_pMouseActionScriptInputJPanel\getContentPane()\setLayout(mouseActionJDialogLayout)
  mouseActionJDialogLayout\setHorizontalGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.inputTypeJLabel_pMouseActionScriptInputJPanel)\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel2_pMouseActionScriptInputJPanel)\addGap(25, 25, 25))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel3_pMouseActionScriptInputJPanel)\addComponent(self.jLabel6_pMouseActionScriptInputJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)))\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.mouseDelayJTextField_pMouseActionScriptInputJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 154, require('java.lang.Short').MAX_VALUE)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel_pMouseActionScriptInputJPanel)\addGap(45, 45, 45))\addGroup(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout\createSequentialGroup()\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel, 0, 154, require('java.lang.Short').MAX_VALUE))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.button1JCheckBox_pMouseActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.button2JCheckBox_pMouseActionScriptInputJPanel))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.okJButton_pMouseActionScriptInputJPanel))\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.jLabel4_pMouseActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 5, require('java.lang.Short').MAX_VALUE)\addComponent(self.mouseXJTextField_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 59, GroupLayout.PREFERRED_SIZE)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jLabel5_pMouseActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.mouseYJTextField_pMouseActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 62, require('java.lang.Short').MAX_VALUE)))))\addContainerGap()))
  mouseActionJDialogLayout\setVerticalGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(mouseActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel_pMouseActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.inputTypeJLabel_pMouseActionScriptInputJPanel)\addComponent(self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jLabel2_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 15, GroupLayout.PREFERRED_SIZE)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.button1JCheckBox_pMouseActionScriptInputJPanel)\addComponent(self.button2JCheckBox_pMouseActionScriptInputJPanel)))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel6_pMouseActionScriptInputJPanel)\addComponent(self.mouseDelayJTextField_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(mouseActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel3_pMouseActionScriptInputJPanel)\addComponent(self.jLabel4_pMouseActionScriptInputJPanel)\addComponent(self.jLabel5_pMouseActionScriptInputJPanel)\addComponent(self.mouseYJTextField_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.mouseXJTextField_pMouseActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.okJButton_pMouseActionScriptInputJPanel)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.mouseActionJButton_pMouseActionScriptInputJPanel\setText('Edit')
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.mouseActionJButtonActionPerformed and self or java_outer_self)\mouseActionJButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.mouseActionJButton_pMouseActionScriptInputJPanel\addActionListener((jm_fn_8)())
  self.jLabel1_pMouseActionScriptInputJPanel\setText('Mouse:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1_pMouseActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 36, require('java.lang.Short').MAX_VALUE)\addComponent(self.mouseActionJButton_pMouseActionScriptInputJPanel)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pMouseActionScriptInputJPanel)\addComponent(self.mouseActionJButton_pMouseActionScriptInputJPanel)))
  return
java_overload(MouseActionScriptInputJPanel, 'initComponents', 0, nil, '')
MouseActionScriptInputJPanel.button2JCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'button2JCheckBoxActionPerformed', 1, jm_fn_10, 'ClassOrInterfaceType:ActionEvent')
MouseActionScriptInputJPanel.okJButtonActionPerformed = (evt) =>
  jm_fn_11 = ->
    self\update()
    self\getMouseActionJDialog()\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pMouseActionScriptInputJPanel.EXCEPTION, self, 'okButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'okJButtonActionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
MouseActionScriptInputJPanel.mouseActionJButtonActionPerformed = (evt) =>
  self\getMouseActionJDialog()\setVisible(true)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(MouseActionScriptInputJPanel, 'mouseActionJButtonActionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
return MouseActionScriptInputJPanel

