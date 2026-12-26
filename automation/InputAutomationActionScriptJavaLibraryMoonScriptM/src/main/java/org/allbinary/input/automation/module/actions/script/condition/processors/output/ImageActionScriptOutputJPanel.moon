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
-- package org.allbinary.input.automation.module.actions.script.condition.processors.output
ImageActionScriptOutputJPanel = {}
package.loaded['org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel'] = ImageActionScriptOutputJPanel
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
DefaultListModel = java_lazy('javax.swing.DefaultListModel')
InputImageType = java_lazy('org.allbinary.input.media.image.InputImageType')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Dimension = java_lazy('java.awt.Dimension')
Insets = java_lazy('java.awt.Insets')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
AbstractListModel = java_lazy('javax.swing.AbstractListModel')
BorderFactory = java_lazy('javax.swing.BorderFactory')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JCheckBox = java_lazy('javax.swing.JCheckBox')
JDialog = java_lazy('javax.swing.JDialog')
JLabel = java_lazy('javax.swing.JLabel')
JList = java_lazy('javax.swing.JList')
JPanel = java_lazy('javax.swing.JPanel')
JScrollPane = java_lazy('javax.swing.JScrollPane')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
ImageActionScriptOutputInterface = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface')
ImageTypes = java_lazy('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
ImageActionScriptOutputJPanel.__index = ImageActionScriptOutputJPanel
ImageActionScriptOutputJPanel.className = 'ImageActionScriptOutputJPanel'
ImageActionScriptOutputJPanel.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel'
setmetatable(ImageActionScriptOutputJPanel, {__index: JPanel})
ImageActionScriptOutputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel == nil
    self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel = nil
  if self.capturedImageActionJButton_pImageActionScriptOutputJPanel == nil
    self.capturedImageActionJButton_pImageActionScriptOutputJPanel = nil
  if self.capturedImageActionJDialog_pImageActionScriptOutputJPanel == nil
    self.capturedImageActionJDialog_pImageActionScriptOutputJPanel = nil
  if self.displayJCheckBox_pImageActionScriptOutputJPanel == nil
    self.displayJCheckBox_pImageActionScriptOutputJPanel = nil
  if self.itemTypesJList_pImageActionScriptOutputJPanel == nil
    self.itemTypesJList_pImageActionScriptOutputJPanel = nil
  if self.jLabel1_pImageActionScriptOutputJPanel == nil
    self.jLabel1_pImageActionScriptOutputJPanel = nil
  if self.jScrollPane1_pImageActionScriptOutputJPanel == nil
    self.jScrollPane1_pImageActionScriptOutputJPanel = nil
  if self.okJButton_pImageActionScriptOutputJPanel == nil
    self.okJButton_pImageActionScriptOutputJPanel = nil
  if self.saveJCheckBox_pImageActionScriptOutputJPanel == nil
    self.saveJCheckBox_pImageActionScriptOutputJPanel = nil
  if self.titleJLabel_pImageActionScriptOutputJPanel == nil
    self.titleJLabel_pImageActionScriptOutputJPanel = nil
  return
ImageActionScriptOutputJPanel._jinit = (self, capturedImageActionScriptOutputInterface) ->
  java_super_init(JPanel, self)
  ImageActionScriptOutputJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel = capturedImageActionScriptOutputInterface
  self\set()
  return self
ImageActionScriptOutputJPanel.new = (...) ->
  self = setmetatable({}, ImageActionScriptOutputJPanel)
  ImageActionScriptOutputJPanel._jinit(self, ...)
  return self
ImageActionScriptOutputJPanel.set = =>
  self\setImageTypeJlistModel()
  imageTypes = self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\getImageTypes()
  vector = imageTypes\getVector()
  selectedArray = java_typed_array('I', java_new_array(0, vector\size()))
  size = vector\size()
  for index = 0, size - 1
    imageType = vector\get(index)
    do
      jm_fn_3 = ->
        java_v = index
        index = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        return java_v
      java_a, java_i = selectedArray, (jm_fn_3)()
      java_a[java_i + 1] = imageType\getIndex()
  self.itemTypesJList_pImageActionScriptOutputJPanel\setSelectedIndices(selectedArray)
  if self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\isSaved()
    self.saveJCheckBox_pImageActionScriptOutputJPanel\setSelected(true)
  if self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\isSaved()
    self.displayJCheckBox_pImageActionScriptOutputJPanel\setSelected(true)
  self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\log()
  return
java_overload(ImageActionScriptOutputJPanel, 'set', 0, nil, '')
ImageActionScriptOutputJPanel.update = =>
  anyType = self.itemTypesJList_pImageActionScriptOutputJPanel\getSelectedValues()
  imageTypes = ImageTypes.valueOf(anyType)
  self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\setImageTypes(imageTypes)
  if self.saveJCheckBox_pImageActionScriptOutputJPanel\isSelected()
    self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\setSaved(true)
  else
    self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\setSaved(false)
  if self.displayJCheckBox_pImageActionScriptOutputJPanel\isSelected()
    self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\setDisplay(true)
  else
    self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\setDisplay(false)
  self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel\log()
  return
java_overload(ImageActionScriptOutputJPanel, 'update', 0, nil, '')
ImageActionScriptOutputJPanel.setImageTypeJlistModel = =>
  defaultListModel = DefaultListModel.new()
  vector = InputImageType.getAllAsVector()
  size = vector\size()
  for index = 0, size - 1
    imageType = vector\get(index)
    defaultListModel\addElement(imageType\getName())
  self.itemTypesJList_pImageActionScriptOutputJPanel\setModel(defaultListModel)
  return
java_overload(ImageActionScriptOutputJPanel, 'setImageTypeJlistModel', 0, nil, '')
ImageActionScriptOutputJPanel.getCapturedImageActionJDialog = =>
  return self.capturedImageActionJDialog_pImageActionScriptOutputJPanel
java_overload(ImageActionScriptOutputJPanel, 'getCapturedImageActionJDialog', 0, nil, '')
ImageActionScriptOutputJPanel.setCapturedImageActionJDialog = (capturedImageActionJDialog) =>
  self.capturedImageActionJDialog_pImageActionScriptOutputJPanel = capturedImageActionJDialog
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(ImageActionScriptOutputJPanel, 'setCapturedImageActionJDialog', 1, jm_fn_4, 'ClassOrInterfaceType:JDialog')
ImageActionScriptOutputJPanel.initComponents = =>
  self.capturedImageActionJDialog_pImageActionScriptOutputJPanel = JDialog.new()
  self.titleJLabel_pImageActionScriptOutputJPanel = JLabel.new()
  self.okJButton_pImageActionScriptOutputJPanel = JButton.new()
  self.saveJCheckBox_pImageActionScriptOutputJPanel = JCheckBox.new()
  self.displayJCheckBox_pImageActionScriptOutputJPanel = JCheckBox.new()
  self.jScrollPane1_pImageActionScriptOutputJPanel = JScrollPane.new()
  self.itemTypesJList_pImageActionScriptOutputJPanel = JList.new()
  self.capturedImageActionJButton_pImageActionScriptOutputJPanel = JButton.new()
  self.jLabel1_pImageActionScriptOutputJPanel = JLabel.new()
  self.capturedImageActionJDialog_pImageActionScriptOutputJPanel\setMinimumSize(Dimension.new(250, 250))
  self.titleJLabel_pImageActionScriptOutputJPanel\setText('Image Output Options')
  self.okJButton_pImageActionScriptOutputJPanel\setText('OK')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.okJButton_pImageActionScriptOutputJPanel\addActionListener((jm_fn_5)())
  self.saveJCheckBox_pImageActionScriptOutputJPanel\setText('Save To File')
  self.saveJCheckBox_pImageActionScriptOutputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.saveJCheckBox_pImageActionScriptOutputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  self.displayJCheckBox_pImageActionScriptOutputJPanel\setText('Display')
  self.displayJCheckBox_pImageActionScriptOutputJPanel\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.displayJCheckBox_pImageActionScriptOutputJPanel\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.displayJCheckBoxActionPerformed and self or java_outer_self)\displayJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.displayJCheckBox_pImageActionScriptOutputJPanel\addActionListener((jm_fn_7)())
  jm_fn_9 = ->
    o = AbstractListModel.new and AbstractListModel.new() or setmetatable({}, {__index: AbstractListModel})
    o.strings = {'Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'}
    o.getSize = =>
      return (self.strings.n or (#self.strings))
    java_overload(o, 'getSize', 0, nil, '')
    o.getElementAt = (i) =>
      return self.strings[i + 1]
    jm_fn_10 = (java_a1) ->
      return true and type(java_a1) == 'number'
    java_overload(o, 'getElementAt', 1, jm_fn_10, 'INT:')
    return o
  self.itemTypesJList_pImageActionScriptOutputJPanel\setModel((jm_fn_9)())
  self.jScrollPane1_pImageActionScriptOutputJPanel\setViewportView(self.itemTypesJList_pImageActionScriptOutputJPanel)
  capturedImageActionJDialogLayout = GroupLayout.new(self.capturedImageActionJDialog_pImageActionScriptOutputJPanel\getContentPane())
  self.capturedImageActionJDialog_pImageActionScriptOutputJPanel\getContentPane()\setLayout(capturedImageActionJDialogLayout)
  capturedImageActionJDialogLayout\setHorizontalGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGap(61, 61, 61)\addComponent(self.titleJLabel_pImageActionScriptOutputJPanel))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.displayJCheckBox_pImageActionScriptOutputJPanel)\addComponent(self.saveJCheckBox_pImageActionScriptOutputJPanel, GroupLayout.Alignment.TRAILING))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGap(84, 84, 84)\addComponent(self.okJButton_pImageActionScriptOutputJPanel))))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.jScrollPane1_pImageActionScriptOutputJPanel, GroupLayout.DEFAULT_SIZE, 216, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  capturedImageActionJDialogLayout\setVerticalGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel_pImageActionScriptOutputJPanel)\addGap(5, 5, 5)\addComponent(self.jScrollPane1_pImageActionScriptOutputJPanel, GroupLayout.DEFAULT_SIZE, 105, require('java.lang.Short').MAX_VALUE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.saveJCheckBox_pImageActionScriptOutputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.displayJCheckBox_pImageActionScriptOutputJPanel)\addGap(9, 9, 9)\addComponent(self.okJButton_pImageActionScriptOutputJPanel)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.capturedImageActionJButton_pImageActionScriptOutputJPanel\setText('Edit')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.capturedImageActionJButtonActionPerformed and self or java_outer_self)\capturedImageActionJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12, 'ClassOrInterfaceType:ActionEvent')
    return o
  self.capturedImageActionJButton_pImageActionScriptOutputJPanel\addActionListener((jm_fn_11)())
  self.jLabel1_pImageActionScriptOutputJPanel\setText('Capture Image:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1_pImageActionScriptOutputJPanel)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.capturedImageActionJButton_pImageActionScriptOutputJPanel)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1_pImageActionScriptOutputJPanel)\addComponent(self.capturedImageActionJButton_pImageActionScriptOutputJPanel)))
  return
java_overload(ImageActionScriptOutputJPanel, 'initComponents', 0, nil, '')
ImageActionScriptOutputJPanel.displayJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'displayJCheckBoxActionPerformed', 1, jm_fn_13, 'ClassOrInterfaceType:ActionEvent')
ImageActionScriptOutputJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getCapturedImageActionJDialog()\setVisible(false)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'okJButtonActionPerformed', 1, jm_fn_14, 'ClassOrInterfaceType:ActionEvent')
ImageActionScriptOutputJPanel.capturedImageActionJButtonActionPerformed = (evt) =>
  self\getCapturedImageActionJDialog()\setVisible(true)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'capturedImageActionJButtonActionPerformed', 1, jm_fn_15, 'ClassOrInterfaceType:ActionEvent')
return ImageActionScriptOutputJPanel

