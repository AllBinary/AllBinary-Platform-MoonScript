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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
NullRunnable = java_lazy('org.allbinary.thread.NullRunnable')
PooledThread = java_lazy('org.allbinary.thread.PooledThread')
PriorityRunnable = java_lazy('org.allbinary.thread.PriorityRunnable')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
ThreadPoolStrings = java_lazy('org.allbinary.thread.ThreadPoolStrings')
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
ThreadPool.__index = ThreadPool
ThreadPool.className = 'ThreadPool'
ThreadPool.javaClassName = 'org.allbinary.thread.ThreadPool'
ThreadPool._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.NULL_RUNNABLE = NullRunnable.getInstance()
  self.threadPoolStrings = ThreadPoolStrings.getInstance()
  self.threadObjectUtil = ThreadObjectUtil.getInstance()
  if self.poolName_pThreadPool == nil
    self.poolName_pThreadPool = nil
  if self.priority_pThreadPool == nil
    self.priority_pThreadPool = 0
  self.isAlive_pThreadPool = false
  self.taskQueue_pThreadPool = BasicArrayListUtil.getInstance()\getImmutableInstance()
  if self.threadID_pThreadPool == nil
    self.threadID_pThreadPool = 0
  if self.numThreads_pThreadPool == nil
    self.numThreads_pThreadPool = 0
  if self.runningTask == nil
    self.runningTask = false
  return
ThreadPool._jinit = (self, poolName, numThreads, priority) ->
  ThreadPool._init_fields(self)
  self.poolName_pThreadPool = poolName
  self.priority_pThreadPool = priority
  self.numThreads_pThreadPool = numThreads
  return self
ThreadPool.new = (...) ->
  self = setmetatable({}, ThreadPool)
  ThreadPool._jinit(self, ...)
  return self
ThreadPool.init = =>
  if not (self.isAlive_pThreadPool)
    self.isAlive_pThreadPool = true
    self.taskQueue_pThreadPool = BasicArrayListD.new()
    pooledThread = nil
    for i = 0, self.numThreads_pThreadPool - 1
      pooledThread = PooledThread.new(self)
      pooledThread\setPriority(self.priority_pThreadPool)
      pooledThread\start()
  return
ThreadPool.runAPriorityTask = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
ThreadPool.runTaskWithPriority = (task) =>
  do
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
      require('java.lang.Thread').signal(self)
  return
ThreadPool.runTask = (task) =>
  do
    if not (self.isAlive_pThreadPool)
      self\init()
    if not rawequal(task, nil)
      self.taskQueue_pThreadPool\add(task)
      require('java.lang.Thread').signal(self)
  return
ThreadPool.getTask = =>
  do
    while rawequal(self.taskQueue_pThreadPool\size(), 0)
      if not (self.isAlive_pThreadPool)
        return self.NULL_RUNNABLE
      require('java.lang.Thread').waitOn(self)
    runnable = self.taskQueue_pThreadPool\removeAt(0)
    return runnable
  return
ThreadPool.clear = =>
  do
    if self.isAlive_pThreadPool
      self.taskQueue_pThreadPool\clear()
  return
ThreadPool.close = =>
  do
    if self.isAlive_pThreadPool
      self.isAlive_pThreadPool = false
      self.taskQueue_pThreadPool\clear()
  return
ThreadPool.join = =>
  do
    self.isAlive_pThreadPool = false
    self.taskQueue_pThreadPool\clear()
    require('java.lang.Thread').signal(self, true)
  return
ThreadPool.isBusy = =>
  if not (self.isAlive_pThreadPool)
    return false
  if self.taskQueue_pThreadPool\size() > 0
    return true
  if self.runningTask
    return true
  return false
ThreadPool.threadStarted = =>
  return
ThreadPool.threadStopped = =>
  if rawequal(self.numThreads_pThreadPool, 1)
    self.isAlive_pThreadPool = false
    self.taskQueue_pThreadPool\clear()
  return
ThreadPool.startTask = (task) =>
  return
ThreadPool.completedTask = (task) =>
  return
ThreadPool.createName = =>
  jm_fn_4 = ->
    java_v = self.threadID_pThreadPool
    self.threadID_pThreadPool = (((java_v + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    return java_v
  return require('allbinary_java').to_string(StringMaker.new()\append(self.poolName_pThreadPool)\append(ThreadPool.ROOT_NAME)\appendint((jm_fn_4)()))
ThreadPool.ROOT_NAME = '-PooledThread-'
ThreadPool.NORMAL_PRIORITY = require('java.lang.Thread').NORM_PRIORITY
return ThreadPool

