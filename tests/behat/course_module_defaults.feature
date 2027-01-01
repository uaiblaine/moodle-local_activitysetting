@local @local_activitysetting
Feature: Testing course module defaults in local_activitysetting

  @javascript
  Scenario: Course Module defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Module default report |
      | Report source         | Course Module Settings       |
      | Include default setup | 1                            |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "ID number" in the "reportbuilder-table" "table"
    And I should see "Group mode" in the "reportbuilder-table" "table"
    And I should see "Grade type" in the "reportbuilder-table" "table"
    And I should see "Completion tracking" in the "reportbuilder-table" "table"
    And I click on "Show/hide 'Conditions'" "button"
    Then I should see "Select category" in the "[data-region='settings-conditions']" "css_element"
    And I click on "Show/hide 'Filters'" "button"
    Then I should see "Course full name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "ID number" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Group mode" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Grade type" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Completion tracking" in the "[data-region='settings-filters']" "css_element"
    And I click on "Show/hide 'Sorting'" "button"
    And "Disable initial sorting for column 'Course full name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'ID number'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Group mode'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Grade type'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Completion tracking'" "checkbox" should exist in the "#settingssorting" "css_element"

  @javascript
  Scenario: Existing Course Modules come up in the report one with Separate Groups mode
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "activities" exist:
      | activity | name          | intro       | course | idnumber | section |
      | assign   | Test assign 1 | Assign desc | C1     | assign1  | 1       |
      | assign   | Test assign 2 | Assign desc | C1     | assign2  | 1       |
      | assign   | Test assign 3 | Assign desc | C2     | assign3  | 1       |
      | forum    | Test forum    | Forum desc  | C1     | forum1   | 2       |
      | quiz     | Test quiz     | Quiz desc   | C1     | quiz1    | 3       |
    And the following "activity" exists:
      | activity  | assign        |
      | course    | C2            |
      | name      | Test assign 4 |
      | idnumber  | assign4       |
      | groupmode | 1             |
    And I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Module default report |
      | Report source         | Course Module Settings       |
      | Include default setup | 1                            |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "ID number" in the "reportbuilder-table" "table"
    And I should see "Group mode" in the "reportbuilder-table" "table"
    And I should see "Grade type" in the "reportbuilder-table" "table"
    And I should see "Completion tracking" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    Then "assign1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "assign2" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "assign3" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "assign4" row "Course full name" column of "reportbuilder-table" table should contain "Course 2"
    Then "forum1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "quiz1" row "Course full name" column of "reportbuilder-table" table should contain "Course 1"
    Then "assign1" row "Group mode" column of "reportbuilder-table" table should contain "No groups"
    Then "assign2" row "Group mode" column of "reportbuilder-table" table should contain "No groups"
    Then "assign3" row "Group mode" column of "reportbuilder-table" table should contain "No groups"
    Then "assign4" row "Group mode" column of "reportbuilder-table" table should contain "Separate groups"
    Then "forum1" row "Group mode" column of "reportbuilder-table" table should contain "No groups"
    Then "quiz1" row "Group mode" column of "reportbuilder-table" table should contain "No groups"
    Then "assign1" row "Grade type" column of "reportbuilder-table" table should contain "Point"
    Then "assign2" row "Grade type" column of "reportbuilder-table" table should contain "Point"
    Then "assign3" row "Grade type" column of "reportbuilder-table" table should contain "Point"
    Then "assign4" row "Grade type" column of "reportbuilder-table" table should contain "Point"
    Then "forum1" row "Grade type" column of "reportbuilder-table" table should contain "None"
    Then "quiz1" row "Grade type" column of "reportbuilder-table" table should contain "Point"
    Then "assign1" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
    Then "assign2" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
    Then "assign3" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
    Then "assign4" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
    Then "forum1" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
    Then "quiz1" row "Completion tracking" column of "reportbuilder-table" table should contain "None"
