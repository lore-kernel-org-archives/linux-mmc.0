Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333031;
	b=Csa1ob4uYfEvj3Zsc1QVwPtlh/UzAzvwR2EkoCj/JlmNJpt3BuAtHxsOC1ldYDC+FzUa
	 WulOtPLN/rL/rhMRol2YMboHgzZfLfRCrunXaMEfXjuctvOmx63bMxWbILGIjQSoOhWpE
	 V+EqFbhwu2v2QeUjDFDziBGv4LLErHbLvnGKMza25qZg+WfAK6yiy2Rna7LepWu1f5ioA
	 bqwB3GSVVcSY9OeSMej6FyJwCb5xwBQN/jcwEW7dDw+TyzXvQ36RQGYL1jDD+a+B6Ur66
	 ku2x0+lDVMc84/sGM8quRaeH/r2vr7EQqaPcUHndRKNe5GLI6kTpW1jYqIWjSI17vfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333031;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=V5t2Ft6LSJweF7bZHraR2mqBcyTH2zqxyTOkzxiO57U=;
	b=2y5D2HQKmReThUoDmKDmV/pok8kyWCLWG1qWROvf9peSg4+vLdcLlHEvb9x1XUo4EOtn
	 qIZr6dQVkP05Lr7Zwo++D/fZfwXe16A22Ac4If6/xdHUKInu3DjLY2zm91i+ryAeBOqEC
	 VU4WpX+HkILM+RM7y9Uj06NS6iCTowt3zPx3wEQtZbLwtjT46bjnGG59FN9Ai11n8U8gh
	 2K4rX9bjjX2KGDpFH2F9MsFXxhJ4HBPp4Hb/J6GY2+F1astq58WQqb5V4SDLe5VfcrRcF
	 1Mwf/ZzVbGMDFf9gfGr+FphM995Zt5F30EODgQ8I/cT6+VH2OTmuk+x/5SbCALAwLeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNIRxTc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3106606A326;
	Tue, 15 Dec 2026 11:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNIRxTc+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797333031;
	b=eyj65WQ0J7TvJY0kvgnPbGs2EuSytpjpclPHau1a3asr9Z+cazRLxJYAQAwtCgAVg77w
	 zj7urL7kRJzshkqKmN5HoL42NlvQxBEzyeNFPTlv8xdMevpQIhnqEADBmLzLPyotoonf/
	 i0M71NTomiaselxFeBSKlNTY22n9f9lxFcEAOnHynyKSxaJGlEzsZF/5Yi8oAHQnD1HL8
	 K8qA6HTjyRaDSwpsaATiwA1ohAgwppTTs6gj0JZSyCfZgewchSGimT6dRz6V0OyYbesqN
	 MrkE00/Q+HNuaPtvV4n1Sl0GowcmzOvcv+8oF9b8LQELMh7PEwS1JxFV35uJJ5WNLrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797333031;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=V5t2Ft6LSJweF7bZHraR2mqBcyTH2zqxyTOkzxiO57U=;
	b=WpcLM9IYHjpTMMwdGTwXAJLnFMrBNFMPdE0wgyQ2znNg2BNOYN0GszySA5yVH5UI93xw
	 8Ox8LYKyytlFkWVvlInUc7rpDZJLW5HvKczuV9VFcTJIqFHuSRvxA38NIEz5FHpSMPwjz
	 C1Xl+AoxWypYrmivC7nkMcQ4N7Eih7vDLRvtbqQJiA+3Vr4CbRTbCyks3WlvruPI3+JPw
	 AxNEf3T4eUAkHT6/8Q6drqqPsKfjCjW39JJkWtiVhB+gthW3WSaFkz6Gwe52m0+HdqgZF
	 HlMSnFGhhkYJ43AWdrgqdozsaYcMdFzjt/XNGJrymbFvT5GxhQGom7Q00L5/T0aTb0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D378D1F01566;
	Tue, 15 Dec 2026 11:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333031;
	bh=V5t2Ft6LSJweF7bZHraR2mqBcyTH2zqxyTOkzxiO57U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZNIRxTc+0GLodRH1yH7n/OuT/WReSVTgXJuum1egjCNV+Ho6bcgRfmdN3pf3IpUay
	 77VpCV/w6somIolMwi7KCWjgDy5hJPDXRjqQnm4ERBU/yIuTcvMIBGEXFGNtE90Pf8
	 Mvpuu3L4dhlgchDs326w6Pdw07WwTePEmBb7e8TKHDvjYoLAEtMRn2w4QNF5f1TrLH
	 5ANtfAzFUW53s2D30rl4/0OpVk3TAEOEaGR7vcJSzEM659WiG/a60IRENcxV22nmB6
	 jZgNNS4x23KtlOzlF7ha0Nx/R+FmthMisU7XyL96JLD/2qkahpbjGdaXgGWZZb6ykz
	 qheJV7ZVkxg2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EF5C540C7;
	Tue, 15 Dec 2026 11:10:30 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:10:29 +0000
Subject: [PATCH v3 1/2] mmc: sdhci-msm: Disable clocks before dropping the
 performance vote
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
Message-Id: <20261215-sdhci-msm-v3-1-f29a635ae302@gmail.com>
References: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
In-Reply-To: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
To: ulfh@kernel.org, adrian.hunter@intel.com, 
 konrad.dybcio@oss.qualcomm.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-mmc@vger.kernel.org, andersson@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797333029; l=1451;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=mECRrpE9+Cz0QbS+iJpvMleqv3IMswfaduHiNsHW+9k=;
 b=+XXq5YCzwDA3Nz+DdwPmjfHlpqcDfNOXt5B7+4yueXu8k6dIgiec3doiz7vityQR5D9upHMsv
 BYGJTPbX3/IDsv3LEAvTF+PGt5ccAXTs9yANFxjfFYih9N26MlGWEW4
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

sdhci_msm_runtime_suspend() calls dev_pm_opp_set_rate(dev, 0) and then
disables the bulk clocks. Despite its name, dev_pm_opp_set_rate() with a
rate of 0 does not touch the clock. It only drops the performance vote,
so the core clock keeps running without the vote until it is disabled.

Disable the clocks first and then drop the vote. Use
dev_pm_opp_set_opp(dev, NULL) for that, because it does the same and
makes clear that only the vote is dropped.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/mmc/host/sdhci-msm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..399cc844ef5b 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2951,10 +2951,10 @@ static int sdhci_msm_runtime_suspend(struct device *dev)
 	host->runtime_suspended = true;
 	spin_unlock_irqrestore(&host->lock, flags);
 
-	/* Drop the performance vote */
-	dev_pm_opp_set_rate(dev, 0);
 	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
 				   msm_host->bulk_clks);
+	/* Drop the performance vote once the clocks are off */
+	dev_pm_opp_set_opp(dev, NULL);
 
 	return sdhci_msm_ice_suspend(msm_host);
 }

-- 
2.34.1


