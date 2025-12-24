-- =============================================
-- Script to Add Edit Log Role to AspNetRoles
-- This makes Edit Log accessible via role-based menu system
-- =============================================

-- Step 1: Check if EditLog role already exists
SELECT * FROM AspNetRoles WHERE Name LIKE '%EditLog%' OR RControllerName = 'ImportGateIn' AND RMenuIndex = 'EditLog'

-- Step 2: Create/Update the role for Edit Log
-- Option A: If role doesn't exist, create it first (you may need to create via UI or use IdentityManager)
-- Option B: Update existing role if it exists

-- Update existing role OR create new one
-- Note: If the role doesn't exist, you need to create it first using the Roles management UI
-- Then run this update statement

UPDATE AspNetRoles
SET 
    RMenuType = 'Edit Log',
    RControllerName = 'ImportGateIn',
    RMenuIndex = 'EditLog',
    RMenuGroupId = NULL,  -- NULL means it's a standalone menu item (not in a dropdown group)
    RMenuGroupOrder = NULL
WHERE Name LIKE '%EditLog%' 
   OR (RControllerName = 'ImportGateIn' AND RMenuIndex = 'EditLog')

-- If no role exists, you need to create it first. Use this as a template:
-- INSERT INTO AspNetRoles (Id, Name, RMenuType, RControllerName, RMenuIndex, RMenuGroupId, RMenuGroupOrder)
-- VALUES (NEWID(), 'ImportGateInEditLog', 'Edit Log', 'ImportGateIn', 'EditLog', NULL, NULL)

-- Step 3: Verify the role was created/updated
SELECT 
    Id,
    Name,
    RMenuType,
    RControllerName,
    RMenuIndex,
    RMenuGroupId,
    RMenuGroupOrder
FROM AspNetRoles 
WHERE Name LIKE '%EditLog%' 
   OR (RControllerName = 'ImportGateIn' AND RMenuIndex = 'EditLog')

-- Step 4: Assign the role to groups that should have access
-- Example: Assign to Admin group (GroupId = 17) or SuperAdmin group (GroupId = 1)
-- You can do this via the Groups management UI, or use the ApplicationRoleGroups table

-- To assign to a specific group, you would need to:
-- 1. Get the RoleId from AspNetRoles
-- 2. Get the GroupId from Groups table
-- 3. Insert into ApplicationRoleGroups table

-- Example (replace RoleId and GroupId with actual values):
/*
DECLARE @RoleId NVARCHAR(128)
DECLARE @GroupId INT

SELECT @RoleId = Id FROM AspNetRoles WHERE Name LIKE '%EditLog%'
SELECT @GroupId = Id FROM Groups WHERE Name = 'Admin' -- or 'SuperAdmin', etc.

-- Check if already assigned
IF NOT EXISTS (SELECT 1 FROM ApplicationRoleGroups WHERE RoleId = @RoleId AND GroupId = @GroupId)
BEGIN
    INSERT INTO ApplicationRoleGroups (RoleId, GroupId)
    VALUES (@RoleId, @GroupId)
END
*/

-- Step 5: After assigning roles to groups, users need to log out and log back in
-- The stored procedure pr_USER_MENU_DETAIL_ASSGN will populate MenuRoleMaster table
-- which is used to display menu items in the navbar



