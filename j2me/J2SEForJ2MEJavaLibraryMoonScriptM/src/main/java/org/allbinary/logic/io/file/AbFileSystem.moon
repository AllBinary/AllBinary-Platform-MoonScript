-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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
-- package org.allbinary.logic.io.file
AbFileSystem = {}
package.loaded['org.allbinary.logic.io.file.AbFileSystem'] = AbFileSystem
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
File = java_lazy('java.io.File')
FileInputStream = java_lazy('java.io.FileInputStream')
InputStream = java_lazy('java.io.InputStream')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
AbFileSystem.__index = AbFileSystem
AbFileSystem.className = 'AbFileSystem'
AbFileSystem.javaClassName = 'org.allbinary.logic.io.file.AbFileSystem'
AbFileSystem._init_fields = =>
  self.logUtil_pAbFileSystem = LogUtil.getInstance()
  self.commonStrings_pAbFileSystem = CommonStrings.getInstance()
  return
AbFileSystem._jinit = (self) ->
  AbFileSystem._init_fields(self)
  return self
AbFileSystem.new = ->
  return AbFileSystem._jinit(setmetatable({}, AbFileSystem))
AbFileSystem.getInstance = ->
  return AbFileSystem.instance_f
AbFileSystem.isDirectoryOrFile = (path) =>
  file = File.new(path)
  return file\isDirectory() or file\isFile()
AbFileSystem.isDirectory = (path) =>
  return File.new(path)\isDirectory()
AbFileSystem.getFilesAsStringArrayForPath = (currentDirPath) =>
  file = File.new(currentDirPath)
  if file\exists()
    return file\list()
  else
    return StringUtil.getInstance()\getArrayInstance()
  return
AbFileSystem.readAsString_j1 = (fileName) =>
  bytes = java_typed_array('B', java_new_array(0, 1000000))
  return self\readAsString(fileName, bytes)
AbFileSystem.readAsString_j2 = (fileName, bytes) =>
  closeable = NullUtil.getInstance().NULL_OBJECT
  jm_fn_3 = ->
    idFile = FileInputStream.new(fileName)
    closeable = idFile
    size = idFile\read(bytes)
    if size > 0
      do
        jm_fn_4 = (value) ->
          parts = {}
          for index = 1, value.n or (#value)
            parts[index] = string.char(value[index] & 0xFF)
          return table.concat(parts)
        return '__jreturn', (jm_fn_4)(bytes, 0, size)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_5 = (e) ->
        self.logUtil_pAbFileSystem\put(self.commonStrings_pAbFileSystem.EXCEPTION, self, 'readAsString', e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
  do
    self\close(closeable)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return StringUtil.getInstance().EMPTY_STRING
AbFileSystem.readAsString = (...) =>
  count = select('#', ...)
  if count == 1
    return self\readAsString_j1(...)
  if count == 2
    return self\readAsString_j2(...)
  error('No method readAsString takes ' .. count .. ' arguments')
  return
AbFileSystem.readAsString__jdispatcher = AbFileSystem.readAsString
AbFileSystem.close = (closeable) =>
  jm_fn_6 = ->
    if not rawequal(closeable, nil)
      inputStream = (closeable)
      inputStream\close()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil_pAbFileSystem\put(self.commonStrings_pAbFileSystem.EXCEPTION, self, self.commonStrings_pAbFileSystem.CLOSE, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileSystem.main = (args) ->
  isDirectory = AbFileSystem.getInstance()\isDirectory('c:')
  print('isDirectory: ' .. require('allbinary_java').to_string(isDirectory))
  return
AbFileSystem.instance_f = AbFileSystem.new()
return AbFileSystem

