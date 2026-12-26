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
UserRoleFactory.__index = UserRoleFactory
UserRoleFactory.className = 'UserRoleFactory'
UserRoleFactory.javaClassName = 'org.allbinary.business.user.role.UserRoleFactory'
UserRoleFactory._init_fields = =>
  self.basicUserRoleFactory_pUserRoleFactory = BasicUserRoleFactory.getInstance()
  self.INSTALLER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.INSTALLER, nil)
  self.ADMINISTRATOR = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.ADMINISTRATOR, AdminUserFactory.new())
  self.CUSTOMER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.CUSTOMER, UserFactory.new())
  self.SUBSCRIBERCUSTOMER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.SUBSCRIBERCUSTOMER, SubscriberUserFactory.new())
  self.WHOLESALECUSTOMER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.WHOLESALECUSTOMER, WholesaleUserFactory.new())
  self.STOREMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.STOREMANAGER, StoreAdminUserFactory.new())
  self.PRODUCTMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.PRODUCTMANAGER, ProductStoreAdminUserFactory.new())
  self.CUSTOMERMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.CUSTOMERMANAGER, CustomerStoreAdminUserFactory.new())
  self.PAYMENTMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.PAYMENTMANAGER, PaymentStoreAdminUserFactory.new())
  self.ORDERMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.ORDERMANAGER, OrderStoreAdminUserFactory.new())
  self.WEBMANAGER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.WEBMANAGER, WebStoreAdminUserFactory.new())
  self.REVIEWER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.REVIEWER, ReviewOrderStoreAdminUserFactory.new())
  self.SHIPPING = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.SHIPPING, ShipOrderStoreAdminUserFactory.new())
  self.ADJUSTER = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.ADJUSTER, AdjustOrderStoreAdminUserFactory.new())
  self.WORKFLOWEDITOR = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.WORKFLOWEDITOR, WorkflowEditorWebStoreAdminUserFactory.new())
  self.WIZARD = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.WIZARD, WizardWebStoreAdminUserFactory.new())
  self.VIEWEDITOR = UserRoleB.new(self.basicUserRoleFactory_pUserRoleFactory.VIEWEDITOR, ViewEditorWebStoreAdminUserFactory.new())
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

