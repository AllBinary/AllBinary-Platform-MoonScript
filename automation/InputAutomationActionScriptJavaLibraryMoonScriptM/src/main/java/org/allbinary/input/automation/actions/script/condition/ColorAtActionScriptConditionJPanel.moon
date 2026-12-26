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
-- package org.allbinary.input.automation.actions.script.condition
ColorAtActionScriptConditionJPanel = {}
package.loaded['org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel'] = ColorAtActionScriptConditionJPanel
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
ColorRangeInterface = java_lazy('org.allbinary.media.image.analysis.ColorRangeInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ColorAtActionScriptConditionInterface = java_lazy('org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface')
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
ColorAtActionScriptConditionJPanel.__index = ColorAtActionScriptConditionJPanel
ColorAtActionScriptConditionJPanel.className = 'ColorAtActionScriptConditionJPanel'
ColorAtActionScriptConditionJPanel.javaClassName = 'org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel'
setmetatable(ColorAtActionScriptConditionJPanel, {__index: JPanel})
ColorAtActionScriptConditionJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel == nil
    self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel = nil
  if self.blueJLabel_pColorAtActionScriptConditionJPanel == nil
    self.blueJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.colorAtActionJButton_pColorAtActionScriptConditionJPanel == nil
    self.colorAtActionJButton_pColorAtActionScriptConditionJPanel = nil
  if self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel == nil
    self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel = nil
  if self.colorAtXJTextField_pColorAtActionScriptConditionJPanel == nil
    self.colorAtXJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.colorAtYJTextField_pColorAtActionScriptConditionJPanel == nil
    self.colorAtYJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.colorRangeJLabel_pColorAtActionScriptConditionJPanel == nil
    self.colorRangeJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.greenJLabel_pColorAtActionScriptConditionJPanel == nil
    self.greenJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.jLabel1_pColorAtActionScriptConditionJPanel == nil
    self.jLabel1_pColorAtActionScriptConditionJPanel = nil
  if self.locationJLabel_pColorAtActionScriptConditionJPanel == nil
    self.locationJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.maxBlueJTextField_pColorAtActionScriptConditionJPanel == nil
    self.maxBlueJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.maxGreenJTextField_pColorAtActionScriptConditionJPanel == nil
    self.maxGreenJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.maxJLabel_pColorAtActionScriptConditionJPanel == nil
    self.maxJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.maxRedJTextField_pColorAtActionScriptConditionJPanel == nil
    self.maxRedJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.minBlueJTextField_pColorAtActionScriptConditionJPanel == nil
    self.minBlueJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.minGreenJTextField_pColorAtActionScriptConditionJPanel == nil
    self.minGreenJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.minJLabel_pColorAtActionScriptConditionJPanel == nil
    self.minJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.minRedJTextField_pColorAtActionScriptConditionJPanel == nil
    self.minRedJTextField_pColorAtActionScriptConditionJPanel = nil
  if self.okJButton_pColorAtActionScriptConditionJPanel == nil
    self.okJButton_pColorAtActionScriptConditionJPanel = nil
  if self.redJLabel_pColorAtActionScriptConditionJPanel == nil
    self.redJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.titleJLabel_pColorAtActionScriptConditionJPanel == nil
    self.titleJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.xJLabel_pColorAtActionScriptConditionJPanel == nil
    self.xJLabel_pColorAtActionScriptConditionJPanel = nil
  if self.yJLabel_pColorAtActionScriptConditionJPanel == nil
    self.yJLabel_pColorAtActionScriptConditionJPanel = nil
  return
ColorAtActionScriptConditionJPanel._jinit = (self, colorAtActionScriptConditionInterface) ->
  java_super_init(JPanel, self)
  ColorAtActionScriptConditionJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel = colorAtActionScriptConditionInterface
  self\set()
  return self
ColorAtActionScriptConditionJPanel.new = (...) ->
  self = setmetatable({}, ColorAtActionScriptConditionJPanel)
  ColorAtActionScriptConditionJPanel._jinit(self, ...)
  return self
ColorAtActionScriptConditionJPanel.set = =>
  colorRangeInterface = self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getColorRangeInterface()
  self\getMinRedJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMinRed()))
  self\getMaxRedJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMaxRed()))
  self\getMinGreenJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMinGreen()))
  self\getMaxGreenJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMaxGreen()))
  self\getMinBlueJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMinBlue()))
  self\getMaxBlueJTextField()\setText(require('java.lang.Integer').toString(colorRangeInterface\getMaxBlue()))
  self\getColorAtXJTextField()\setText(require('java.lang.Integer').toString(self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getPoint().x))
  self\getColorAtYJTextField()\setText(require('java.lang.Integer').toString(self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getPoint().y))
  self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\log()
  return
java_overload(ColorAtActionScriptConditionJPanel, 'set', 0, nil, '')
ColorAtActionScriptConditionJPanel.update = =>
  colorRangeInterface = self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getColorRangeInterface()
  colorRangeInterface\setMinRed(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMinRedJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxRed(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMaxRedJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMinGreen(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMinGreenJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxGreen(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMaxGreenJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMinBlue(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMinBlueJTextField()\getText()), 'intValue'))
  colorRangeInterface\setMaxBlue(require('allbinary_java').number_value(require('java.lang.Integer').valueOf(self\getMaxBlueJTextField()\getText()), 'intValue'))
  xString = self\getColorAtXJTextField()\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(xString))) and StringValidationUtil.getInstance()\isNumber(xString)
    do
      java_o = self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getPoint()
      java_o.x = require('java.lang.Integer').parseInt(xString)
  yString = self\getColorAtYJTextField()\getText()
  if (not (StringValidationUtil.getInstance()\isEmpty(yString))) and StringValidationUtil.getInstance()\isNumber(yString)
    do
      java_o = self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\getPoint()
      java_o.y = require('java.lang.Integer').parseInt(xString)
  self.colorAtActionScriptConditionInterface_pColorAtActionScriptConditionJPanel\log()
  return
java_overload(ColorAtActionScriptConditionJPanel, 'update', 0, nil, '')
ColorAtActionScriptConditionJPanel.getColorAtXJTextField = =>
  return self.colorAtXJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtXJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setColorAtXJTextField = (colorAtXJTextField) =>
  self.colorAtXJTextField_pColorAtActionScriptConditionJPanel = colorAtXJTextField
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtXJTextField', 1, jm_fn_3, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getColorAtYJTextField = =>
  return self.colorAtYJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtYJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setColorAtYJTextField = (colorAtYJTextField) =>
  self.colorAtYJTextField_pColorAtActionScriptConditionJPanel = colorAtYJTextField
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtYJTextField', 1, jm_fn_4, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMaxBlueJTextField = =>
  return self.maxBlueJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxBlueJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMaxBlueJTextField = (maxBlueJTextField) =>
  self.maxBlueJTextField_pColorAtActionScriptConditionJPanel = maxBlueJTextField
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxBlueJTextField', 1, jm_fn_5, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMaxGreenJTextField = =>
  return self.maxGreenJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxGreenJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMaxGreenJTextField = (maxGreenJTextField) =>
  self.maxGreenJTextField_pColorAtActionScriptConditionJPanel = maxGreenJTextField
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxGreenJTextField', 1, jm_fn_6, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMaxRedJTextField = =>
  return self.maxRedJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMaxRedJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMaxRedJTextField = (maxRedJTextField) =>
  self.maxRedJTextField_pColorAtActionScriptConditionJPanel = maxRedJTextField
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMaxRedJTextField', 1, jm_fn_7, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMinBlueJTextField = =>
  return self.minBlueJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMinBlueJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMinBlueJTextField = (minBlueJTextField) =>
  self.minBlueJTextField_pColorAtActionScriptConditionJPanel = minBlueJTextField
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinBlueJTextField', 1, jm_fn_8, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMinGreenJTextField = =>
  return self.minGreenJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMinGreenJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMinGreenJTextField = (minGreenJTextField) =>
  self.minGreenJTextField_pColorAtActionScriptConditionJPanel = minGreenJTextField
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinGreenJTextField', 1, jm_fn_9, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getMinRedJTextField = =>
  return self.minRedJTextField_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getMinRedJTextField', 0, nil, '')
ColorAtActionScriptConditionJPanel.setMinRedJTextField = (minRedJTextField) =>
  self.minRedJTextField_pColorAtActionScriptConditionJPanel = minRedJTextField
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JTextField'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setMinRedJTextField', 1, jm_fn_10, 'ClassOrInterfaceType:JTextField')
ColorAtActionScriptConditionJPanel.getYJLabel = =>
  return self.yJLabel_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getYJLabel', 0, nil, '')
ColorAtActionScriptConditionJPanel.setYJLabel = (yJLabel) =>
  self.yJLabel_pColorAtActionScriptConditionJPanel = yJLabel
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JLabel'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setYJLabel', 1, jm_fn_11, 'ClassOrInterfaceType:JLabel')
ColorAtActionScriptConditionJPanel.getColorAtActionJDialog = =>
  return self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel
java_overload(ColorAtActionScriptConditionJPanel, 'getColorAtActionJDialog', 0, nil, '')
ColorAtActionScriptConditionJPanel.setColorAtActionJDialog = (colorAtActionJDialog) =>
  self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel = colorAtActionJDialog
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(ColorAtActionScriptConditionJPanel, 'setColorAtActionJDialog', 1, jm_fn_12, 'ClassOrInterfaceType:JDialog')
ColorAtActionScriptConditionJPanel.initComponents = =>
  self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel = JDialog.new()
  self.titleJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.locationJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.colorAtXJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.xJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.yJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.colorAtYJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.colorRangeJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.redJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.minJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.maxJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.greenJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.blueJLabel_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.minRedJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.maxRedJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.maxGreenJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.minBlueJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.maxBlueJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.okJButton_pColorAtActionScriptConditionJPanel = JButton.new()
  self.minGreenJTextField_pColorAtActionScriptConditionJPanel = JTextField.new()
  self.colorAtActionJButton_pColorAtActionScriptConditionJPanel = JButton.new()
  self.jLabel1_pColorAtActionScriptConditionJPanel = JLabel.new()
  self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel\setMinimumSize(Dimension.new(350, 250))
  self.titleJLabel_pColorAtActionScriptConditionJPanel\setText('              Color At Action Options            ')
  self.locationJLabel_pColorAtActionScriptConditionJPanel\setText('Location:')
  self.xJLabel_pColorAtActionScriptConditionJPanel\setText('X:')
  self.yJLabel_pColorAtActionScriptConditionJPanel\setText('Y:')
  self.colorRangeJLabel_pColorAtActionScriptConditionJPanel\setText('Color Range')
  self.redJLabel_pColorAtActionScriptConditionJPanel\setText('Red:')
  self.minJLabel_pColorAtActionScriptConditionJPanel\setText('Minimum')
  self.maxJLabel_pColorAtActionScriptConditionJPanel\setText('Maximum')
  self.greenJLabel_pColorAtActionScriptConditionJPanel\setText('Green:')
  self.blueJLabel_pColorAtActionScriptConditionJPanel\setText('Blue:')
  self.okJButton_pColorAtActionScriptConditionJPanel\setText('OK')
  jm_fn_13 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pColorAtActionScriptConditionJPanel\addActionListener((jm_fn_13)())
  colorAtActionJDialogLayout = GroupLayout.new(self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel\getContentPane())
  self.colorAtActionJDialog_pColorAtActionScriptConditionJPanel\getContentPane()\setLayout(colorAtActionJDialogLayout)
  colorAtActionJDialogLayout\setHorizontalGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.okJButton_pColorAtActionScriptConditionJPanel)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.blueJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.greenJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.redJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.colorRangeJLabel_pColorAtActionScriptConditionJPanel))\addGap(29, 29, 29))\addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout\createSequentialGroup()\addComponent(self.locationJLabel_pColorAtActionScriptConditionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.xJLabel_pColorAtActionScriptConditionJPanel)\addGap(18, 18, 18)))\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.minBlueJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.minGreenJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.minJLabel_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.minRedJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE)\addComponent(self.colorAtXJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 40, require('java.lang.Short').MAX_VALUE))\addGap(16, 16, 16)))\addGap(6, 6, 6)\addComponent(self.yJLabel_pColorAtActionScriptConditionJPanel)\addGap(24, 24, 24)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.maxJLabel_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addGroup(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout\createSequentialGroup()\addGap(1, 1, 1)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING, false)\addComponent(self.maxBlueJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.TRAILING)\addComponent(self.maxRedJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, require('java.lang.Short').MAX_VALUE)\addComponent(self.maxGreenJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE)))\addComponent(self.colorAtYJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, require('java.lang.Short').MAX_VALUE))\addGap(22, 22, 22))\addGroup(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel_pColorAtActionScriptConditionJPanel)\addGap(33, 33, 33)))))
  colorAtActionJDialogLayout\setVerticalGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.titleJLabel_pColorAtActionScriptConditionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGap(15, 15, 15)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.xJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.locationJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.colorAtXJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.yJLabel_pColorAtActionScriptConditionJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.minJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.colorRangeJLabel_pColorAtActionScriptConditionJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.minRedJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.redJLabel_pColorAtActionScriptConditionJPanel))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.greenJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.minGreenJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(colorAtActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.blueJLabel_pColorAtActionScriptConditionJPanel)\addComponent(self.minBlueJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 17, require('java.lang.Short').MAX_VALUE)\addComponent(self.okJButton_pColorAtActionScriptConditionJPanel))\addGroup(colorAtActionJDialogLayout\createSequentialGroup()\addGap(14, 14, 14)\addComponent(self.colorAtYJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxJLabel_pColorAtActionScriptConditionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxRedJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxGreenJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.maxBlueJTextField_pColorAtActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))\addContainerGap()))
  self\setPreferredSize(Dimension.new(100, 0))
  self.colorAtActionJButton_pColorAtActionScriptConditionJPanel\setText('Edit')
  jm_fn_15 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.colorAtActionJButtonActionPerformed and self or java_outer_self)\colorAtActionJButtonActionPerformed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_16, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.colorAtActionJButton_pColorAtActionScriptConditionJPanel\addActionListener((jm_fn_15)())
  self.jLabel1_pColorAtActionScriptConditionJPanel\setText('Color At:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1_pColorAtActionScriptConditionJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 15, require('java.lang.Short').MAX_VALUE)\addComponent(self.colorAtActionJButton_pColorAtActionScriptConditionJPanel)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pColorAtActionScriptConditionJPanel)\addComponent(self.colorAtActionJButton_pColorAtActionScriptConditionJPanel)))
  return
java_overload(ColorAtActionScriptConditionJPanel, 'initComponents', 0, nil, '')
ColorAtActionScriptConditionJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getColorAtActionJDialog()\setVisible(false)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ColorAtActionScriptConditionJPanel, 'okJButtonActionPerformed', 1, jm_fn_17, 'ClassOrInterfaceType:ActionEvent')
ColorAtActionScriptConditionJPanel.colorAtActionJButtonActionPerformed = (evt) =>
  self\getColorAtActionJDialog()\setVisible(true)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ColorAtActionScriptConditionJPanel, 'colorAtActionJButtonActionPerformed', 1, jm_fn_18, 'ClassOrInterfaceType:ActionEvent')
return ColorAtActionScriptConditionJPanel

