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
-- package org.allbinary.thread
ThreadPool = {}
package.loaded['org.allbinary.thread.ThreadPool'] = ThreadPool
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
ThreadPoolStrings = java_lazy('org.allbinary.thread.ThreadPoolStrings')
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
ThreadPool.__index = ThreadPool
ThreadPool.className = 'ThreadPool'
ThreadPool.javaClassName = 'org.allbinary.thread.ThreadPool'
ThreadPool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.NULL_RUNNABLE = NullRunnable.getInstance()
  self.threadPoolStrings = ThreadPoolStrings.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  if self.isAlive_pThreadPool == nil
    self.isAlive_pThreadPool = false
  self.taskQueue_pThreadPool = BasicArrayListD.new()
  if self.numThreads_pThreadPool == nil
    self.numThreads_pThreadPool = 0
  if self.runningTask_pThreadPool == nil
    self.runningTask_pThreadPool = false
  self.currentPriorityRunnable_pThreadPool = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool._jinit = (self, poolName, numThreads, priority) ->
  ThreadPool._init_fields(self)
  return self
ThreadPool.new = (...) ->
  self = setmetatable({}, ThreadPool)
  ThreadPool._jinit(self, ...)
  return self
ThreadPool.runAPriorityTask = =>
  if not (self.currentPriorityRunnable_pThreadPool\isDone())
    self.currentPriorityRunnable_pThreadPool\run()
  else
    runnable = self\getTask()
    if rawequal(runnable, self.NULL_RUNNABLE)
      return
    self.currentPriorityRunnable_pThreadPool = runnable
    if not (rawequal(self.currentPriorityRunnable_pThreadPool, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
      self.currentPriorityRunnable_pThreadPool\reset()
      self.currentPriorityRunnable_pThreadPool\run()
  return
ThreadPool.runATask = =>
  runnable = self\getTask()
  if not rawequal(runnable, nil)
    runnable\run()
  return
ThreadPool.init = =>
  if not (self.isAlive_pThreadPool)
    self.isAlive_pThreadPool = true
    self.taskQueue_pThreadPool = BasicArrayListD.new()
  return
ThreadPool.runTaskWithPriority = (task) =>
  if not (self.isAlive_pThreadPool)
    self\init()
  if not rawequal(task, nil)
    size = self.taskQueue_pThreadPool\size()
    runnable = nil
    lowerPriorityRunnable = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
    for index = 0, size - 1
      runnable = self.taskQueue_pThreadPool\get(index)
      if runnable\getPriority() > task\getPriority()
        lowerPriorityRunnable = runnable
        break
    if rawequal(lowerPriorityRunnable, self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
      self.taskQueue_pThreadPool\add(task)
    else
      index = self.taskQueue_pThreadPool\indexOf(lowerPriorityRunnable)
      self.taskQueue_pThreadPool\addAt(index, task)
  return
ThreadPool.runTask = (task) =>
  if not (self.isAlive_pThreadPool)
    self\init()
  if not rawequal(task, nil)
    self.taskQueue_pThreadPool\add(task)
  return
ThreadPool.getTask = =>
  if self.taskQueue_pThreadPool\isEmpty()
    return self.NULL_RUNNABLE
  return self.taskQueue_pThreadPool\removeAt(0)
ThreadPool.clear = =>
  self.taskQueue_pThreadPool\clear()
  return
ThreadPool.close = =>
  if self.isAlive_pThreadPool
    self.isAlive_pThreadPool = false
    self.taskQueue_pThreadPool\clear()
    self.currentPriorityRunnable_pThreadPool = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.join = =>
  self.isAlive_pThreadPool = false
  self.taskQueue_pThreadPool\clear()
  self.currentPriorityRunnable_pThreadPool = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.isBusy = =>
  if not (self.isAlive_pThreadPool)
    return false
  if self.taskQueue_pThreadPool\size() > 0
    return true
  if self.runningTask_pThreadPool
    return true
  return false
ThreadPool.threadStarted = =>
  return
ThreadPool.threadStopped = =>
  if rawequal(self.numThreads_pThreadPool, 1)
    self.isAlive_pThreadPool = false
    self.taskQueue_pThreadPool\clear()
    self.currentPriorityRunnable_pThreadPool = self.threadObjectUtil.NULL_PRIORITY_RUNNABLE
  return
ThreadPool.startTask = (task) =>
  return
ThreadPool.completedTask = (task) =>
  return
ThreadPool.NORMAL_PRIORITY = 5
return ThreadPool

