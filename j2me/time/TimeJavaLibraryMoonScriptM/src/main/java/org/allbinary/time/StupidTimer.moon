-- Generated Code Do Not Modify
-- package org.allbinary.time
StupidTimer = {}
package.loaded['org.allbinary.time.StupidTimer'] = StupidTimer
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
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
StupidTimer.__index = StupidTimer
StupidTimer.className = 'StupidTimer'
StupidTimer.javaClassName = 'org.allbinary.time.StupidTimer'
StupidTimer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.nullUtil = NullUtil.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  return
StupidTimer._jinit = (self) ->
  StupidTimer._init_fields(self)
  return self
StupidTimer.new = ->
  return StupidTimer._jinit(setmetatable({}, StupidTimer))
StupidTimer.visitBool = (visitorInterface) =>
  result = visitorInterface\visit(self.nullUtil.NULL_OBJECT)
  result2 = result
  return result2
StupidTimer.visit = (visitorInterface, timeDelayHelper) =>
  tookTooLong = false
  WAITING_FOR = 'Waiting for: '
  PreLogUtil.put(tostring(StringMaker.new()\append(WAITING_FOR)\append(StringUtil.getInstance()\toString(visitorInterface))), self, self.commonStrings.VISIT)
  index = 0
  while self\visitBool(visitorInterface)
    if rawequal(math.fmod(index, 10), 0)
      PreLogUtil.put(tostring(StringMaker.new()\append(WAITING_FOR)\appendint(index)), self, self.commonStrings.VISIT)
    index = index + 1
    do
      self.threadObjectUtil\waitObjectFor(self, 1800)
    if timeDelayHelper\isTimeTNT()
      tookTooLong = true
      break
  if tookTooLong
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.VISIT, require('java.lang.Exception').new(tostring(StringMaker.new()\append('Took Too Long: ')\append(StringUtil.getInstance()\toString(visitorInterface)))))
  else
    PreLogUtil.put(tostring(timeDelayHelper), self, self.commonStrings.VISIT)
  return
StupidTimer.stopWaiting = =>
  do
    self.threadObjectUtil\notifyObject(self)
  return
return StupidTimer

