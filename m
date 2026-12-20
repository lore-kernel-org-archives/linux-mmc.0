Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761410;
	b=LDKfdUIdtO9BG2PpaJyHutUb6B4gDu1vnQ4Fv6sCC7SD/im3gj9ENbs9AeB3dSmR/6Nl
	 p+ZKXE84+97M2P4VLdfNidQJ5Osf1MFGkF2tCbPPo6WWB2NGtwp+AENRQqbXw7RFcccTV
	 Z9LqxsVyb6V5VAiveEm3oTtvtRXHDI2yQNw9vq6dcROsu/1RtKjg2GYx4d616DyPGnUn+
	 g+u2YPXSQ+8xnUln6M15gk/VeTjwUOjXVaOkd3uStrMvpbNoaY1eaOlZBrOpSzzlERjBd
	 F7Unfe7qmN31r9/gPEffnvVIkltWfkW8atB28+QjZS80y7G68fLifMIts+k1vQR3UAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
	b=ICVmQcYIHpGpIy7mDJPJskAVxFBm9HdghomZflkztO+o8/PPlS3chTtF/x/LENmZFS1S
	 cgl+X6kDQQBMYyrlUMpanim+4lKm77RrSz5+yNq6lFh6ksAgKjvoNW5q9MAFeGsY38Hig
	 DDd7DWLCWZIpNAh+nMOMljAiVtIMhT5Sw2HBxww8nmf5Hp7FS/FQvwQ5nJrsdoHp31T6P
	 z3IYx1nUULfbcNMBJqjhhZDb4JTopSjcLHD84RgI0PnoBSFXKYmiUakmJCyw6eRmoQloa
	 5xsL95EfNs2zExb6fG/kVMLVf8ZqVwJFerBDCBWvHLN8EMVkG74uTVRTeDFwDh2Gg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqTp5Xoa;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4DC606A325
	for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 10:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqTp5Xoa
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso20436045e9.2
        for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761408; x=1798366208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
        b=SqTp5Xoa8EhPoovvGJxWI48O9L7APLQI13UrCxECcSIE0lMe+QQhL7bY2wqEylBl8T
         g6oebrBxe0hsCHxCwybgdKFC8AuNc7dMa0FJtzxz0YzJIHnQ3CbE3qJxu05onUEYmwBO
         d0EKw3myc9zaZObqixbR5EXnKhSEwj8LA4S3j7YlGrENsKzvQGKXbsMe3imkYwBGwtzC
         0IR1FP/Vbs4pWblW/ZBdxedocnlX0M1cXv8PdniLQHc2NP1+e6CH7TPALMXGeuonxlds
         zdra4z78uLGZfUoUFQOgHAlEJx88q+u8xCAILGuV6MZXv7SwDxbNx8z66VD2s88ytqTD
         J9ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761408; x=1798366208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
        b=B2rWz180cQNIsCYU8kh9g3lRA14k3UWgTaHNpvts3jHthxWaILajBfUzzJlbPQqyPw
         RGtHS6tE8dRADTMtaBr8FcOdgKMpzYCZEMubkM+y71VMa60XZADYYt/xWGwkyfUHalEd
         7CB/c+BCzg98ndMEE//dbdu6e/f+p8xLKKsZWcOnb8qTgIKzxrNGEvDyKxONb66i1HhR
         QK+LJgFexJM8U6m0iPZt7VPE2wkVFHR0u8s0qkcmAmP7mnjijRswukhIZdvR1CdeRD45
         4K8tHxBvto4KHjZOxXC4H+29x6n5xdBilxjRv+7dE1KHFx0uxuwq03IPNBdPKHOPsgbN
         nzHA==
X-Gm-Message-State: AB4q+uGqfJYdcGy/uRTal+Z4xnESkUK68SjoT5391522iOdhp0j9vUUH
	9AlRmdWSEE13d1slqtBB9B3GoV5DPaNgKJNcjwe+71lcdA8fK+gX0V78
X-Gm-Gg: AZFdTZftax8ImvOFymJBpQtlBaZkhIUG+Nuq38t1uJfGJERwRYdPRtRLtueCYtxfb78
	Z8YHQmYC8gIQDgV7u/kSQ/JDjMk0u9xmQSLkG9q4UfZq+zx0/Yu4HB0XflpzBbOX4N3VZ7Emgcz
	kywgrqMMIQrRkvPdEuHOCyNA0NcDlRMEgG20xbreM+nuf472hBaYoCUX1cljrtXSsEyXPR8dl5l
	DcmZoiMzTUwAMEXIgYGK+NekI7Xbt9InJ8brz7vQvHXJ/h4RQEF5EXLdJV6YcKNP/grGmos+5Sq
	L3k6UiEhuqwx1RrSPaROaAibFOnRk74O1GpO5QvohnuzJpwoIQ9xcdBJXww+Ah3UiysEvdu+HzA
	Mgy6e3Jsq+zCRruclCsQrC+Aqfpf6wi0xTnrsWQQ9Pb5WO3P/SJNO6c7sSoOe30UjbDxE3m6O40
	meplhSiESUBcvFLWNnWjbLM1gnbUIneZt/c4lLCLYWoweSiqWXLZUhNimm3nViMMDb/kA9neHe7
	mKkDHEZzDDaTGI/qrvupdzjesqi39xbEnm/jX4zFhKae8s0TLPhzAF+M2/PHJ/J7/w/xfYShRTp
	QzDibHyz0UUqyjZnsBensSdkrhBPj74PSuXnWL2RoCMubRjc4fgfcwctOwQetn6a2uBzYIY=
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr51117765e9.3.1797761407799;
        Sun, 20 Dec 2026 02:10:07 -0800 (PST)
Received: from localhost.localdomain ([95.43.220.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm3973896f8f.58.2026.12.20.02.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:10:07 -0800 (PST)
From: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mmc@vger.kernel.org,
	Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: core: Skip power class compare in mmc_compare_ext_csds() for EXT_CSD rev < 4
Date: Sun, 20 Dec 2026 12:09:58 +0200
Message-Id: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
zeroed. mmc_compare_ext_csds() nevertheless compares those fields
unconditionally against the raw EXT_CSD bytes re-read after a bus width
switch. Such cards do report non-zero power classes (the N900 eMMC has
PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
0x06), so the comparison always fails and mmc_select_bus_width() gives
up on 8-bit and 4-bit, leaving the card in 1-bit mode:

  mmc1: switch to bus width 8 failed
  mmc1: switch to bus width 4 failed

Skip the power class comparisons for cards with EXT_CSD revision < 4,
as those fields have not been decoded anyway.

Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.

Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
Cc: stable@vger.kernel.org
Link: https://pastebin.com/QZy6eULR
Signed-off-by: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
---
 drivers/mmc/core/mmc.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938e1a..0ae489e587fa 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -772,25 +772,28 @@ static int mmc_compare_ext_csds(struct mmc_card *card, unsigned bus_width)
 		(card->ext_csd.raw_sectors[2] ==
 			bw_ext_csd[EXT_CSD_SEC_CNT + 2]) &&
 		(card->ext_csd.raw_sectors[3] ==
-			bw_ext_csd[EXT_CSD_SEC_CNT + 3]) &&
-		(card->ext_csd.raw_pwr_cl_52_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_52_195]) &&
-		(card->ext_csd.raw_pwr_cl_26_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_26_195]) &&
-		(card->ext_csd.raw_pwr_cl_52_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_52_360]) &&
-		(card->ext_csd.raw_pwr_cl_26_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_26_360]) &&
-		(card->ext_csd.raw_pwr_cl_200_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_200_195]) &&
-		(card->ext_csd.raw_pwr_cl_200_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_200_360]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_52_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_195]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_52_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_360]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_200_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_200_360]));
+			bw_ext_csd[EXT_CSD_SEC_CNT + 3]));
+
+	/* raw_pwr_cl_* are only decoded for EXT_CSD rev >= 4 */
+	if (!err && card->ext_csd.rev >= 4)
+		err = !((card->ext_csd.raw_pwr_cl_52_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_52_195]) &&
+			(card->ext_csd.raw_pwr_cl_26_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_26_195]) &&
+			(card->ext_csd.raw_pwr_cl_52_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_52_360]) &&
+			(card->ext_csd.raw_pwr_cl_26_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_26_360]) &&
+			(card->ext_csd.raw_pwr_cl_200_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_200_195]) &&
+			(card->ext_csd.raw_pwr_cl_200_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_200_360]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_52_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_195]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_52_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_360]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_200_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_200_360]));
 
 	if (err)
 		err = -EINVAL;
-- 
2.25.1

