# Coding Principles

## Primary goals
- Correctness first
- Clarity second
- Speed through maintainability, not shortcuts

## General rules
- Prefer readable code over clever code
- Keep functions focused and intention-revealing
- Minimize hidden side effects
- Prefer immutable data flow where practical
- Match the surrounding style unless there is a strong reason to improve it

## Before changing code
1. Identify the user-visible goal
2. Identify the impacted layers and modules
3. Check whether there is an existing pattern nearby
4. Choose the smallest change that solves the problem

## When refactoring
- Preserve behavior unless the task explicitly changes behavior
- Do not mix architecture overhaul with feature work unless requested
- Improve naming where it materially improves comprehension
