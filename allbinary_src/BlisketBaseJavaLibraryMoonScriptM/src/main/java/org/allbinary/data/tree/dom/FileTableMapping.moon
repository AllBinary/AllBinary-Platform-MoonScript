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
-- package org.allbinary.data.tree.dom
FileTableMapping = {}
package.loaded['org.allbinary.data.tree.dom.FileTableMapping'] = FileTableMapping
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileData = java_lazy('org.allbinary.logic.io.file.FileData')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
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
FileTableMapping.__index = FileTableMapping
FileTableMapping.className = 'FileTableMapping'
FileTableMapping.javaClassName = 'org.allbinary.data.tree.dom.FileTableMapping'
FileTableMapping.java_implements = ' TableMappingInterface '
FileTableMapping.java_interfaces = ->
  return {TableMappingInterface}
FileTableMapping._init_fields = =>
  if self.file_pFileTableMapping == nil
    self.file_pFileTableMapping = nil
  return
FileTableMapping._jinit = (self, file) ->
  FileTableMapping._init_fields(self)
  self.file_pFileTableMapping = file
  return self
FileTableMapping.new = (...) ->
  self = setmetatable({}, FileTableMapping)
  FileTableMapping._jinit(self, ...)
  return self
FileTableMapping.getKey = =>
  return self.file_pFileTableMapping\getPath()
FileTableMapping.toVector = =>
  filePropertyVector = BasicArrayListD.new()
  filePropertyVector\add(self.file_pFileTableMapping\getAbsolutePath())
  filePropertyVector\add(self.file_pFileTableMapping\getCanonicalPath())
  filePropertyVector\add(self.file_pFileTableMapping\getName())
  filePropertyVector\add(self.file_pFileTableMapping\getParent())
  filePropertyVector\add(self.file_pFileTableMapping\getPath())
  return filePropertyVector
FileTableMapping.toHashMap = =>
  filePropertyHashMap = StdUtil.getInstance()\createHashMap()
  pathData = AbPathData.getInstance()
  pathUtil = PathUtil.getInstance()
  rootFileName = pathData\getNameFromPath(pathUtil\getWithoutExtension(self.file_pFileTableMapping\getPath()))
  fileData = FileData.getInstance()
  filePropertyHashMap\put(fileData.ROOT_NAME, rootFileName)
  filePropertyHashMap\put(fileData.ISFILE, require('allbinary_java').to_string(tostring(self.file_pFileTableMapping\isFile())))
  filePropertyHashMap\put(fileData.ISDIRECTORY, require('allbinary_java').to_string(tostring(self.file_pFileTableMapping\isDirectory())))
  filePropertyHashMap\put(fileData.ISHIDDEN, require('allbinary_java').to_string(tostring(self.file_pFileTableMapping\isHidden())))
  filePropertyHashMap\put(fileData.ISABSOLUTE, require('allbinary_java').to_string(tostring(self.file_pFileTableMapping\isAbsolute())))
  filePropertyHashMap\put(fileData.ABSOLUTE_PATH, self.file_pFileTableMapping\getAbsolutePath())
  filePropertyHashMap\put(fileData.CANONICAL_PATH, self.file_pFileTableMapping\getCanonicalPath())
  filePropertyHashMap\put(fileData.NAME, self.file_pFileTableMapping\getName())
  filePropertyHashMap\put(fileData.PARENT, self.file_pFileTableMapping\getParent())
  filePropertyHashMap\put(fileData.PATH, self.file_pFileTableMapping\getPath())
  return filePropertyHashMap
return FileTableMapping

