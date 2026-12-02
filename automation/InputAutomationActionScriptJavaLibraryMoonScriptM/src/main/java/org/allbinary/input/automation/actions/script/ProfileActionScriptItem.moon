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
-- package org.allbinary.input.automation.actions.script
ProfileActionScriptItem = {}
package.loaded['org.allbinary.input.automation.actions.script.ProfileActionScriptItem'] = ProfileActionScriptItem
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
ActionEvent = java_lazy('java.awt.event.ActionEvent')
ActionListener = java_lazy('java.awt.event.ActionListener')
JPopupMenu = java_lazy('javax.swing.JPopupMenu')
JMenuItem = java_lazy('javax.swing.JMenuItem')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Node = java_lazy('org.w3c.dom.Node')
ProfileActionScriptItemInterface = require('org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
ProfileActionScriptItem.__index = ProfileActionScriptItem
ProfileActionScriptItem.className = 'ProfileActionScriptItem'
ProfileActionScriptItem.javaClassName = 'org.allbinary.input.automation.actions.script.ProfileActionScriptItem'
setmetatable(ProfileActionScriptItem, {__index: DefaultMutableTreeNode})
ProfileActionScriptItem.java_implements = ' ProfileActionScriptItemInterface ActionListener '
ProfileActionScriptItem.java_interfaces = ->
  return {ProfileActionScriptItemInterface, ActionListener}
ProfileActionScriptItem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.jPopupMenu == nil
    self.jPopupMenu = nil
  return
ProfileActionScriptItem._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return ProfileActionScriptItem._new2(self, ...)
  elseif count == 1
    return ProfileActionScriptItem._new1(self, ...)
  error('No constructor of ProfileActionScriptItem takes ' .. count .. ' arguments')
  return
ProfileActionScriptItem.new = (...) ->
  self = setmetatable({}, ProfileActionScriptItem)
  ProfileActionScriptItem._jinit(self, ...)
  return self
ProfileActionScriptItem._new2 = (self, label, node) ->
  java_super_init(DefaultMutableTreeNode, self, label)
  ProfileActionScriptItem._init_fields(self)
  self\init()
  self.logUtil\putF(require('allbinary_java').to_string('Label: ') .. require('allbinary_java').to_string(label), self, self.commonStrings.CONSTRUCTOR)
  return self
ProfileActionScriptItem._new1 = (self, label) ->
  java_super_init(DefaultMutableTreeNode, self, label)
  ProfileActionScriptItem._init_fields(self)
  self\init()
  self.logUtil\putF(require('allbinary_java').to_string('Label: ') .. require('allbinary_java').to_string(label), self, self.commonStrings.CONSTRUCTOR)
  return self
ProfileActionScriptItem.init = =>
  self\setJPopupMenu(JPopupMenu.new())
  jMenuItemEdit = JMenuItem.new(ProfileActionScriptItem.EDIT)
  jMenuItemDelete = JMenuItem.new(ProfileActionScriptItem.DELETE)
  jMenuItemEdit\addActionListener(self)
  jMenuItemDelete\addActionListener(self)
  self\getJPopupMenu()\add(jMenuItemEdit)
  self\getJPopupMenu()\add(jMenuItemDelete)
  return
java_overload(ProfileActionScriptItem, 'init', 0)
ProfileActionScriptItem.process = (frame) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or math.type(java_a1) == 'integer')
  java_overload(ProfileActionScriptItem, 'process', 1, jm_fn_4)
ProfileActionScriptItem.getJPopupMenu = =>
  return self.jPopupMenu
java_overload(ProfileActionScriptItem, 'getJPopupMenu', 0)
ProfileActionScriptItem.showDialog = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(ProfileActionScriptItem, 'showDialog', 0)
ProfileActionScriptItem.actionPerformed = (actionEvent) =>
  if rawequal(actionEvent\getActionCommand()\compareTo(ProfileActionScriptItem.EDIT), 0)
    self\showDialog()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ActionEvent'))
  java_overload(ProfileActionScriptItem, 'actionPerformed', 1, jm_fn_5)
ProfileActionScriptItem.setJPopupMenu = (jPopupMenu) =>
  self.jPopupMenu = jPopupMenu
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'JPopupMenu'))
  java_overload(ProfileActionScriptItem, 'setJPopupMenu', 1, jm_fn_6)
ProfileActionScriptItem.EDIT = 'Edit'
ProfileActionScriptItem.DELETE = 'Delete'
ProfileActionScriptItem.NEW_CONDITION = 'New Condition'
ProfileActionScriptItem.NEW_INPUT = 'New Input'
ProfileActionScriptItem.NEW_OUTPUT = 'New Output'
ProfileActionScriptItem.NEW_COLOR_AT = 'Color At'
ProfileActionScriptItem.NEW_TIME_INTERVAL = 'Time Interval'
ProfileActionScriptItem.NEW_ALWAYS = 'Always On/Off'
ProfileActionScriptItem.NEW_KEY_INPUT = 'Key'
ProfileActionScriptItem.NEW_MOUSE_INPUT = 'Mouse'
ProfileActionScriptItem.NEW_JOYSTICK_INPUT = 'Joystick'
ProfileActionScriptItem.NEW_IMAGE_OUTPUT = 'Image'
return ProfileActionScriptItem

