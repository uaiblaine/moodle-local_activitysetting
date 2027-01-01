@local @local_activitysetting
Feature: Course Section Report First Column can be anything

  @javascript
  Scenario: Add the Course full name with link from Course entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Section Course entity |
      | Report source         | Course Section Settings      |
      | Include default setup | 0                            |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Course full name with link"
    Then I should see "Course full name with link" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Course full name with link'" "link"
    And I should see "Course full name with link" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Category path column from Course category entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Section Course category entity |
      | Report source         | Course Section Settings               |
      | Include default setup | 0                                     |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Category path"
    Then I should see "Category path" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Category path'" "link"
    And I should see "Category path" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Section Name from Course Section Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Course Section Course Section Settings entity |
      | Report source         | Course Section Settings                       |
      | Include default setup | 0                                             |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Section Name"
    Then I should see "Section Name" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Section Name'" "link"
    And I should see "Section Name" in the "reportbuilder-table" "table"
