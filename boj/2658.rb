g=(12..120).map{_1/11+_1%11*1i}
t=g.select{$<.getc>?0}
t.permutation(2){|p,q|u=q-p
(u**4).imag==0&&(g.select{a,b=((_1-p)/u).rect;[a,b,1-a-b].min>=0}|v=[p,q,p+u*1i])==t&&(puts v.map(&:rect).sort.map{_1*" "};exit)}
p 0