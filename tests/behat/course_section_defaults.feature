@local @local_activitysetting
Feature: Testing course section defaults in local_activitysetting

  @javascript
  Scenario: Course Section defaults are set correctly
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Section default report |
      | Report source         | Course Section Settings       |
      | Include default setup | 1                             |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "Section Name" in the "reportbuilder-table" "table"
    And I should see "Section Name" in the "reportbuilder-table" "table"
    And I should see "Visible" in the "reportbuilder-table" "table"
    And I click on "Show/hide 'Conditions'" "button"
    Then I should see "Select category" in the "[data-region='settings-conditions']" "css_element"
    And I click on "Show/hide 'Filters'" "button"
    Then I should see "Course full name" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Section Number" in the "[data-region='settings-filters']" "css_element"
    Then I should see "Section Visibility" in the "[data-region='settings-filters']" "css_element"
    And I click on "Show/hide 'Sorting'" "button"
    And "Disable initial sorting for column 'Course full name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Disable initial sorting for column 'Section Number'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Section Name'" "checkbox" should exist in the "#settingssorting" "css_element"
    And "Enable initial sorting for column 'Visible'" "checkbox" should exist in the "#settingssorting" "css_element"

  @javascript
  Scenario: Existing Course Sections come up in the report one with Separate Groups mode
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
      | Name                  | Course Section default report |
      | Report source         | Course Section Settings       |
      | Include default setup | 1                             |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I should see "Course full name" in the "reportbuilder-table" "table"
    And I should see "Section Name" in the "reportbuilder-table" "table"
    And I should see "Section Name" in the "reportbuilder-table" "table"
    And I should see "Visible" in the "reportbuilder-table" "table"
    # Switch to the Preview view
    When I click on "Preview" "button"
    # And I pause
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Section Name | Section Number | Visible |
      | Course 1         | General      | 0              | Yes     |
      | Course 1         | New section  | 1              | Yes     |
      | Course 1         | New section  | 2              | Yes     |
      | Course 1         | New section  | 3              | Yes     |
      | Course 2         | General      | 0              | Yes     |
      | Course 2         | New section  | 1              | Yes     |
      | Course 2         | New section  | 2              | Yes     |
      | Course 2         | New section  | 3              | Yes     |
