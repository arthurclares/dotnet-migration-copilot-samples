# Testing Guide - .NET 9.0 Upgrade

This guide provides comprehensive steps to test the ContosoUniversity application after upgrading from .NET Framework 4.8 to .NET 9.0.

## Prerequisites

Before testing, ensure you have:
- ✅ .NET 9.0 SDK installed (check with `dotnet --version`)
- ✅ SQL Server LocalDB installed
- ✅ Visual Studio Code or Visual Studio 2022

## Quick Start Testing

### 1. Build the Application

```powershell
cd ContosoUniversity
dotnet clean
dotnet restore
dotnet build
```

**Expected Result:** Build succeeds with 0 errors and 0 warnings.

### 2. Verify Database Setup

The application uses SQL Server LocalDB with the connection string in `appsettings.json`:

```json
"DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=ContosoUniversity;Trusted_Connection=True;MultipleActiveResultSets=true"
```

**Test Database Connection:**
```powershell
SqlLocalDB info mssqllocaldb
```

If LocalDB instance doesn't exist, create it:
```powershell
SqlLocalDB create mssqllocaldb
SqlLocalDB start mssqllocaldb
```

### 3. Run the Application

```powershell
$env:ASPNETCORE_ENVIRONMENT = 'Development'
dotnet run
```

**Expected Output:**
```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: https://localhost:5001
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://localhost:5000
info: Microsoft.Hosting.Lifetime[0]
      Application started. Press Ctrl+C to shut down.
```

Open your browser to: **https://localhost:5001** or **http://localhost:5000**

## Functional Testing Checklist

### ✅ Homepage & Navigation

- [ ] **Homepage loads** - Navigate to `http://localhost:5000`
- [ ] **All navigation links work** - Home, About, Students, Courses, Instructors, Departments, Notifications
- [ ] **Bootstrap styling renders correctly** - Check responsive layout
- [ ] **JavaScript files load** - Open browser console, check for errors

### ✅ Students Management

**List Students:**
- [ ] Navigate to Students → Index
- [ ] Verify student list displays
- [ ] Test pagination (if more than 10 records)
- [ ] Test sorting by Name and Enrollment Date
- [ ] Test search functionality

**Create Student:**
- [ ] Click "Create New"
- [ ] Fill in form:
  - Last Name: "TestStudent"
  - First Name: "John"
  - Enrollment Date: Today's date
- [ ] Click "Create"
- [ ] **Verify:** Student appears in list
- [ ] **Check:** Notification service logs creation (check console output)

**Edit Student:**
- [ ] Click "Edit" on a student
- [ ] Modify Last Name to "UpdatedStudent"
- [ ] Click "Save"
- [ ] **Verify:** Changes persist
- [ ] **Check:** Notification logged

**View Details:**
- [ ] Click "Details" on a student
- [ ] **Verify:** All student information displays correctly

**Delete Student:**
- [ ] Click "Delete" on test student
- [ ] Confirm deletion
- [ ] **Verify:** Student removed from list
- [ ] **Check:** Notification logged

### ✅ Courses Management

**List Courses:**
- [ ] Navigate to Courses → Index
- [ ] **Verify:** Courses display with Department information

**Create Course:**
- [ ] Click "Create New"
- [ ] Fill in form:
  - Course ID: 9999
  - Title: "Test Course"
  - Credits: 3
  - Department: Select any
- [ ] **Optional:** Upload teaching material image (JPG/PNG, < 5MB)
- [ ] Click "Create"
- [ ] **Verify:** Course appears in list
- [ ] **Verify:** If image uploaded, check `Uploads/TeachingMaterials/` folder created

**Edit Course with Image Upload:**
- [ ] Click "Edit" on a course
- [ ] Upload a new teaching material image
- [ ] Click "Save"
- [ ] **Verify:** New image file exists in `Uploads/TeachingMaterials/`
- [ ] **Verify:** Old image file deleted (if replaced)

**Delete Course:**
- [ ] Delete test course
- [ ] **Verify:** Associated image file deleted from filesystem

### ✅ Instructors Management

**List Instructors:**
- [ ] Navigate to Instructors → Index
- [ ] **Verify:** Instructor list displays
- [ ] Click on an instructor
- [ ] **Verify:** Assigned courses display
- [ ] Click on a course
- [ ] **Verify:** Enrolled students display

**Create Instructor:**
- [ ] Click "Create New"
- [ ] Fill in form:
  - Last Name: "TestInstructor"
  - First Name: "Jane"
  - Hire Date: Today's date
  - Office Location: "Building A, Room 101"
- [ ] Click "Create"
- [ ] **Verify:** Instructor created

**Edit Instructor with Course Assignment:**
- [ ] Click "Edit" on test instructor
- [ ] **Important Test:** This uses the migrated `TryUpdateModelAsync` method
- [ ] Select some course assignments
- [ ] Modify office location
- [ ] Click "Save"
- [ ] **Verify:** Changes saved correctly
- [ ] **Verify:** Course assignments updated

**Delete Instructor:**
- [ ] Delete test instructor
- [ ] **Verify:** Cascade deletion works properly

### ✅ Departments Management

**List Departments:**
- [ ] Navigate to Departments → Index
- [ ] **Verify:** Departments display with Administrator names

**Create Department:**
- [ ] Click "Create New"
- [ ] Fill in form:
  - Name: "Test Department"
  - Budget: 50000
  - Start Date: Today's date
  - Administrator: Select an instructor
- [ ] Click "Create"
- [ ] **Verify:** Department created

**Edit Department:**
- [ ] Click "Edit" on a department
- [ ] Modify budget
- [ ] Click "Save"
- [ ] **Verify:** Changes persist

**Concurrency Test:**
- [ ] Open Edit page for a department in two browser tabs
- [ ] Modify in first tab and save
- [ ] Modify in second tab and attempt to save
- [ ] **Expected:** Concurrency error should be handled gracefully

### ✅ Notifications System

**View Notifications:**
- [ ] Navigate to Notifications → Index
- [ ] **Note:** Since MSMQ was replaced with logging, this may not show messages
- [ ] Check that page loads without errors

**Test API Endpoints:**
- [ ] Open browser console
- [ ] Navigate to any create/edit page
- [ ] Make a change and save
- [ ] **Check console logs:** Notification service should log the operation

### ✅ About Page (Statistics)

- [ ] Navigate to Home → About
- [ ] **Verify:** Student enrollment statistics by date display correctly
- [ ] **Verify:** Chart or table renders properly

## Technical Validation Tests

### ✅ Dependency Injection

**Verify DI is working:**
- [ ] All controllers receive `IWebHostEnvironment` and `NotificationService`
- [ ] DbContext is properly injected via Program.cs
- [ ] No null reference exceptions on controller actions

### ✅ File Upload Functionality

**Test IFormFile migration:**
- [ ] Upload various image types (JPG, PNG, GIF)
- [ ] **Verify:** Files saved to `Uploads/TeachingMaterials/`
- [ ] Test file size validation (try > 5MB, should fail)
- [ ] Test invalid file types (try .txt, should fail)
- [ ] **Verify:** File streams properly disposed (no file locks)

### ✅ Database Operations

**Test Entity Framework Core:**
- [ ] Create operations work
- [ ] Read operations with Include() work
- [ ] Update operations work
- [ ] Delete operations work
- [ ] Eager loading (Include/ThenInclude) functions correctly
- [ ] Lazy loading disabled (verify no LazyLoadingEnabled in DbContext)

### ✅ Session & State Management

- [ ] Session is configured in Program.cs
- [ ] Application runs without session errors
- [ ] ViewBag values pass correctly from controller to view

### ✅ Static Files

**Verify static file serving:**
- [ ] JavaScript files load: `jquery-3.4.1.min.js`, `bootstrap.min.js`, `notifications.js`
- [ ] CSS files load: `Site.css`, `notifications.css`
- [ ] jQuery validation works on forms
- [ ] Modernizr loads (check browser console)

### ✅ Error Handling

**Test error pages:**
- [ ] Navigate to a non-existent route (e.g., `/test/invalid`)
- [ ] **Verify:** Error page displays properly
- [ ] **Verify:** Request ID shown on error page

**Test validation errors:**
- [ ] Submit a form with invalid data
- [ ] **Verify:** Client-side validation works (jQuery)
- [ ] **Verify:** Server-side validation works
- [ ] **Verify:** ModelState errors display

## Performance & Stability Tests

### Load Testing

```powershell
# Install Apache Bench or use built-in load testing
# Example: Test homepage
ab -n 100 -c 10 http://localhost:5000/
```

**Expected:** All requests succeed without errors

### Memory Leak Check

- [ ] Run application for extended period
- [ ] Perform CRUD operations repeatedly
- [ ] Monitor memory usage in Task Manager
- [ ] **Expected:** No significant memory growth

## Migration Verification Tests

### ✅ Verify Removed Dependencies Work Without

**System.Web.Optimization (removed):**
- [ ] Scripts load via direct `<script>` tags
- [ ] CSS loads via direct `<link>` tags
- [ ] No bundle configuration errors

**System.Messaging (removed):**
- [ ] NotificationService logs instead of queuing
- [ ] No MSMQ-related errors
- [ ] Application runs on systems without MSMQ

**SystemWebAdapters (removed):**
- [ ] Application runs without compatibility layer
- [ ] No HttpContext conversion issues

### ✅ Verify Migrated Code Patterns

**TryUpdateModelAsync (migrated from TryUpdateModel):**
- [ ] Instructor Edit action works
- [ ] Model binding succeeds
- [ ] Selected properties update correctly

**IFormFile (migrated from HttpPostedFileBase):**
- [ ] File uploads work in Course Create/Edit
- [ ] Async stream copying works
- [ ] File validation works

**IWebHostEnvironment (migrated from Server.MapPath):**
- [ ] File paths resolve correctly
- [ ] Uploads folder created successfully
- [ ] File deletion works

## Browser Compatibility

Test in multiple browsers:
- [ ] Microsoft Edge
- [ ] Google Chrome
- [ ] Mozilla Firefox

## Rollback Testing

If issues are found:

```powershell
# Switch back to original branch
git checkout main

# Or switch to upgrade plan branch
git checkout upgrade-to-NET9
```

## Reporting Issues

If you find issues during testing:

1. **Document the issue:**
   - What were you testing?
   - What did you expect?
   - What actually happened?
   - Include error messages from console/logs

2. **Check logs:**
   ```powershell
   # Run with detailed logging
   $env:ASPNETCORE_ENVIRONMENT = 'Development'
   dotnet run --verbosity detailed
   ```

3. **Create an issue on the repository** with:
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable
   - Error stack traces

## Success Criteria

The upgrade is successful if:
- ✅ Build completes with 0 errors and 0 warnings
- ✅ Application starts without errors
- ✅ All CRUD operations work correctly
- ✅ Database operations function properly
- ✅ File uploads work
- ✅ No runtime exceptions
- ✅ UI renders correctly with all styles and scripts
- ✅ Navigation works throughout the application

## Next Steps After Testing

Once testing is complete:

1. **Merge to main branch:**
   ```powershell
   git checkout main
   git merge testing-NET9-upgrade
   git push origin main
   ```

2. **Deploy to staging environment** for further testing

3. **Plan production deployment**

4. **Consider implementing:**
   - Modern message queue (Azure Service Bus)
   - Bundling/minification (WebOptimizer)
   - Authentication (Azure AD B2C)
   - Monitoring (Application Insights)

---

**Happy Testing! 🚀**

For questions or issues, refer to the upgrade documentation in `.github/upgrades/plan.md`
