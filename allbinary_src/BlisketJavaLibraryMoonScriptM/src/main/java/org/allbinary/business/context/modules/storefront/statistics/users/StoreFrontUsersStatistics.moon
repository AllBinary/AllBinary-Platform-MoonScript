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
-- package org.allbinary.business.context.modules.storefront.statistics.users
StoreFrontUsersStatistics = {}
package.loaded['org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics'] = StoreFrontUsersStatistics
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
UserEntityInterface = java_lazy('org.allbinary.data.tables.user.UserEntityInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StoreFrontUsersStatisticsInterface = require('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface')
StoreFrontUsersStatisticsData = java_lazy('org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData')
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
StoreFrontUsersStatistics.__index = StoreFrontUsersStatistics
StoreFrontUsersStatistics.className = 'StoreFrontUsersStatistics'
StoreFrontUsersStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics'
StoreFrontUsersStatistics.java_implements = ' StoreFrontUsersStatisticsInterface '
StoreFrontUsersStatistics.java_interfaces = ->
  return {StoreFrontUsersStatisticsInterface}
StoreFrontUsersStatistics._init_fields = =>
  if self.totalNumberOfUsers_pStoreFrontUsersStatistics == nil
    self.totalNumberOfUsers_pStoreFrontUsersStatistics = nil
  if self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics == nil
    self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics = nil
  return
StoreFrontUsersStatistics._jinit = (self, storeFrontInterface) ->
  StoreFrontUsersStatistics._init_fields(self)
  self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics = StdUtil.getInstance()\createHashMap()
  userEntityInterface = UserEntityFactory.getInstance()
  userVector = userEntityInterface\getCustomers()
  self.totalNumberOfUsers_pStoreFrontUsersStatistics = userVector\size()
  size = userVector\size()
  for index = 0, size - 1
    userInterface = userVector\get(index)
    nextUserRole = userInterface\getRole()
    currentNumberOfUsersForRole = self\getNewTotal(nextUserRole)
    self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics\put(nextUserRole, currentNumberOfUsersForRole)
  return self
StoreFrontUsersStatistics.new = (...) ->
  self = setmetatable({}, StoreFrontUsersStatistics)
  StoreFrontUsersStatistics._jinit(self, ...)
  return self
StoreFrontUsersStatistics.getNewTotal = (userRole) =>
  numberOfUsersForRoleLong = self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics\get(userRole)
  if rawequal(numberOfUsersForRoleLong, nil)
    numberOfUsersForRoleLong = 0
  return require('allbinary_java').number_value(numberOfUsersForRoleLong, 'longValue') + 1
StoreFrontUsersStatistics.getNumberOfUsers = =>
  return self.totalNumberOfUsers_pStoreFrontUsersStatistics
StoreFrontUsersStatistics.getNumberOfUsersByRole = (role) =>
  totalForRole = self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics\get(role)
  return totalForRole
StoreFrontUsersStatistics.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(StoreFrontUsersStatisticsData.getInstance().NUMBEROFUSERS, require('allbinary_java').to_string(self\getNumberOfUsers()))
  setOfUserRoles = self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics\keySet()
  nextUserRole = nil
  userRoleArray = setOfUserRoles\toArray()
  size = (userRoleArray.n or (#userRoleArray))
  for index = 0, size - 1
    nextUserRole = userRoleArray[index + 1]
    totalForRole = self.totalUsersByRoleHashMap_pStoreFrontUsersStatistics\get(nextUserRole)
    hashMap\put(require('allbinary_java').to_string(nextUserRole), require('allbinary_java').to_string(totalForRole))
  return hashMap
StoreFrontUsersStatistics.toVector = =>
  return nil
StoreFrontUsersStatistics.getKey = =>
  return nil
return StoreFrontUsersStatistics

