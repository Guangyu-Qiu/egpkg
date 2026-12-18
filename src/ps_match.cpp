#include <Rcpp.h>

using namespace Rcpp;

//' Match the nearest neighbor
//'
//' Finds the nearest neighbor for each element in a numeric vector.
//'
//'@param x A numeric vector.
//'
//' @return A list with two vectors (`indices`, `values`).
//' @examples
//' set.seed(648)
//' x <- runif(10)
//' ps_match()
//' @export
// [[Rcpp::export]]
List ps_match(const NumericVector & x) {

  int n = static_cast<int>(x.size());

  IntegerVector indices(n);
  NumericVector values(n);

  for (int i = 0; i < n; ++i) {

    // Maximum value
    double cur_best = std::numeric_limits< double >::max();
    int cur_i = 0;

    for (int j = 0; j < n; ++j) {

      // We can't compare to oneself
      if (i == j)
        continue;

      // If it is lower, then update
      if (std::abs(x[i] - x[j]) < cur_best) {

        cur_best = std::abs(x[i] - x[j]);
        cur_i    = j;

      }

    }

    // In the end, we register the result
    indices[i] = cur_i;
    values[i]  = x[cur_i];

  }

  return List::create(
    _["match_id"] = indices + 1, // We add one to match R's indices
    _["match_x"]  = values
  );

}
