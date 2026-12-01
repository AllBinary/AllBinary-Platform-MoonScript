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
UserRoleFactory = {}
package.loaded['org.allbinary.business.user.role.UserRoleFactory'] = UserRoleFactory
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
UserFactory = java_lazy('org.allbinary.business.user.modules.UserFactory')
AdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.AdminUserFactory')
StoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.StoreAdminUserFactory')
CustomerStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.customer.CustomerStoreAdminUserFactory')
OrderStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.order.OrderStoreAdminUserFactory')
AdjustOrderStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.order.adjust.AdjustOrderStoreAdminUserFactory')
ReviewOrderStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.order.review.ReviewOrderStoreAdminUserFactory')
ShipOrderStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.order.ship.ShipOrderStoreAdminUserFactory')
PaymentStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.payment.PaymentStoreAdminUserFactory')
ProductStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.product.ProductStoreAdminUserFactory')
WebStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.web.WebStoreAdminUserFactory')
ViewEditorWebStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.web.view.editor.ViewEditorWebStoreAdminUserFactory')
WizardWebStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.web.wizard.WizardWebStoreAdminUserFactory')
WorkflowEditorWebStoreAdminUserFactory = java_lazy('org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUserFactory')
SubscriberUserFactory = java_lazy('org.allbinary.business.user.modules.customer.subscriber.SubscriberUserFactory')
WholesaleUserFactory = java_lazy('org.allbinary.business.user.modules.customer.wholesale.WholesaleUserFactory')
BasicUserRoleFactory = java_lazy('org.allbinary.business.user.role.BasicUserRoleFactory')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
UserRoleB = java_lazy('org.allbinary.business.user.role.UserRoleB')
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
UserRoleFactory.__index = UserRoleFactory
UserRoleFactory.className = 'UserRoleFactory'
UserRoleFactory.javaClassName = 'org.allbinary.business.user.role.UserRoleFactory'
UserRoleFactory._init_fields = =>
  self.basicUserRoleFactory = BasicUserRoleFactory.getInstance()
  self.INSTALLER = UserRoleB.new(self.basicUserRoleFactory.INSTALLER, nil)
  self.ADMINISTRATOR = UserRoleB.new(self.basicUserRoleFactory.ADMINISTRATOR, AdminUserFactory.new())
  self.CUSTOMER = UserRoleB.new(self.basicUserRoleFactory.CUSTOMER, UserFactory.new())
  self.SUBSCRIBERCUSTOMER = UserRoleB.new(self.basicUserRoleFactory.SUBSCRIBERCUSTOMER, SubscriberUserFactory.new())
  self.WHOLESALECUSTOMER = UserRoleB.new(self.basicUserRoleFactory.WHOLESALECUSTOMER, WholesaleUserFactory.new())
  self.STOREMANAGER = UserRoleB.new(self.basicUserRoleFactory.STOREMANAGER, StoreAdminUserFactory.new())
  self.PRODUCTMANAGER = UserRoleB.new(self.basicUserRoleFactory.PRODUCTMANAGER, ProductStoreAdminUserFactory.new())
  self.CUSTOMERMANAGER = UserRoleB.new(self.basicUserRoleFactory.CUSTOMERMANAGER, CustomerStoreAdminUserFactory.new())
  self.PAYMENTMANAGER = UserRoleB.new(self.basicUserRoleFactory.PAYMENTMANAGER, PaymentStoreAdminUserFactory.new())
  self.ORDERMANAGER = UserRoleB.new(self.basicUserRoleFactory.ORDERMANAGER, OrderStoreAdminUserFactory.new())
  self.WEBMANAGER = UserRoleB.new(self.basicUserRoleFactory.WEBMANAGER, WebStoreAdminUserFactory.new())
  self.REVIEWER = UserRoleB.new(self.basicUserRoleFactory.REVIEWER, ReviewOrderStoreAdminUserFactory.new())
  self.SHIPPING = UserRoleB.new(self.basicUserRoleFactory.SHIPPING, ShipOrderStoreAdminUserFactory.new())
  self.ADJUSTER = UserRoleB.new(self.basicUserRoleFactory.ADJUSTER, AdjustOrderStoreAdminUserFactory.new())
  self.WORKFLOWEDITOR = UserRoleB.new(self.basicUserRoleFactory.WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory.new())
  self.WIZARD = UserRoleB.new(self.basicUserRoleFactory.WIZARD, WizardWebStoreAdminUserFactory.new())
  self.VIEWEDITOR = UserRoleB.new(self.basicUserRoleFactory.VIEWEDITOR, ViewEditorWebStoreAdminUserFactory.new())
  return
UserRoleFactory._jinit = (self) ->
  UserRoleFactory._init_fields(self)
  return self
UserRoleFactory.new = ->
  return UserRoleFactory._jinit(setmetatable({}, UserRoleFactory))
UserRoleFactory.getInstance = ->
  return UserRoleFactory.instance_f
UserRoleFactory.instance_f = UserRoleFactory.new()
return UserRoleFactory

