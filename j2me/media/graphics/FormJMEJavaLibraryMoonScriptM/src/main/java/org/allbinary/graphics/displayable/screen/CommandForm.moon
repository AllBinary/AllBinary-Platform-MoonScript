-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2002 AllBinary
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
-- package org.allbinary.graphics.displayable.screen
CommandForm = {}
package.loaded['org.allbinary.graphics.displayable.screen.CommandForm'] = CommandForm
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Form = require('javax.microedition.lcdui.Form')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
Processor = java_lazy('org.allbinary.canvas.Processor')
MenuListener = java_lazy('org.allbinary.game.displayable.canvas.MenuListener')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MyCommandInterface = java_lazy('org.allbinary.graphics.displayable.command.MyCommandInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABStack = java_lazy('org.allbinary.util.ABStack')
ScreenRepaintProcessorFactory = java_lazy('org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
CommandForm.__index = CommandForm
CommandForm.className = 'CommandForm'
CommandForm.javaClassName = 'org.allbinary.graphics.displayable.screen.CommandForm'
setmetatable(CommandForm, {__index: Form})
CommandForm.java_implements = ' MyCommandInterface MenuListener '
CommandForm.java_interfaces = ->
  return {MyCommandInterface, MenuListener}
CommandForm._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.repaintProcessor = ScreenRepaintProcessorFactory.getInstance()\create(self)
  if self.commandStack == nil
    self.commandStack = nil
  return
CommandForm.getNullCommandForm = ->
  if rawequal(CommandForm.NULL_COMMAND_FORM, NullUtil.getInstance().NULL_OBJECT)
    CommandForm.NULL_COMMAND_FORM = CommandForm.new(NullCommandListener.NULL_COMMAND_LISTENER, StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
  return CommandForm.NULL_COMMAND_FORM
CommandForm._jinit = (self, commandListener, formTitle, backgrounBasicColor, foregroundBasicColor) ->
  java_super_init(Form, self, formTitle)
  CommandForm._init_fields(self)
  self.commandStack = StdUtil.getInstance()\createStack()
  jm_fn_3 = ->
    self.repaintProcessor\process()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
  return self
CommandForm.new = (...) ->
  self = setmetatable({}, CommandForm)
  CommandForm._jinit(self, ...)
  return self
CommandForm.initCommands = (cmdListener) =>
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(CommandForm, 'initCommands', 1, jm_fn_4)
CommandForm.open = =>
  self.logUtil\putF(self.commonStrings.START, self, 'open')
  return
java_overload(CommandForm, 'open', 0)
CommandForm.close = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CLOSE)
  return
java_overload(CommandForm, 'close', 0)
CommandForm.update = =>
  self.repaintProcessor\process()
  return
java_overload(CommandForm, 'update', 0)
CommandForm.getSourceId = =>
  return 0
java_overload(CommandForm, 'getSourceId', 0)
CommandForm.addCommand = (command) =>
  self.commandStack\push(command)
  java_super(Form, 'addCommand', 1)(self, command)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command'))
  java_overload(CommandForm, 'addCommand', 1, jm_fn_5)
CommandForm.removeAllCommands = =>
  size = self.commandStack\size()
  for index = 0, size - 1
    java_super(Form, 'removeCommand', 1)(self, self.commandStack\pop())
  return
java_overload(CommandForm, 'removeAllCommands', 0)
CommandForm.NULL_COMMAND_FORM = NullUtil.getInstance().NULL_OBJECT
return CommandForm

