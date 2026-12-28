# SPDX-License-Identifier: MPL-2.0
"""
    ViableSystems

Implementation of Stafford Beer's Viable System Model (VSM) and Checkland's Soft
Systems Methodology (SSM). Models organisational viability through five recursive
systems, variety checks, and algedonic alerts.

# Key Features
- VSM Systems 1-5 with `ViableOrganization` container
- Variety checking and algedonic alert signalling
- SSM CATWOE analysis and root definition generation
- Simulated annealing and genetic algorithm interfaces (placeholders: they return
  their input without optimising it)
- Boundary objects for inter-system knowledge sharing

# Example
```julia
using ViableSystems
org = ViableOrganization(
    "Acme Corp",
    [System1(:assembly, "Manufacturing widgets", true)],  # S1: operations
    "Shared scheduling",    # S2: coordination
    "Operations audit",     # S3: control
    "Market research",      # S4: intelligence
    "Board of directors",   # S5: policy
    1,                      # recursion level
)
check_variety(10, 7)        # environment variety, then system variety
algedonic_alert(org, "Performance drop")
```
"""
module ViableSystems

include("VSM.jl")
include("SSM.jl")
include("optimization.jl")
include("boundary.jl")

using .VSM
using .SSM
using .SystemOptimization
using .BoundaryObjects

# Re-export everything
export System1, ViableOrganization
export algedonic_alert, check_variety
export CATWOE, RootDefinition, analyze_problem
export simulated_annealing_optimize, genetic_algorithm_optimize
export SystemBoundaryObject, SharedModel, create_boundary_object

end # module
