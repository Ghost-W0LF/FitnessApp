# Community Alarm App

- Flutter: 3.32.5
- Dart: 3.6.0
- Kotlin : 2.0.21
- AGP: 8.11.0
- Gradle: 8.13

### Flutter base project that has most basic features handled.

<br>

- ### Getting started:

1.  Clone the repo into your machine.
2.  Head onto pubspec.yaml file located in the root of the project.
3.  Change the project name to the desired name.
    - For Example: It previously may be defined as "name: baseapp"
      Here, replace "baseapp" with desired project name
4.  Navigate to root of the project in your terminal and run:
    ```sh
    sh rename.sh
    ```
    This will handle all the imports of your project.
5.  Now, to change the package name and bundle identifier, navigate to root of the project in your terminal and run
    ```sh
    dart run change_app_package_name:main com.new.package.name
    ```
    Here, replace "com.new.package.name" with required package name.

<br>

- ### Directory structure

- `lib/`: Root directory for the application's Dart code.
  - `app/`: Application-wide configurations and setup.
  - `base/`: Base widgets, UI kit, local storage services ,mixins, models, classes and abstractions.
  - `network/`: Network-related code, API clients, etc.
  - `ui/`: User interface related code.
    - `dialogs/`: Custom dialog implementations.
    - `bottom_sheets/`: Bottom sheet implementations.
    - `module/`: Feature modules of the application.
      - `service/`: Network services relating to given module.
      - `views/`: UI views and their related components.
        - `HomeView/`: Example of a feature-specific view.
          - `HomeView.dart`: Main view file for any given views.
          - `viewmodel/`: ViewModel for the view containig all business logics.
            - `HomeViewModel.dart`
          - `widgets/`: Custom widgets specific to this view.
          - `model/`: Data models used in this view.
          - `repository/`: Data handling and business logic for this view.
            - `HomeRepository.dart`
            - `HomeRepositoryImpl.dart`

<br>

- ### Mason files creation commands

  Mason package has been used to create/maintain directory structure.
  Make sure you have mason package installed on your machine.

  ```sh
  dart pub global activate mason_cli
  ```

  Then, run the command

  ```
  mason get
  ```

    <br>

  - For creating a view

    ```sh
    mason make view
    ```

  - For creating a repository

    ```sh
    mason make repo
    ```

  - For creating a retrofit service

    ```sh
    mason make service_retrofit
    ```

  - For creating a viewmodel widget
    ```sh
    mason make vm_widget
    ```

After creating a view from mason, it needs to be manually registered in Stacked Routes. <br>
For that, open file lib/app/app.dart and in routes list, add: <br>
MaterialRoute(page: {YourViewClass}) <br>
Then, run
```
flutter pub get && flutter pub run build_runner build --delete-conflicting-outputs
```

