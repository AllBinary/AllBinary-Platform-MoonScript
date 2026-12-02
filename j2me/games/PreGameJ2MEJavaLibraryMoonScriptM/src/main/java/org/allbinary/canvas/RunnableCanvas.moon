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
-- package org.allbinary.canvas
RunnableCanvas = {}
package.loaded['org.allbinary.canvas.RunnableCanvas'] = RunnableCanvas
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
TsUtil = java_lazy('org.allbinary.TsUtil')
NullWaitGameRunnable = java_lazy('org.allbinary.game.displayable.canvas.NullWaitGameRunnable')
MyCanvas = require('org.allbinary.graphics.displayable.MyCanvas')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
NullThread = java_lazy('org.allbinary.thread.NullThread')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Processor = java_lazy('org.allbinary.canvas.Processor')
RunnableCanvasRefreshHelper = java_lazy('org.allbinary.canvas.RunnableCanvasRefreshHelper')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
RunnableCanvas.__index = RunnableCanvas
RunnableCanvas.className = 'RunnableCanvas'
RunnableCanvas.javaClassName = 'org.allbinary.canvas.RunnableCanvas'
setmetatable(RunnableCanvas, {__index: MyCanvas})
RunnableCanvas.java_implements = ' RunnableInterface '
RunnableCanvas.java_interfaces = ->
  return {RunnableInterface}
RunnableCanvas._init_fields = =>
  self.nullUtil = NullUtil.getInstance()
  self.stdUtil = StdUtil.getInstance()
  self.systemWrapper = ABSystemWrapper.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.thread = NullThread.NULL_THREAD
  self.currentThread = NullThread.NULL_THREAD
  if self.running == nil
    self.running = false
  self.loopTimeHelper = TimeDelayHelper.new(NullWaitGameRunnable.getInstance().WAIT)
  self.runnableCanvasRefreshHelper = Processor.getInstance()
  self.commonLabels = CommonLabels.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  self.SET_RUNNING = 'setRunning'
  self.IS_RUNNING = 'isRunning'
  self.THREAD = 'Thread: '
  self.NOT_EQUAL = ' != '
  self.PAUSE_SLEEP = 'pause sleep'
  self.START_PAUSE = 'start pause - game thread sleep at: '
  self.END_PAUSE = 'end pause - game thread sleep at: '
  self.PROCESS_LOOP_SLEEP = 'processLoopSleep'
  self.pauseWait = 0
  self.notified = false
  return
RunnableCanvas._jinit = (self, commandListener, childNameList, hasParam) ->
  java_super_init(MyCanvas, self, CommonStrings.getInstance().UNKNOWN, childNameList)
  RunnableCanvas._init_fields(self)
  self.logUtil\putF(tostring(StringMaker.new()\append('RunnableCanvas delay: ')\appendint(java_int(self.loopTimeHelper.delay))), self, self.commonStrings.CONSTRUCTOR)
  self.runnableCanvasRefreshHelper = RunnableCanvasRefreshHelper.new(self)
  if not rawequal(commandListener, nil)
    self\initCommands(commandListener)
  elseif hasParam
    self.logUtil\putF('commandListener was null', self, 'initCommands')
  return self
RunnableCanvas.new = (...) ->
  self = setmetatable({}, RunnableCanvas)
  RunnableCanvas._jinit(self, ...)
  return self
RunnableCanvas.initCommands = (cmdListener) =>
  self.logUtil\putF(self.commonStrings.NOT_IMPLEMENTED, self, 'initCommands')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(RunnableCanvas, 'initCommands', 1, jm_fn_3)
RunnableCanvas.isMainCanvas = =>
  if not rawequal(self\getCustomCommandListener(), nil)
    return true
  else
    return false
  return
java_overload(RunnableCanvas, 'isMainCanvas', 0)
RunnableCanvas.setThread = (thread) =>
  self.thread = thread
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Thread'))
  java_overload(RunnableCanvas, 'setThread', 1, jm_fn_4)
RunnableCanvas.setRunning = (running) =>
  self.running = running
  if not (self.running)
    self.thread = NullThread.NULL_THREAD
    do
      self.threadObjectUtil\notifyObject(self)
  self.logUtil\putF(tostring(StringMaker.new()\append(self.IS_RUNNING)\appendboolean(self.running)), self, self.SET_RUNNING)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(RunnableCanvas, 'setRunning', 1, jm_fn_5)
RunnableCanvas.isRunning = =>
  if rawequal(self.thread, self.currentThread)
    return self.running
  else
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.THREAD)
    if not rawequal(self.thread, nil)
      stringBuffer\append(tostring(self.thread))
    stringBuffer\append(self.NOT_EQUAL)
    if not rawequal(self.currentThread, nil)
      stringBuffer\append(StringUtil.getInstance()\toString(self.currentThread))
    self.logUtil\putF(tostring(stringBuffer), self, self.IS_RUNNING)
    return false
  return
java_overload(RunnableCanvas, 'isRunning', 0)
RunnableCanvas.getLoopTimeHelperP = =>
  return self.loopTimeHelper
java_overload(RunnableCanvas, 'getLoopTimeHelperP', 0)
RunnableCanvas.setWait = (wait) =>
  self.loopTimeHelper.delay = wait
  self.pauseWait = wait * 3
  self.logUtil\putF(tostring(StringMaker.new()\append('setWait - delay: ')\appendint(java_int(self.loopTimeHelper.delay))), self, self.commonStrings.CONSTRUCTOR)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'setWait', 1, jm_fn_6)
RunnableCanvas.getWait = =>
  return self.loopTimeHelper.delay
java_overload(RunnableCanvas, 'getWait', 0)
RunnableCanvas.setCurrentThread = =>
  self.currentThread = require('java.lang.Thread').currentThread()
  return
java_overload(RunnableCanvas, 'setCurrentThread', 0)
RunnableCanvas.setCurrentThreadFake = =>
  self.currentThread = self.thread
  return
java_overload(RunnableCanvas, 'setCurrentThreadFake', 0)
RunnableCanvas.showNotify = =>
  jm_fn_7 = ->
    self\stopWaiting()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'showNotify', e)
  return
java_overload(RunnableCanvas, 'showNotify', 0)
RunnableCanvas.stopWaiting = =>
  self.notified = true
  do
    self.threadObjectUtil\notifyObject(self)
  self\repaint()
  return
java_overload(RunnableCanvas, 'stopWaiting', 0)
RunnableCanvas.waitOnNotify = (wait) =>
  if not (self.notified)
    if wait > 0
      self.threadObjectUtil\waitObjectFor(self, wait)
    else
      self.threadObjectUtil\waitObject(self)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'waitOnNotify', 1, jm_fn_8)
RunnableCanvas.processSleep = =>
  require('java.lang.Thread').sleep(self.pauseWait)
  return
java_overload(RunnableCanvas, 'processSleep', 0)
RunnableCanvas.isPausable = =>
  return false
java_overload(RunnableCanvas, 'isPausable', 0)
RunnableCanvas.processGameSleep = (sleep) =>
  require('java.lang.Thread').sleep(sleep)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'processGameSleep', 1, jm_fn_9)
RunnableCanvas.processLoopSleep = =>
  require('java.lang.Thread').yieldIfDue()
  self.runnableCanvasRefreshHelper\process()
  if self\isPaused()
    stringMaker = StringMaker.new()
    if self\isRunning() and (not (self\isSingleThread()))
      stringMaker\delete(0, stringMaker\length())
      currentTimeMillis = self.systemWrapper\currentTimeMillis()
      self.logUtil\putF(tostring(stringMaker\append(self.START_PAUSE)\appendlong(currentTimeMillis)\append(self.PAUSE_SLEEP)\appendlong(self.pauseWait)), self, self.PROCESS_LOOP_SLEEP)
      while self\isPaused() and self\isRunning() and (not (self\isSingleThread()))
        self\processSleep()
        if not (self\isPausable())
          stringMaker\delete(0, stringMaker\length())
          self.logUtil\putF(tostring(stringMaker\append(self.END_PAUSE)\appendlong(currentTimeMillis)), self, self.PROCESS_LOOP_SLEEP)
          return
  elapsedTime = self.loopTimeHelper\getElapsedTNT()
  wait = java_int(self.loopTimeHelper.delay)
  if elapsedTime > wait
    elapsedTime = wait
  else
    self\processGameSleep(wait - elapsedTime)
  return
java_overload(RunnableCanvas, 'processLoopSleep', 0)
RunnableCanvas.isSingleThread = =>
  return false
java_overload(RunnableCanvas, 'isSingleThread', 0)
RunnableCanvas.run = =>
  self\setCurrentThread()
  return
java_overload(RunnableCanvas, 'run', 0)
RunnableCanvas.end2 = =>
  return
java_overload(RunnableCanvas, 'end2', 0)
RunnableCanvas.getType = =>
  return -1
java_overload(RunnableCanvas, 'getType', 0)
return RunnableCanvas

