@local @local_activitysetting
Feature: Assignment Report First Column can be anything

  @javascript
  Scenario: Add the activity name with link column from Assignment Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Settings entity |
      | Report source         | Assignment Settings        |
      | Include default setup | 0                          |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Assignment Name with Link"
    Then I should see "Assignment Name with Link" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Assignment Name with Link'" "link"
    And I should see "Assignment Name with Link" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Course full name with link from Course entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Course entity |
      | Report source         | Assignment Settings      |
      | Include default setup | 0                        |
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
      | Name                  | Assignment cCourse category entity |
      | Report source         | Assignment Settings                |
      | Include default setup | 0                                  |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Category path"
    Then I should see "Category path" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Category path'" "link"
    And I should see "Category path" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the URL as text from Course Module Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Course Module Settings entity |
      | Report source         | Assignment Settings                      |
      | Include default setup | 0                                        |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "URL as text"
    Then I should see "URL as text" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'URL as text'" "link"
    And I should see "URL as text" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Section Nmae from Course Section Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Course Section Settings entity |
      | Report source         | Assignment Settings                       |
      | Include default setup | 0                                         |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Section Name"
    Then I should see "Section Name" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Section Name'" "link"
    And I should see "Section Name" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Item name from Grade Item Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Grade Item Settings entity |
      | Report source         | Assignment Settings                   |
      | Include default setup | 0                                     |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Item name"
    Then I should see "Item name" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Item name'" "link"
    And I should see "Item name" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add the Gradebook Category Path from Gradebook Category Settings entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Gradebook Category Settings entity |
      | Report source         | Assignment Settings                           |
      | Include default setup | 0                                             |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Gradebook Category Path"
    Then I should see "Gradebook Category Path" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Gradebook Category Path'" "link"
    And I should see "Gradebook Category Path" in the "reportbuilder-table" "table"

  @javascript
  Scenario: Add Tag name with link column from Tag entity
    Given I log in as "admin"
    And I change window size to "large"
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Assignment Tag entity |
      | Report source         | Assignment Settings   |
      | Include default setup | 0                     |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Tag name with link"
    Then I should see "Tag name with link" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Tag name with link'" "link"
    And I should see "Tag name with link" in the "reportbuilder-table" "table"
