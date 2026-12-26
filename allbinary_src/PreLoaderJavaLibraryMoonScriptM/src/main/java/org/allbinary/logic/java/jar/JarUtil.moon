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
IOException = java_lazy('java.io.IOException')
URL = java_lazy('java.net.URL')
URLConnection = java_lazy('java.net.URLConnection')
JarEntry = java_lazy('java.util.jar.JarEntry')
JarInputStream = java_lazy('java.util.jar.JarInputStream')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
JarUtil.__index = JarUtil
JarUtil.className = 'JarUtil'
JarUtil.javaClassName = 'org.allbinary.logic.java.jar.JarUtil'
JarUtil._init_fields = =>
  if self.jarURL_pJarUtil == nil
    self.jarURL_pJarUtil = nil
  return
JarUtil._jinit = (self, jarURL) ->
  JarUtil._init_fields(self)
  self.jarURL_pJarUtil = jarURL
  return self
JarUtil.new = (...) ->
  self = setmetatable({}, JarUtil)
  JarUtil._jinit(self, ...)
  return self
JarUtil.show = =>
  cache = java_typed_array('B', java_new_array(0, 1024))
  jm_fn_3 = ->
    conn = self.jarURL_pJarUtil\openConnection()
    jis = JarInputStream.new(conn\getInputStream())
    while true
      entry = jis\getNextJarEntry()
      if not rawequal(entry, nil)
        if not (entry\isDirectory())
          offset = 0
          i = 0
          jm_fn_4 = ->
            java_v = jis\read(cache, offset, ((((cache.n or (#cache)) - offset) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
            i = java_v
            return java_v
          while not rawequal(((jm_fn_4)()), -(1))
            offset = (((offset + (i)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
            if offset >= (cache.n or (#cache))
              newcache = java_typed_array('B', java_new_array(0, ((((cache.n or (#cache)) + 1024) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'IOException')
      try_ok = true
      ex = try_error
      print(ex)
      print(debug.traceback(tostring(ex)))
  if not try_ok
    error(try_error, 0)
  return
JarUtil.main = (args) ->
  JarUtil.new(URL.new('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar'))\show()
  return
return JarUtil

