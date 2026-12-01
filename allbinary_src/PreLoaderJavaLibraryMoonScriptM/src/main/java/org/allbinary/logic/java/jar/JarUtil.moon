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
-- package org.allbinary.logic.java.jar
JarUtil = {}
package.loaded['org.allbinary.logic.java.jar.JarUtil'] = JarUtil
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
IOException = java_lazy('java.io.IOException')
URL = java_lazy('java.net.URL')
URLConnection = java_lazy('java.net.URLConnection')
JarEntry = java_lazy('java.util.jar.JarEntry')
JarInputStream = java_lazy('java.util.jar.JarInputStream')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
JarUtil.__index = JarUtil
JarUtil.className = 'JarUtil'
JarUtil.javaClassName = 'org.allbinary.logic.java.jar.JarUtil'
JarUtil._init_fields = =>
  if self.jarURL == nil
    self.jarURL = nil
  return
JarUtil._jinit = (self, jarURL) ->
  JarUtil._init_fields(self)
  self.jarURL = jarURL
  return self
JarUtil.new = (...) ->
  self = setmetatable({}, JarUtil)
  JarUtil._jinit(self, ...)
  return self
JarUtil.show = =>
  cache = java_typed_array('B', java_new_array(0, 1024))
  jm_fn_3 = ->
    conn = self.jarURL\openConnection()
    jis = JarInputStream.new(conn\getInputStream())
    while true
      entry = jis\getNextJarEntry()
      if not rawequal(entry, nil)
        if not (entry\isDirectory())
          offset = 0
          i = 0
          jm_fn_4 = ->
            i = jis\read(cache, offset, (cache.n or (#cache)) - offset)
            return i
          while not rawequal(((jm_fn_4)()), -1)
            offset = offset + (i)
            if offset >= (cache.n or (#cache))
              newcache = java_typed_array('B', java_new_array(0, (cache.n or (#cache)) + 1024))
              table.move(cache, (0) + 1, (0) + ((cache.n or (#cache))), (0) + 1, newcache)
              cache = newcache
          tmp = java_typed_array('B', java_new_array(0, offset))
          table.move(cache, (0) + 1, (0) + (offset), (0) + 1, tmp)
          print(entry\getName())
      else
        break
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    ex = try_error
    if type(ex) != 'table'
      ex = require('java.lang.RuntimeException').new(tostring(ex))
    print(ex)
    print(debug.traceback(tostring(ex)))
  return
JarUtil.main = (args) ->
  JarUtil.new(URL.new('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar'))\show()
  return
return JarUtil

