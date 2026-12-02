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
-- package org.allbinary.graphics.j2me.dialog
RotateJDialog = {}
package.loaded['org.allbinary.graphics.j2me.dialog.RotateJDialog'] = RotateJDialog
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
ARunnable = java_lazy('org.allbinary.thread.ARunnable')
HashMap = java_lazy('java.util.HashMap')
HashMapJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.HashMapJDialogListenerInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
EventQueue = java_lazy('java.awt.EventQueue')
Frame = java_lazy('java.awt.Frame')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
WindowAdapter = java_lazy('java.awt.event.WindowAdapter')
WindowEvent = java_lazy('java.awt.event.WindowEvent')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
JPanel = java_lazy('javax.swing.JPanel')
JTextField = java_lazy('javax.swing.JTextField')
LayoutStyle = java_lazy('javax.swing.LayoutStyle')
WindowConstants = java_lazy('javax.swing.WindowConstants')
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
RotateJDialog.__index = RotateJDialog
RotateJDialog.className = 'RotateJDialog'
RotateJDialog.javaClassName = 'org.allbinary.graphics.j2me.dialog.RotateJDialog'
setmetatable(RotateJDialog, {__index: JDialog})
RotateJDialog._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.hashMap = StdUtil.getInstance()\createHashMap()
  if self.angleIncrementJTextField == nil
    self.angleIncrementJTextField = nil
  if self.jButton1 == nil
    self.jButton1 = nil
  if self.jLabel1 == nil
    self.jLabel1 = nil
  if self.jLabel2 == nil
    self.jLabel2 = nil
  if self.jPanel1 == nil
    self.jPanel1 = nil
  if self.totalRotationJTextField == nil
    self.totalRotationJTextField = nil
  return
RotateJDialog._jinit = (self, parent, modal) ->
  java_super_init(JDialog, self, parent, modal)
  RotateJDialog._init_fields(self)
  self\initComponents()
  return self
RotateJDialog.new = (...) ->
  self = setmetatable({}, RotateJDialog)
  RotateJDialog._jinit(self, ...)
  return self
RotateJDialog.initComponents = =>
  self.angleIncrementJTextField = JTextField.new()
  self.jLabel1 = JLabel.new()
  self.totalRotationJTextField = JTextField.new()
  self.jLabel2 = JLabel.new()
  self.jPanel1 = JPanel.new()
  self.jButton1 = JButton.new()
  self\setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
  self.angleIncrementJTextField\setText('36')
  self.jLabel1\setText('Angle Increment:')
  self.totalRotationJTextField\setText('360')
  self.jLabel2\setText('Total Angular Rotation:')
  self.jButton1\setText('OK')
  jm_fn_3 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_4 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_4)
    return o
  self.jButton1\addActionListener((jm_fn_3)())
  jPanel1Layout = GroupLayout.new(self.jPanel1)
  self.jPanel1\setLayout(jPanel1Layout)
  jPanel1Layout\setHorizontalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(jPanel1Layout\createSequentialGroup()\addGap(62, 62, 62)\addComponent(self.jButton1)\addContainerGap(62, require('java.lang.Short').MAX_VALUE)))
  jPanel1Layout\setVerticalGroup(jPanel1Layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.jButton1))
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.TRAILING)\addComponent(self.jLabel1)\addComponent(self.jLabel2))\addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addComponent(self.totalRotationJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, require('java.lang.Short').MAX_VALUE)\addComponent(self.angleIncrementJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 31, GroupLayout.PREFERRED_SIZE))\addContainerGap())\addComponent(self.jPanel1, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addContainerGap()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.angleIncrementJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel1))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED)\addGroup(layout\createParallelGroup(GroupLayout.Alignment.BASELINE)\addComponent(self.totalRotationJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addComponent(self.jLabel2))\addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 16, require('java.lang.Short').MAX_VALUE)\addComponent(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)\addContainerGap()))
  self\pack()
  return
java_overload(RotateJDialog, 'initComponents', 0)
RotateJDialog.jButton1ActionPerformed = (evt) =>
  jm_fn_5 = ->
    self.hashMap\put(tostring(0), tostring(self.angleIncrementJTextField\getText()))
    self.hashMap\put(tostring(1), tostring(self.totalRotationJTextField\getText()))
    (self\getParent())\onHashMap(self.hashMap)
    self\setVisible(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.EXCEPTION, self, 'jButton1ActionPerformed')
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(RotateJDialog, 'jButton1ActionPerformed', 1, jm_fn_6)
RotateJDialog.main = (args) ->
  jm_fn_7 = ->
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      dialog = RotateJDialog.new(JFrame.new(), true)
      jm_fn_8 = ->
        o_jm9 = WindowAdapter.new and WindowAdapter.new() or setmetatable({}, {__index: WindowAdapter})
        o_jm9.windowClosing = (e) =>
          os.exit(0)
          return
        jm_fn_10 = (java_a1) ->
          return true and (java_a1 == nil or java_is(java_a1, 'WindowEvent'))
        java_overload(o_jm9, 'windowClosing', 1, jm_fn_10)
        return o_jm9
      dialog\addWindowListener((jm_fn_8)())
      dialog\setVisible(true)
      return
    java_overload(o, 'run', 0)
    return o
  EventQueue.invokeLater((jm_fn_7)())
  return
return RotateJDialog

