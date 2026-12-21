Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835594;
	b=HpTV0RBJsVd60yYmhV4v/bUr2nvzuYDUz6ZHmU+fRJ79q9a5eGf4k4UL92LRPL9AQT/H
	 8KWJ/Y74HRpAjJnnd/KchOxZECgNdWbHtps9/QtIEQCdnlsX5ds8KNzZzTV0C4PLnaTO6
	 Nc+URYU+AxAPlBSOJVyvKEwIXVob8OpbNadp4/kKaFdFTT1dDrOjgmlfvJsczjG5I1Rwe
	 oaCTrXOJ57fyq5p5aWJJqzoTfucjVl3EMjQXb7liE3XVjASHx3+mEe7vALPDuTserclBp
	 60D47gHkQyselR+l7qEwT1LJre2V38yHB9i7GE83pDJMi1Dw2MwkDaOTPM9Zm5OpCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
	b=v2iZoEaN06v8XLZVzFHKmPL7YDU36l/bSdURIFHUyS/G2EUmWoq2NaznHQAb2G4ttmp7
	 8Tii4d+0myNtHpVjWtpVFcYqFLkpqGHoHe7L57S5KYZaE7MImgIOUyyPImU6F+MMw14lR
	 H1lVkO/+WFXKChs/8UAnLR7uMBWW9vo7igBM9anu5rkpOUpPK5MfNjqQ1QnpCKfwqT0L3
	 ij2+dvF1YsH0Un3N4oRiVCqHM8SrAzVDUBe3rX9KxnIbcWjFyF/hD0rSAj06IyIjuVC/o
	 f/mVCXXws9640bv4DQLJ60aBMia4tVWZL8+7sv4u2UpIrolhNh9KY5tyZZxRAI1JxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0F9cvStH;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB55A606A33B
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 06:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB55A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0F9cvStH
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so2510389eec.0
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 22:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835593; x=1798440393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=0F9cvStHWmSw1Vmc/iZlTKOLRFbNlPwRWOSJ7+aZg3DuT3l85YOmHdES/DHyV04aLt
         mN2LZHUi/eKdvD1tmFx1+yT9GdsTbi9Myayz8mLA+SZiFuSt9GFCTiAPwNMs/MZTptNu
         4++1jBJ6jaCffXNjhXaHAfF17PEdG8ORew2TfgPBXpUtXWO+psHrpk0TZbBm8QOx5ZtN
         x5h1I2/ojy8RPpdWgePpLPUsuW39uI+f5hq9gdo5Z1Be62ECaoqAc2fnXCfXLIvRct5T
         +gQUyjPYvGHPETS+p+hpKsEg2WFMYQSMy+wnQTm3Oly3SDtUi5M0Th0Tq5rrt0pPcHID
         ccJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835593; x=1798440393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ746mEOfbXupqU3BhkCa0iPkCxKFQyPpHu/fxKa6ig=;
        b=KXoIkU5yCXSqwjrMM3EvMdcci+blqMcbgzERctwSjiII0LFpxVV2g7vIK14Z0rNpLj
         1eBqkTUVUMHkfx7SxxvmQoyoYpXNwxuy1KKrCUh2YpzuDDmw7zeSKcbCJnPbr0iFhxjH
         r1/a+xZFAMWmzCHieCU8xCajmbwCMrtgX3MhOSM4eNECGiOFx9G1Mr4AwYZlC62QQudo
         iGw1wSBp14DN4ll5WVLnlCaVNj3yJh9Oy+efPYrVZMy0rxJWMNAiLY/+7D4L67imrhcf
         dLJVMUPt2nc+JCpEWewu9UsH9Pcli36w0B9fo9ZAhn6Nje/FmdjZpebD3pALcuMANdFT
         cIJA==
X-Forwarded-Encrypted: i=1; AL+hErHSw9tUrVVs26RryF8yzy4jq3Mct4iLptr2BecqkomHbkWgGHksdL5mOleBRRVJqCynlVPJ3g+l+Bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfHQl1yk9TkegKiZUDQ/RoFfblCKe0quAJIAIUtE/k5TrT9fpV
	vuxV3TuauRvsE199nQ5dhlDg7QJkDC0tkIfAUSZ7ck61K/0hhdaV+GbI
X-Gm-Gg: AZFdTZcNxR+USGQp/nV/vLWg7VvANnqw6IynYJOCZUVQZoqbV47/ldrH8mx+D+F/Ww/
	J9y1f8pp9fbHcTNm0Xofpz9v1EgIWMl8m13G/+4wUbk4FGcnBItjI2MVgKOIrleRelCIvHo6tZY
	TOrQ6pZzP44n72DieUi0TwZXE9p5LCqBNNewQO7bjR/UneMzHjHwjGaDm5q2gm9D9MT98J2A7y3
	kKjp2DRB+ZTYLaktCPEeOKMOo0M5QECYg/vo0o40K1kUZTn+Z/H9JpkMVOMl2R2mloVlo9tjY+c
	znP8jliSfGzJowIDm2ofxX0kclERrkKa2LwQ61P4vDtBSGC+DH4+S9RZuwLlutVs/v0o+KJtqcf
	L3KdvK8EgMDU2WQaLxNqlOHGTjQyxwhHdXVHiG9NKNL5+o2FECXNK3xxMRMVvE2c1th4xXNObgC
	AlTni92Jgx0g9VIpon8YQqDUL376cNTuof2ksrnpo88Cbq3cScihawntPyjfr07CCDdvoUtHshm
	HiuDu+HPEsmeY+PtePujgxnJOe0kXtIgSiKNWNloQjOvwjtIwGOL2hVwKGZt4tG3Op8vH+Ui0FA
	NCy2EqehLkVym7J7AujJr9hdMY3dkuiQ8qoH8sACq3JZwYR+YePSIXmz/mp5XHPk2m8=
X-Received: by 2002:a05:7301:9c83:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a9a371244mr9732113eec.13.1797835592608;
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm21401365eec.28.2026.12.20.22.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:32 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Vasily Khoruzhick <anarsoul@gmail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] mmc: sdhci-of-dwcmshc: Fix Rockchip minimum and reported clock rates
Date: Mon, 21 Dec 2026 14:46:15 +0800
Message-ID: <20261221064624.129757-1-li.richking@gmail.com>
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

Rockchip DWCMSHC bypasses the SDHCI internal clock divider and drives
the card clock from an external clock provider:

1. rk35xx_get_max_clock() reports up to 1.5 GHz on RK3588 without a
   matching .get_min_clock callback, so SDHCI derives f_min = 733137 Hz
   (1.5 GHz / 2046) and skips the 375 kHz identification path during
   CMD0..CMD3. Report 375 kHz via .get_min_clock so identification stays
   within the 400 kHz limit.
2. sdhci_set_clock() populates mmc->actual_clock from the unused SDHCI
   divider (reporting 187.5 MHz instead of 198 MHz in HS400ES mode on
   RK3588). Read back clk_get_rate() after enabling the clock.

Both patches were tested on a Rockchip RK3588 TL3588-EVM booting from
on-board HS400ES eMMC with CQE enabled. OpenAI Codex assisted with the
clock-path analysis, patch preparation and test automation.

Li Ruijian (2):
  mmc: sdhci-of-dwcmshc: Fix the minimum clock on Rockchip
  mmc: sdhci-of-dwcmshc: Report the core clock rate on Rockchip

 drivers/mmc/host/sdhci-of-dwcmshc.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

-- 
2.43.0

