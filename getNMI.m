function NMI = getNMI(A,B)
% Author: Sema Athamnah
% Email: athamnah@msu.edu
% Affiliation: Department of Biomedical Engineering
%              Michigan State University
%
% Compute normalized mutual information between two community partitions.
% Original implementation: R. G. Bettinardi.
% References: Kuncheva & Hadjitodorov (2004); Alexander-Bloch et al. (2012).

if nargin < 2
    error('One of the two inputs is missing !!!')
end

N  = numel(A);
Ca = unique(A);
Cb = unique(B);
N1 = zeros(length(Ca)*length(Cb),1);
D1 = zeros(length(Ca),1);
D2 = zeros(length(Cb),1);

n1_k = 0;

for i = [Ca]'

    N_idot   = sum(A==i);
    D1(i) = N_idot * log(N_idot/N);

   for j = [Cb]'

       n1_k = n1_k + 1;

       N_dotj = sum(B==j);
       N_ij   = sum(((A==i) + (B==j))==2);
       conf(i,j)=N_ij;

       if N_ij == 0
           N1(n1_k) = 0;
       else
           N1(n1_k) = N_ij * log( (N_ij*N)/(N_idot*N_dotj)  );
       end

       D2(j) = N_dotj * log(N_dotj/N);

   end
end

NMI = (-2 * sum(N1) ) / ( sum(D1) + sum(D2) );
