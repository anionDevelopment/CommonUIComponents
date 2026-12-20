# readme-reference-images Specification

## Purpose

Defines the example-pictures which the readme of a code-unit shows: they are generated from what the visual-regression-tests render, so they show the component as it really looks instead of as it looked when somebody last took a screenshot by hand.

## Requirements

### Requirement: The example-pictures of a readme are generated, not hand-drawn

Every code-unit of this repository SHALL show its component in at least one picture in its readme (`<Code-unit>/ReadMe.md`), and every one of those pictures SHALL lie in `<Code-unit>/Other/Reference/Technical/Images`.

#### Scenario: A readme shows its component

- **WHEN** the readme of a code-unit is read
- **THEN** it shows at least one picture of the component, and every picture lies in
  `<Code-unit>/Other/Reference/Technical/Images`

### Requirement: The example-pictures are produced by regenerating the baselines

The example-pictures of a readme SHALL be produced by `<Code-unit>/Other/QualityCheck/UpdateVisualRegressionBaselines.py`, which writes them as a side-effect of regenerating the visual-regression-baselines (`task uvrb`).
None of those pictures SHALL be edited or replaced by hand.

#### Scenario: Baselines are regenerated

- **WHEN** the visual-regression-baselines of a code-unit are regenerated
- **THEN** the example-pictures of that code-unit's readme are overwritten with a current rendering of the
  component

#### Scenario: A normal test-run must not touch the example-pictures

- **WHEN** the visual-regression-tests run without regenerating baselines (a normal build or a pipeline-run)
- **THEN** the example-pictures are left unchanged

#### Scenario: A component changes its appearance

- **WHEN** the appearance of a component changes on purpose
- **THEN** the baselines and the example-pictures of its code-unit are regenerated in the same step, so the readme
  cannot show a state of the component which does not exist anymore

### Requirement: The example-pictures show the rendering of the Chromium-engine

For a code-unit whose visual-regression-tests render in more than one browser-engine, the example-pictures SHALL be the ones of the Chromium-engine: a readme shows one reproducible rendering, not one per engine.

#### Scenario: A component is rendered in several browser-engines

- **WHEN** the visual-regression-tests of a code-unit render its component in more than one browser-engine
- **THEN** the example-pictures of its readme are the renderings of the Chromium-engine
