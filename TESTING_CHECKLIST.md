# Testing Checklist - ContosoUniversity .NET 9.0 Upgrade

## Quick Test (5 minutes)

- [ ] Build succeeds with 0 errors
- [ ] Application starts without errors
- [ ] Homepage loads at http://localhost:5000
- [ ] Navigate to Students page
- [ ] Create a new student
- [ ] Edit the student
- [ ] Delete the student

## Full Functional Test (30 minutes)

### Students Module
- [ ] List students with pagination
- [ ] Sort students by name and date
- [ ] Search for students
- [ ] Create new student (verify notification logged)
- [ ] Edit student details
- [ ] View student details
- [ ] Delete student

### Courses Module
- [ ] List courses with departments
- [ ] Create course without image
- [ ] Create course WITH image upload
- [ ] Edit course and replace image
- [ ] Verify uploaded files in Uploads/TeachingMaterials/
- [ ] Delete course (verify image file deleted)

### Instructors Module
- [ ] List instructors
- [ ] Click instructor to see assigned courses
- [ ] Create new instructor with office
- [ ] Edit instructor and assign courses (tests TryUpdateModelAsync)
- [ ] Remove course assignments
- [ ] Delete instructor

### Departments Module
- [ ] List departments with administrators
- [ ] Create new department
- [ ] Edit department budget
- [ ] Test concurrency (edit in 2 tabs)
- [ ] Delete department

### Navigation & UI
- [ ] All nav links work
- [ ] Bootstrap styling renders correctly
- [ ] JavaScript validation works on forms
- [ ] No console errors in browser
- [ ] Responsive design works (resize browser)

## Technical Validation (15 minutes)

### File Upload (IFormFile migration)
- [ ] Upload JPG image (< 5MB) - should succeed
- [ ] Upload 6MB image - should fail with error
- [ ] Upload .txt file - should fail with validation error
- [ ] Upload PNG and verify file saved to disk
- [ ] Verify old file deleted when replacing

### Database Operations
- [ ] Create works
- [ ] Read with Include() works
- [ ] Update works
- [ ] Delete works
- [ ] No lazy loading exceptions

### Error Handling
- [ ] Navigate to /invalid/route - error page displays
- [ ] Submit empty form - validation errors show
- [ ] Client-side validation prevents submit
- [ ] Server-side validation catches bad data

## Browser Testing (10 minutes)

- [ ] Test in Microsoft Edge
- [ ] Test in Chrome
- [ ] Test in Firefox

## Issues Found

### Issue 1
**Description:**
**Steps to Reproduce:**
**Expected:**
**Actual:**

### Issue 2
**Description:**
**Steps to Reproduce:**
**Expected:**
**Actual:**

## Test Summary

**Date Tested:** _____________
**Tested By:** _____________
**Total Tests:** _____
**Passed:** _____
**Failed:** _____
**Notes:**

---

✅ **Testing Complete** - Ready for merge to main
❌ **Issues Found** - Requires fixes before merge
