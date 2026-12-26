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
KeyboardActionScriptInputJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel'] = KeyboardActionScriptInputJPanel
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
DefaultComboBoxModel = java_lazy('javax.swing.DefaultComboBoxModel')
ComboBoxModel = java_lazy('javax.swing.ComboBoxModel')
KeySingletonFactory = java_lazy('org.allbinary.input.KeySingletonFactory')
InputRobot = java_lazy('org.allbinary.input.automation.robot.InputRobot')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
TempInputRobotNames = java_lazy('org.allbinary.input.automation.robot.TempInputRobotNames')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
BorderFactory = java_lazy('javax.swing.BorderFactory')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JComboBox = java_lazy('javax.swing.JComboBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JRadioButton = java_lazy('javax.swing.JRadioButton')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
SwingConstants = java_lazy('javax.swing.SwingConstants')
KeyCharDefaultComboBoxModelFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory')
KeyNameDefaultComboBoxModelFactory = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory')
KeyboardActionScriptInputInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface')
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
KeyboardActionScriptInputJPanel.__index = KeyboardActionScriptInputJPanel
KeyboardActionScriptInputJPanel.className = 'KeyboardActionScriptInputJPanel'
KeyboardActionScriptInputJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel'
setmetatable(KeyboardActionScriptInputJPanel, {__index: JPanel})
KeyboardActionScriptInputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel == nil
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel = nil
  if self.addKeyJLabel_pKeyboardActionScriptInputJPanel == nil
    self.addKeyJLabel_pKeyboardActionScriptInputJPanel = nil
  if self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel == nil
    self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel = nil
  if self.delayJTextField_pKeyboardActionScriptInputJPanel == nil
    self.delayJTextField_pKeyboardActionScriptInputJPanel = nil
  if self.holdTimeJLabel_pKeyboardActionScriptInputJPanel == nil
    self.holdTimeJLabel_pKeyboardActionScriptInputJPanel = nil
  if self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel == nil
    self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel = nil
  if self.inputTypeJLabel_pKeyboardActionScriptInputJPanel == nil
    self.inputTypeJLabel_pKeyboardActionScriptInputJPanel = nil
  if self.jLabel1_pKeyboardActionScriptInputJPanel == nil
    self.jLabel1_pKeyboardActionScriptInputJPanel = nil
  if self.jPanel1_pKeyboardActionScriptInputJPanel == nil
    self.jPanel1_pKeyboardActionScriptInputJPanel = nil
  if self.keyActionJButton_pKeyboardActionScriptInputJPanel == nil
    self.keyActionJButton_pKeyboardActionScriptInputJPanel = nil
  if self.keyActionJDialog_pKeyboardActionScriptInputJPanel == nil
    self.keyActionJDialog_pKeyboardActionScriptInputJPanel = nil
  if self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel == nil
    self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel = nil
  if self.keyNameJComboBox_pKeyboardActionScriptInputJPanel == nil
    self.keyNameJComboBox_pKeyboardActionScriptInputJPanel = nil
  if self.normalJRadioButton_pKeyboardActionScriptInputJPanel == nil
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel = nil
  if self.okJButton_pKeyboardActionScriptInputJPanel == nil
    self.okJButton_pKeyboardActionScriptInputJPanel = nil
  if self.pressJRadioButton_pKeyboardActionScriptInputJPanel == nil
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel = nil
  if self.releaseJRadioButton_pKeyboardActionScriptInputJPanel == nil
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel = nil
  if self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel == nil
    self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel = nil
  if self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel == nil
    self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel = nil
  if self.testJLabel_pKeyboardActionScriptInputJPanel == nil
    self.testJLabel_pKeyboardActionScriptInputJPanel = nil
  if self.textJTextField_pKeyboardActionScriptInputJPanel == nil
    self.textJTextField_pKeyboardActionScriptInputJPanel = nil
  if self.timeJTextField_pKeyboardActionScriptInputJPanel == nil
    self.timeJTextField_pKeyboardActionScriptInputJPanel = nil
  if self.titleJLabel_pKeyboardActionScriptInputJPanel == nil
    self.titleJLabel_pKeyboardActionScriptInputJPanel = nil
  return
KeyboardActionScriptInputJPanel._jinit = (self, keyActionScriptInputInterface) ->
  java_super_init(JPanel, self)
  KeyboardActionScriptInputJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel = keyActionScriptInputInterface
  defaultComboBoxModel = DefaultComboBoxModel.new()
  defaultComboBoxModel\addElement(TempInputRobotNames.DX_NAME)
  defaultComboBoxModel\addElement(InputRobot.NAME)
  self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel\setModel(defaultComboBoxModel)
  self.keyNameJComboBox_pKeyboardActionScriptInputJPanel\setModel(KeyNameDefaultComboBoxModelFactory.getInstance())
  self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel\setModel(KeyCharDefaultComboBoxModelFactory.getInstance())
  if self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\isNormal()
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(true)
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  elseif self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\isPress()
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(true)
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  elseif self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\isRelease()
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(true)
  self\set()
  return self
KeyboardActionScriptInputJPanel.new = (...) ->
  self = setmetatable({}, KeyboardActionScriptInputJPanel)
  KeyboardActionScriptInputJPanel._jinit(self, ...)
  return self
KeyboardActionScriptInputJPanel.set = =>
  inputTypeComboBoxModel = self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel\getModel()
  inputTypeComboBoxModel\setSelectedItem(self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\getInputRobotInterface()\getName())
  self.textJTextField_pKeyboardActionScriptInputJPanel\setText(self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\getText())
  self.delayJTextField_pKeyboardActionScriptInputJPanel\setText(require('java.lang.Integer').toString(self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\getDelayBetweenKeys()))
  self.timeJTextField_pKeyboardActionScriptInputJPanel\setText(require('java.lang.Integer').toString(self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\getTime()))
  self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\log()
  return
java_overload(KeyboardActionScriptInputJPanel, 'set', 0, nil, '')
KeyboardActionScriptInputJPanel.updateInputType = =>
  comboBoxModel = self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setInputRobotInterface(InputRobotFactory.getInstance()\get(selectedItem))
  return
java_overload(KeyboardActionScriptInputJPanel, 'updateInputType', 0, nil, '')
KeyboardActionScriptInputJPanel.getSelectedKey = =>
  comboBoxModel = self.keyNameJComboBox_pKeyboardActionScriptInputJPanel\getModel()
  selectedItem = comboBoxModel\getSelectedItem()
  if not (StringValidationUtil.getInstance()\isEmpty(selectedItem))
    return KeySingletonFactory.getHashtable()\get(selectedItem)
  return nil
java_overload(KeyboardActionScriptInputJPanel, 'getSelectedKey', 0, nil, '')
KeyboardActionScriptInputJPanel.updateKeys = =>
  text = self.textJTextField_pKeyboardActionScriptInputJPanel\getText()
  self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setText(text)
  return
java_overload(KeyboardActionScriptInputJPanel, 'updateKeys', 0, nil, '')
KeyboardActionScriptInputJPanel.update = =>
  self\updateInputType()
  self\updateKeys()
  self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setTime(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self.timeJTextField_pKeyboardActionScriptInputJPanel\getText()), 'intValue'))
  self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\log()
  return
java_overload(KeyboardActionScriptInputJPanel, 'update', 0, nil, '')
KeyboardActionScriptInputJPanel.getKeyActionJDialog = =>
  return self.keyActionJDialog_pKeyboardActionScriptInputJPanel
java_overload(KeyboardActionScriptInputJPanel, 'getKeyActionJDialog', 0, nil, '')
KeyboardActionScriptInputJPanel.setKeyActionJDialog = (keyActionJDialog) =>
  self.keyActionJDialog_pKeyboardActionScriptInputJPanel = keyActionJDialog
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(KeyboardActionScriptInputJPanel, 'setKeyActionJDialog', 1, jm_fn_3, 'ClassOrInterfaceType:JDialog')
KeyboardActionScriptInputJPanel.initComponents = =>
  self.keyActionJDialog_pKeyboardActionScriptInputJPanel = JDialog.new()
  self.titleJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.addKeyJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.keyNameJComboBox_pKeyboardActionScriptInputJPanel = JComboBox.new()
  self.timeJTextField_pKeyboardActionScriptInputJPanel = JTextField.new()
  self.holdTimeJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel = JComboBox.new()
  self.inputTypeJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.delayJTextField_pKeyboardActionScriptInputJPanel = JTextField.new()
  self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.testJLabel_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.textJTextField_pKeyboardActionScriptInputJPanel = JTextField.new()
  self.pressJRadioButton_pKeyboardActionScriptInputJPanel = JRadioButton.new()
  self.releaseJRadioButton_pKeyboardActionScriptInputJPanel = JRadioButton.new()
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel = JRadioButton.new()
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel = JRadioButton.new()
  self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel = JRadioButton.new()
  self.jPanel1_pKeyboardActionScriptInputJPanel = JPanel.new()
  self.okJButton_pKeyboardActionScriptInputJPanel = JButton.new()
  self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel = JComboBox.new()
  self.keyActionJButton_pKeyboardActionScriptInputJPanel = JButton.new()
  self.jLabel1_pKeyboardActionScriptInputJPanel = JLabel.new()
  self.keyActionJDialog_pKeyboardActionScriptInputJPanel\setMinimumSize(Dimension.new(255, 280))
  self.titleJLabel_pKeyboardActionScriptInputJPanel\setHorizontalAlignment(SwingConstants.CENTER)
  self.titleJLabel_pKeyboardActionScriptInputJPanel\setText('Keyboard Input Options')
  self.addKeyJLabel_pKeyboardActionScriptInputJPanel\setText('Add Key:')
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyNameJComboBoxActionPerformed and self or java_outer_self)\keyNameJComboBoxActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.keyNameJComboBox_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_4)())
  self.timeJTextField_pKeyboardActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.holdTimeJLabel_pKeyboardActionScriptInputJPanel\setText('Hold Time (ms):')
  self.inputTypeJLabel_pKeyboardActionScriptInputJPanel\setText('Input Type:')
  self.delayJTextField_pKeyboardActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel\setText('Delay Between Keys (ms):')
  self.testJLabel_pKeyboardActionScriptInputJPanel\setText('Text:')
  self.textJTextField_pKeyboardActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
  self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setText('Press')
  self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_6 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.pressJRadioButtonActionPerformed and self or java_outer_self)\pressJRadioButtonActionPerformed(evt)
      return
    jm_fn_7 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_7, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.pressJRadioButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_6)())
  self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setText('Release')
  self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_8 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.releaseJRadioButtonActionPerformed and self or java_outer_self)\releaseJRadioButtonActionPerformed(evt)
      return
    jm_fn_9 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_9, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_8)())
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(true)
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setText('Normal')
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_10 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.normalJRadioButtonActionPerformed and self or java_outer_self)\normalJRadioButtonActionPerformed(evt)
      return
    jm_fn_11 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_11, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.normalJRadioButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_10)())
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(true)
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\setText('Simultaneous')
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_12 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.simultaneousJRadioButtonActionPerformed and self or java_outer_self)\simultaneousJRadioButtonActionPerformed(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_12)())
  self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\setText('Sequence')
  self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_14 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.sequenceJRadioButtonActionPerformed and self or java_outer_self)\sequenceJRadioButtonActionPerformed(evt)
      return
    jm_fn_15 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_14)())
  self.okJButton_pKeyboardActionScriptInputJPanel\setText('OK')
  self.okJButton_pKeyboardActionScriptInputJPanel\setHorizontalTextPosition(SwingConstants.CENTER)
  jm_fn_16 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_17 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_16)())
  self.jPanel1_pKeyboardActionScriptInputJPanel\add(self.okJButton_pKeyboardActionScriptInputJPanel)
  jm_fn_18 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyIntegerJComboBoxActionPerformed and self or java_outer_self)\keyIntegerJComboBoxActionPerformed(evt)
      return
    jm_fn_19 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_19, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_18)())
  keyActionJDialogLayout = GroupLayout.new(self.keyActionJDialog_pKeyboardActionScriptInputJPanel\getContentPane())
  self.keyActionJDialog_pKeyboardActionScriptInputJPanel\getContentPane()\setLayout(keyActionJDialogLayout)
  keyActionJDialogLayout\setHorizontalGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.addKeyJLabel_pKeyboardActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.inputTypeJLabel_pKeyboardActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel, 0, 148, require('java.lang.Short').MAX_VALUE)\addComponent(self.textJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, require('java.lang.Short').MAX_VALUE)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.keyNameJComboBox_pKeyboardActionScriptInputJPanel, 0, 101, require('java.lang.Short').MAX_VALUE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE))))\addComponent(self.testJLabel_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.normalJRadioButton_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.pressJRadioButton_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.releaseJRadioButton_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE))\addGroup(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout\createSequentialGroup()\addComponent(self.holdTimeJLabel_pKeyboardActionScriptInputJPanel)\addGap(22, 22, 22)\addComponent(self.timeJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 113, require('java.lang.Short').MAX_VALUE))\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, require('java.lang.Short').MAX_VALUE)\addComponent(self.delayJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE))\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel)))\addContainerGap())\addComponent(self.titleJLabel_pKeyboardActionScriptInputJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE)\addComponent(self.jPanel1_pKeyboardActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 229, require('java.lang.Short').MAX_VALUE))
  keyActionJDialogLayout\setVerticalGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(keyActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.inputTypeJLabel_pKeyboardActionScriptInputJPanel)\addComponent(self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.addKeyJLabel_pKeyboardActionScriptInputJPanel)\addComponent(self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.keyNameJComboBox_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.testJLabel_pKeyboardActionScriptInputJPanel)\addComponent(self.textJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.pressJRadioButton_pKeyboardActionScriptInputJPanel)\addComponent(self.normalJRadioButton_pKeyboardActionScriptInputJPanel)\addComponent(self.releaseJRadioButton_pKeyboardActionScriptInputJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.holdTimeJLabel_pKeyboardActionScriptInputJPanel)\addComponent(self.timeJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel)\addComponent(self.delayJTextField_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(keyActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel)\addComponent(self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.jPanel1_pKeyboardActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.keyActionJButton_pKeyboardActionScriptInputJPanel\setText('Edit')
  jm_fn_20 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.keyActionJButtonActionPerformed and self or java_outer_self)\keyActionJButtonActionPerformed(evt)
      return
    jm_fn_21 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_21, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.keyActionJButton_pKeyboardActionScriptInputJPanel\addActionListener((jm_fn_20)())
  self.jLabel1_pKeyboardActionScriptInputJPanel\setText('Key:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1_pKeyboardActionScriptInputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 49, require('java.lang.Short').MAX_VALUE)\addComponent(self.keyActionJButton_pKeyboardActionScriptInputJPanel)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pKeyboardActionScriptInputJPanel)\addComponent(self.keyActionJButton_pKeyboardActionScriptInputJPanel)))
  return
java_overload(KeyboardActionScriptInputJPanel, 'initComponents', 0, nil, '')
KeyboardActionScriptInputJPanel.prependText = (integer) =>
  if not rawequal(integer, nil)
    newKey = '&#' .. require('allbinary_java').to_string(require('allbinary_java').to_string(integer)) .. ';'
    self.textJTextField_pKeyboardActionScriptInputJPanel\setText(require('allbinary_java').to_string(newKey) .. require('allbinary_java').to_string(self.textJTextField_pKeyboardActionScriptInputJPanel\getText()))
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(KeyboardActionScriptInputJPanel, 'prependText', 1, jm_fn_22, 'ClassOrInterfaceType:Integer')
KeyboardActionScriptInputJPanel.keyIntegerJComboBoxActionPerformed = (evt) =>
  self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel\getSelectedIndex()
  self.keyNameJComboBox_pKeyboardActionScriptInputJPanel\setSelectedIndex(self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel\getSelectedIndex())
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyIntegerJComboBoxActionPerformed', 1, jm_fn_23, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.sequenceJRadioButtonActionPerformed = (evt) =>
  if self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\isSelected()
    self.delayJTextField_pKeyboardActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ONE)
    self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'sequenceJRadioButtonActionPerformed', 1, jm_fn_24, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.simultaneousJRadioButtonActionPerformed = (evt) =>
  if self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel\isSelected()
    self.delayJTextField_pKeyboardActionScriptInputJPanel\setText(CommonPhoneStrings.getInstance().ZERO)
    self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'simultaneousJRadioButtonActionPerformed', 1, jm_fn_25, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.keyNameJComboBoxActionPerformed = (evt) =>
  integer = self\getSelectedKey()
  self\prependText(integer)
  self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel\setSelectedIndex(self.keyNameJComboBox_pKeyboardActionScriptInputJPanel\getSelectedIndex())
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyNameJComboBoxActionPerformed', 1, jm_fn_26, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.okJButtonActionPerformed = (evt) =>
  jm_fn_27 = ->
    self\update()
    self\getKeyActionJDialog()\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_27)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'okButtonActionPerformed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'okJButtonActionPerformed', 1, jm_fn_28, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.keyActionJButtonActionPerformed = (evt) =>
  self\getKeyActionJDialog()\setVisible(true)
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'keyActionJButtonActionPerformed', 1, jm_fn_29, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.normalJRadioButtonActionPerformed = (evt) =>
  if self.normalJRadioButton_pKeyboardActionScriptInputJPanel\isSelected()
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setNormal()
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'normalJRadioButtonActionPerformed', 1, jm_fn_30, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.releaseJRadioButtonActionPerformed = (evt) =>
  if self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\isSelected()
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setRelease(true)
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setPress(false)
    self.pressJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'releaseJRadioButtonActionPerformed', 1, jm_fn_31, 'ClassOrInterfaceType:ActionEvent')
KeyboardActionScriptInputJPanel.pressJRadioButtonActionPerformed = (evt) =>
  if self.pressJRadioButton_pKeyboardActionScriptInputJPanel\isSelected()
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setPress(true)
    self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel\setRelease(false)
    self.releaseJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
    self.normalJRadioButton_pKeyboardActionScriptInputJPanel\setSelected(false)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(KeyboardActionScriptInputJPanel, 'pressJRadioButtonActionPerformed', 1, jm_fn_32, 'ClassOrInterfaceType:ActionEvent')
return KeyboardActionScriptInputJPanel

