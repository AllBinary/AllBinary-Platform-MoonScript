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
-- package org.allbinary.midlet
AllBinaryMidlet = {}
package.loaded['org.allbinary.midlet.AllBinaryMidlet'] = AllBinaryMidlet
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
Display = java_lazy('javax.microedition.lcdui.Display')
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
NullCanvas = java_lazy('javax.microedition.lcdui.NullCanvas')
MIDlet = require('javax.microedition.midlet.MIDlet')
MIDletStateChangeException = java_lazy('javax.microedition.midlet.MIDletStateChangeException')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Memory = java_lazy('org.allbinary.system.Memory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
AllBinaryMidlet.__index = AllBinaryMidlet
AllBinaryMidlet.className = 'AllBinaryMidlet'
AllBinaryMidlet.javaClassName = 'org.allbinary.midlet.AllBinaryMidlet'
setmetatable(AllBinaryMidlet, {__index: MIDlet})
AllBinaryMidlet.java_implements = ' CommandListener '
AllBinaryMidlet.java_interfaces = ->
  return {CommandListener}
AllBinaryMidlet._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.SET_DISPLAY = 'setDisplay'
  self.SETTING_ = 'Setting: '
  self._DISPLAY_ = ' Display: '
  self.SETTING_NO_TITLE = 'Setting: No Title, Display: '
  self.hashtable = StdUtil.getInstance()\createHashtable()
  if self.midletDestroyed == nil
    self.midletDestroyed = false
  return
AllBinaryMidlet.getNullInstance = ->
  if rawequal(AllBinaryMidlet.NULL_ALLBINARY_MIDLET, NullUtil.getInstance().NULL_OBJECT)
    AllBinaryMidlet.NULL_ALLBINARY_MIDLET = AllBinaryMidlet.new()
  return AllBinaryMidlet.NULL_ALLBINARY_MIDLET
AllBinaryMidlet._jinit = (self) ->
  java_super_init(MIDlet, self)
  AllBinaryMidlet._init_fields(self)
  self.logUtil\putF(self.commonStrings.CONSTRUCTOR, self, 'AllBinaryMidlet::AllBinaryMidlet')
  return self
AllBinaryMidlet.new = (...) ->
  self = setmetatable({}, AllBinaryMidlet)
  AllBinaryMidlet._jinit(self, ...)
  return self
AllBinaryMidlet.setDisplay = (newDisplay) =>
  title = StringUtil.getInstance().EMPTY_STRING
  if not rawequal(newDisplay, NullCanvas.NULL_CANVAS)
    title = newDisplay\getTitle()
    self.logUtil\putF(tostring(StringMaker.new()\append(self.SETTING_)\append(title)\append(self._DISPLAY_)\append(StringUtil.getInstance()\toString(newDisplay))), self, self.SET_DISPLAY)
  display = self\getDisplay()
  display\setCurrent(newDisplay)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Displayable'))
  java_overload(AllBinaryMidlet, 'setDisplay', 1, jm_fn_3)
AllBinaryMidlet.getDisplay = =>
  return Display.getDisplay(self)
java_overload(AllBinaryMidlet, 'getDisplay', 0)
AllBinaryMidlet.getCurrentDisplayable = =>
  return Display.getDisplay(self)\getCurrent()
java_overload(AllBinaryMidlet, 'getCurrentDisplayable', 0)
AllBinaryMidlet.setDestroyed = (destroyed) =>
  self.midletDestroyed = destroyed
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryMidlet, 'setDestroyed', 1, jm_fn_4)
AllBinaryMidlet.isDestroyed = =>
  return self.midletDestroyed
java_overload(AllBinaryMidlet, 'isDestroyed', 0)
AllBinaryMidlet.startApp = =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
java_overload(AllBinaryMidlet, 'startApp', 0)
AllBinaryMidlet.pauseApp = =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
java_overload(AllBinaryMidlet, 'pauseApp', 0)
AllBinaryMidlet.destroyAppInRunnable = (unconditional, isProgress) =>
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'boolean' and type(java_a2) == 'boolean'
  java_overload(AllBinaryMidlet, 'destroyAppInRunnable', 2, jm_fn_5)
AllBinaryMidlet.destroyApp = (unconditional) =>
  METHOD_NAME = 'AllBinaryMidlet::destroyApp'
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, METHOD_NAME)
    PreLogUtil.put(Memory.getInfo(), self, METHOD_NAME)
    self\setDestroyed(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, METHOD_NAME, e)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryMidlet, 'destroyApp', 1, jm_fn_7)
AllBinaryMidlet.setStartStateHashtable = (hashtable) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(hashtable))), self, 'setStartStateHashtable')
  self.hashtable = hashtable
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(AllBinaryMidlet, 'setStartStateHashtable', 1, jm_fn_8)
AllBinaryMidlet.getStartStateHashtable = =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(self.hashtable))), self, 'getStartStateHashtable')
  return self.hashtable
java_overload(AllBinaryMidlet, 'getStartStateHashtable', 0)
AllBinaryMidlet.getCurrentStateHashtable = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getStateHashtable')
  return StdUtil.getInstance().NULL_TABLE
java_overload(AllBinaryMidlet, 'getCurrentStateHashtable', 0)
AllBinaryMidlet.commandAction = (command, displayable) =>
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command')) and (java_a2 == nil or java_is(java_a2, 'Displayable'))
  java_overload(AllBinaryMidlet, 'commandAction', 2, jm_fn_9)
AllBinaryMidlet.NULL_ALLBINARY_MIDLET = NullUtil.getInstance().NULL_OBJECT
return AllBinaryMidlet

