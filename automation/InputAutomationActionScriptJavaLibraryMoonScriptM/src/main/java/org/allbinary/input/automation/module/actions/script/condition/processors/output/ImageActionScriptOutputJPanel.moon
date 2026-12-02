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
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
ImageActionScriptOutputJPanel.__index = ImageActionScriptOutputJPanel
ImageActionScriptOutputJPanel.className = 'ImageActionScriptOutputJPanel'
ImageActionScriptOutputJPanel.javaClassName = 'org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel'
setmetatable(ImageActionScriptOutputJPanel, {__index: JPanel})
ImageActionScriptOutputJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.capturedImageActionScriptOutputInterface == nil
    self.capturedImageActionScriptOutputInterface = nil
  if self.capturedImageActionJButton == nil
    self.capturedImageActionJButton = nil
  if self.capturedImageActionJDialog == nil
    self.capturedImageActionJDialog = nil
  if self.displayJCheckBox == nil
    self.displayJCheckBox = nil
  if self.itemTypesJList == nil
    self.itemTypesJList = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jScrollPane1 == nil
    self.jScrollPane1 = nil
  if self.okJButton == nil
    self.okJButton = nil
  if self.saveJCheckBox == nil
    self.saveJCheckBox = nil
  if self.titleJLabel == nil
    self.titleJLabel = nil
  return
ImageActionScriptOutputJPanel._jinit = (self, capturedImageActionScriptOutputInterface) ->
  java_super_init(JPanel, self)
  ImageActionScriptOutputJPanel._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\initComponents()
  self.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface
  self\set()
  return self
ImageActionScriptOutputJPanel.new = (...) ->
  self = setmetatable({}, ImageActionScriptOutputJPanel)
  ImageActionScriptOutputJPanel._jinit(self, ...)
  return self
ImageActionScriptOutputJPanel.set = =>
  self\setImageTypeJlistModel()
  imageTypes = self.capturedImageActionScriptOutputInterface\getImageTypes()
  vector = imageTypes\getVector()
  selectedArray = java_typed_array('I', java_new_array(0, vector\size()))
  size = vector\size()
  for index = 0, size - 1
    imageType = vector\get(index)
    jm_fn_3 = ->
      value = index
      index = value + 1
      return value
    selectedArray[(jm_fn_3)() + 1] = imageType\getIndex()
  self.itemTypesJList\setSelectedIndices(selectedArray)
  if self.capturedImageActionScriptOutputInterface\isSaved()
    self.saveJCheckBox\setSelected(true)
  if self.capturedImageActionScriptOutputInterface\isSaved()
    self.displayJCheckBox\setSelected(true)
  self.capturedImageActionScriptOutputInterface\log()
  return
java_overload(ImageActionScriptOutputJPanel, 'set', 0)
ImageActionScriptOutputJPanel.update = =>
  anyType = self.itemTypesJList\getSelectedValues()
  imageTypes = ImageTypes.valueOf(anyType)
  self.capturedImageActionScriptOutputInterface\setImageTypes(imageTypes)
  if self.saveJCheckBox\isSelected()
    self.capturedImageActionScriptOutputInterface\setSaved(true)
  else
    self.capturedImageActionScriptOutputInterface\setSaved(false)
  if self.displayJCheckBox\isSelected()
    self.capturedImageActionScriptOutputInterface\setDisplay(true)
  else
    self.capturedImageActionScriptOutputInterface\setDisplay(false)
  self.capturedImageActionScriptOutputInterface\log()
  return
java_overload(ImageActionScriptOutputJPanel, 'update', 0)
ImageActionScriptOutputJPanel.setImageTypeJlistModel = =>
  defaultListModel = DefaultListModel.new()
  vector = InputImageType.getAllAsVector()
  size = vector\size()
  for index = 0, size - 1
    imageType = vector\get(index)
    defaultListModel\addElement(imageType\getName())
  self.itemTypesJList\setModel(defaultListModel)
  return
java_overload(ImageActionScriptOutputJPanel, 'setImageTypeJlistModel', 0)
ImageActionScriptOutputJPanel.getCapturedImageActionJDialog = =>
  return self.capturedImageActionJDialog
java_overload(ImageActionScriptOutputJPanel, 'getCapturedImageActionJDialog', 0)
ImageActionScriptOutputJPanel.setCapturedImageActionJDialog = (capturedImageActionJDialog) =>
  self.capturedImageActionJDialog = capturedImageActionJDialog
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JDialog'))
  java_overload(ImageActionScriptOutputJPanel, 'setCapturedImageActionJDialog', 1, jm_fn_4)
ImageActionScriptOutputJPanel.initComponents = =>
  self.capturedImageActionJDialog = JDialog.new()
  self.titleJLabel = JLabel.new()
  self.okJButton = JButton.new()
  self.saveJCheckBox = JCheckBox.new()
  self.displayJCheckBox = JCheckBox.new()
  self.jScrollPane1 = JScrollPane.new()
  self.itemTypesJList = JList.new()
  self.capturedImageActionJButton = JButton.new()
  self.jLabel1 = JLabel.new()
  self.capturedImageActionJDialog\setMinimumSize(Dimension.new(250, 250))
  self.titleJLabel\setText('Image Output Options')
  self.okJButton\setText('OK')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.okJButtonActionPerformed and self or java_outer_self)\okJButtonActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6)
    return o
  self.okJButton\addActionListener((jm_fn_5)())
  self.saveJCheckBox\setText('Save To File')
  self.saveJCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.saveJCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  self.displayJCheckBox\setText('Display')
  self.displayJCheckBox\setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0))
  self.displayJCheckBox\setMargin(Insets.new(0, 0, 0, 0))
  jm_fn_7 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.displayJCheckBoxActionPerformed and self or java_outer_self)\displayJCheckBoxActionPerformed(evt)
      return
    jm_fn_8 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_8)
    return o
  self.displayJCheckBox\addActionListener((jm_fn_7)())
  jm_fn_9 = ->
    o = AbstractListModel.new and AbstractListModel.new() or setmetatable({}, {__index: AbstractListModel})
    self.strings = {'Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'}
    o.getSize = =>
      return (self.strings.n or (#self.strings))
    java_overload(o, 'getSize', 0)
    o.getElementAt = (i) =>
      return self.strings[i + 1]
    jm_fn_10 = (java_a1) ->
      return true and type(java_a1) == 'number'
    java_overload(o, 'getElementAt', 1, jm_fn_10)
    return o
  self.itemTypesJList\setModel((jm_fn_9)())
  self.jScrollPane1\setViewportView(self.itemTypesJList)
  capturedImageActionJDialogLayout = GroupLayout.new(self.capturedImageActionJDialog\getContentPane())
  self.capturedImageActionJDialog\getContentPane()\setLayout(capturedImageActionJDialogLayout)
  capturedImageActionJDialogLayout\setHorizontalGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGap(61, 61, 61)\addComponent(self.titleJLabel))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addContainerGap()\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.displayJCheckBox)\addComponent(self.saveJCheckBox, GroupLayout.Alignment.TRAILING))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addGap(84, 84, 84)\addComponent(self.okJButton))))\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addContainerGap()\addComponent(self.jScrollPane1, GroupLayout.DEFAULT_SIZE, 216, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  capturedImageActionJDialogLayout\setVerticalGroup(capturedImageActionJDialogLayout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(capturedImageActionJDialogLayout\createSequentialGroup()\addComponent(self.titleJLabel)\addGap(5, 5, 5)\addComponent(self.jScrollPane1, GroupLayout.DEFAULT_SIZE, 105, require('java.lang.Short').MAX_VALUE)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.saveJCheckBox)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addComponent(self.displayJCheckBox)\addGap(9, 9, 9)\addComponent(self.okJButton)\addContainerGap()))
  self\setMinimumSize(Dimension.new(100, 0))
  self.capturedImageActionJButton\setText('Edit')
  jm_fn_11 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.capturedImageActionJButtonActionPerformed and self or java_outer_self)\capturedImageActionJButtonActionPerformed(evt)
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_12)
    return o
  self.capturedImageActionJButton\addActionListener((jm_fn_11)())
  self.jLabel1\setText('Capture Image:')
  layout = GroupLayout.new(self)
  self\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addComponent(self.jLabel1)\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\addComponent(self.capturedImageActionJButton)))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.jLabel1)\addComponent(self.capturedImageActionJButton)))
  return
java_overload(ImageActionScriptOutputJPanel, 'initComponents', 0)
ImageActionScriptOutputJPanel.displayJCheckBoxActionPerformed = (evt) =>
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'displayJCheckBoxActionPerformed', 1, jm_fn_13)
ImageActionScriptOutputJPanel.okJButtonActionPerformed = (evt) =>
  self\update()
  self\getCapturedImageActionJDialog()\setVisible(false)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'okJButtonActionPerformed', 1, jm_fn_14)
ImageActionScriptOutputJPanel.capturedImageActionJButtonActionPerformed = (evt) =>
  self\getCapturedImageActionJDialog()\setVisible(true)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ImageActionScriptOutputJPanel, 'capturedImageActionJButtonActionPerformed', 1, jm_fn_15)
return ImageActionScriptOutputJPanel

