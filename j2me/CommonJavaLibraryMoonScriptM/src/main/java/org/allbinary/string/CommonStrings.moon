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
-- package org.allbinary.string
CommonStrings = {}
package.loaded['org.allbinary.string.CommonStrings'] = CommonStrings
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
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
CommonStrings.__index = CommonStrings
CommonStrings.className = 'CommonStrings'
CommonStrings.javaClassName = 'org.allbinary.string.CommonStrings'
CommonStrings._init_fields = =>
  self.EMPTY = 'Empty'
  self.CREATE_IMAGE = 'createImage'
  self.PLEASE_WAIT = 'Please Wait'
  self.PLEASE_WAIT_FOR_SERVER = 'Please Wait Getting Data From Server...'
  self.PERIODS = '...'
  self.LOADING = 'Loading...'
  self.CONSTRUCTOR = 'Constructor'
  self.START = 'Start'
  self.END = 'End'
  self.EXCEPTION = 'Exception'
  self.EXCEPTION_LABEL = 'Exception: '
  self.CLEANUP = 'cleanup'
  self.INIT = 'init'
  self.CLOSE = 'close'
  self.UP = 'up'
  self.DOWN = 'down'
  self.LEFT = 'left'
  self.RIGHT = 'right'
  self.DIRECTION_NAME = {self.DOWN, self.LEFT, self.RIGHT, self.UP}
  self.CREATE = 'Create'
  self.REMOVE = 'Remove'
  self.UPDATE = 'Update'
  self.DELETE = 'Delete'
  self.delete = 'delete'
  self.LOAD = 'load'
  self.SAVE = 'save'
  self.ADD = 'Add'
  self.DROP = 'Drop'
  self.INSERT = 'Insert'
  self.VISIT = 'visit'
  self.START_METHOD_NAME = self.START
  self.END_METHOD_NAME = 'end'
  self.GET = 'get'
  self.PROCESS = 'process'
  self.GET_INSTANCE = 'getInstance'
  self.GET_LIST = 'getList'
  self.RUN = 'run'
  self.START_RUNNABLE = 'Start Runnable'
  self.RUNNING = 'Running'
  self.END_RUNNABLE = 'End Runnable'
  self.DISABLE = 'disable'
  self.ENABLE = 'enable'
  self.SUCCESS = 'Command Success'
  self.FAILURE = 'Command Failed'
  self.NOT_IMPLEMENTED = 'Not Implemented'
  self.UNKNOWN = 'Unknown'
  self.ON_EVENT = 'onEvent'
  self.IS_VALID = 'isValid'
  self.TOSTRING = 'toString'
  self.ADD_LISTENER = 'addListener'
  self.REMOVE_LISTENER = 'removeListener'
  self.SIZE = 'size'
  return
CommonStrings._jinit = (self) ->
  CommonStrings._init_fields(self)
  return self
CommonStrings.new = ->
  return CommonStrings._jinit(setmetatable({}, CommonStrings))
CommonStrings.getInstance = ->
  return CommonStrings.instance_f
CommonStrings.instance_f = CommonStrings.new()
return CommonStrings

