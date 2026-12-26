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
-- package org.allbinary.logic.io.file.directory
SubDirectory = {}
package.loaded['org.allbinary.logic.io.file.directory.SubDirectory'] = SubDirectory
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
FileFilter = java_lazy('java.io.FileFilter')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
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
SubDirectory.__index = SubDirectory
SubDirectory.className = 'SubDirectory'
SubDirectory.javaClassName = 'org.allbinary.logic.io.file.directory.SubDirectory'
SubDirectory._init_fields = =>
  self.directory_pSubDirectory = Directory.getInstance()
  return
SubDirectory.getInstance = ->
  return SubDirectory.instance_f
SubDirectory._jinit = (self) ->
  SubDirectory._init_fields(self)
  return self
SubDirectory.new = (...) ->
  self = setmetatable({}, SubDirectory)
  SubDirectory._jinit(self, ...)
  return self
SubDirectory.search_j2_1 = (fileFilter, file) =>
  return self.directory_pSubDirectory\search(fileFilter, file, true)
SubDirectory.search_j1 = (file) =>
  return self.directory_pSubDirectory\search(file, true)
SubDirectory.search_j2_2 = (searchValue, file) =>
  return self.directory_pSubDirectory\search(searchValue, file, true)
SubDirectory.search_j2_3 = (level, file) =>
  return self.directory_pSubDirectory\search(level, file, true)
SubDirectory.search = (...) =>
  count = select('#', ...)
  if count == 2
    return self\search_j2(...)
  if count == 1
    return self\search_j1(...)
  error('No method search takes ' .. count .. ' arguments')
  return
SubDirectory.search__jdispatcher = SubDirectory.search
SubDirectory.search_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'FileFilter')) and (java_a2 == nil or java_is(java_a2, 'AbFile'))
    return SubDirectory.search_j2_1(self, ...)
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'AbFile'))
    return SubDirectory.search_j2_2(self, ...)
  return SubDirectory.search_j2_3(self, ...)
SubDirectory.toString = (files) ->
  stringBuffer = StringMaker.new()
  NEW_LINE = CommonSeps.getInstance().NEW_LINE
  size = files\size()
  for index = 0, size - 1
    file = files\get(index)
    stringBuffer\append(file\getPath())
    stringBuffer\append(NEW_LINE)
  return require('allbinary_java').to_string(stringBuffer)
SubDirectory.instance_f = SubDirectory.new()
return SubDirectory

