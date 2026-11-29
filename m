Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795962365;
	b=0eitHzlVGgkJdB8t9WKESpCLqOH3gcOU2Cm6hUAo6/hfW6Xox75NWjMZPNOGk06RIO8c
	 k4JCHi+3uDKxH7ymdUDuovXjEPaYTiuJOznc6M8PhqvMrkh9XNx1xWTnd06a1V1+8ePtP
	 quPwaKM2L8H5xiRWe42tJF0DE1Fm7ZggNlmOJ1FXfAjI1imAVQrILEgYt8+1iQdZm1SUj
	 b2BQW3JfIX5j0+MnQCUEZxJ1eJ/KNKHmLz5DEXce69fbbIlPFSZKHaHvCzbP4gEy+oAlF
	 gUafzENH1b0Evpa1LYshA/kRGxTxCo//m7ouudrasoaxzGgV+6/ErD7umKBFg63Hrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795962365;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=Vzd2P9HmiR/iIKmElUwPVC5MT4AxXVG1yVnQuh+sYzY=;
	b=mlQEbahIh8XCczEHMWP1XPc5GhF3PxhrJvm8g3uPE+q8iM7WWKFHIeH53U/o7GQHP39b
	 99x3iZnnMbos28KrpeqSJfW2yn2aN4V1aA658DWa8cMwuEXKjOkd+oIRFEn3vsfguOErY
	 yu0xQ+7DQPm/Kbgtee50AIxaCcRfrTSL1VpyM/XSXQomkJwFX7eGEwMjlTOd4It6L3Vdg
	 pDbnmjBAL5DZVCEUlTVY3N/Ub3ZCt/KH1PbWZWDPgKB8kXa3PJfeC7WCFt0sHwelAg8NR
	 Ftm3f8Z/8XrTjSNpzOdESlgX0D5rjoptp8Ay4Z/gEHApissT+nlPLt1UdcHjN/Dbi3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xh5CaHhy;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC70D606A31C;
	Sun, 29 Nov 2026 14:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC70D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xh5CaHhy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795962360; bh=Vzd2P9HmiR/iIKmElUwPVC5MT4AxXVG1yVnQuh+sYzY=;
	h=From:Date:Subject:To:Cc;
	b=xh5CaHhyMdNK/cfzUqlpQ7KCU/Ktt+CpVOnX5AH2A6bY2i5XBarYld1VB6HkvAuq5
	 Y3L0uxToeX6DqNbTQXB8TFWR8ay2EScFceqzZmhGyqYS3YmSQPt0K/17A/nleS/jX/
	 qMJcQmD1UWJLIVMqu/5a2MZc7VY4rutPr4JeyZ1k=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795962297twaqo74ku
Message-ID: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
X-QQ-XMAILINFO: NCkMfDbncK88AuVpsA6EG05WHaaEiwVFaw5bZDdsfi6qf4NP6XaUxtLTsIb8wA
	 fVNDQCoBwnkCDzjSp4GFgdBNEECFft0xQsnmn0c15BV68A42MyplLo6gbCxw8fNvne8LP7WKk14v
	 pxBZskpLJKEHVEusd2Oq9Sg1og5wNUnbJQXTgHUGqguJoyMa5MgEA33fyovMJnM605UdKJ8I4bM2
	 X1rIzcGMZU0cUYfaklM+NxXCXk0ppIg0AN9UjoCEFL/oEZlPjlqQUnEBExwsFgU1aRUszrU0oUb2
	 cA9tIQnbVFYGYVBqcD5bvreSjtTp6sxQoLArnMCve0zQRfbA52LybJg4oMdtddt57TUMvNXhmID2
	 ORrJ28L0ls8uT1qNnyVPw7nxcy6uq/qMY2DkRy+5eelrBedJ3DsAeqApGGRJMPmdK2L4Z4sxymz6
	 8Q7TwssTVT4YYQLvEaFhKsU97caQYG5T2XJP4we/JEWD8sk+6TuVwjbc+18RASWUfNvBE1SEIqLm
	 uIC0GhR9aaHkWmuQ+g4XRdONqinO45R3BGvxV62PVul5HImQwklT4nPWkWirgKKUVtzaVdHvWyAz
	 PtKBNznb+YTA7BlOoPoIUOQ5iyE4EwmK7iuq60mhfXbyM1/GWlzMF1ZC7XhdW1ZDF4D4QpqyLbuK
	 spKychKEfpti7q42ex9f/Ki+M6W1ki+VUvjsXAdzeedRXw3tUzifiQBOmBLXw8DWxZRnb8QQrd3I
	 v+GHxmDd+slLSXLeU5egSwS8Pwj0WlO8pwfChVdB8Ai8csw419xrvdNeqfmorLYKieqw3V+zYwiF
	 DsIAew44QVMeVJKkbwYdX5AKAYA8lXav8HorkuPuBl8q/EfQkSKVz0CFWS5GOGSte7vT/kmkSdkg
	 wN3nXOkpbyzshGYhAtAiqxDxDGfiG/1f+hAwfpRsWzHVouIGnRtCr7vmtSc2rd2zefARVitOCENC
	 5AqMUo6V6bZsaU6CF8RoC7B9i6dX/UcnoOZtT+7iyk4YepcfcWcuCh9D76qEk7plnoYnRCTy366G
	 TAIoznchE3dSszKjjLfLX6unXYvTpwVTw1Gk+IAoX/dV7UwcI/HXgnv5wzUP4jbuTCDRVVhMkXnZ
	 QAUNS+
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:58:32 +0400
Subject: [PATCH] mmc: sdhci-s3c: handle interface clock enable failures
To: Ben Dooks <ben-linux@fluff.org>, Jaehoon Chung <jh80.chung@samsung.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <3013e89709286a723815.1.20261129142457208973@1298662399.qq.com>

sdhci_s3c_probe() ignores the result of enabling the hsmmc interface
clock. The clock helper unwinds partial preparation on failure, but probe
continues into controller setup without a successful enable. A later
probe error also reaches cleanup that assumes the clock was enabled.

Propagate the original error immediately and leave the successful-enable
cleanup labels for paths that actually acquired the reference.

Fixes: 0f310a057feb ("mmc: sdhci-s3c: use clk_prepare_enable and clk_disable_unprepare")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/mmc/host/sdhci-s3c.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-s3c.c b/drivers/mmc/host/sdhci-s3c.c
index ca6120adb21ed..e847ed93a42e9 100644
--- a/drivers/mmc/host/sdhci-s3c.c
+++ b/drivers/mmc/host/sdhci-s3c.c
@@ -534,7 +534,9 @@ static int sdhci_s3c_probe(struct platform_device *pdev)
 	}
 
 	/* enable the local io clock and keep it running for the moment. */
-	clk_prepare_enable(sc->clk_io);
+	ret = clk_prepare_enable(sc->clk_io);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable io clock\n");
 
 	for (clks = 0, ptr = 0; ptr < MAX_BUS_CLK; ptr++) {
 		char name[14];
-- 
2.34.1

