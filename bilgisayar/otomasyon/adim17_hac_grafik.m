% Adım 17: haç PSO doğrulama grafiğini kayıtlı sonuçlardan yeniden çiz (CST gerekmez)
klasor = 'C:\projs\CST_Modeling\otomasyon\hac_pso_dogrulama';
aday   = readtable('C:\projs\CST_Modeling\otomasyon\hac_pso_adaylari.csv');

sekil = figure('Color', 'w', 'Position', [100 100 1200 650]);
for i = 1:numel(aday.f0)
    f0 = aday.f0(i);
    s  = load(fullfile(klasor, sprintf('hac_pso_%02dGHz_aday%d.mat', f0, aday.aday(i))));
    eksen = subplot(2, 3, i, 'Parent', sekil);
    h = plot(eksen, s.f, 20*log10(abs(s.S11)), s.f, 20*log10(abs(s.S21)), ...
        f0, aday.YSA_S11(i), 'ko', f0, aday.YSA_S21(i), 'ks', [6 14], [-10 -10], 'k--');
    set(h(1:2), 'LineWidth', 1.5);
    set(h(3:4), 'MarkerFaceColor', 'k');
    axis(eksen, [6 14 -25 0]);
    grid(eksen, 'on');
    xlabel(eksen, 'Frekans (GHz)');
    ylabel(eksen, 'dB');
    title(eksen, sprintf('%g GHz, aday %d', f0, aday.aday(i)));
    if i == 1
        legend(eksen, {'S11 (CST)', 'S21 (CST)', 'S11 (YSA)', 'S21 (YSA)', '-10 dB'}, ...
            'Location', 'southeast');
    end
end
saveas(sekil, fullfile(klasor, 'hac_pso_cst.png'));
fprintf('Kaydedildi: %s\n', fullfile(klasor, 'hac_pso_cst.png'));
