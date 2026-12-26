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
-- package org.allbinary.business.installer
InitDb = {}
package.loaded['org.allbinary.business.installer.InitDb'] = InitDb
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
Method = java_lazy('java.lang.reflect.Method')
DbConnectionInfo = java_lazy('org.allbinary.business.init.db.DbConnectionInfo')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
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
InitDb.__index = InitDb
InitDb.className = 'InitDb'
InitDb.javaClassName = 'org.allbinary.business.installer.InitDb'
InitDb._init_fields = =>
  if self.anyType_pInitDb == nil
    self.anyType_pInitDb = nil
  self.METHOD_CALL_GET_HOST_NAME_pInitDb = 'getHostName'
  self.METHOD_CALL_ADD_USERS_pInitDb = 'addUsers'
  self.METHOD_CALL_ADD_DATABASES_pInitDb = 'addDatabases'
  self.METHOD_CALL_ADD_TABLES_pInitDb = 'addTables'
  self.METHOD_CALL_TEMP_MAIN_PATH_pInitDb = 'useTemporaryMainPath'
  self.METHOD_CALL_MAIN_PATH_pInitDb = 'useNormalMainPath'
  return
InitDb._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return InitDb._new0(self, ...)
  elseif count == 1
    return InitDb._new1(self, ...)
  error('No constructor of InitDb takes ' .. count .. ' arguments')
  return
InitDb.new = (...) ->
  self = setmetatable({}, InitDb)
  InitDb._jinit(self, ...)
  return self
InitDb._new0 = (self) ->
  InitDb._init_fields(self)
  return self
InitDb._new1 = (self, dbConnectionInfo) ->
  InitDb._init_fields(self)
  return self
InitDb.setHelper = (anyType) =>
  self.anyType_pInitDb = anyType
  return
InitDb.getHelper = =>
  return self.anyType_pInitDb
InitDb.getHostName = =>
  jm_fn_3 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_GET_HOST_NAME_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addUsers = =>
  jm_fn_4 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_USERS_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addDatabases = =>
  jm_fn_5 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_DATABASES_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.addTables = =>
  jm_fn_6 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_ADD_TABLES_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.useTemporaryMainPath = =>
  jm_fn_7 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_TEMP_MAIN_PATH_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InitDb.useNormalMainPath = =>
  jm_fn_8 = ->
    dynamicClass = require('allbinary_java').get_class(self.anyType_pInitDb)
    method = dynamicClass\getMethod(self.METHOD_CALL_MAIN_PATH_pInitDb, nil)
    result = method\invoke(self.anyType_pInitDb, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return InitDb

