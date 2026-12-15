Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333031;
	b=Fnqwbf2ckDGPTeYUp9CGvV8Xd3RR7JsMHPPW0uRpRE2sDXQZUxu02UJsAV+v/7s3gjq1
	 L7PYcFZM0WcbqqEiV2Opkx26Q3nbg6jMfg3wVuGRv6ff35huqgzzdnmlG61c21qiYJeZv
	 xuadsIjltf4rBnV2UYQsCmob/1KltQSXkDa5Qs2MYXFk9zPY0kfLp8yLiq3Ma4aN9lf5h
	 /wuZdQOR4ow24Xh9uyOgIDcz5JnnpZ/X2dX3xq0InYnCfz3+5c2Jlm/rngfAl7gy4wLbY
	 rOiejb5jrXkqgebfC7bciFeBUfKjxkIyt8v4SvoacVFVAOismrEGhtFbaJdNb6CwFvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333031;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WFR7EvQM0E2qGwH1VonzKPlVJMI46+RVK/HqiHF/ywI=;
	b=VxPCCRW+7BhYiBg4ZBFi6xqVtCqCdiV+L09crriAI5qCU4Lv+UM7hTaHf98FAroUXTwG
	 DkZEDydWaGPH44zj1L4e9SCwAnm+lAWBWAAiWot8sItBpsm7U4C0Fh/3UdbdhOBCn8eHG
	 xzWCcXuYsUxkrwNSPt0f2YJz3lZGEdm5c86gVA2YXIOlUNuxVD3lLSBoxSwgcEGH3fT0p
	 kp3I2WVTb5mhEDVF99SHfE8tJ6eziwfkqmPrgl1TV6qIAU1ElVkc2OwBa3rRNF4/WnnRT
	 ekX3lDo80Qxek/DHsSUYTFdn8BOa3gG7GfligQHhulAZr4uOeJ2O75jBqTc7bCzD6GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcfnvfB5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70087606A31D;
	Tue, 15 Dec 2026 11:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcfnvfB5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797333031;
	b=kus49Ac8o6a54JKw5SZTk2XK8kcpP2icf1s+CzcMvXw3NIFTqj/WwEdFEBrbrFPTwADP
	 3hQSmw/v8vyDJ7UaeeRXrLeylnj3xCVGtrTArNNGtNacVTtXYegX3qg+NcnaDoEiaFaFm
	 F9GgRZB/L/s5WZvKdSZJyAOQVk4BnPJYhU7N1DcH0vnBW3ny/5/SaCay8SRr0/BN2ajS5
	 W+nc6e8gVbSs6l+NNOkvD9VX5oB4pR56s3JCcIB0fb3l+BATa3x7te0FOyLUMLykqCT6/
	 7Z7kKLXA2e83lZCDiS35mz795NxGZXJ8dHdQRwDZdI/SGVIjQdeY1Muj0C5xIw7PrXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797333031;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WFR7EvQM0E2qGwH1VonzKPlVJMI46+RVK/HqiHF/ywI=;
	b=cik6hvXmAc89m/WJS7BIGGlBy4zVSlyofw71pqgmEIS645C5WH6NMD+o7ZkaX5538tV2
	 IeLfqpJh4jj7b2LqwdvZh0itXP8xMU5N9z8R4WVM49sbTGefgmgnWGalJtEG5FtUHgELs
	 HqCKBJHAEQ49HFPYAvNkscA1YWYPS0jS0Ad3UTpSGAhwEVhGHMNa1GzWnSu/D1bJmcDmX
	 YMQoqPorgAS4t59AjY8Kw5W2a8Ocm06EW9We16yUQFgR2floD2MJJgATE536gj7ym3hDm
	 01Zy13g7C8eWsatS4om+BjMftaqYv+0rrYmQVS/78HDsT7LwWeVgKAXa3qr20HRkWTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 95D541F01564;
	Tue, 15 Dec 2026 11:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333031;
	bh=WFR7EvQM0E2qGwH1VonzKPlVJMI46+RVK/HqiHF/ywI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DcfnvfB5LekS6P5sgugZS3Mslw9LJvN1YEaI69I3yGIa/kSPMd9lNGJFK92FKhSGB
	 TGuPtxqdzCSwIJ4eMPz/3eEgUUDiJOIxVs1bwENpcuJ39iO7QOIhOuR6WlEdw7tt+j
	 BesQKyxNw2lOLoZEvkMgcWPB9Bk/RgQZfN+KjE4P4ikLgqsPlDs3IrNx659qJLUlSQ
	 8zl0UBdSYhbjt8qwR1PrT6u5AbRiGqWthFy8fsrWS52CsRgHVlpK9Vg8wDBmizGtfB
	 JX/fZAx1Qm5UzmjoHL8kotv/z9AAdl05tr97dPYz/ag1DRIiSWQS/sG/qXKvsy/f4t
	 17t/fDIRHBNGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 242F5540C3;
	Tue, 15 Dec 2026 11:10:30 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
Date: Tue, 15 Dec 2026 11:10:28 +0000
Message-Id: <20261215-sdhci-msm-v3-0-f29a635ae302@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACQgIWsC/yXM3wpAMBSA8VfRubayYeJV5MK2g6P8aQcpeXfD5
 a++vgsYPSFDFV3g8SCmZQ5I4wjs0M49CnLBoBKlpZK5YDdYEhNPInOdLkuZt4U2EPrVY0fn96q
 b37ybEe32DuC+HwjZKiZtAAAA
X-Change-ID: 20261215-sdhci-msm-4df69915a76b
To: ulfh@kernel.org, adrian.hunter@intel.com, 
 konrad.dybcio@oss.qualcomm.com
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-mmc@vger.kernel.org, andersson@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797333029; l=1487;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=kXPqJ4jzCzMzTqBDC6Yp+1ukE3icZls9/Ks7e/li5B0=;
 b=asEEKSOB+csTnzazoOBRZzzO0MXnXcwXWhHJZUjOKb3otz8/0H4LPEVTE/5N6cjDsukQNBY0H
 DmZU3DRJFsmDw70u/sYnPxKmvY6JKsbPxjrEcBvwU1rGjUJPB+8TF2F
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

Patch 2 fixes two error paths in sdhci_msm_runtime_resume() that leave
the clocks enabled. Patch 1 is new and moves sdhci_msm_runtime_suspend()
away from dev_pm_opp_set_rate(dev, 0), so that both functions drop the
performance vote in the same way.

The series is based on mmc/next. Patch 2 needs commit 01f5ac9f01b3
("mmc: sdhci-msm: Resume runtime PM before accessing registers on
remove"), which is also marked for stable. It does not need patch 1.

Compile tested on arm64 (W=1). I don't have the hardware.

Changes in v3:
- Add patch 1 (Ulf, Konrad).
- Patch 2: handle a failed resume in sdhci_msm_remove(), where the
  clocks would otherwise be off while the registers are accessed, and
  would be disabled twice. The change in sdhci_msm_runtime_resume() is
  the same as in v2. Adrian, I kept your Acked-by, but the part in
  remove() is new.
- Rebase on mmc/next.
- Link to v2: https://lore.kernel.org/all/20261127163447.238-1-shyckless@gmail.com/

Changes in v2:
- Disable the clocks before dropping the performance vote, and drop it
  with dev_pm_opp_set_opp(dev, NULL) (Konrad).
- Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed6569f@gmail.com

---
Suyuan Wang (2):
      mmc: sdhci-msm: Disable clocks before dropping the performance vote
      mmc: sdhci-msm: Disable clocks when runtime resume fails

 drivers/mmc/host/sdhci-msm.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)


