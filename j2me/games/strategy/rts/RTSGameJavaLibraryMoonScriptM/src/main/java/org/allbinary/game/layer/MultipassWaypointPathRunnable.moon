-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
MultipassWaypointPathRunnable = {}
package.loaded['org.allbinary.game.layer.MultipassWaypointPathRunnable'] = MultipassWaypointPathRunnable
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
ARunnable = require('org.allbinary.thread.ARunnable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
MultipassState = java_lazy('org.allbinary.media.graphics.geography.pathfinding.MultipassState')
PathFindingInfo = java_lazy('org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
WaypointPathRunnableBase = require('org.allbinary.game.layer.WaypointPathRunnableBase')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
MultipassWaypointPathRunnable.__index = MultipassWaypointPathRunnable
MultipassWaypointPathRunnable.className = 'MultipassWaypointPathRunnable'
MultipassWaypointPathRunnable.javaClassName = 'org.allbinary.game.layer.MultipassWaypointPathRunnable'
setmetatable(MultipassWaypointPathRunnable, {__index: WaypointPathRunnableBase})
FirstRunnable = {}
FirstRunnable.__index = FirstRunnable
FirstRunnable.className = 'FirstRunnable'
FirstRunnable.javaClassName = 'org.allbinary.game.layer.MultipassWaypointPathRunnable$FirstRunnable'
setmetatable(FirstRunnable, {__index: ARunnable})
MultipassWaypointPathRunnable.FirstRunnable = FirstRunnable
FirstRunnable._init_fields = =>
  if self.multipassWaypointPathRunnable_pFirstRunnable == nil
    self.multipassWaypointPathRunnable_pFirstRunnable = nil
  return
FirstRunnable._jinit = (self, multipassWaypointPathRunnable) ->
  java_super_init(ARunnable, self)
  FirstRunnable._init_fields(self)
  self.multipassWaypointPathRunnable_pFirstRunnable = multipassWaypointPathRunnable
  return self
FirstRunnable.new = (...) ->
  self = setmetatable({}, FirstRunnable)
  FirstRunnable._jinit(self, ...)
  return self
FirstRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, FirstRunnable)
  FirstRunnable._jinit(self, ...)
  return self
FirstRunnable.run = =>
  self.multipassWaypointPathRunnable_pFirstRunnable\processFirstRunnable()
  return
java_overload(FirstRunnable, 'run', 0, nil, '')
SecondRunnable = {}
SecondRunnable.__index = SecondRunnable
SecondRunnable.className = 'SecondRunnable'
SecondRunnable.javaClassName = 'org.allbinary.game.layer.MultipassWaypointPathRunnable$SecondRunnable'
setmetatable(SecondRunnable, {__index: ARunnable})
MultipassWaypointPathRunnable.SecondRunnable = SecondRunnable
SecondRunnable._init_fields = =>
  if self.multipassWaypointPathRunnable_pSecondRunnable == nil
    self.multipassWaypointPathRunnable_pSecondRunnable = nil
  return
SecondRunnable._jinit = (self, multipassWaypointPathRunnable) ->
  java_super_init(ARunnable, self)
  SecondRunnable._init_fields(self)
  self.multipassWaypointPathRunnable_pSecondRunnable = multipassWaypointPathRunnable
  return self
SecondRunnable.new = (...) ->
  self = setmetatable({}, SecondRunnable)
  SecondRunnable._jinit(self, ...)
  return self
SecondRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, SecondRunnable)
  SecondRunnable._jinit(self, ...)
  return self
SecondRunnable.run = =>
  self.multipassWaypointPathRunnable_pSecondRunnable\processSecondRunnable()
  return
java_overload(SecondRunnable, 'run', 0, nil, '')
EndRunnable = {}
EndRunnable.__index = EndRunnable
EndRunnable.className = 'EndRunnable'
EndRunnable.javaClassName = 'org.allbinary.game.layer.MultipassWaypointPathRunnable$EndRunnable'
setmetatable(EndRunnable, {__index: ARunnable})
MultipassWaypointPathRunnable.EndRunnable = EndRunnable
EndRunnable._init_fields = =>
  if self.multipassWaypointPathRunnable_pEndRunnable == nil
    self.multipassWaypointPathRunnable_pEndRunnable = nil
  return
EndRunnable._jinit = (self, multipassWaypointPathRunnable) ->
  java_super_init(ARunnable, self)
  EndRunnable._init_fields(self)
  self.multipassWaypointPathRunnable_pEndRunnable = multipassWaypointPathRunnable
  return self
EndRunnable.new = (...) ->
  self = setmetatable({}, EndRunnable)
  EndRunnable._jinit(self, ...)
  return self
EndRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, EndRunnable)
  EndRunnable._jinit(self, ...)
  return self
EndRunnable.run = =>
  self.multipassWaypointPathRunnable_pEndRunnable\processEndRunnable()
  return
java_overload(EndRunnable, 'run', 0, nil, '')
MultipassWaypointPathRunnable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicArrayListUtil_pMultipassWaypointPathRunnable = BasicArrayListUtil.getInstance()
  self.multipassState_pMultipassWaypointPathRunnable = MultipassState.new()
  self.done_pMultipassWaypointPathRunnable = false
  self.list_pMultipassWaypointPathRunnable = self.basicArrayListUtil_pMultipassWaypointPathRunnable\getImmutableInstance()
  self.pathFindingInfo_pMultipassWaypointPathRunnable = NullUtil.getInstance().NULL_OBJECT
  self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable = FirstRunnable.newEnclosed(self, self)
  self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable = SecondRunnable.newEnclosed(self, self)
  self.END_RUNNABLE_pMultipassWaypointPathRunnable = EndRunnable.newEnclosed(self, self)
  jm_fn_4 = ->
    o = ARunnable.new and ARunnable.new() or setmetatable({}, {__index: ARunnable})
    o.run = =>
      error(require('java.lang.RuntimeException').new(), 0)
      return
    java_overload(o, 'run', 0, nil, '')
    return o
  self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable = (jm_fn_4)()
  self.currentPassRunnable_pMultipassWaypointPathRunnable = self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
  return
MultipassWaypointPathRunnable._jinit = (self) ->
  java_super_init(WaypointPathRunnableBase, self)
  MultipassWaypointPathRunnable._init_fields(self)
  return self
MultipassWaypointPathRunnable.new = (...) ->
  self = setmetatable({}, MultipassWaypointPathRunnable)
  MultipassWaypointPathRunnable._jinit(self, ...)
  return self
MultipassWaypointPathRunnable.setRunning = (isRunning) =>
  self.runningP = isRunning
  if self.runningP
    self\reset()
    self.done_pMultipassWaypointPathRunnable = false
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(MultipassWaypointPathRunnable, 'setRunning', 1, jm_fn_5, 'BOOLEAN:')
MultipassWaypointPathRunnable.run = =>
  logUtil = LogUtil.getInstance()
  jm_fn_6 = ->
    self.currentPassRunnable_pMultipassWaypointPathRunnable\run()
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      self\setRunning(false)
  if not try_ok
    error(try_error, 0)
  return
java_overload(MultipassWaypointPathRunnable, 'run', 0, nil, '')
MultipassWaypointPathRunnable.reset2 = =>
  self.multipassState_pMultipassWaypointPathRunnable.step = 0
  self.multipassState_pMultipassWaypointPathRunnable.iteration = 0
  self.multipassState_pMultipassWaypointPathRunnable.iteration2 = 0
  self.pathFindingInfo_pMultipassWaypointPathRunnable = NullUtil.getInstance().NULL_OBJECT
  return
java_overload(MultipassWaypointPathRunnable, 'reset2', 0, nil, '')
MultipassWaypointPathRunnable.finish = =>
  self\reset2()
  self.currentPassRunnable_pMultipassWaypointPathRunnable = self.ALREADY_ENDED_RUNNABLE_pMultipassWaypointPathRunnable
  self.done_pMultipassWaypointPathRunnable = true
  return
java_overload(MultipassWaypointPathRunnable, 'finish', 0, nil, '')
MultipassWaypointPathRunnable.isDone = =>
  return self.done_pMultipassWaypointPathRunnable
java_overload(MultipassWaypointPathRunnable, 'isDone', 0, nil, '')
MultipassWaypointPathRunnable.reset = =>
  self\reset2()
  self.currentPassRunnable_pMultipassWaypointPathRunnable = self.FIRST_RUNNABLE_pMultipassWaypointPathRunnable
  self.done_pMultipassWaypointPathRunnable = false
  return
java_overload(MultipassWaypointPathRunnable, 'reset', 0, nil, '')
MultipassWaypointPathRunnable.processFirstRunnable = =>
  jm_fn_7 = ->
    self.pathFindingLayer\getWaypointRunnableLogHelper()\start(self.pathFindingLayer)
    self\reset2()
    geographicMapCellPosition = self.pathFindingLayer\getCurrentGeographicMapCellPosition()
    if rawequal(geographicMapCellPosition, nil)
      error(require('java.lang.Exception').new('Should never be running here'), 0)
    self.pathFindingInfo_pMultipassWaypointPathRunnable = self.targetPathFindingLayer\getWaypointBehavior()\getWaypoint()\getPathFindingInfo(geographicMapCellPosition)
    localPathFindingInfo = self.pathFindingInfo_pMultipassWaypointPathRunnable
    self.list_pMultipassWaypointPathRunnable = self.targetPathFindingLayer\getWaypointBehavior()\getWaypoint()\getPathsList(geographicMapCellPosition, localPathFindingInfo, self.multipassState_pMultipassWaypointPathRunnable)
    if not rawequal(self.list_pMultipassWaypointPathRunnable, self.basicArrayListUtil_pMultipassWaypointPathRunnable\getImmutableInstance())
      self.END_RUNNABLE_pMultipassWaypointPathRunnable\run()
    else
      self.currentPassRunnable_pMultipassWaypointPathRunnable = self.SECOND_RUNNABLE_pMultipassWaypointPathRunnable
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      self\setRunning(false)
      self\finish()
  if not try_ok
    error(try_error, 0)
  return
java_overload(MultipassWaypointPathRunnable, 'processFirstRunnable', 0, nil, '')
MultipassWaypointPathRunnable.processSecondRunnable = =>
  jm_fn_8 = ->
    geographicMapCellPosition = self.pathFindingLayer\getCurrentGeographicMapCellPosition()
    localPathFindingInfo = self.pathFindingInfo_pMultipassWaypointPathRunnable
    self.list_pMultipassWaypointPathRunnable = self.targetPathFindingLayer\getWaypointBehavior()\getWaypoint()\getPathsList(geographicMapCellPosition, localPathFindingInfo, self.multipassState_pMultipassWaypointPathRunnable)
    if not rawequal(self.list_pMultipassWaypointPathRunnable, self.basicArrayListUtil_pMultipassWaypointPathRunnable\getImmutableInstance())
      self.END_RUNNABLE_pMultipassWaypointPathRunnable\run()
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      self\setRunning(false)
      self\finish()
  if not try_ok
    error(try_error, 0)
  return
java_overload(MultipassWaypointPathRunnable, 'processSecondRunnable', 0, nil, '')
MultipassWaypointPathRunnable.processEndRunnable = =>
  jm_fn_9 = ->
    waypointBehavior = self.pathFindingLayer\getWaypointBehavior()
    waypointBehavior\setWaypointPathsList(self.list_pMultipassWaypointPathRunnable)
    self.pathFindingLayer\getWaypointRunnableLogHelper()\end_(self.pathFindingLayer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
      self\setRunning(false)
  if not try_ok
    error(try_error, 0)
  self\finish()
  return
java_overload(MultipassWaypointPathRunnable, 'processEndRunnable', 0, nil, '')
return MultipassWaypointPathRunnable

