module

public import Article

/-!
Proof inventory in manuscript order. Each signature is printed before its
axioms. This file imports the proofs, not a list of assumed facts.
-/

@[expose] public section

#print SpectralEdge.Bernoulli.law
#print SpectralEdge.Bernoulli.prob
#print SpectralEdge.Bernoulli.matrix
#print SpectralEdge.ModelEdge.eig
#print SpectralEdge.ModelEdge.radius
#print SpectralEdge.ModelEdge.proportion
#print SpectralEdge.ModelEdge.Weak
#print SpectralEdge.ModelEdge.StrongTests
#print SpectralEdge.ModelEdge.Edge
#print SpectralEdge.Radial.supported
#print SpectralEdge.Radial.rotational
#print SpectralEdge.Manuscript.RadialLimit
#print SpectralEdge.ModelMoment.SmallLog
#print SpectralEdge.TreeSpace.iter
#print SpectralEdge.TreeSpace.limit
#print SpectralEdge.TreeSpace.regular
#print SpectralEdge.Envelope.upper

/- Model and inputs: The Bernoulli product law, multiplicities, weak convergence and the upper bound. -/
#check SpectralEdge.Bernoulli.prob_eq
#print axioms SpectralEdge.Bernoulli.prob_eq
#check SpectralEdge.Bernoulli.independent_entries
#print axioms SpectralEdge.Bernoulli.independent_entries
#check SpectralEdge.Bernoulli.entry_one
#print axioms SpectralEdge.Bernoulli.entry_one
#check SpectralEdge.Bernoulli.entry_zero
#print axioms SpectralEdge.Bernoulli.entry_zero
#check SpectralEdge.ModelEdge.average_roots
#print axioms SpectralEdge.ModelEdge.average_roots
#check SpectralEdge.ModelEdge.radius_order
#print axioms SpectralEdge.ModelEdge.radius_order
#check SpectralEdge.Verified.limiting_measure
#print axioms SpectralEdge.Verified.limiting_measure
#check SpectralEdge.Verified.unique_limit
#print axioms SpectralEdge.Verified.unique_limit
#check SpectralEdge.ModelEdge.complex_tests
#print axioms SpectralEdge.ModelEdge.complex_tests
#check SpectralEdge.ModelEdge.actual_upper
#print axioms SpectralEdge.ModelEdge.actual_upper
#check SpectralEdge.Plant.small_log
#print axioms SpectralEdge.Plant.small_log
#check SpectralEdge.ModelEdge.outer
#print axioms SpectralEdge.ModelEdge.outer

/- Theorem 1: Support of the unique limiting measure and its outer radius. -/
#check SpectralEdge.Verified.theorem_one
#print axioms SpectralEdge.Verified.theorem_one
#check SpectralEdge.Verified.results
#print axioms SpectralEdge.Verified.results
#check SpectralEdge.Manuscript.support
#print axioms SpectralEdge.Manuscript.support
#check SpectralEdge.Article.outer_radius
#print axioms SpectralEdge.Article.outer_radius
#check SpectralEdge.Article.no_annular_gaps
#print axioms SpectralEdge.Article.no_annular_gaps
#check SpectralEdge.Article.paper
#print axioms SpectralEdge.Article.paper

/- Corollary 2: A positive fraction above each smaller radius and the modulus at every fixed nonleading index. -/
#check SpectralEdge.ModelEdge.cutoff_average_le_proportion
#print axioms SpectralEdge.ModelEdge.cutoff_average_le_proportion
#check SpectralEdge.ModelEdge.positive_proportion
#print axioms SpectralEdge.ModelEdge.positive_proportion
#check SpectralEdge.ModelEdge.lower_tail
#print axioms SpectralEdge.ModelEdge.lower_tail
#check SpectralEdge.ModelEdge.edge
#print axioms SpectralEdge.ModelEdge.edge
#check SpectralEdge.Manuscript.corollary
#print axioms SpectralEdge.Manuscript.corollary
#check SpectralEdge.Verified.spectral_edge
#print axioms SpectralEdge.Verified.spectral_edge
#check SpectralEdge.Article.many_eigenvalues
#print axioms SpectralEdge.Article.many_eigenvalues
#check SpectralEdge.Article.edge_from_boundary
#print axioms SpectralEdge.Article.edge_from_boundary
#check SpectralEdge.Article.corollary_two
#print axioms SpectralEdge.Article.corollary_two

/- Section 1, atom at zero: Concentration of the zero-row count and the continuous test at the origin. -/
#check SpectralEdge.Bernoulli.zeroRows_concentration
#print axioms SpectralEdge.Bernoulli.zeroRows_concentration
#check SpectralEdge.Eigenlists.zero_rows_dvd
#print axioms SpectralEdge.Eigenlists.zero_rows_dvd
#check SpectralEdge.Eigenlists.zero_rows_le
#print axioms SpectralEdge.Eigenlists.zero_rows_le
#check SpectralEdge.ModelEdge.zero_rows_test
#print axioms SpectralEdge.ModelEdge.zero_rows_test
#check SpectralEdge.ModelEdge.zero_atom
#print axioms SpectralEdge.ModelEdge.zero_atom

/- Proposition 3 (Sections 2 and 6): Finite potentials, integrability and removal of the regularization. -/
#check SpectralEdge.Hermitization.potential
#print axioms SpectralEdge.Hermitization.potential
#check SpectralEdge.Jacobi.gram_det
#print axioms SpectralEdge.Jacobi.gram_det
#check SpectralEdge.Jacobi.potential_eq
#print axioms SpectralEdge.Jacobi.potential_eq
#check SpectralEdge.ModelMoment.second_moment_bound
#print axioms SpectralEdge.ModelMoment.second_moment_bound
#check SpectralEdge.Envelope.val_eq
#print axioms SpectralEdge.Envelope.val_eq
#check SpectralEdge.Envelope.val_bounds
#print axioms SpectralEdge.Envelope.val_bounds
#check SpectralEdge.Envelope.bounded
#print axioms SpectralEdge.Envelope.bounded
#check SpectralEdge.Envelope.limit_ae
#print axioms SpectralEdge.Envelope.limit_ae
#check SpectralEdge.Article.remove_regularization
#print axioms SpectralEdge.Article.remove_regularization

/- Lemma 4 and the radial derivative for a finite matrix: Block inverse, energy estimate, resolvent difference and paired trace. -/
#check SpectralEdge.BlockGreen.blocks
#print axioms SpectralEdge.BlockGreen.blocks
#check SpectralEdge.BlockGreen.paired_trace
#print axioms SpectralEdge.BlockGreen.paired_trace
#check SpectralEdge.BlockGreen.radial_hasDerivAt
#print axioms SpectralEdge.BlockGreen.radial_hasDerivAt
#check SpectralEdge.BlockGreen.resolvent_identity
#print axioms SpectralEdge.BlockGreen.resolvent_identity
#check SpectralEdge.BlockGreen.energy_inverse
#print axioms SpectralEdge.BlockGreen.energy_inverse
#check SpectralEdge.BlockGreen.entry_bound
#print axioms SpectralEdge.BlockGreen.entry_bound
#check SpectralEdge.BlockGreen.entry_lipschitz
#print axioms SpectralEdge.BlockGreen.entry_lipschitz
#check SpectralEdge.Jacobi.log_det_derivative
#print axioms SpectralEdge.Jacobi.log_det_derivative
#check SpectralEdge.Jacobi.radial_derivative
#print axioms SpectralEdge.Jacobi.radial_derivative
#check SpectralEdge.MeanGreen.deriv
#print axioms SpectralEdge.MeanGreen.deriv
#check SpectralEdge.MeanGreen.lip
#print axioms SpectralEdge.MeanGreen.lip

/- Proposition 5: Branch independence and convergence of the recursive messages on a common tree. -/
#check SpectralEdge.TreeSpace.count_law
#print axioms SpectralEdge.TreeSpace.count_law
#check SpectralEdge.TreeSpace.branch_law
#print axioms SpectralEdge.TreeSpace.branch_law
#check SpectralEdge.TreeSpace.count_branches_indep
#print axioms SpectralEdge.TreeSpace.count_branches_indep
#check SpectralEdge.TreeSpace.side_iid
#print axioms SpectralEdge.TreeSpace.side_iid
#check SpectralEdge.TreeSpace.sides_independent
#print axioms SpectralEdge.TreeSpace.sides_independent
#check SpectralEdge.TreeSpace.sides_same
#print axioms SpectralEdge.TreeSpace.sides_same
#check SpectralEdge.TreeSpace.good_ae
#print axioms SpectralEdge.TreeSpace.good_ae
#check SpectralEdge.Star.sum_contract
#print axioms SpectralEdge.Star.sum_contract
#check SpectralEdge.Star.msg_contract
#print axioms SpectralEdge.Star.msg_contract
#check SpectralEdge.Star.factor_product
#print axioms SpectralEdge.Star.factor_product
#check SpectralEdge.TreeSpace.iter_bounds
#print axioms SpectralEdge.TreeSpace.iter_bounds
#check SpectralEdge.TreeSpace.iter_cauchy
#print axioms SpectralEdge.TreeSpace.iter_cauchy
#check SpectralEdge.TreeSpace.iter_tendsto
#print axioms SpectralEdge.TreeSpace.iter_tendsto
#check SpectralEdge.TreeSpace.limit_bounds
#print axioms SpectralEdge.TreeSpace.limit_bounds
#check SpectralEdge.TreeSpace.recursion
#print axioms SpectralEdge.TreeSpace.recursion
#check SpectralEdge.Article.root_recursion
#print axioms SpectralEdge.Article.root_recursion

/- Lemma 6: Counting each ordered neighborhood and controlling boundary errors in the actual matrix column. -/
#check SpectralEdge.Neighborhood.count_labels
#print axioms SpectralEdge.Neighborhood.count_labels
#check SpectralEdge.Neighborhood.absent_card
#print axioms SpectralEdge.Neighborhood.absent_card
#check SpectralEdge.Neighborhood.mass_eq
#print axioms SpectralEdge.Neighborhood.mass_eq
#check SpectralEdge.Neighborhood.event_limit
#print axioms SpectralEdge.Neighborhood.event_limit
#check SpectralEdge.Neighborhood.cylinder_prob
#print axioms SpectralEdge.Neighborhood.cylinder_prob
#check SpectralEdge.Neighborhood.mass_limit
#print axioms SpectralEdge.Neighborhood.mass_limit
#check SpectralEdge.TreeGreen.leaf
#print axioms SpectralEdge.TreeGreen.leaf
#check SpectralEdge.TreeGreen.collect
#print axioms SpectralEdge.TreeGreen.collect
#check SpectralEdge.TreeGreen.eliminate
#print axioms SpectralEdge.TreeGreen.eliminate
#check SpectralEdge.TreeGreen.split
#print axioms SpectralEdge.TreeGreen.split
#check SpectralEdge.TreeGreen.combine
#print axioms SpectralEdge.TreeGreen.combine
#check SpectralEdge.TreeGreen.side
#print axioms SpectralEdge.TreeGreen.side
#check SpectralEdge.TreeGreen.paid
#print axioms SpectralEdge.TreeGreen.paid
#check SpectralEdge.TreeGreen.root
#print axioms SpectralEdge.TreeGreen.root
#check SpectralEdge.TreeGreen.transfer
#print axioms SpectralEdge.TreeGreen.transfer
#check SpectralEdge.TreeGreen.rows_root
#print axioms SpectralEdge.TreeGreen.rows_root
#check SpectralEdge.TreeGreen.rows_child
#print axioms SpectralEdge.TreeGreen.rows_child
#check SpectralEdge.TreeGreen.energy_le
#print axioms SpectralEdge.TreeGreen.energy_le
#check SpectralEdge.TreeGreen.propagate
#print axioms SpectralEdge.TreeGreen.propagate
#check SpectralEdge.TreeGreen.match_bound
#print axioms SpectralEdge.TreeGreen.match_bound
#check SpectralEdge.TreeGreen.err_limit
#print axioms SpectralEdge.TreeGreen.err_limit

/- Proposition 7: A uniform root, radial increments and passage to the limsup. -/
#check SpectralEdge.CouplingLimit.finite_limit
#print axioms SpectralEdge.CouplingLimit.finite_limit
#check SpectralEdge.CouplingLimit.from_finite
#print axioms SpectralEdge.CouplingLimit.from_finite
#check SpectralEdge.Neighborhood.actual_trace
#print axioms SpectralEdge.Neighborhood.actual_trace
#check SpectralEdge.Neighborhood.trace_limit
#print axioms SpectralEdge.Neighborhood.trace_limit
#check SpectralEdge.MeanGreen.at_origin
#print axioms SpectralEdge.MeanGreen.at_origin
#check SpectralEdge.MeanGreen.increment
#print axioms SpectralEdge.MeanGreen.increment
#check SpectralEdge.Envelope.increment_limit
#print axioms SpectralEdge.Envelope.increment_limit
#check SpectralEdge.Envelope.direction
#print axioms SpectralEdge.Envelope.direction
#check SpectralEdge.Envelope.derivative
#print axioms SpectralEdge.Envelope.derivative
#check SpectralEdge.Article.radial_derivative
#print axioms SpectralEdge.Article.radial_derivative

/- Lemma 8: The positive-regularization comparison uses just the fixed-parameter form of Lemma 13. -/
#check SpectralEdge.TreeSpace.regular_lt_one
#print axioms SpectralEdge.TreeSpace.regular_lt_one
#check SpectralEdge.TreeSpace.strict_mono
#print axioms SpectralEdge.TreeSpace.strict_mono

/- Proposition 9: Circular means, uniqueness, rotations and the two secants on either side of a continuity point. -/
#check SpectralEdge.LogKernel.circle_mean
#print axioms SpectralEdge.LogKernel.circle_mean
#check SpectralEdge.LogKernel.potential_mean
#print axioms SpectralEdge.LogKernel.potential_mean
#check SpectralEdge.LogKernel.clipped_eq
#print axioms SpectralEdge.LogKernel.clipped_eq
#check SpectralEdge.LogKernel.unique
#print axioms SpectralEdge.LogKernel.unique
#check SpectralEdge.Manuscript.rotation
#print axioms SpectralEdge.Manuscript.rotation
#check SpectralEdge.RadialCircle.clipped_ae
#print axioms SpectralEdge.RadialCircle.clipped_ae
#check SpectralEdge.RadialCircle.dense
#print axioms SpectralEdge.RadialCircle.dense
#check SpectralEdge.Secant.intermediate
#print axioms SpectralEdge.Secant.intermediate
#check SpectralEdge.Manuscript.clipped_secant
#print axioms SpectralEdge.Manuscript.clipped_secant
#check SpectralEdge.Manuscript.cdf_of_potentials
#print axioms SpectralEdge.Manuscript.cdf_of_potentials
#check SpectralEdge.Manuscript.radial_limit
#print axioms SpectralEdge.Manuscript.radial_limit
#check SpectralEdge.Article.radial_limit
#print axioms SpectralEdge.Article.radial_limit

/- Theorem 10: Cavity criterion at continuity points of the radial distribution. -/
#check SpectralEdge.Cavity.compound_poisson_cap
#print axioms SpectralEdge.Cavity.compound_poisson_cap
#check SpectralEdge.Cavity.cap_deficit
#print axioms SpectralEdge.Cavity.cap_deficit
#check SpectralEdge.Cavity.deficit_le_caps
#print axioms SpectralEdge.Cavity.deficit_le_caps
#check SpectralEdge.Cavity.edge_criterion
#print axioms SpectralEdge.Cavity.edge_criterion
#check SpectralEdge.Manuscript.edge_criterion
#print axioms SpectralEdge.Manuscript.edge_criterion
#check SpectralEdge.Verified.criterion
#print axioms SpectralEdge.Verified.criterion

/- Proposition 11 and the outer-radius argument: Uniform probability bound, positive tails and boundary support without using the disk conclusion. -/
#check SpectralEdge.Cavity.capped_message
#print axioms SpectralEdge.Cavity.capped_message
#check SpectralEdge.Cavity.cap_comparison
#print axioms SpectralEdge.Cavity.cap_comparison
#check SpectralEdge.Cavity.Law.laplace_bounds
#print axioms SpectralEdge.Cavity.Law.laplace_bounds
#check SpectralEdge.Cavity.Law.lower_y
#print axioms SpectralEdge.Cavity.Law.lower_y
#check SpectralEdge.Cavity.uniform_y
#print axioms SpectralEdge.Cavity.uniform_y
#check SpectralEdge.Cavity.noncollapse
#print axioms SpectralEdge.Cavity.noncollapse
#check SpectralEdge.Cavity.radial_gap
#print axioms SpectralEdge.Cavity.radial_gap
#check SpectralEdge.Cavity.limit_lt_one
#print axioms SpectralEdge.Cavity.limit_lt_one
#check SpectralEdge.Manuscript.noncollapse
#print axioms SpectralEdge.Manuscript.noncollapse
#check SpectralEdge.Radial.regular_radius
#print axioms SpectralEdge.Radial.regular_radius
#check SpectralEdge.Radial.annulus_point
#print axioms SpectralEdge.Radial.annulus_point
#check SpectralEdge.Radial.rotate_into_ball
#print axioms SpectralEdge.Radial.rotate_into_ball
#check SpectralEdge.Article.below_one_at
#print axioms SpectralEdge.Article.below_one_at
#check SpectralEdge.Article.below_one
#print axioms SpectralEdge.Article.below_one
#check SpectralEdge.Article.positive_tail
#print axioms SpectralEdge.Article.positive_tail
#check SpectralEdge.Article.boundary
#print axioms SpectralEdge.Article.boundary

/- Section 6, proof of Proposition 3: The bottom singular values, the upper cutoff at eigenvalues, joint truncation loss and the two limsup estimates. -/
#check SpectralEdge.LogKernel.floor_limit
#print axioms SpectralEdge.LogKernel.floor_limit
#check SpectralEdge.LogKernel.loss_series
#print axioms SpectralEdge.LogKernel.loss_series
#check SpectralEdge.LogKernel.loss_bound
#print axioms SpectralEdge.LogKernel.loss_bound
#check SpectralEdge.LogKernel.joint_bound
#print axioms SpectralEdge.LogKernel.joint_bound
#check SpectralEdge.LogKernel.joint_vanishes
#print axioms SpectralEdge.LogKernel.joint_vanishes
#check SpectralEdge.LogKernel.kernel_integrable_ae
#print axioms SpectralEdge.LogKernel.kernel_integrable_ae
#check SpectralEdge.Envelope.clipping
#print axioms SpectralEdge.Envelope.clipping
#check SpectralEdge.Envelope.point_loss
#print axioms SpectralEdge.Envelope.point_loss
#check SpectralEdge.Envelope.sandwich
#print axioms SpectralEdge.Envelope.sandwich
#check SpectralEdge.Envelope.good_sample
#print axioms SpectralEdge.Envelope.good_sample
#check SpectralEdge.Envelope.from_below
#print axioms SpectralEdge.Envelope.from_below
#check SpectralEdge.Envelope.from_above
#print axioms SpectralEdge.Envelope.from_above

/- Lemma 12: Pair and ordinary edges: deletion, restoration and size-biasing the Poisson count. -/
#check SpectralEdge.Star.restore
#print axioms SpectralEdge.Star.restore
#check SpectralEdge.Star.flow_reduce
#print axioms SpectralEdge.Star.flow_reduce
#check SpectralEdge.Star.pair_flow
#print axioms SpectralEdge.Star.pair_flow
#check SpectralEdge.Star.sum_rule
#print axioms SpectralEdge.Star.sum_rule
#check SpectralEdge.Star.pair_rule
#print axioms SpectralEdge.Star.pair_rule
#check SpectralEdge.TreeSpace.sums_eq
#print axioms SpectralEdge.TreeSpace.sums_eq
#check SpectralEdge.Campbell.size_bias
#print axioms SpectralEdge.Campbell.size_bias
#check SpectralEdge.JointCampbell.lintegral
#print axioms SpectralEdge.JointCampbell.lintegral
#check SpectralEdge.JointCampbell.integral
#print axioms SpectralEdge.JointCampbell.integral
#check SpectralEdge.TreeSpace.pair_mean
#print axioms SpectralEdge.TreeSpace.pair_mean

/- Lemma 13: Concavity on the simplex, the three differences, cancellation and cost of transferring weight. -/
#check SpectralEdge.Variation.tangent_coordinate
#print axioms SpectralEdge.Variation.tangent_coordinate
#check SpectralEdge.Variation.simplex_hessian
#print axioms SpectralEdge.Variation.simplex_hessian
#check SpectralEdge.Variation.simplex_tangent
#print axioms SpectralEdge.Variation.simplex_tangent
#check SpectralEdge.Variation.unused_extra
#print axioms SpectralEdge.Variation.unused_extra
#check SpectralEdge.Variation.D_nonneg
#print axioms SpectralEdge.Variation.D_nonneg
#check SpectralEdge.Variation.edge_remainder
#print axioms SpectralEdge.Variation.edge_remainder
#check SpectralEdge.Variation.shrink_cost
#print axioms SpectralEdge.Variation.shrink_cost
#check SpectralEdge.Variation.log_one_add
#print axioms SpectralEdge.Variation.log_one_add
#check SpectralEdge.Variation.raise_cost
#print axioms SpectralEdge.Variation.raise_cost
#check SpectralEdge.LocalCompare.Feasible.energy_gap
#print axioms SpectralEdge.LocalCompare.Feasible.energy_gap
#check SpectralEdge.LocalCompare.Optimal.expansion
#print axioms SpectralEdge.LocalCompare.Optimal.expansion
#check SpectralEdge.LocalCompare.cost_le
#print axioms SpectralEdge.LocalCompare.cost_le
#check SpectralEdge.LocalCompare.three_gaps
#print axioms SpectralEdge.LocalCompare.three_gaps
#check SpectralEdge.LocalCompare.bound
#print axioms SpectralEdge.LocalCompare.bound
#check SpectralEdge.Joint.Data.pair_zero
#print axioms SpectralEdge.Joint.Data.pair_zero
#check SpectralEdge.Joint.Data.ordinary_zero
#print axioms SpectralEdge.Joint.Data.ordinary_zero
#check SpectralEdge.Joint.Data.flux_zero
#print axioms SpectralEdge.Joint.Data.flux_zero
#check SpectralEdge.Joint.Data.gain
#print axioms SpectralEdge.Joint.Data.gain
#check SpectralEdge.Manuscript.comparison
#print axioms SpectralEdge.Manuscript.comparison

/- Lemma 14: Two transform endpoints, exclusion of a positive constant limit, the uniform lower-tail estimate, and moment absorption. -/
#check SpectralEdge.Moment.Samples.u_bound
#print axioms SpectralEdge.Moment.Samples.u_bound
#check SpectralEdge.Moment.Samples.split_bound
#print axioms SpectralEdge.Moment.Samples.split_bound
#check SpectralEdge.Moment.Samples.pair_bound
#print axioms SpectralEdge.Moment.Samples.pair_bound
#check SpectralEdge.Moment.two_point
#print axioms SpectralEdge.Moment.two_point
#check SpectralEdge.Moment.two_point_deficit
#print axioms SpectralEdge.Moment.two_point_deficit
#check SpectralEdge.Moment.subcritical_atom
#print axioms SpectralEdge.Moment.subcritical_atom
#check SpectralEdge.Profile.shape_exists
#print axioms SpectralEdge.Profile.shape_exists
#check SpectralEdge.LaplaceBounds.pointwise_upper
#print axioms SpectralEdge.LaplaceBounds.pointwise_upper
#check SpectralEdge.LaplaceBounds.pointwise_lower
#print axioms SpectralEdge.LaplaceBounds.pointwise_lower
#check SpectralEdge.Profile.Along.lower
#print axioms SpectralEdge.Profile.Along.lower
#check SpectralEdge.Profile.Along.upper
#print axioms SpectralEdge.Profile.Along.upper
#check SpectralEdge.Profile.Along.endpoints
#print axioms SpectralEdge.Profile.Along.endpoints
#check SpectralEdge.Profile.Along.positive
#print axioms SpectralEdge.Profile.Along.positive
#check SpectralEdge.Balance.ordinary
#print axioms SpectralEdge.Balance.ordinary
#check SpectralEdge.Balance.pair
#print axioms SpectralEdge.Balance.pair
#check SpectralEdge.Balance.bound
#print axioms SpectralEdge.Balance.bound
#check SpectralEdge.CampbellPair.bound
#print axioms SpectralEdge.CampbellPair.bound
#check SpectralEdge.EscapeBounds.largeX
#print axioms SpectralEdge.EscapeBounds.largeX
#check SpectralEdge.EscapeBounds.smallU
#print axioms SpectralEdge.EscapeBounds.smallU
#check SpectralEdge.EscapeBounds.truncX
#print axioms SpectralEdge.EscapeBounds.truncX
#check SpectralEdge.EscapeBounds.truncInv
#print axioms SpectralEdge.EscapeBounds.truncInv
#check SpectralEdge.EscapeBounds.small_ball
#print axioms SpectralEdge.EscapeBounds.small_ball
#check SpectralEdge.Profile.finite_bound
#print axioms SpectralEdge.Profile.finite_bound
#check SpectralEdge.Profile.Along.zero
#print axioms SpectralEdge.Profile.Along.zero
#check SpectralEdge.Profile.impossible
#print axioms SpectralEdge.Profile.impossible
#check SpectralEdge.Profile.uniform_small_ball
#print axioms SpectralEdge.Profile.uniform_small_ball
#check SpectralEdge.Profile.uniform_bounds
#print axioms SpectralEdge.Profile.uniform_bounds
#check SpectralEdge.TreeSpace.moments
#print axioms SpectralEdge.TreeSpace.moments

/- Section 7, completion of Theorem 1: Strict increase at two continuity points, mass in open annuli and rotation into each ball, including the origin and boundary. -/
#check SpectralEdge.TreeSpace.growth
#print axioms SpectralEdge.TreeSpace.growth
#check SpectralEdge.Manuscript.annular_gain
#print axioms SpectralEdge.Manuscript.annular_gain
#check SpectralEdge.Radial.disk_in_support
#print axioms SpectralEdge.Radial.disk_in_support
#check SpectralEdge.Paper.small_positive_moment
#print axioms SpectralEdge.Paper.small_positive_moment
#check SpectralEdge.Paper.AtRadius.below_one
#print axioms SpectralEdge.Paper.AtRadius.below_one
#check SpectralEdge.Paper.AtRadius.moment
#print axioms SpectralEdge.Paper.AtRadius.moment
