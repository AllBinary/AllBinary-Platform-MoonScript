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
-- package org.allbinary.gui.dialog
BasicTextJDialog = {}
package.loaded['org.allbinary.gui.dialog.BasicTextJDialog'] = BasicTextJDialog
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
EventQueue = java_lazy('java.awt.EventQueue')
Frame = java_lazy('java.awt.Frame')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
GroupLayout = java_lazy('javax.swing.GroupLayout')
JButton = java_lazy('javax.swing.JButton')
JDialog = java_lazy('javax.swing.JDialog')
JFrame = java_lazy('javax.swing.JFrame')
JLabel = java_lazy('javax.swing.JLabel')
WindowConstants = java_lazy('javax.swing.WindowConstants')
CloseJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.CloseJDialogListenerInterface')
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
BasicTextJDialog.__index = BasicTextJDialog
BasicTextJDialog.className = 'BasicTextJDialog'
BasicTextJDialog.javaClassName = 'org.allbinary.gui.dialog.BasicTextJDialog'
setmetatable(BasicTextJDialog, {__index: JDialog})
BasicTextJDialog._init_fields = =>
  if self.closeListenerInterface == nil
    self.closeListenerInterface = nil
  if self.jButton1 == nil
    self.jButton1 = nil
  if self.textJLabel == nil
    self.textJLabel = nil
  return
BasicTextJDialog._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 3
    return BasicTextJDialog._new3(self, ...)
  elseif count == 1
    return BasicTextJDialog._new1(self, ...)
  error('No constructor of BasicTextJDialog takes ' .. count .. ' arguments')
  return
BasicTextJDialog.new = (...) ->
  self = setmetatable({}, BasicTextJDialog)
  BasicTextJDialog._jinit(self, ...)
  return self
BasicTextJDialog._new3 = (self, parent, modal, text) ->
  java_super_init(JDialog, self, parent, modal)
  BasicTextJDialog._init_fields(self)
  self\initComponents()
  self\setText(text)
  return self
BasicTextJDialog.setText = (text) =>
  self.textJLabel\setText(text)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(BasicTextJDialog, 'setText', 1, jm_fn_3)
BasicTextJDialog.addCloseListener = (closeListenerInterface) =>
  self.closeListenerInterface = closeListenerInterface
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CloseJDialogListenerInterface'))
  java_overload(BasicTextJDialog, 'addCloseListener', 1, jm_fn_4)
BasicTextJDialog._new1 = (self, text) ->
  java_super_init(JDialog, self)
  BasicTextJDialog._init_fields(self)
  self\initComponents()
  self.textJLabel\setText(text)
  return self
BasicTextJDialog.initComponents = =>
  self.jButton1 = JButton.new()
  self.textJLabel = JLabel.new()
  self\setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
  self.jButton1\setText('OK')
  jm_fn_5 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jButton1ActionPerformed and self or java_outer_self)\jButton1ActionPerformed(evt)
      return
    jm_fn_6 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_6)
    return o
  self.jButton1\addActionListener((jm_fn_5)())
  self.textJLabel\setText('No Text Set')
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGap(80, 80, 80)\addComponent(self.jButton1))\addGroup(layout\createSequentialGroup()\addContainerGap()\addComponent(self.textJLabel, GroupLayout.DEFAULT_SIZE, 184, require('java.lang.Short').MAX_VALUE)))\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(GroupLayout.Alignment.LEADING)\addGroup(layout\createSequentialGroup()\addGap(20, 20, 20)\addComponent(self.textJLabel, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE)\addGap(30, 30, 30)\addComponent(self.jButton1)))
  self\pack()
  return
java_overload(BasicTextJDialog, 'initComponents', 0)
BasicTextJDialog.jButton1ActionPerformed = (evt) =>
  self\setVisible(false)
  if not rawequal(self.closeListenerInterface, nil)
    self.closeListenerInterface\onClose()
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(BasicTextJDialog, 'jButton1ActionPerformed', 1, jm_fn_7)
BasicTextJDialog.main = (args) ->
  jm_fn_8 = ->
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      BasicTextJDialog.new(JFrame.new(), true, 'Test')\setVisible(true)
      return
    java_overload(o, 'run', 0)
    return o
  EventQueue.invokeLater((jm_fn_8)())
  return
return BasicTextJDialog

