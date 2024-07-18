#!/bin/zsh

# Get the project name from pubspec.yaml
project_name=$(grep "^name:" pubspec.yaml | awk '{print $2}' | tr -d "'")

if [[ -z "$project_name" ]]; then
    echo "Error: Could not find project name in pubspec.yaml"
    exit 1
fi

echo "Project name: $project_name"

# Find all Dart files recursively
find . -name "*.dart" | while read -r file; do
    # Replace 'baseapp' with the new project name in import statements
    sed -i '' "s|import 'package:baseapp/|import 'package:$project_name/|g" "$file"
    echo "Updated: $file"
done

echo "All files have been updated."