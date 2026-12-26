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
-- package org.allbinary.game.identification
GroupFactory = {}
package.loaded['org.allbinary.game.identification.GroupFactory'] = GroupFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Group = java_lazy('org.allbinary.game.identification.Group')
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
GroupFactory.__index = GroupFactory
GroupFactory.className = 'GroupFactory'
GroupFactory.javaClassName = 'org.allbinary.game.identification.GroupFactory'
GroupFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NULL_GROUP_ARRAY = java_new_array(nil, 0)
  self.list_pGroupFactory = BasicArrayListD.new()
  self.index_pGroupFactory = 0
  return
GroupFactory._jinit = (self) ->
  GroupFactory._init_fields(self)
  return self
GroupFactory.new = ->
  return GroupFactory._jinit(setmetatable({}, GroupFactory))
GroupFactory.getInstance = ->
  return GroupFactory.instance_f
GroupFactory.getNextGroup = =>
  group = self.list_pGroupFactory.objectArray[self.index_pGroupFactory + 1]
  self.index_pGroupFactory = (((self.index_pGroupFactory + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return group
GroupFactory.getNextGroupByName = (name) =>
  group = self\getNextGroup()
  group\setName(name)
  return group
GroupFactory.init = (groups, nameArray) =>
  stringMaker = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  TEAM = 'Team '
  self.list_pGroupFactory\clear()
  self.index_pGroupFactory = 0
  size = self.list_pGroupFactory\size()
  name = nil
  while size < groups
    name = stringUtil.EMPTY_STRING
    if size < (nameArray.n or (#nameArray))
      name = nameArray[size + 1]
    else
      stringMaker\delete(0, stringMaker\length())
      name = require('allbinary_java').to_string(stringMaker\append(TEAM)\appendint(size))
    self.list_pGroupFactory\add(Group.new(name, ((((size + 3)) + 0x8000 & 0xFFFF) - 0x8000)))
    size = (((size + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
GroupFactory.instance_f = GroupFactory.new()
return GroupFactory

