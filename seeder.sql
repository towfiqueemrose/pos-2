-- ============================================================
-- POS1 Database Seeder
-- ============================================================

-- Store
INSERT INTO `db_store` (`id`, `store_code`, `store_name`, `mobile`, `email`, `country`, `state`, `city`, `address`, `currency_id`, `status`, `language_id`, `default_account_id`)
VALUES (1, 'ST0001', 'Default Store', '1234567890', 'store@example.com', 'India', 'Karnataka', 'Bangalore', 'Default Address', 1, 1, 1, 1);

-- Roles
INSERT INTO `db_roles` (`id`, `store_id`, `role_name`, `description`, `status`) VALUES
(1, 1, 'Admin', 'Super Administrator', 1),
(2, 1, 'Store Admin', 'Store Administrator', 1);

-- User: admin / admin123 (password = md5('admin123'))
INSERT INTO `db_users` (`id`, `store_id`, `role_id`, `username`, `first_name`, `last_name`, `email`, `password`, `mobile`, `status`, `created_date`)
VALUES (1, 1, 1, 'admin', 'Admin', 'User', 'admin@example.com', MD5('admin123'), '1234567890', 1, CURDATE());

-- Site settings
INSERT INTO `db_sitesettings` (`id`, `site_name`, `version`, `currency_id`, `language_id`) VALUES
(1, 'POS1', '3.1', 1, 1);

-- Default currency
INSERT INTO `db_currency` (`id`, `currency_name`, `currency_code`, `currency_symbol`, `status`) VALUES
(1, 'Indian Rupee', 'INR', '₹', 1);

-- Default account
INSERT INTO `ac_accounts` (`id`, `store_id`, `account_name`, `account_number`, `account_type`, `status`) VALUES
(1, 1, 'Cash', 'CASH-001', 'Cash', 1);

-- Default warehouse
INSERT INTO `db_warehouse` (`id`, `store_id`, `warehouse_name`, `status`) VALUES
(1, 1, 'Main Warehouse', 1);

-- Assign user to warehouse
INSERT INTO `db_userswarehouses` (`user_id`, `warehouse_id`) VALUES (1, 1);

-- Set default warehouse for user
UPDATE `db_users` SET `default_warehouse_id` = 1 WHERE `id` = 1;

-- Permissions (basic set for Admin role)
INSERT INTO `db_permissions` (`store_id`, `role_id`, `permissions`) VALUES
(1, 1, 'dashboard'),
(1, 1, 'users_add'),(1, 1, 'users_edit'),(1, 1, 'users_view'),(1, 1, 'users_delete'),
(1, 1, 'roles_add'),(1, 1, 'roles_edit'),(1, 1, 'roles_view'),(1, 1, 'roles_delete'),
(1, 1, 'items_add'),(1, 1, 'items_edit'),(1, 1, 'items_view'),(1, 1, 'items_delete'),
(1, 1, 'category_add'),(1, 1, 'category_edit'),(1, 1, 'category_view'),(1, 1, 'category_delete'),
(1, 1, 'sales_add'),(1, 1, 'sales_edit'),(1, 1, 'sales_view'),(1, 1, 'sales_delete'),
(1, 1, 'purchase_add'),(1, 1, 'purchase_edit'),(1, 1, 'purchase_view'),(1, 1, 'purchase_delete'),
(1, 1, 'customers_add'),(1, 1, 'customers_edit'),(1, 1, 'customers_view'),(1, 1, 'customers_delete'),
(1, 1, 'suppliers_add'),(1, 1, 'suppliers_edit'),(1, 1, 'suppliers_view'),(1, 1, 'suppliers_delete'),
(1, 1, 'reports_view'),
(1, 1, 'pos'),
(1, 1, 'show_all_users_sales_invoices');
