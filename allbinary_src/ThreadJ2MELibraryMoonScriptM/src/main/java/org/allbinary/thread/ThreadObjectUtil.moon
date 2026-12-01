-- Generated Code Do Not Modify
-- package org.allbinary.thread
ThreadObjectUtil = {}
package.loaded['org.allbinary.thread.ThreadObjectUtil'] = ThreadObjectUtil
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
TsUtil = java_lazy('org.allbinary.TsUtil')
NullPriorityRunnable = java_lazy('org.allbinary.thread.NullPriorityRunnable')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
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
ThreadObjectUtil.__index = ThreadObjectUtil
ThreadObjectUtil.className = 'ThreadObjectUtil'
ThreadObjectUtil.javaClassName = 'org.allbinary.thread.ThreadObjectUtil'
ThreadObjectUtil._init_fields = =>
  self.NULL_PRIORITY_RUNNABLE = NullPriorityRunnable.new()
  return
ThreadObjectUtil._jinit = (self) ->
  ThreadObjectUtil._init_fields(self)
  return self
ThreadObjectUtil.new = ->
  return ThreadObjectUtil._jinit(setmetatable({}, ThreadObjectUtil))
ThreadObjectUtil.getInstance = ->
  return ThreadObjectUtil.instance_f
ThreadObjectUtil.notifyObject = (anyType) =>
  require('java.lang.Thread').signal(anyType)
  return
ThreadObjectUtil.waitObject = (anyType) =>
  require('java.lang.Thread').waitOn(anyType)
  return
ThreadObjectUtil.waitObjectFor = (anyType, delay) =>
  TsUtil.getInstance()\waitFor(anyType, delay)
  return
ThreadObjectUtil.processThread = (runnable) =>
  thread = require('java.lang.Thread').new(runnable)
  thread\start()
  return
ThreadObjectUtil.instance_f = ThreadObjectUtil.new()
return ThreadObjectUtil

