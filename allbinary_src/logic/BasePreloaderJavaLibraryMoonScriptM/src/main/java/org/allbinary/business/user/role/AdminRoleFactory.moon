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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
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
AdminRoleFactory.__index = AdminRoleFactory
AdminRoleFactory.className = 'AdminRoleFactory'
AdminRoleFactory.javaClassName = 'org.allbinary.business.user.role.AdminRoleFactory'
AdminRoleFactory._init_fields = =>
  self.adminRoles = BasicArrayListD.new()
  self.storeAdminRoles = BasicArrayListD.new()
  self.storeManagementRoles = BasicArrayListD.new()
  self.productManagementRoles = BasicArrayListD.new()
  self.reviewManagementRoles = BasicArrayListD.new()
  self.customerManagementRoles = BasicArrayListD.new()
  self.workflowManagementRoles = BasicArrayListD.new()
  self.orderManagementRoles = BasicArrayListD.new()
  self.adjusterManagementRoles = BasicArrayListD.new()
  self.shippingManagementRoles = BasicArrayListD.new()
  self.webManagementRoles = BasicArrayListD.new()
  return
AdminRoleFactory.getInstance = ->
  return AdminRoleFactory.instance_f
AdminRoleFactory._jinit = (self) ->
  AdminRoleFactory._init_fields(self)
  basicUserRoleFactory = BasicUserRoleFactory.getInstance()
  self.adminRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeAdminRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeAdminRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.storeManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.storeManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.storeManagementRoles\add(basicUserRoleFactory.CUSTOMERMANAGER)
  self.storeManagementRoles\add(basicUserRoleFactory.ADJUSTER)
  self.storeManagementRoles\add(basicUserRoleFactory.PRODUCTMANAGER)
  self.storeManagementRoles\add(basicUserRoleFactory.REVIEWER)
  self.storeManagementRoles\add(basicUserRoleFactory.SHIPPING)
  self.productManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.productManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.productManagementRoles\add(basicUserRoleFactory.PRODUCTMANAGER)
  self.reviewManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.reviewManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.reviewManagementRoles\add(basicUserRoleFactory.REVIEWER)
  self.customerManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.customerManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.customerManagementRoles\add(basicUserRoleFactory.CUSTOMERMANAGER)
  self.workflowManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.workflowManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.workflowManagementRoles\add(basicUserRoleFactory.WORKFLOWEDITOR)
  self.orderManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.orderManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.adjusterManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.adjusterManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.adjusterManagementRoles\add(basicUserRoleFactory.ADJUSTER)
  self.shippingManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.shippingManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.shippingManagementRoles\add(basicUserRoleFactory.SHIPPING)
  self.webManagementRoles\add(basicUserRoleFactory.ADMINISTRATOR)
  self.webManagementRoles\add(basicUserRoleFactory.STOREMANAGER)
  self.webManagementRoles\add(basicUserRoleFactory.WEBMANAGER)
  self.webManagementRoles\add(basicUserRoleFactory.WORKFLOWEDITOR)
  self.webManagementRoles\add(basicUserRoleFactory.VIEWEDITOR)
  return self
AdminRoleFactory.new = (...) ->
  self = setmetatable({}, AdminRoleFactory)
  AdminRoleFactory._jinit(self, ...)
  return self
AdminRoleFactory.getProductManagementRoles = =>
  return self.productManagementRoles
AdminRoleFactory.getAdminRoles = =>
  return self.adminRoles
AdminRoleFactory.getStoreAdminRoles = =>
  return self.storeAdminRoles
AdminRoleFactory.getStoreManagementRoles = =>
  return self.storeManagementRoles
AdminRoleFactory.getReviewManagementRoles = =>
  return self.reviewManagementRoles
AdminRoleFactory.getCustomerManagementRoles = =>
  return self.customerManagementRoles
AdminRoleFactory.getWorkflowManagementRoles = =>
  return self.workflowManagementRoles
AdminRoleFactory.getWebManagementRoles = =>
  return self.webManagementRoles
AdminRoleFactory.getShippingManagementRoles = =>
  return self.shippingManagementRoles
AdminRoleFactory.getAdjusterManagementRoles = =>
  return self.adjusterManagementRoles
AdminRoleFactory.getOrderManagementRoles = =>
  return self.orderManagementRoles
AdminRoleFactory.instance_f = AdminRoleFactory.new()
return AdminRoleFactory

