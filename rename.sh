#!/bin/zsh

# Get the project name from pubspec.yaml
project_name=$(grep "^name:" pubspec.yaml | awk '{print $2}' | tr -d "'")

if [[ -z "$project_name" ]]; then
    echo "Error: Could not find project name in pubspec.yaml"
    exit 1
fi

echo "Project name: $project_name"

# Find all Dart files recursively (exclude build and .dart_tool)
find . -name "*.dart" \
    -not -path "./build/*" \
    -not -path "./.dart_tool/*" \
    | while read -r file; do
    # Replace 'base_project' with the new project name in import statements
    if grep -q "package:base_project/" "$file" 2>/dev/null; then
        sed -i '' "s|import 'package:base_project/|import 'package:$project_name/|g" "$file"
        echo "Updated: $file"
    fi
done

echo "All files have been updated."