Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980673;
	b=lK/KvXCW2iPNZCWv8tYjUoxIAjjHMRJ0TJiaRl1SHnh6KEgmy0Fg1Qiq2DHLs3D9N6Ne
	 U4H7K2n+X0yKY32Ae4sWpgenAvlZYSRwz5UtoP6dmSJO+upQ2cM0x+vyvVRxh+phSTw7I
	 fwBvvtmUM3868nM41sIzi0jBdg8a7VHjAuh1wueb8c2pdXcc4eqxNO6Brz8mMZWKd+4Xp
	 75Pnj/FHyr0x0voZEK8Lvhh7WIy06N6a25L2FFmXWmvfZ0/npCicQ7iLhnXYz514GXEU6
	 SjgtA2YnGVcxu5kcC9kCQxXB2R8nNU9uyHuLD0+5yJkuVyc+O7yxYpMY/iQIG3pqoGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WhCt4van0xW8B/WCgJJ2XL6cbM8pqOwbZ5M+iQBffhs=;
	b=BRrzlqXNipgNqfo3C+CK/TTXl1segLMq7wQEpGgjUDqbuI08K7LEsmOlfsBYN+jNvFEB
	 byvqWQejcw4j07dugGD8obCdOVA8ER0BI1xgkgpPLp8wkd5ij89LseHIWmCMEkrTnxbH/
	 eK12LZk2H3XTJJepdQXUd46VPE2BD2xaLrZ0nfiCvMULBbyMywLQBVrNfrhHNVNWZlyFA
	 D0BqT5LTLaFEEDRjeXuAtvCBLcoTq7qLqJI5L2a7ny3q+KPH2CoeYmPRmijjASbDgc1Rx
	 GEOmx65aP1Wh4qHOEq0WT2Py3/OkL0sScwKrKNYRQVvPwey+0fkBTmq7fVvto0xqP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hc/nBlRS";
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA1C606A31C
	for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 19:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc/nBlRS
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso9395866e87.0
        for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 11:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980671; x=1796585471; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WhCt4van0xW8B/WCgJJ2XL6cbM8pqOwbZ5M+iQBffhs=;
        b=hc/nBlRSSZVjX00zg3HyXHtCi2hCYslzWcVNyrqBbnxGnZr9mbaoRmPnJPLhwRTLc1
         Y3O3J2+4Dqv5tpbL3qGqKbSWQrGmxjp9/1XSH3mTaGjQ5d1Na7Vzgrz6QNnB2ckoc4GJ
         WBQf2NB4EmQSa3eloBPo9U/HVtwMk/jtbleRGYMaX1K02TXO8bkWkoq07KJG16oipuTD
         pv9FC65S7ozGaqWEBAqX5FVoCHRa9I4n4W4O8Ve6aLrEdUHgGxyl2oxAiFk4FnjErXq7
         qESz8iXypSnz3ktnG4IAPnp7I2qTuVfHO1BS+obiivtQRgdAYyF12DMejSHiwRjr9ZUx
         WxKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980671; x=1796585471;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WhCt4van0xW8B/WCgJJ2XL6cbM8pqOwbZ5M+iQBffhs=;
        b=0AU+CACihddaGuh9aSWo+UdcmoVMwfiyhsJMN+Tx/AiRkbKFbNQv1TvhsWOmIUNzH1
         SGliQYorkHdmMZ37zn0oVwE1OAzJvF07g0kIotyKD6DutOAQbPB4tJmc3s2R3Vx/x3HW
         bWKq+c2nIDWJq4Oa06evUKUr8FvgowNNZMHl+CzW5rOBBj/CPqPxqF4DIIUNda89weZ/
         TyR+fmLGFESiqpdb6Z05ZCuygamhIR6WXOaFsVVlCNcOul0NN8Nove2Slo+h2GymPV9S
         NA2pK5ahg81rLRIifaWu+PIaw9cf5Tp39j1NjG8t51PXRErwGlug5wWHiKDQsJ0FmOjc
         O/Mg==
X-Gm-Message-State: APuU4Z+8PjHauRrlwQfZOZe/mELLeSMtIfeJPfD4i4LebdtnHyDfRn6R
	70S+ufDkjH3vllflDaHXR5whyc+FjkRC9GJkvJhfIsf0D+32rBr35trdKESNHa+T
X-Gm-Gg: AZFdTZf7uHPONomnMHSOFkleuDMjNDDaiDB/EdnFaS6AW5Zg+4CEaLA0H0yB/q4BAH4
	PVjJbslejD+DSxIFC5xE1malvnRZULrsK5t3n8Qyn+JgRBo8wjTMRoU7/jMfLBOL3/HEwLHBVDS
	XRnWd2nwQ6i/E2l69kJA6iQNXc1uDhof6dPMVmrkwtYZ8tYBuVh0d0KdEKgb7wQaFSEPqgJaBNi
	J6ZqTDefdnJTNd2fLQAbR2oa2APIp24w2bvO/SNVrCuTHACAUthCeGbaofx/YcIzH4hrsjeYCZJ
	HfUsk5WgE7LodVxiqbiAhl5vP6x3ZoYpLOrF8bN9DjuMyNicgMaWn4wW1auscSqDpF4Zq2jkDcv
	LAVtNuKCjyHkg2qo3rss5prlzGWFT1vvwU9ZIvpAzxFvyte5Kx+EYDD0GXC2kenjXGYLUn/Nx2j
	x93ItIqn57hRHQxiZ7X8A3m+OlACeAsFKMyIlp/rbxp9sZxFp7e1rh34pkeLq967w+voFCsxyv3
	xpvEjDdCAXJ5f5uwJaICcY0QONkx66ggaZgeeIw4KEMv40f/N9xEc84/2QLp87+GAAvBzmMSvaF
	QM7/Fz3O+E5lQtBrLGIbxuKJBzXCj6/UdwV8vG0nAqyx8ceTc8E=
X-Received: by 2002:a05:6512:1247:b0:5bf:cf80:aa76 with SMTP id 2adb3069b0e04-5c1bc57644cmr9007937e87.0.1795980670696;
        Sun, 29 Nov 2026 11:31:10 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:31:10 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH] mmc: pwrseq_simple: Fix clock cleanup after enable failure
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033743.2.9505410530891651581.pattern-ext-075.9@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

An external clock can fail to prepare even after lookup succeeds. For
example, the RK3399 Firefly uses RK808 CLKOUT2, whose prepare callback can
fail when updating the PMIC register.

The simple power sequencer sets clk_enabled even when
clk_prepare_enable() fails. At power-off, clk_disable_unprepare() then
tries to release references the sequencer never acquired. This can
trigger the clock framework's "already disabled" and "already
unprepared" warnings.

Set clk_enabled only when clk_prepare_enable() succeeds so that
power-off releases only clock references acquired by the sequencer.

Verification covered source inspection,
an x86-64 build of pwrseq_simple.o with OF and Common Clock Framework
enabled, git diff --check, and checkpatch.pl. No runtime or hardware
reproduction was performed.

Fixes: c13045b1e939 ("mmc: pwrseq_simple: Add optional reference clock support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/mmc/core/pwrseq_simple.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/core/pwrseq_simple.c b/drivers/mmc/core/pwrseq_simple.c
index c95cf16628ac1..b753c4bf486dd 100644
--- a/drivers/mmc/core/pwrseq_simple.c
+++ b/drivers/mmc/core/pwrseq_simple.c
@@ -64,10 +64,8 @@ static void mmc_pwrseq_simple_pre_power_on(struct mmc_host *host)
 {
 	struct mmc_pwrseq_simple *pwrseq = to_pwrseq_simple(host->pwrseq);
 
-	if (!IS_ERR(pwrseq->ext_clk) && !pwrseq->clk_enabled) {
-		clk_prepare_enable(pwrseq->ext_clk);
-		pwrseq->clk_enabled = true;
-	}
+	if (!IS_ERR(pwrseq->ext_clk) && !pwrseq->clk_enabled)
+		pwrseq->clk_enabled = !clk_prepare_enable(pwrseq->ext_clk);
 
 	if (pwrseq->reset_ctrl) {
 		reset_control_deassert(pwrseq->reset_ctrl);
-- 
2.34.1
