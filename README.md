# HelpHive Development Report

Welcome to the documentation pages of the _[HelpHive]_!

Here you can find details about _[HelpHive]_, from a high-level vision to low-level implementation decisions, a kind of Software Development Report, organized by types of activities: 

* [Business modeling](#Business-Modelling) 
  * [Product Vision](#Product-Vision)
  * [Features and Assumptions](#Features-and-Assumptions)
  * [Elevator Pitch](#Elevator-pitch)
* [Requirements](#Requirements)
  * [Domain model](#Domain-model)
* [Architecture and Design](#Architecture-And-Design)
  * [Logical architecture](#Logical-Architecture)
  * [Physical architecture](#Physical-Architecture)
  * [Vertical prototype](#Vertical-Prototype)
* [Project management](#Project-Management)

Contributions are expected to be made exclusively by the initial team, but we may open them to the community, after the course, in all areas and topics: requirements, technologies, development, experimentation, testing, etc.

Please contact us!

Thank you!
dart
Beatriz Ferreira (up202205612@fe.up.pt)

Daniel Basílio (up201806838@fe.up.pt)

Frederica Pereira (up202108167@fe.up.pt)

João Cordeiro (up202205682@fe.up.pt)

for ES 2023/2024.

---
## Business Modelling

### Product Vision

Our goal is to provide a platform that seamlessly connects organizations offering volunteering opportunities with individuals eager to make a difference. By gathering different initiatives from various associations in one place, we inspire greater involvement in volunteering through the simplification of the process of discovery and application. Our mission is to catalyze a global movement towards sustainable volunteering practices, fostering impactful contributions such as but not limited to tree planting, beach and forest clean-ups and animal rescue efforts. Together, we strive to cultivate a culture of compassion and action, driving positive change for our communities and the planet.


### Features and Assumptions
- **Users** will be able to **create accounts**, that contain their relevant personal information;
- **Users** will be able to **apply to volunteering opportunities**;
- **Users** can check the opportunities they applied for;
- **Organisations** will be able to **create accounts** that display their information and vision;
- **Organisations** will be able to **post their open volunteering opportunities**;
- **Organisations** can **review the applications** they receive;
- **Organisations** can let candidates know they have been accepted for a certain position;


### Elevator Pitch


## Requirements

## User Stories

### Story #1
As a user I want to be able to create an account so that applying to opportunities is easier.

### User interface mock-up

##### Screen where the user can make the registration and choose the 'I am a volunteer!' box
![register](images/SignUp.png)

### Acceptance tests
```Gherkin
Feature: User Account Management

  Scenario: Creating an Account
    Given the user is on the registration page
    When the user fills out the registration form with valid information
    And submits the form
    Then the user's account should be created successfully
```

### Story #2
As an organization, I want to create an account to facilitate the process of posting opportunities.

### User interface mock-up

##### Screen where the organization can make the registration and choose the 'I am looking for volunteers!' box
![register](images/SignUp.png)

### Acceptance tests
```Gherkin
Feature: Organization Account Management

  Scenario: Creating an Account
    Given the organization is on the registration page
    When the organization fills out the registration form with valid information
    And submits the form
    Then the organization's account should be created successfully
```

### Story #3
As a user I want to able to see all volunteer opportunities so that I can find the one that I'm most interested in.

### User interface mock-up
![feed](images/LandingPage.png)

### Acceptance tests
```Gherkin
Feature: Viewing Volunteer Opportunities

  Scenario: Viewing All Volunteer Opportunities
    Given the user is logged in to the platform
    When the user navigates to the 'Find Your Cause' section
    Then the user should see a list of all available volunteering opportunities
```

### Story #4
As an organization I want to post volunteering opportunities so that I can connect with individuals who are willing to help.

### User interface mock-up
![new activity](images/RegisterActivity.png)

### Acceptance tests
```Gherkin
Feature: Posting Volunteering Opportunities

  Scenario: Posting a Volunteering Opportunity
    Given the organization is logged in to the platform
    When the organization posts a new volunteering opportunity
    Then the opportunity should be visible on the platform for users to view
```

### Story #5
As an organization I want to be able to see applications so that I can decide who I want to contact to help.

### User interface mock-up
![applications](images/ProfileViewasanOrganization.png)

### Acceptance tests
```Gherkin
Feature: Viewing Applications

  Scenario: Viewing Applications for a Volunteering Opportunity
    Given the organization is logged in to the platform
    When the organization navigates to the applications section for a volunteering opportunity
    Then the organization should see a list of submitted applications for that opportunity
```

### Domain model
![Domain Model](images/DomainModel.png)

**Organization** represents the organizations that will be able to sign up for the app, as well as the information relevant for the regular operations of the app.

**User** refers to regular individuals who will be able to use the app in order to apply to volunteering opportunities.

**Opportunity** is related to the volunteering activities offered or promoted by one or multiple organizations. It contains all the information an applicant should know so they can decide if it's a correct fit for them.

**Application** represents the necessary step that links opportunities and users. Ideally we would like for an application in our app to be written in the style of a motivational letter or an answer to a question chosen by the Organization.

## Architecture and Design

### Logical architecture

![Logical Architecture](images/LogArch.png)

- **Pages** :
- **Widgets** :
- **Services**:

### Physical architecture

![Physical Architecture](images/PhysArch.png)

Due to the simplicity of our app, the high-level physical structure of the software system only includes the **Firebase Server** which will house the app's database and the **User's mobile phone** which will be used to access the app.


### Vertical prototype

## Project management
