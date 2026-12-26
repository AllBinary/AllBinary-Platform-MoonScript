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
-- package org.allbinary.business.user.role
AdminRoleFactory = {}
package.loaded['org.allbinary.business.user.role.AdminRoleFactory'] = AdminRoleFactory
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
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
AdminRoleFactory.__index = AdminRoleFactory
AdminRoleFactory.className = 'AdminRoleFactory'
AdminRoleFactory.javaClassName = 'org.allbinary.business.user.role.AdminRoleFactory'
AdminRoleFactory._init_fields = =>
  self.adminRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.storeAdminRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.storeManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.productManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.reviewManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.customerManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.workflowManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.orderManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.adjusterManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.shippingManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  self.webManagementRoles_pAdminRoleFactory = BasicArrayListD.new()
  return
AdminRoleFactory.getInstance = ->
  return AdminRoleFactory.instance_f
AdminRoleFactory._jinit = (self) ->
  AdminRoleFactory._init_fields(self)
  basicUserRoleFactory = BasicUserRoleFactory.getInstance()
  self.adminRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeAdminRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeAdminRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.CUSTOMERMANAGER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADJUSTER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.PRODUCTMANAGER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.REVIEWER)
  self.storeManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.SHIPPING)
  self.productManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.productManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.productManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.PRODUCTMANAGER)
  self.reviewManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.reviewManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.reviewManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.REVIEWER)
  self.customerManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.customerManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.customerManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.CUSTOMERMANAGER)
  self.workflowManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.workflowManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.workflowManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.WORKFLOWEDITOR)
  self.orderManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.orderManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.adjusterManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.adjusterManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.adjusterManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADJUSTER)
  self.shippingManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.shippingManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.shippingManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.SHIPPING)
  self.webManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.ADMINISTRATOR)
  self.webManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.STOREMANAGER)
  self.webManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.WEBMANAGER)
  self.webManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.WORKFLOWEDITOR)
  self.webManagementRoles_pAdminRoleFactory\add(basicUserRoleFactory.VIEWEDITOR)
  return self
AdminRoleFactory.new = (...) ->
  self = setmetatable({}, AdminRoleFactory)
  AdminRoleFactory._jinit(self, ...)
  return self
AdminRoleFactory.getProductManagementRoles = =>
  return self.productManagementRoles_pAdminRoleFactory
AdminRoleFactory.getAdminRoles = =>
  return self.adminRoles_pAdminRoleFactory
AdminRoleFactory.getStoreAdminRoles = =>
  return self.storeAdminRoles_pAdminRoleFactory
AdminRoleFactory.getStoreManagementRoles = =>
  return self.storeManagementRoles_pAdminRoleFactory
AdminRoleFactory.getReviewManagementRoles = =>
  return self.reviewManagementRoles_pAdminRoleFactory
AdminRoleFactory.getCustomerManagementRoles = =>
  return self.customerManagementRoles_pAdminRoleFactory
AdminRoleFactory.getWorkflowManagementRoles = =>
  return self.workflowManagementRoles_pAdminRoleFactory
AdminRoleFactory.getWebManagementRoles = =>
  return self.webManagementRoles_pAdminRoleFactory
AdminRoleFactory.getShippingManagementRoles = =>
  return self.shippingManagementRoles_pAdminRoleFactory
AdminRoleFactory.getAdjusterManagementRoles = =>
  return self.adjusterManagementRoles_pAdminRoleFactory
AdminRoleFactory.getOrderManagementRoles = =>
  return self.orderManagementRoles_pAdminRoleFactory
AdminRoleFactory.instance_f = AdminRoleFactory.new()
return AdminRoleFactory

