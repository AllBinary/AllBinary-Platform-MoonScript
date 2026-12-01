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
StoreFrontUsersStatistics.__index = StoreFrontUsersStatistics
StoreFrontUsersStatistics.className = 'StoreFrontUsersStatistics'
StoreFrontUsersStatistics.javaClassName = 'org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics'
StoreFrontUsersStatistics.java_implements = ' StoreFrontUsersStatisticsInterface '
StoreFrontUsersStatistics.java_interfaces = ->
  return {StoreFrontUsersStatisticsInterface}
StoreFrontUsersStatistics._init_fields = =>
  if self.totalNumberOfUsers == nil
    self.totalNumberOfUsers = nil
  if self.totalUsersByRoleHashMap == nil
    self.totalUsersByRoleHashMap = nil
  return
StoreFrontUsersStatistics._jinit = (self, storeFrontInterface) ->
  StoreFrontUsersStatistics._init_fields(self)
  self.totalUsersByRoleHashMap = StdUtil.getInstance()\createHashMap()
  userEntityInterface = UserEntityFactory.getInstance()
  userVector = userEntityInterface\getCustomers()
  self.totalNumberOfUsers = userVector\size()
  size = userVector\size()
  for index = 0, size - 1
    userInterface = userVector\get(index)
    nextUserRole = userInterface\getRole()
    currentNumberOfUsersForRole = self\getNewTotal(nextUserRole)
    self.totalUsersByRoleHashMap\put(nextUserRole, currentNumberOfUsersForRole)
  return self
StoreFrontUsersStatistics.new = (...) ->
  self = setmetatable({}, StoreFrontUsersStatistics)
  StoreFrontUsersStatistics._jinit(self, ...)
  return self
StoreFrontUsersStatistics.getNewTotal = (userRole) =>
  numberOfUsersForRoleLong = self.totalUsersByRoleHashMap\get(userRole)
  if rawequal(numberOfUsersForRoleLong, nil)
    numberOfUsersForRoleLong = 0
  return require('allbinary_java').number_value(numberOfUsersForRoleLong, 'longValue') + 1
StoreFrontUsersStatistics.getNumberOfUsers = =>
  return self.totalNumberOfUsers
StoreFrontUsersStatistics.getNumberOfUsersByRole = (role) =>
  totalForRole = self.totalUsersByRoleHashMap\get(role)
  return totalForRole
StoreFrontUsersStatistics.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(StoreFrontUsersStatisticsData.getInstance().NUMBEROFUSERS, tostring(self\getNumberOfUsers()))
  setOfUserRoles = self.totalUsersByRoleHashMap\keySet()
  nextUserRole = nil
  userRoleArray = setOfUserRoles\toArray()
  size = (userRoleArray.n or (#userRoleArray))
  for index = 0, size - 1
    nextUserRole = userRoleArray[index + 1]
    totalForRole = self.totalUsersByRoleHashMap\get(nextUserRole)
    hashMap\put(tostring(nextUserRole), tostring(totalForRole))
  return hashMap
StoreFrontUsersStatistics.toVector = =>
  return nil
StoreFrontUsersStatistics.getKey = =>
  return nil
return StoreFrontUsersStatistics

