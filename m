Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333031;
	b=tJhzzFaWP/42TyVjMwalSpIZfh3UUVWf0uYk3p36gFZH0sWNYgDWX81ZwB/LSy8cK3Kn
	 D236dcEKt9g4XLePbsYa0CChPJ3un8YIGzXR9MQ798VcCnagmYKuwAKOCcMEDC7D3I+Z/
	 az00sbto/Bw1sYvdo7NJ0d97tr0iRaAfudKZ60ZSNtZ2Z3GFjfG1ZhhnQz3Cenr2G9dLb
	 SUv7oWlj1tV+0cdTkUm5jGHtCkmqOIL+NQaqCmzYEjtj+K5Gj0wsrJ40zPKiE4YPgfBCJ
	 tC4xLY1mvLQ1nBWsFJIos5e0FxQQ+jniSF+yGLq11IuI4I1WfCwzOJnuRkwUkdKaDQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333031;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2bxFbkXd/C22Stqz4q3pil/ToRGrK4AUJVeS7MtID6M=;
	b=NQ+toovU43q16Qk+O+x0KrImM4Ex80Rr5uTcegS63SG8AnPLCvnTR7RP2zRdwl1fsM4C
	 DSaI932eBWXfHNxkCnBPVAi2zX/bCbBwIjclSzqxkT+1C2w73hnybh3Jh1lEAL90Lu9BQ
	 gsGVkcF4MqguJBZopI/NB8Ifj8jxKGOi8KIO90NAbD7ljnWpQjCND5LZ+GulwHIIPouK9
	 OcXPQ17Y37qjyGZZGFQjbr+BFtKzWlVlOH+kYWDG5frNPAt24L6tGd/vykrEdsbAq5hc1
	 pOaA8zZ0Y7k0gLFYcUkhN3JxSaIMHhQCq0V/asVnlphDw25JEYsl6JfP0SCfpUIzAdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7I8FiuJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FDC606A32E;
	Tue, 15 Dec 2026 11:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7I8FiuJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797333031;
	b=DeQ205QMM6YpaMLzipbY/2ZfkHGI/7S/RResdrKo8KI1PdnTyM9BM6eNaVe+9qOOlZiy
	 SzsTrujcxLS5NZtVpXYKhZDo6lJgEI5E1i2jexHEQm81FSs3rZPAd3pogeNhXKpMbLJNp
	 xzbAr6byuAWzNaoQdj2Hdkr9g2RQTOZMjPN1C+vOIWsb+0r+SZSD72hnYk/QaLZeeYy97
	 wADKnj4PPLgKuhvupwekQaJmz1VEpXQhPF4dgsIcy/uDoysNZzUa1zzw2Z/QZJ3+UvCyz
	 v9XgxltNyNEnMl8jpJpCAcWAFCbX3tpFncqXnznxwYFX/DqijkTZxQOtlSYmcnw6scA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797333031;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2bxFbkXd/C22Stqz4q3pil/ToRGrK4AUJVeS7MtID6M=;
	b=KsUemNuddKACOxCDOc5JJgc0j4pllgpYtEcEvqCJfMWXPVFIEAud7Gl4BfY99SgBjI3o
	 15zJrVLQMUsaq91fL3UTdFyf/kopB1RUQChabbcrs/obn/6NikUqfibPvseWm7SSfeqKt
	 5mekAlIlSrQndWbMlUHDltBnmVr6JZaXCC04HmSWTL4XfR/sj8DUyem2MTM4T5WHpZuZr
	 O1uYVO786AuskmUGbnLUW7QPxeYMW1lDL3Ico91cjLThduglqeYgLMPubBXJdJIaLtigH
	 MqkwuJDzf9slzYKIO7sn/Jc6RODV5BozDswSqec7sBDEaaDkxz7iEJkZJ9Ek+Z7bHcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23A081F01567;
	Tue, 15 Dec 2026 11:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333031;
	bh=2bxFbkXd/C22Stqz4q3pil/ToRGrK4AUJVeS7MtID6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e7I8FiuJlo0vpgXN9GcNA7gBRbQf61PWmKqRZcq1iAiB6iTjDbmCLvVFY6mFMl3f2
	 NUqyhf+djNaFRAEDdnTEWGnH3Q7QA0FjSfaZbEGzlRP55w2/QuPPpsbtv1iGBT6XI3
	 uZNgoUWN+TRoxWeW5uTtL3aWdhKbRIIFQvyKK71DinbBpJq7bYGEC0R347LqQwmqam
	 5jEcYHeVyYCgnzyBdmnvc+7yEjIrCu9XazkqtbeIzy5WaS7Gh06psKjOSoFEGyW2wt
	 xyK+fE+VELqp+EwsHXVOShMNOyvbm6tmt7y330NPKFO0Jfu4KE5hiNnocLqA5XH5Kj
	 I1o1tyXoZFxrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 97286540CB;
	Tue, 15 Dec 2026 11:10:30 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:10:30 +0000
Subject: [PATCH v3 2/2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-sdhci-msm-v3-2-f29a635ae302@gmail.com>
References: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
In-Reply-To: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
To: ulfh@kernel.org, adrian.hunter@intel.com, 
 konrad.dybcio@oss.qualcomm.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-mmc@vger.kernel.org, andersson@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797333029; l=4071;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=83vZq6MoS1p+d/aOaO8aTDOdXK9uLeIS0vIqGBwoiYA=;
 b=DYrsO74CI4shqyXKxsqpljHjDHEKqb0jYccC1FeOF+jSfF4D5y4icnCt7fyoCbNqkgYFcdPig
 Fpr+ERQ2DOnC2/0iBijKMAeZkp0xuMCBS0L8m0XbDz8B5jpBcJqsxGB
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
the SDR DLL config or resuming the ICE fails after that, it returns the
error with the clocks still enabled. On the ICE error path the OPP
performance vote also stays in place.

The PM core then keeps the device in the suspended state, so
sdhci_msm_runtime_suspend() does not run and nothing disables the clocks
or drops the vote.

On both error paths, disable the clocks first and then drop the
performance vote, as sdhci_msm_runtime_suspend() does. On the DLL error
path the vote has not been taken again yet. The OPP core returns early
in that case, so dropping it there is harmless.

sdhci_msm_remove() resumes the device, accesses its registers and then
disables the bulk clocks. If that resume fails on one of these paths,
the clocks are now off at that point. Enable them again in this case, so
that the registers can be accessed and the clocks are disabled only
once.

If the clocks cannot be enabled there either, remove() still accesses
the registers, as it already does today when runtime resume fails to
enable the clocks. Handling that would need changes in the SDHCI and
CQHCI teardown, so this patch does not try to.

Found with a static analysis tool and checked by hand.

Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated dynamically")
Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
For stable backports, this patch needs commit 01f5ac9f01b3 ("mmc:
sdhci-msm: Resume runtime PM before accessing registers on remove").
---
 drivers/mmc/host/sdhci-msm.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 399cc844ef5b..f270f265131b 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2925,17 +2925,26 @@ static void sdhci_msm_remove(struct platform_device *pdev)
 	struct sdhci_host *host = platform_get_drvdata(pdev);
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
 	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
-	int dead;
+	int dead, ret = 0;
 
 	pm_runtime_get_sync(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
 
+	/* A failed resume leaves the clocks off, but the registers are used below */
+	if (pm_runtime_status_suspended(&pdev->dev)) {
+		ret = clk_bulk_prepare_enable(ARRAY_SIZE(msm_host->bulk_clks),
+					      msm_host->bulk_clks);
+		if (ret)
+			dev_err(&pdev->dev, "Failed to enable clocks: %d\n", ret);
+	}
+
 	dead = (readl_relaxed(host->ioaddr + SDHCI_INT_STATUS) == 0xffffffff);
 	sdhci_remove_host(host, dead);
 
-	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
-				   msm_host->bulk_clks);
+	if (!ret)
+		clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+					   msm_host->bulk_clks);
 	if (!IS_ERR(msm_host->bus_clk))
 		clk_disable_unprepare(msm_host->bus_clk);
 }
@@ -2978,19 +2987,27 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto err_disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto err_disable_clks;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return ret;
+
+err_disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
+	/* Drop the performance vote once the clocks are off */
+	dev_pm_opp_set_opp(dev, NULL);
+
 	return ret;
 }
 

-- 
2.34.1


