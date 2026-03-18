# Museum Itinerary AI

This project is a **Knowledge-Based System (KBS)** that builds a personalized museum route using rule-based AI.
It recommends artworks and a visit plan that best fit a visitor group, while considering time limits and user preferences.

## Developers

- [Federica Caretta](https://www.linkedin.com/in/fcarettacortegiani/)
- [Alex Jimenez Sanso](https://www.linkedin.com/in/alex-jimenez-sanso/)
- [Carlos Lesmes](https://www.linkedin.com/in/carlos-lesmes-b17130251/)


## Project description

Museum visits can involve many artworks across multiple rooms, styles, artists, and historical periods, making it hard for visitors to choose what to see and in what order.

The system collects high-level visit inputs (days, hours per day, group size, children presence, and art knowledge) together with preference signals (artists, styles, themes, and periods), then builds a visitor profile and applies rule-based reasoning to generate recommendations.

The architecture is organized into several modules:

- Question Module: collects user inputs and preferences.
- Abstraction Module: converts raw values into higher-level concepts such as group type, patience level, visit duration, and expected complexity.
- Selection Module: identifies candidate artworks for recommendation.
- Heuristic Association Modules: match artworks with the visitor profile and estimate visit time compatibility.
- Refinement Module: filters and adjusts recommendations to satisfy practical constraints.
- Output Module: returns the final ordered list of artworks and suggested visit path.

The goal is a coherent, efficient itinerary that adapts to the group profile and remains feasible under real time constraints.

This project was developed as part of the Artificial Intelligence course at FIB-UPC (Universitat Politècnica de Catalunya).

## Technologies used

- CLIPS (rule-based reasoning engine)
- Knowledge representation with rule/templated facts
- Ontology-backed domain data (`exportedOntology.xml`)

## How to run

The project is executed with CLIPS using the entry file `start.clp`.

1. Open a terminal and change to the project directory.
2. Start CLIPS.
3. In the CLIPS prompt, load and execute:

```clips
(batch start.clp)
```

## Repository files

- `start.clp`: entry file that initializes and runs the system.
- `rules.clp`: rule base implementing the inference flow.
- `instances.clp`: initial instances/facts used by the system.
- `exportedOntology.xml`: ontology and domain knowledge used for recommendations.