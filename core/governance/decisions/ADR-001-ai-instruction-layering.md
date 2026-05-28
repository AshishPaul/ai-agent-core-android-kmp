# ADR-001: Layered AI Instruction System

## Status
Accepted

## Decision
Use a layered instruction system:
- reusable core under `ai/core/v1`
- project-specific context under `ai/project`
- active-task continuity under `ai/session`

## Rationale
This supports reuse across projects while preserving repository-specific guidance and cross-agent handoff.
