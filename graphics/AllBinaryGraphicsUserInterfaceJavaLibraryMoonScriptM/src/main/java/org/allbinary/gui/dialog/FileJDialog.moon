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
FileJDialog = {}
package.loaded['org.allbinary.gui.dialog.FileJDialog'] = FileJDialog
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
File = java_lazy('java.io.File')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
EventQueue = java_lazy('java.awt.EventQueue')
Frame = java_lazy('java.awt.Frame')
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
JDialog = java_lazy('javax.swing.JDialog')
JFileChooser = java_lazy('javax.swing.JFileChooser')
JFrame = java_lazy('javax.swing.JFrame')
WindowConstants = java_lazy('javax.swing.WindowConstants')
FileJDialogListenerInterface = java_lazy('org.allbinary.gui.dialog.FileJDialogListenerInterface')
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
FileJDialog.__index = FileJDialog
FileJDialog.className = 'FileJDialog'
FileJDialog.javaClassName = 'org.allbinary.gui.dialog.FileJDialog'
setmetatable(FileJDialog, {__index: JDialog})
FileJDialog._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.finishedListenerInterface == nil
    self.finishedListenerInterface = nil
  if self.jFileChooser1 == nil
    self.jFileChooser1 = nil
  return
FileJDialog._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return FileJDialog._new0(self, ...)
  elseif count == 2
    return FileJDialog._new2(self, ...)
  error('No constructor of FileJDialog takes ' .. count .. ' arguments')
  return
FileJDialog.new = (...) ->
  self = setmetatable({}, FileJDialog)
  FileJDialog._jinit(self, ...)
  return self
FileJDialog._new0 = (self) ->
  java_super_init(JDialog, self)
  FileJDialog._init_fields(self)
  self\initComponents()
  self\getJFileChooser1()\setMultiSelectionEnabled(true)
  return self
FileJDialog._new2 = (self, parent, modal) ->
  java_super_init(JDialog, self, parent, modal)
  FileJDialog._init_fields(self)
  self\initComponents()
  self\getJFileChooser1()\setMultiSelectionEnabled(true)
  return self
FileJDialog.addFinishedListener = (finishedListenerInterface) =>
  self.finishedListenerInterface = finishedListenerInterface
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FileJDialogListenerInterface'))
  java_overload(FileJDialog, 'addFinishedListener', 1, jm_fn_3)
FileJDialog.initComponents = =>
  self.jFileChooser1 = JFileChooser.new()
  self\setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE)
  jm_fn_4 = ->
    java_outer_self = self
    o = ActionListener.new and ActionListener.new() or setmetatable({}, {__index: ActionListener})
    o.actionPerformed = (evt) =>
      (self.jFileChooser1ActionPerformed and self or java_outer_self)\jFileChooser1ActionPerformed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
    java_overload(o, 'actionPerformed', 1, jm_fn_5)
    return o
  self.jFileChooser1\addActionListener((jm_fn_4)())
  layout = GroupLayout.new(self\getContentPane())
  self\getContentPane()\setLayout(layout)
  layout\setHorizontalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(require('org.jdesktop.layout.GroupLayout').TRAILING, layout\createSequentialGroup()\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)\add(self.jFileChooser1, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addContainerGap()))
  layout\setVerticalGroup(layout\createParallelGroup(require('org.jdesktop.layout.GroupLayout').LEADING)\add(layout\createSequentialGroup()\addContainerGap()\add(self.jFileChooser1, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE, 357, require('org.jdesktop.layout.GroupLayout').PREFERRED_SIZE)\addContainerGap(require('org.jdesktop.layout.GroupLayout').DEFAULT_SIZE, require('java.lang.Short').MAX_VALUE)))
  self\pack()
  return
java_overload(FileJDialog, 'initComponents', 0)
FileJDialog.jFileChooser1ActionPerformed = (evt) =>
  self.logUtil\putF(require('allbinary_java').to_string('Starting Action Command: ') .. require('allbinary_java').to_string(evt\getActionCommand()), self, 'ActionPerformed')
  files = self\getJFileChooser1()\getSelectedFiles()
  if rawequal(evt\getActionCommand(), self\getJFileChooser1().CANCEL_SELECTION)
    self\setVisible(false)
  if rawequal(evt\getActionCommand(), self\getJFileChooser1().APPROVE_SELECTION)
    if (not rawequal(files, nil)) and (files.n or (#files)) > 0
      self.finishedListenerInterface\onFiles(files)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(FileJDialog, 'jFileChooser1ActionPerformed', 1, jm_fn_6)
FileJDialog.main = (args) ->
  jm_fn_7 = ->
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      FileJDialog.new(JFrame.new(), true)\setVisible(true)
      return
    java_overload(o, 'run', 0)
    return o
  EventQueue.invokeLater((jm_fn_7)())
  return
FileJDialog.getJFileChooser1 = =>
  return self.jFileChooser1
java_overload(FileJDialog, 'getJFileChooser1', 0)
FileJDialog.setJFileChooser1 = (jFileChooser1) =>
  self.jFileChooser1 = jFileChooser1
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JFileChooser'))
  java_overload(FileJDialog, 'setJFileChooser1', 1, jm_fn_8)
return FileJDialog

