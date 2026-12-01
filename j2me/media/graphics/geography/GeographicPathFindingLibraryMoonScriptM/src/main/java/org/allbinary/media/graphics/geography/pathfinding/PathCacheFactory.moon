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
-- package org.allbinary.media.graphics.geography.pathfinding
PathCacheFactory = {}
package.loaded['org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory'] = PathCacheFactory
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
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
PathCacheFactory.__index = PathCacheFactory
PathCacheFactory.className = 'PathCacheFactory'
PathCacheFactory.javaClassName = 'org.allbinary.media.graphics.geography.pathfinding.PathCacheFactory'
PathCacheFactory._init_fields = =>
  self.basicArrayListUtil = BasicArrayListUtil.getInstance()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  return
PathCacheFactory._jinit = (self) ->
  PathCacheFactory._init_fields(self)
  return self
PathCacheFactory.new = (...) ->
  self = setmetatable({}, PathCacheFactory)
  PathCacheFactory._jinit(self, ...)
  return self
PathCacheFactory.getInstance = ->
  return PathCacheFactory.pathFactory
PathCacheFactory.getSize = =>
  return self.hashtable\size()
PathCacheFactory.add = (pathId, list) =>
  self.hashtable\put(pathId, list)
  return
PathCacheFactory.remove = (pathId) =>
  self.hashtable\remove(pathId)
  return
PathCacheFactory.removeAll = =>
  self.hashtable\clear()
  if self.hashtable\size() > 0
    error(require('java.lang.Exception').new('Did not clear'), 0)
  return
PathCacheFactory.getOrCreate = (pathIdInteger) =>
  listCanBeNull = self.hashtable\get(pathIdInteger)
  if rawequal(listCanBeNull, nil)
    listCanBeNull = self.basicArrayListUtil\getImmutableInstance()
  return listCanBeNull
PathCacheFactory.pathFactory = PathCacheFactory.new()
return PathCacheFactory

