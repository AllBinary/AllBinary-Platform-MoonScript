-- Generated Code Do Not Modify
-- package org.allbinary.time
StupidTimer = {}
package.loaded['org.allbinary.time.StupidTimer'] = StupidTimer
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
StupidTimer.__index = StupidTimer
StupidTimer.className = 'StupidTimer'
StupidTimer.javaClassName = 'org.allbinary.time.StupidTimer'
StupidTimer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.nullUtil = NullUtil.getInstance()
  self.threadObjectUtil_pStupidTimer = ThreadObjectUtil.getInstance()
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
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(WAITING_FOR)\append(StringUtil.getInstance()\toString(visitorInterface))), self, self.commonStrings.VISIT)
  index = 0
  while self\visitBool(visitorInterface)
    if rawequal(java_fmod(index, 10), 0)
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(WAITING_FOR)\appendint(index)), self, self.commonStrings.VISIT)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    do
      self.threadObjectUtil_pStupidTimer\waitObjectFor(self, 1800)
    if timeDelayHelper\isTimeTNT()
      tookTooLong = true
      break
  if tookTooLong
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.VISIT, require('java.lang.Exception').new(require('allbinary_java').to_string(StringMaker.new()\append('Took Too Long: ')\append(StringUtil.getInstance()\toString(visitorInterface)))))
  else
    PreLogUtil.put(require('allbinary_java').to_string(timeDelayHelper), self, self.commonStrings.VISIT)
  return
StupidTimer.stopWaiting = =>
  do
    self.threadObjectUtil_pStupidTimer\notifyObject(self)
  return
return StupidTimer

