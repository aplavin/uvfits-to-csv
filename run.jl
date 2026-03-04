using VLBIFiles
using QuackIO
using Uncertain
using Unitful: ustrip, @u_str

inpath = ARGS[1]
outpath = splitext(inpath)[1] * ".csv"

uv = VLBI.load(VLBI.UVData, inpath)
tbl = uvtable(uv)
tbl = VLBI.average_data(VLBI.GapBasedScans(), tbl)
tbl = VLBI.uvtable_values_to(IPol, tbl)

out = map(tbl) do row
    uv_wl = UV(row)
    freq = row.freq_spec.freq
    λ = u"c" / freq
    uv_m = uv_wl .* λ
    a = abs(row.value)
    ant1, ant2 = VLBI.antenna_names(row)
    (;
        datetime = string(row.datetime),
        ant1 = String(ant1),
        ant2 = String(ant2),
        u_wl = uv_wl.u,
        v_wl = uv_wl.v,
        u_m = ustrip(u"m", uv_m.u),
        v_m = ustrip(u"m", uv_m.v),
        freq_ghz = ustrip(u"GHz", freq),
        amplitude = U.value(a),
        error = U.uncertainty(a),
    )
end

write_table(outpath, out)
println("Wrote $(length(out)) rows to $outpath")
