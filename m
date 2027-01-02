Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884843;
	b=V9PpukoDIIK9QOtRHJxK7FO2asWDlTkij1EhxTBqilF48fzwswECQlRsp4MadXeboV8H
	 apcd2wo0lMF0h5CrxPdn/SCTe7WnSMhPHBlwLdNbMEYuDvWgbZFRRspMHF6nxx5T1Gwku
	 +AXkoylgtS06L4k4qJ+dPDo3lOIh8ucu9LBQgILYGB72zEJs9cPsQK9zVKbJgZakOHG+0
	 6Pb65jKPnAAswZxWz1sS6BGHRhkbXaZikoPaLnQHfJVBX4AuYq2uFX3JFLPtPGdgUILNr
	 2OKV6VGsj25nUWpqEuxCz3Up5R9Mqv+z/zoDQwMVE8HzX5ioR3zBOYRzoQ3fY818KKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884843;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OqBWkf/Er0Tt0Tt1uUv3WD8aXRcS6+0vq4kLr7f7kAg=;
	b=DbN3q/2wrbvmyindSw01L8kt0t2poEHCIu2GvlAY7+XpQWceJqTmeI8mIam+bYesTpwv
	 XuycwLi4fhl1sei3Gk53L34EOjMdKYeLXjO2XCjeAu/uowCUT8oQUQlsFTb3heTenXIsu
	 6FMxayM8UIc/4gi/7yF9l3w23/WN/IR3QVdq9bGK86UtRa79JtGMwTDM7WIMQhOTOjioF
	 O9qOcAqwRaRdGd2YgrxcLnrXC/to0WfF0kKUSSrsF9+Dm8zFAD8wpxkTdXFVEUPASAMFs
	 NZCOcv5pTlN/kbduIU8oG3kaakv3+xnF7clK2bo/vXrAEiU6l78qEfF994l/BwQkylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hjFAJk94;
	arc=none smtp.remote-ip=203.205.221.252
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com [203.205.221.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DE0606A31F;
	Sat,  2 Jan 2027 10:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hjFAJk94
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798884832; bh=OqBWkf/Er0Tt0Tt1uUv3WD8aXRcS6+0vq4kLr7f7kAg=;
	h=From:To:Cc:Subject:Date;
	b=hjFAJk94lURsSEXnIivdkU9e3Q2Gy7qiHjpnZkd+Ju5uqvqCeJz+S7g6xwKxviX64
	 gfwlsA17OL0nGL5aun0QkKVukkM3O5TfJj1mpXFNp+9aQzuqI8VjuVKJdwC/VgK0yk
	 60Xc5b4VJkAcl4TmsWErgU5uGgHGbQIvAaROZ1VQ=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 36DBA057; Sat, 02 Jan 2027 18:13:45 +0800
X-QQ-mid: xmsmtpt1798884825tzj8cio16
Message-ID: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQbTDMAGRVnilrKvEe+TLBwvifDUjEgaUzoSxkeme/
	 T9VglOCUH9Ru7EjHh13/DVEy5H34rtDmIHe7UEcf2UccH66sWM9Tqq2PDZwQW/f32BvWCM2a2/7t
	 Z2lbOOBKRZn5hPla13TiNT9tkzjwXrO/AsUrOziuStuuL1qsIGjeKQ+wnQBjCFqPexFqDlisUD+6
	 JLhsVkFGntBbnZHwCGojUgufS2hNfVSSEQVPCmu/8tJ42ENtMKvcbaL6gAi5ZhSdndsfLRUfTUlH
	 lXhBX7fQvL2RYfWdrKbQw9afzVy3iz4+2ZLiITaGZNXrdFcnVNjAPm2rpwW0n4raakdMSzhA7Km5
	 DjJ9QT6Qi3+gGene8TqHgt/Su8+Obr2s5U1kqiFAjYFncTTnYMRFV/qjLVCVVKq4ylvgb+eOdsl9
	 qYl9FLZthP8L2sNSE707zZ7Sa70usnnmf2LiehEop/g443TnnSTkY0Pu3Ex1ZAx9g3bWt+s4eT+M
	 K96alzI9ypzqhlfld1kK/AhGZjiDK3v1hAdIRrOoksA4xebcpPCqt4KKTstLiHJqTueyqFfiYhtr
	 5eRv21ASB1IPOfad8XlgSkk1mmQgJeOwl1ueumg0NwRnOBEX/GjYjh+lKiQod1wmjpaDQM8miWtq
	 hB1D9IkF6eI0TvFtwEZN0nSmYiWvSRib/EmSC2ueJz2EcrF1OnMxPVSjho7/AYR/97C01oz6Cg14
	 KvulLcLTJoJiB2VF/sggvRuOB2+U6S8UwDfn9TjwB1X22WEIxnQrtwjnxQ0O0LVRZSTj0EenTHvG
	 XT3tPBPsJI3TXlwAciyxta/9ybKcXBEJL2ogj42EM2kJYsCpoxgO5OOTZ30uWfvrInSQg7toRNgT
	 vxZF5wINtUsKKVKljgxYQvQg1kwxq7ztc44fQ9oyTnmPQRkwdJbeamRKdlfoW++9ST+gqOXsYv8Y
	 Vk01HIdCUq0q9ExhVYHAHcytncs2EdcBPRhHp9Fq8Xsi/nWLaoIhXEZAnXkkpQupCdeuHPBb5Lzn
	 81q9E9EbIbsw7qO8IxBuDTTPDK/+/Hs5/1pdP4Pk1SXIdJdLGtYaSq7FwKKDLlVwozxDujsA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Thorsten Blum <thorsten.blum@toblux.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Date: Sat,  2 Jan 2027 18:13:25 +0800
X-OQ-MSGID: <20270102101325.31189-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
`(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
and `min_t(u32, timeout, 8191)`.

Because min_t(u32, ...) casts both operands to u32 before comparing, any
u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
prior to clamping, which can wrap a large timeout into a small value (or
zero) instead of saturating at 255 or 8191.

Use min_t(u64, ...) so the comparison is performed in 64-bit width before
passing the bounded value to sdr_set_field().

Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/mmc/host/mtk-sd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index c9c636755388..a8eece861ff0 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
 
 	timeout = msdc_timeout_cal(host, ns, clks);
 	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
-		      min_t(u32, timeout, 255));
+		      min_t(u64, timeout, 255));
 }
 
 static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
@@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
 
 	timeout = msdc_timeout_cal(host, ns, clks);
 	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
-		      min_t(u32, timeout, 8191));
+		      min_t(u64, timeout, 8191));
 }
 
 static void msdc_gate_clock(struct msdc_host *host)
-- 
2.43.0

