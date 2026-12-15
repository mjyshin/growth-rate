function plot_data(data; size=(600, 200), kwargs...)
    fig = plot(xlab="Time", ylab="Incidence")
    plot!(data.train.t, data.train.y; lab="Train")
    plot!(data.test.t, data.test.y; lab="Test")
    plot!(; size=size, kwargs...)
    fig
end

function plot_estimate(waves, target=:growth_rate; past=true, current=true, kwargs...)
    n_past = length(waves.past)
    L = n_past + 1
    past = past == true ? (1:n_past) : past == false ? [] : sort(past)
    fig = plot()
    [plot!(wave, target; c=i, α=1/sqrt(length(past)+1), lab="Wave $i") for (i, wave) in zip(past, waves.past[past])]
    if current plot!(waves.current, target; c=L, lab="Wave $L") end
    plot!(; kwargs...)
    fig
end

function plot_posterior(waves; past=true, current=true, residual=true, kwargs...)
    n_past = length(waves.past)
    L = n_past + 1
    past = past == true ? (1:n_past) : past == false ? [] : sort(past)
    fig = plot()
    [plot!(wave; residual=residual, data=0, c=i, mc=i, α=1/sqrt(length(past)+1), lab="Wave $i") for (i, wave) in zip(past, waves.past[past])]
    if current plot!(waves.current; residual=residual, data=0, c=L, mc=L, lab="Wave $L") end
    plot!(; kwargs...)
    fig
end

function plot_forecast(waves; past=true, current=true, data=true, kwargs...)
    n_past = length(post.past)
    L = n_past + 1
    past = past == true ? (1:n_past) : past == false ? [] : sort(past)
    fig = plot()
    [plot!(wave; data=0, c=i, mc=i, α=1/sqrt(length(past)+1), lab="Wave $i") for (i, wave) in zip(past, waves.past[past])]
    if current plot!(waves.current; data=0, c=L, mc=L, lab="Wave $L") end
    if data plot!(fc.t, waves.data; data=0, c=L, lab="Truth") end
    plot!(; kwargs...)
    fig
end
