# Modelica Change Proposal MCP-0040</br>ExternalObject Aliasing
Martin Otter

**(In Development)**

# Summary
Allowing alias equations on external objects. (Especially with connect equations.)

# Revisions
| Date | Description |
| --- | --- |
| 2026-12-09 | Hans Olsson. Added based on PR. |

# Contributor License Agreement
To verify: All authors of this MCP or their organizations have signed the "Modelica Contributor License Agreement".

# Rationale
The library Manifold as well as the library Stream (see beta releases in the Libraries widget of modiator.com) need the feature to propagate external objects is connections. 
Manifold propagates meshes, Stream propagates external media.

The needed Modelica Language extension is minimal: 

# Backwards Compatibility
It is a pure extension and therefore backwards compatible.

# Tool Implementation
To verify: This is already supported in Dymola and in OpenModelica (OpenModelica prints a warning).

## Experience with Prototype
To verify: The prototype implementation has to be sketched and the experience gained with the prototype, especially the implementation effort. Furthermore, simple test cases have to be provided to profoundly illustrate the solution of the problem, and at least one description of an industry-size example to prove scalability of the solution.

# Required Patents
To verify: At best of your knowledge state any patents that would be required for implementation of this proposal.
# References
This PR is a compacted version of PR https://github.com/modelica/ModelicaSpecification/pull/3956 (that will be closed).
