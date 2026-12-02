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
-- package org.allbinary.game.displayable.canvas
NullGameCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.NullGameCanvas'] = NullGameCanvas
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
BasicBuildGameInitializerFactory = java_lazy('org.allbinary.game.init.BasicBuildGameInitializerFactory')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
NoHighScoresFactory = java_lazy('org.allbinary.game.score.NoHighScoresFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AllBinaryGameCanvas = require('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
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
NullGameCanvas.__index = NullGameCanvas
NullGameCanvas.className = 'NullGameCanvas'
NullGameCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.NullGameCanvas'
setmetatable(NullGameCanvas, {__index: AllBinaryGameCanvas})
NullGameCanvas._init_fields = =>
  self.runningNull = true
  return
NullGameCanvas.createNull = ->
  jm_fn_4 = ->
    do
      return '__jreturn', NullGameCanvas.new(AllBinaryGameLayerManager.getNullInstance())
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    LogUtil.getInstance()\put(CommonStrings.getInstance().EXCEPTION, 'NullGameCanvas', CommonStrings.getInstance().GET_INSTANCE, e)
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
NullGameCanvas.getInstance = ->
  if rawequal(NullGameCanvas.instance_f, NullUtil.getInstance().NULL_OBJECT)
    NullGameCanvas.instance_f = NullGameCanvas.createNull()
  return NullGameCanvas.instance_f
NullGameCanvas.createCanvas = (gameLayerManager) ->
  nullGameCanvas = NullGameCanvas.new(gameLayerManager)
  nullGameCanvas\setInitialized(true)
  nullGameCanvas\setTitle(NullGameCanvas.NO_GAME)
  return nullGameCanvas
NullGameCanvas._jinit = (self, gameLayerManager) ->
  java_super_init(AllBinaryGameCanvas, self, NullCommandListener.NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory.getInstance(), BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, false)
  NullGameCanvas._init_fields(self)
  java_super(AllBinaryGameCanvas, 'setWait', 1)(self, 1200)
  return self
NullGameCanvas.new = (...) ->
  self = setmetatable({}, NullGameCanvas)
  NullGameCanvas._jinit(self, ...)
  return self
NullGameCanvas.isGameOver = =>
  return false
java_overload(NullGameCanvas, 'isGameOver', 0)
NullGameCanvas.setRunning = (running) =>
  self.runningNull = running
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(NullGameCanvas, 'setRunning', 1, jm_fn_5)
NullGameCanvas.isRunning = =>
  return self.runningNull
java_overload(NullGameCanvas, 'isRunning', 0)
NullGameCanvas.pause = =>
  self\setPaused(true)
  return
java_overload(NullGameCanvas, 'pause', 0)
NullGameCanvas.unPause = =>
  self\setPaused(false)
  return
java_overload(NullGameCanvas, 'unPause', 0)
NullGameCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(NullGameCanvas, 'initCommands', 1, jm_fn_6)
NullGameCanvas.buildGameInit = (isProgress) =>
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(NullGameCanvas, 'buildGameInit', 1, jm_fn_7)
NullGameCanvas.draw = (graphics) =>
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(NullGameCanvas, 'draw', 1, jm_fn_8)
NullGameCanvas.run = =>
  jm_fn_9 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
java_overload(NullGameCanvas, 'run', 0)
NullGameCanvas.getType = =>
  return NullGameCanvas.TYPE
java_overload(NullGameCanvas, 'getType', 0)
NullGameCanvas.instance_f = NullUtil.getInstance().NULL_OBJECT
NullGameCanvas.NO_GAME = 'No Background Game'
NullGameCanvas.TYPE = 1
return NullGameCanvas

