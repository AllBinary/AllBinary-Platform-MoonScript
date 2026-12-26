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
  self.SET_DISPLAY_pAllBinaryMidlet = 'setDisplay'
  self.SETTING__pAllBinaryMidlet = 'Setting: '
  self._DISPLAY__pAllBinaryMidlet = ' Display: '
  self.SETTING_NO_TITLE_pAllBinaryMidlet = 'Setting: No Title, Display: '
  self.hashtable_pAllBinaryMidlet = StdUtil.getInstance()\createHashtable()
  if self.midletDestroyed_pAllBinaryMidlet == nil
    self.midletDestroyed_pAllBinaryMidlet = false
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
    if rawequal(title, nil)
      title = StringUtil.getInstance().EMPTY_STRING
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.SETTING__pAllBinaryMidlet)\append(title)\append(self._DISPLAY__pAllBinaryMidlet)\append(StringUtil.getInstance()\toString(newDisplay))), self, self.SET_DISPLAY_pAllBinaryMidlet)
  display = self\getDisplay()
  display\setCurrent(newDisplay)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Displayable'))
  java_overload(AllBinaryMidlet, 'setDisplay', 1, jm_fn_3, 'ClassOrInterfaceType:Displayable')
AllBinaryMidlet.getDisplay = =>
  return Display.getDisplay(self)
java_overload(AllBinaryMidlet, 'getDisplay', 0, nil, '')
AllBinaryMidlet.getCurrentDisplayable = =>
  return Display.getDisplay(self)\getCurrent()
java_overload(AllBinaryMidlet, 'getCurrentDisplayable', 0, nil, '')
AllBinaryMidlet.setDestroyed = (destroyed) =>
  self.midletDestroyed_pAllBinaryMidlet = destroyed
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryMidlet, 'setDestroyed', 1, jm_fn_4, 'BOOLEAN:')
AllBinaryMidlet.isDestroyed = =>
  return self.midletDestroyed_pAllBinaryMidlet
java_overload(AllBinaryMidlet, 'isDestroyed', 0, nil, '')
AllBinaryMidlet.startApp = =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
java_overload(AllBinaryMidlet, 'startApp', 0, nil, '')
AllBinaryMidlet.pauseApp = =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
java_overload(AllBinaryMidlet, 'pauseApp', 0, nil, '')
AllBinaryMidlet.destroyAppInRunnable = (unconditional, isProgress) =>
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'boolean' and type(java_a2) == 'boolean'
  java_overload(AllBinaryMidlet, 'destroyAppInRunnable', 2, jm_fn_5, 'BOOLEAN:,BOOLEAN:')
AllBinaryMidlet.destroyApp = (unconditional) =>
  METHOD_NAME = 'AllBinaryMidlet::destroyApp'
  jm_fn_6 = ->
    self.logUtil\putF(self.commonStrings.START, self, METHOD_NAME)
    PreLogUtil.put(Memory.getInfo(), self, METHOD_NAME)
    self\setDestroyed(true)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryMidlet, 'destroyApp', 1, jm_fn_7, 'BOOLEAN:')
AllBinaryMidlet.setStartStateHashtable = (hashtable) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(hashtable))), self, 'setStartStateHashtable')
  self.hashtable_pAllBinaryMidlet = hashtable
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(AllBinaryMidlet, 'setStartStateHashtable', 1, jm_fn_8, 'ClassOrInterfaceType:ABHashtable')
AllBinaryMidlet.getStartStateHashtable = =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(self.hashtable_pAllBinaryMidlet))), self, 'getStartStateHashtable')
  return self.hashtable_pAllBinaryMidlet
java_overload(AllBinaryMidlet, 'getStartStateHashtable', 0, nil, '')
AllBinaryMidlet.getCurrentStateHashtable = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getStateHashtable')
  return StdUtil.getInstance().NULL_TABLE
java_overload(AllBinaryMidlet, 'getCurrentStateHashtable', 0, nil, '')
AllBinaryMidlet.commandAction = (command, displayable) =>
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command')) and (java_a2 == nil or java_is(java_a2, 'Displayable'))
  java_overload(AllBinaryMidlet, 'commandAction', 2, jm_fn_9, 'ClassOrInterfaceType:Command,ClassOrInterfaceType:Displayable')
AllBinaryMidlet.NULL_ALLBINARY_MIDLET = NullUtil.getInstance().NULL_OBJECT
return AllBinaryMidlet

