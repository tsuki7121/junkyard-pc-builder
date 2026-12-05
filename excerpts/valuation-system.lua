-- Excerpt from scripts/main.lua (single-file architecture, 7,072 lines total).
-- Part scoring, honest-price estimation and whole-build valuation.

function partScore(p)
    local t = p.tier or 1
    local q = partQuality(p)
    local base = t * 100 + q * 2
    if p.slot == "psu" then base = t * 60 + q end
    if p.slot == "hdd" then base = t * 80 + q end
    return math.floor(base)
end

-- 真正的新件：电脑城全新柜台买来、没修过、没翻新
function partIsGenuineNew(p)
    return p and p.source == "market" and not p.repaired
        and p.condition ~= "used" and not p.polished
end
-- 配件诚实价：全新件薄利 +12%；二手/翻新件优先按配件自身 used 字段（保值率已写进硬件表）
function partHonestPrice(p)
    if not p then return 1 end
    if partIsGenuineNew(p) then
        return math.max(1, math.floor((p.price or 50) * 1.12))
    end
    local u = p.used or math.floor((p.price or 50) * 0.52)
    local qMult = 1.16 + 0.16 * math.max(0, (partQuality(p) - 40) / 60)
    local v = u * qMult
    if p.repaired then v = v * 0.92 end
    return math.max(1, math.floor(v))
end
-- 散件上门安装调试手工费：35~45 币，同一件稳定不跳价
function partInstallFee(p)
    return 35 + ((p and (p.uid or 0)) or 0) % 11
end
-- 当全新卖的目标参考价
function partNewRefPrice(p)
    if not p then return 1 end
    local hp = partHonestPrice(p)
    return math.max(hp + 10, math.floor((p.price or math.floor(hp * 1.6)) * 1.10))
end
-- 一台整机的统一估值：诚实价 / 全新参考价 / 平均成色 / 旧件数 / 修过件数
function buildValuation(partsList, applyTools)
    local honestSum, newRefSum, qsum, usedCount, repairedCount, n = 0, 0, 0, 0, 0, 0
    for _, p in ipairs(partsList or {}) do
        n = n + 1
        local hp = partHonestPrice(p)
        honestSum = honestSum + hp
        newRefSum = newRefSum + math.max(hp, math.floor((p.price or p.used or 50) * 1.12))
        qsum = qsum + partQuality(p)
        if not partIsGenuineNew(p) then usedCount = usedCount + 1 end
        if p.repaired then repairedCount = repairedCount + 1 end
    end
    if applyTools then
        if G.tools and G.tools.tape then
            honestSum = honestSum * 1.03
            newRefSum = newRefSum * 1.03
        end
        if G.tools and G.tools.rgb then
            honestSum = honestSum * 1.05
            newRefSum = newRefSum * 1.05
        end
    end
    local honest = math.max(120, math.floor(honestSum))
    return {
        honest = honest,
        newRef = math.max(honest, math.floor(newRefSum)),
        avgQuality = (n > 0) and (qsum / n) or 0,
        usedCount = usedCount,
        repairedCount = repairedCount,
    }
end
function addPart(p)
    G.partsInv = G.partsInv or {}
    G.partSeq = (G.partSeq or 0) + 1
    p.uid = p.uid or G.partSeq
    p.quality = p.quality or (40 + (p.tier or 1) * 8)
    G.partsInv[#G.partsInv + 1] = p
    G.dex = G.dex or {}
