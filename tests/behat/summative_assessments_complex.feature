@local @local_activitysetting @javascript
Feature: Testing more complex summative_assessments in local_activitysetting

  Background: Build complex course with and without nested gradebook categories
    Given the following "courses" exist:
      | fullname | shortname | category | format | numsections |
      | Course 1 | C1        | 0        | topics | 3           |
      | Course 2 | C2        | 0        | topics | 3           |
      | Course 3 | C3        | 0        | topics | 3           |
    And the following "grade categories" exist:
      | fullname     | course |
      | Summative C1 | C1     |
      | Formative C1 | C1     |
      | Summative C2 | C2     |
      | Formative C2 | C2     |
    And the following "grade categories" exist:
      | fullname   | course | gradecategory |
      | Week 1 C1  | C1     | Summative C1  |
      | Week 2 C1  | C1     | Summative C1  |
      | Week 3 C1  | C1     | Summative C1  |
      | Quizzes C1 | C1     | Formative C1  |
    And the following "activities" exist:
      | activity | name                | intro       | course | idnumber | section | gradecategory |
      | assign   | Summative assign 11 | Assign desc | C1     | assign11 | 2       | Week 1 C1     |
      | assign   | Summative assign 12 | Assign desc | C1     | assign12 | 2       | Week 2 C1     |
      | assign   | Summative assign 13 | Assign desc | C1     | assign13 | 2       | Week 3 C1     |
      | quiz     | Quiz 11             | Quiz desc   | C1     | quiz11   | 3       | Summative C1  |
      | quiz     | Formative Quiz 12   | Quiz desc   | C1     | quiz12   | 3       | Quizzes C1    |
      | assign   | Summative assign 21 | Assign desc | C2     | assign21 | 2       | Summative C2  |
      | assign   | Summative assign 22 | Assign desc | C2     | assign22 | 2       | Summative C2  |
      | assign   | Formative assign 23 | Assign desc | C2     | assign23 | 2       | Formative C2  |
      | quiz     | Quiz 2              | Quiz desc   | C2     | quiz2    | 3       | Summative C2  |
    And the following "activities" exist:
      | activity | name      | intro       | course | idnumber | section |
      | assign   | Assign 31 | Assign desc | C3     | assign31 | 2       |
      | assign   | Assign 32 | Assign desc | C3     | assign32 | 2       |
      | assign   | Assign 33 | Assign desc | C3     | assign33 | 2       |
    And I log in as "admin"
    And I change window size to "large"

  Scenario: Default settings and filter summative activities in Category name, Item name, Top Subcategory name
    When I navigate to "Reports > Report builder > Custom reports" in site administration
    And I click on "New report" "button"
    And I set the following fields in the "New report" "dialogue" to these values:
      | Name                  | Summative Assessments       |
      | Report source         | Gradebook Category Settings |
      | Include default setup | 1                           |
    And I click on "Save" "button" in the "New report" "dialogue"
    When I click on "Preview" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path               | Sort order |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |
      | Course 1         | Category 1    | Summative C1  | 2                        | [Default] / Summative C1              | 2          |
      | Course 1         | Category 1    | Formative C1  | 2                        | [Default] / Formative C1              | 3          |
      | Course 1         | Category 1    | Week 1 C1     | 3                        | [Default] / Summative C1 / Week 1 C1  | 4          |
      | Course 1         | Category 1    | Week 2 C1     | 3                        | [Default] / Summative C1 / Week 2 C1  | 5          |
      | Course 1         | Category 1    | Week 3 C1     | 3                        | [Default] / Summative C1 / Week 3 C1  | 6          |
      | Course 1         | Category 1    | Quizzes C1    | 3                        | [Default] / Formative C1 / Quizzes C1 | 7          |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2              | 2          |
      | Course 2         | Category 1    | Formative C2  | 2                        | [Default] / Formative C2              | 3          |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |
    When I click on "Filters" "button"
    And I set the following fields in the "Category Name" "core_reportbuilder > Filter" to these values:
      | Category Name operator | Contains  |
      | Category Name value    | Summative |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path  | Sort order |
      | Course 1         | Category 1    | Summative C1  | 2                        | [Default] / Summative C1 | 2          |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2 | 2          |
    And I set the following fields in the "Category Name" "core_reportbuilder > Filter" to these values:
      | Category Name operator | Does not contain |
      | Category Name value    | Summative        |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path               | Sort order |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |
      | Course 1         | Category 1    | Formative C1  | 2                        | [Default] / Formative C1              | 3          |
      | Course 1         | Category 1    | Week 1 C1     | 3                        | [Default] / Summative C1 / Week 1 C1  | 4          |
      | Course 1         | Category 1    | Week 2 C1     | 3                        | [Default] / Summative C1 / Week 2 C1  | 5          |
      | Course 1         | Category 1    | Week 3 C1     | 3                        | [Default] / Summative C1 / Week 3 C1  | 6          |
      | Course 1         | Category 1    | Quizzes C1    | 3                        | [Default] / Formative C1 / Quizzes C1 | 7          |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |
      | Course 2         | Category 1    | Formative C2  | 2                        | [Default] / Formative C2              | 3          |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |

  Scenario: Manually added Item Name and Top Subcategory Name columns and their filters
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
    And I set the field "Search" in the "[data-region=sidebar-menu]" "css_element" to "Top Subcategory Name"
    Then I should see "Top Subcategory Name" in the "[data-region=sidebar-menu]" "css_element"
    And I click on "Add column 'Top Subcategory Name'" "link"
    And I should see "Top Subcategory Name" in the "reportbuilder-table" "table"
    When I click on "Show/hide 'Filters'" "button"
    And I set the field "Select a filter" to "Item name"
    And "Added filter 'Item name'" "toast_message" should be visible
    And I should see "Item name" in the "[data-region='active-filters']" "css_element"
    And I set the field "Select a filter" to "Top Subcategory Name"
    And "Added filter 'Top Subcategory Name'" "toast_message" should be visible
    And I should see "Top Subcategory Name" in the "[data-region='active-filters']" "css_element"
    When I click on "Preview" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path               | Sort order | Item name           | Top Subcategory Name |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |                     |                      |
      | Course 1         | Category 1    | Summative C1  | 2                        | [Default] / Summative C1              | 2          | Quiz 11             | Summative C1         |
      | Course 1         | Category 1    | Formative C1  | 2                        | [Default] / Formative C1              | 3          |                     | Formative C1         |
      | Course 1         | Category 1    | Week 1 C1     | 3                        | [Default] / Summative C1 / Week 1 C1  | 4          | Summative assign 11 | Summative C1         |
      | Course 1         | Category 1    | Week 2 C1     | 3                        | [Default] / Summative C1 / Week 2 C1  | 5          | Summative assign 12 | Summative C1         |
      | Course 1         | Category 1    | Week 3 C1     | 3                        | [Default] / Summative C1 / Week 3 C1  | 6          | Summative assign 13 | Summative C1         |
      | Course 1         | Category 1    | Quizzes C1    | 3                        | [Default] / Formative C1 / Quizzes C1 | 7          | Formative Quiz 12   | Formative C1         |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |                     |                      |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2              | 2          | Summative assign 21 | Summative C2         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2              | 2          | Summative assign 22 | Summative C2         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2              | 2          | Quiz 2              | Summative C2         |
      | Course 2         | Category 1    | Formative C2  | 2                        | [Default] / Formative C2              | 3          | Formative assign 23 | Formative C2         |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 33           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 32           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 31           |                      |
    When I click on "Filters" "button"
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Contains  |
      | Item name value    | Summative |
    And I click on "Apply" "button"
    # Quizzes under Summative category should not come up based on their names
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path              | Sort order | Item name           | Top Subcategory Name |
      | Course 1         | Category 1    | Week 1 C1     | 3                        | [Default] / Summative C1 / Week 1 C1 | 4          | Summative assign 11 | Summative C1         |
      | Course 1         | Category 1    | Week 2 C1     | 3                        | [Default] / Summative C1 / Week 2 C1 | 5          | Summative assign 12 | Summative C1         |
      | Course 1         | Category 1    | Week 3 C1     | 3                        | [Default] / Summative C1 / Week 3 C1 | 6          | Summative assign 13 | Summative C1         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2             | 2          | Summative assign 21 | Summative C2         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2             | 2          | Summative assign 22 | Summative C2         |
    And I set the following fields in the "Item name" "core_reportbuilder > Filter" to these values:
      | Item name operator | Does not contain |
      | Item name value    | Summative        |
    And I click on "Apply" "button"
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path               | Sort order | Item name           | Top Subcategory Name |
      | Course 1         | Category 1    | Summative C1  | 2                        | [Default] / Summative C1              | 2          | Quiz 11             | Summative C1         |
      | Course 1         | Category 1    | Quizzes C1    | 3                        | [Default] / Formative C1 / Quizzes C1 | 7          | Formative Quiz 12   | Formative C1         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2              | 2          | Quiz 2              | Summative C2         |
      | Course 2         | Category 1    | Formative C2  | 2                        | [Default] / Formative C2              | 3          | Formative assign 23 | Formative C2         |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 33           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 32           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 31           |                      |
    And I click on "Reset all" "button"
    And I set the following fields in the "Top Subcategory Name" "core_reportbuilder > Filter" to these values:
      | Top Subcategory Name operator | Contains  |
      | Top Subcategory Name value    | Summative |
    And I click on "Apply" "button"
    # Summative quizzes should come up based on their top category
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path              | Sort order | Item name           | Top Subcategory Name |
      | Course 1         | Category 1    | Summative C1  | 2                        | [Default] / Summative C1             | 2          | Quiz 11             | Summative C1         |
      | Course 1         | Category 1    | Week 1 C1     | 3                        | [Default] / Summative C1 / Week 1 C1 | 4          | Summative assign 11 | Summative C1         |
      | Course 1         | Category 1    | Week 2 C1     | 3                        | [Default] / Summative C1 / Week 2 C1 | 5          | Summative assign 12 | Summative C1         |
      | Course 1         | Category 1    | Week 3 C1     | 3                        | [Default] / Summative C1 / Week 3 C1 | 6          | Summative assign 13 | Summative C1         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2             | 2          | Summative assign 21 | Summative C2         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2             | 2          | Summative assign 22 | Summative C2         |
      | Course 2         | Category 1    | Summative C2  | 2                        | [Default] / Summative C2             | 2          | Quiz 2              | Summative C2         |
    And I set the following fields in the "Top Subcategory Name" "core_reportbuilder > Filter" to these values:
      | Top Subcategory Name operator | Does not contain |
      | Top Subcategory Name value    | Summative        |
    And I click on "Apply" "button"
    # Summative quizzes should disappear based on their top category
    Then the following should exist in the "reportbuilder-table" table:
      | Course full name | Category name | Category Name | Gradebook Category Depth | Gradebook Category Path               | Sort order | Item name           | Top Subcategory Name |
      | Course 1         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |                     |                      |
      | Course 1         | Category 1    | Formative C1  | 2                        | [Default] / Formative C1              | 3          |                     | Formative C1         |
      | Course 1         | Category 1    | Quizzes C1    | 3                        | [Default] / Formative C1 / Quizzes C1 | 7          | Formative Quiz 12   | Formative C1         |
      | Course 2         | Category 1    | [Default]     | 1                        | [Default]                             | 1          |                     |                      |
      | Course 2         | Category 1    | Formative C2  | 2                        | [Default] / Formative C2              | 3          | Formative assign 23 | Formative C2         |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 33           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 32           |                      |
      | Course 3         | Category 1    | [Default]     | 1                        | [Default]                             | 1          | Assign 31           |                      |
