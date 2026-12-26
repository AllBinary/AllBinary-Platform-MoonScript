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
  self.thread_pRunnableCanvas = NullThread.NULL_THREAD
  self.currentThread_pRunnableCanvas = NullThread.NULL_THREAD
  if self.running_pRunnableCanvas == nil
    self.running_pRunnableCanvas = false
  self.loopTimeHelper = TimeDelayHelper.new(NullWaitGameRunnable.getInstance().WAIT)
  self.runnableCanvasRefreshHelper = Processor.getInstance()
  self.commonLabels = CommonLabels.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  self.SET_RUNNING = 'setRunning'
  self.IS_RUNNING_pRunnableCanvas = 'isRunning'
  self.THREAD_pRunnableCanvas = 'Thread: '
  self.NOT_EQUAL_pRunnableCanvas = ' != '
  self.PAUSE_SLEEP_pRunnableCanvas = 'pause sleep'
  self.START_PAUSE_pRunnableCanvas = 'start pause - game thread sleep at: '
  self.END_PAUSE_pRunnableCanvas = 'end pause - game thread sleep at: '
  self.PROCESS_LOOP_SLEEP_pRunnableCanvas = 'processLoopSleep'
  self.pauseWait_pRunnableCanvas = 0
  self.notified_pRunnableCanvas = false
  return
RunnableCanvas._jinit = (self, commandListener, childNameList, hasParam) ->
  java_super_init(MyCanvas, self, CommonStrings.getInstance().UNKNOWN, childNameList)
  RunnableCanvas._init_fields(self)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('RunnableCanvas delay: ')\appendint(self.loopTimeHelper.delay)), self, self.commonStrings.CONSTRUCTOR)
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
  java_overload(RunnableCanvas, 'initCommands', 1, jm_fn_3, 'ClassOrInterfaceType:CommandListener')
RunnableCanvas.isMainCanvas = =>
  if not rawequal(self\getCustomCommandListener(), nil)
    return true
  else
    return false
  return
java_overload(RunnableCanvas, 'isMainCanvas', 0, nil, '')
RunnableCanvas.setThread = (thread) =>
  self.thread_pRunnableCanvas = thread
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Thread'))
  java_overload(RunnableCanvas, 'setThread', 1, jm_fn_4, 'ClassOrInterfaceType:Thread')
RunnableCanvas.setRunning = (running) =>
  self.running_pRunnableCanvas = running
  if not (self.running_pRunnableCanvas)
    self.thread_pRunnableCanvas = NullThread.NULL_THREAD
    do
      self.threadObjectUtil\notifyObject(self)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.IS_RUNNING_pRunnableCanvas)\appendboolean(self.running_pRunnableCanvas)), self, self.SET_RUNNING)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(RunnableCanvas, 'setRunning', 1, jm_fn_5, 'BOOLEAN:')
RunnableCanvas.isRunning = =>
  if rawequal(self.thread_pRunnableCanvas, self.currentThread_pRunnableCanvas)
    return self.running_pRunnableCanvas
  else
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.THREAD_pRunnableCanvas)
    if not rawequal(self.thread_pRunnableCanvas, nil)
      stringBuffer\append(require('allbinary_java').to_string(self.thread_pRunnableCanvas))
    stringBuffer\append(self.NOT_EQUAL_pRunnableCanvas)
    if not rawequal(self.currentThread_pRunnableCanvas, nil)
      stringBuffer\append(StringUtil.getInstance()\toString(self.currentThread_pRunnableCanvas))
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.IS_RUNNING_pRunnableCanvas)
    return false
  return
java_overload(RunnableCanvas, 'isRunning', 0, nil, '')
RunnableCanvas.getLoopTimeHelperP = =>
  return self.loopTimeHelper
java_overload(RunnableCanvas, 'getLoopTimeHelperP', 0, nil, '')
RunnableCanvas.setWait = (wait) =>
  self.loopTimeHelper.delay = wait
  self.pauseWait_pRunnableCanvas = wait * 3
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('setWait - delay: ')\appendint(self.loopTimeHelper.delay)), self, self.commonStrings.CONSTRUCTOR)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'setWait', 1, jm_fn_6, 'INT:')
RunnableCanvas.getWait = =>
  return self.loopTimeHelper.delay
java_overload(RunnableCanvas, 'getWait', 0, nil, '')
RunnableCanvas.setCurrentThread = =>
  self.currentThread_pRunnableCanvas = require('java.lang.Thread').currentThread()
  return
java_overload(RunnableCanvas, 'setCurrentThread', 0, nil, '')
RunnableCanvas.setCurrentThreadFake = =>
  self.currentThread_pRunnableCanvas = self.thread_pRunnableCanvas
  return
java_overload(RunnableCanvas, 'setCurrentThreadFake', 0, nil, '')
RunnableCanvas.showNotify = =>
  jm_fn_7 = ->
    self\stopWaiting()
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'showNotify', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(RunnableCanvas, 'showNotify', 0, nil, '')
RunnableCanvas.stopWaiting = =>
  self.notified_pRunnableCanvas = true
  do
    self.threadObjectUtil\notifyObject(self)
  self\repaint()
  return
java_overload(RunnableCanvas, 'stopWaiting', 0, nil, '')
RunnableCanvas.waitOnNotify = (wait) =>
  if not (self.notified_pRunnableCanvas)
    if wait > 0
      self.threadObjectUtil\waitObjectFor(self, wait)
    else
      self.threadObjectUtil\waitObject(self)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'waitOnNotify', 1, jm_fn_8, 'LONG:')
RunnableCanvas.processSleep = =>
  require('java.lang.Thread').sleep(self.pauseWait_pRunnableCanvas)
  return
java_overload(RunnableCanvas, 'processSleep', 0, nil, '')
RunnableCanvas.isPausable = =>
  return false
java_overload(RunnableCanvas, 'isPausable', 0, nil, '')
RunnableCanvas.processGameSleep = (sleep) =>
  require('java.lang.Thread').sleep(sleep)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RunnableCanvas, 'processGameSleep', 1, jm_fn_9, 'LONG:')
RunnableCanvas.processLoopSleep = =>
  require('java.lang.Thread').yieldIfDue()
  self.runnableCanvasRefreshHelper\process()
  if self\isPaused()
    stringMaker = StringMaker.new()
    if self\isRunning() and (not (self\isSingleThread()))
      stringMaker\delete(0, stringMaker\length())
      currentTimeMillis = self.systemWrapper\currentTimeMillis()
      self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.START_PAUSE_pRunnableCanvas)\appendlong(currentTimeMillis)\append(self.PAUSE_SLEEP_pRunnableCanvas)\appendlong(self.pauseWait_pRunnableCanvas)), self, self.PROCESS_LOOP_SLEEP_pRunnableCanvas)
      while self\isPaused() and self\isRunning() and (not (self\isSingleThread()))
        self\processSleep()
        if not (self\isPausable())
          stringMaker\delete(0, stringMaker\length())
          self.logUtil\putF(require('allbinary_java').to_string(stringMaker\append(self.END_PAUSE_pRunnableCanvas)\appendlong(currentTimeMillis)), self, self.PROCESS_LOOP_SLEEP_pRunnableCanvas)
          return
  elapsedTime = self.loopTimeHelper\getElapsedTNT()
  wait = self.loopTimeHelper.delay
  if elapsedTime > wait
    elapsedTime = wait
  else
    self\processGameSleep(wait - elapsedTime)
  return
java_overload(RunnableCanvas, 'processLoopSleep', 0, nil, '')
RunnableCanvas.isSingleThread = =>
  return false
java_overload(RunnableCanvas, 'isSingleThread', 0, nil, '')
RunnableCanvas.run = =>
  self\setCurrentThread()
  return
java_overload(RunnableCanvas, 'run', 0, nil, '')
RunnableCanvas.end2 = =>
  return
java_overload(RunnableCanvas, 'end2', 0, nil, '')
RunnableCanvas.getType = =>
  return -(1)
java_overload(RunnableCanvas, 'getType', 0, nil, '')
return RunnableCanvas

