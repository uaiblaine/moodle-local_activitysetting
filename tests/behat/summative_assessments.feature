@local @local_activitysetting @javascript
Feature: Testing summative_assessments in local_activitysetting

  Background: Build complex course
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
    And the following "grade categories" exist:
      | fullname  | course |
      | Summative | C1     |
      | Formative | C1     |
      | Summative | C2     |
      | Formative | C2     |
    And the following "activities" exist:
      | activity | name                | intro       | course | idnumber | section | gradecategory |
      | assign   | Summative assign 11 | Assign desc | C1     | assign11 | 2       | Summative     |
      | assign   | Summative assign 12 | Assign desc | C1     | assign12 | 2       | Summative     |
      | assign   | Formative assign 13 | Assign desc | C1     | assign13 | 2       | Formative     |
      | quiz     | Summative quiz 1    | Quiz desc   | C1     | quiz1    | 3       | Summative     |
      | assign   | Summative assign 21 | Assign desc | C2     | assign21 | 2       | Summative     |
      | assign   | Summative assign 22 | Assign desc | C2     | assign22 | 2       | Summative     |
      | assign   | Formative assign 23 | Assign desc | C2     | assign23 | 2       | Formative     |
      | quiz     | Summative quiz 2    | Quiz desc   | C2     | quiz2    | 3       | Summative     |
    And I log in as "admin"
    And I change window size to "large"

  Scenario: Default settings and filter summative
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Summative Assessments       |
      | Report source         | Gradebook Category Settings |
      | Include default setup | 1                           |
    And I click on "Save" "button" in the "New report" "dialogue"
    When I click on "Preview" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
      | Course 2         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
      | Course 2         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |
    When I click on "Filters" "button"
    And I set the following fields in the "Category Name" "core_reportbuilder > Filter" to these values:
      | grade_category:fullname_operator | Contains  |
      | grade_category:fullname_value    | Summative |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
      | Course 2         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
    And I set the following fields in the "Category Name" "core_reportbuilder > Filter" to these values:
      | grade_category:fullname_operator | Does not contain |
      | grade_category:fullname_value    | Summative        |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
      | Course 2         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |

  Scenario: Manually added Depth filter
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Summative Assessments       |
      | Report source         | Gradebook Category Settings |
      | Include default setup | 1                           |
    And I click on "Save" "button" in the "New report" "dialogue"
    When I click on "Show/hide 'Filters'" "button"
    And I set the field "Select a filter" to "Gradebook Category Depth"
    And "Added filter 'Gradebook Category Depth'" "toast_message" should be visible
    And I should see "Gradebook Category Depth" in the "[data-region='active-filters']" "css_element"
    When I click on "Preview" "button"
    When I click on "Filters" "button"
    And I set the following fields in the "Gradebook Category Depth" "core_reportbuilder > Filter" to these values:
      | Gradebook Category Depth operator | Is equal to |
      | Gradebook Category Depth value    | 1           |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          |
    And I set the following fields in the "Gradebook Category Depth" "core_reportbuilder > Filter" to these values:
      | Gradebook Category Depth operator | Is equal to |
      | Gradebook Category Depth value    | 2           |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |
      | Course 2         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |
      | Course 2         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |

  Scenario: Manually added Item Name column and filter
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Gradebook Items             |
      | Report source         | Gradebook Category Settings |
      | Include default setup | 1                           |
    And I click on "Save" "button" in the "New report" "dialogue"
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Item name"
    Then I should see "Item name" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Item name'" "link"
    And I should see "Item name" in the "reportbuilder-table" "table"
    When I click on "Show/hide 'Filters'" "button"
    And I set the field "Select a filter" to "Item name"
    And "Added filter 'Item name'" "toast_message" should be visible
    And I should see "Item name" in the "[data-region='active-filters']" "css_element"
    When I click on "Preview" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order | Item name           |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]               | 1          |                     |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative quiz 1    |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 12 |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 11 |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          | Formative assign 13 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 21 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Formative assign 23 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 22 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative quiz 2    |
      | Course 2         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |                     |
      | Course 2         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |                     |
    When I click on "Filters" "button"
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Contains  |
      | Item name value    | Summative |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order | Item name           |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative quiz 1    |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 12 |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 11 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 21 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 22 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative quiz 2    |
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Does not contain |
      | Item name value    | Summative        |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order | Item name           |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          | Formative assign 13 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Formative assign 23 |
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Is empty |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order | Item name |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]               | 1          |           |
      | Course 2         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          |           |
      | Course 2         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          |           |
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Is not empty |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path | Sort order | Item name           |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative quiz 1    |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 12 |
      | Course 1         | Category 1    | Summative     | 2                        | [Default] / Summative   | 2          | Summative assign 11 |
      | Course 1         | Category 1    | Formative     | 2                        | [Default] / Formative   | 3          | Formative assign 13 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 21 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Formative assign 23 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative assign 22 |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]               | 1          | Summative quiz 2    |
