Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387177;
	b=aZFkpY+9d5OikftoNiqemS9UYADQBesEbtv5Xa+NLa8UFalEAafuNpHaoVmsUpyG5MUY
	 G85pb4Vunri+xdwpSSqhCa+KtjnxO5QmpcT3qk2xvfTR/Q6reurkeLNn62R8YO/Xy7mq1
	 pelz9nDQM1KkjpcS+ttXIKsBw2JMDqEzplKyiOyf0Bj8zuBioYqt8nioeqySvWnmSMHMV
	 RTE+0SqnP1lJwszoeim4uIFLbI96ATHs5xGtxiaDVndV3+I9mii3Yoa9pm2yMxzXO/7I3
	 seUrOuRGgB7dIeKSrxug4rYSgw6/m3d1plIEb4sKSMLMGsbD1gNrasz1ljyedtPVCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387177;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=FcVv70XjcZihWISNUGzsn5/Ftr7Y5jc8phzQysL/CS4=;
	b=PrkOCO6zMcnXEniPZ/5wcO4d08QE9YFB9FxXjgraySycVUdf/VdUh4dNbliBZJ0g3whm
	 XoMagExMnX5TqwX9QAolmczLVhcnG3Y75+OI0B5oBQNuxCBdPMOvYqr9FmY66odHehhPT
	 g3NznA65P4zaseqaXraXuceHOWNmIMP9y9p0TQXzzGMItJdpjZiI7K82BspO3tIr4Joua
	 vrT+WSmtriVdprP6aCUDwQYe18UTpjY2qrxurPOiQMjmzA/JSpa+OcV3xKCZHXdHcUg3Z
	 suOFgjEXjZIJ9blkxMAKpVED4q/218KuWpl9gkENlogn6BJ2uiFmJ0Y/R3sIekHfuOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZU6Swggb;
	arc=none smtp.remote-ip=57.103.86.221
Received: from outbound.qs.icloud.com (qs-2005i-snip4-11.eps.apple.com [57.103.86.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CCA606A31A
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=ZU6Swggb
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPS id BE4643000380;
	Sun, 27 Dec 2026 15:59:34 +0000 (UTC)
X-ICL-RepId: 01a2b83a-8d24-7662-b8bc-67dff0f122eb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798387175; x=1829923175; bh=FcVv70XjcZihWISNUGzsn5/Ftr7Y5jc8phzQysL/CS4=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=ZU6SwggbFE8QXAVHcP7Hd5XDDdBzDz4v2b9Cf7RdL+eNSn0h7GbvVe4FPEJ8Cso7htbHLE90nz6zUFGIfh2Rpti8sdOtbTnzafq3NC0X2ZM8NokEYAEp5BT7Aw77zkKITgSB7o0HmyH5G9Mqzh3gKp0EefsKoTHdcHye4LJG5ce7/zcZl2t8XCxfUBZQrz8Z2+KGotwf3EqRwLNbuyhUkP8HJenilgkeIaFKe+tExGCzFsSIsoLXxU7nYKewuQAa/zDDWCbXA6uuStP6bhme2JmLnyvICT93QQWjOUTiZXaoMH1xQB4j/R/D2ZbEk8UXxo2MlH/s3/bm5oA8f+9TpA==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPSA id 49B6A3000472;
	Sun, 27 Dec 2026 15:59:33 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH] mmc: mmc_spi: Request card detect GPIO before adding the host
Date: Sun, 27 Dec 2026 18:59:22 +0300
Message-ID: <20261227155922.353107-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qY_oFerlyW09ntkwDbC66K914bbwtkS9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA2MyBTYWx0ZWRfX3HHuB4Wxvv+T
 AYm4ljHBQ6XE3TeLdNapvBe1tONp6TdaqnYP0Hom/tiCDFm6Ke1GALxOQWgHSt1YIan+0m0eOIa
 US2uCFZKbNWo/FkRXfC34F87hC+3AUA=
X-Authority-Info-Out: v=2.4 cv=LMfz05W9 c=1 sm=1 tr=0 ts=6b3135e7
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=DQNyVv6Damu5ko3fWwIu:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=v3ZZPjhaAAAA:8 a=_v1TLEiJgJdjRzYEQ3EA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: qY_oFerlyW09ntkwDbC66K914bbwtkS9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA2MyBTYWx0ZWRfXyqJrqvAG7qBh
 nAmiusvb/2IgiQc+bZV3Go1Yrirdc1rOIe0+SK9SCSlIUA+AdiZBza76KXp7beRwo03xRxgwsDC
 DowYjTG3OiW2YTx2odQIADM9wOdA9d+kp/5Q4pQkGPNPgSerRJWrER1Kn5lfLvJ5opYHIHU/970
 Ja/hO33kQCogY9nyCPr4/Sw/5FT/xgHIPhX30LbVuI0Vx9HvtHb7WaKi1/a5ur7ZxVh1iB9bYfM
 eiK4I5oArloVQK4tegSWf4PGSQxMbHmJpzyfqtIv2dNsbyVT3jfsRr9La+wP641ddovDHrG1iGl
 DSZ528V/7Hj1DwsHVKP41aQaPAqudoJrQKq+e1IkT3XZcRkdh/nwBjeoUueswg=
X-JNJ: AAAAAAABEBoq+o5BOqIXhnfdKYk4Tihsbv285DzNMnOSBnLdHVQ37ctgTBjshbptYxgcAF
 DgMVl2UZAwIjOgTqt8djFaki+tSjcUmitsS/YVbcXPzzYfZSYLD8846mstAox/ldqUawvw
 u1y+24QF/XG5xKn4g5ByaraBwczFzS5UVSrr4B4kKnuu2pQXYjKfttKht6h9nUUXaVdg3u
 cwcvTFdFbvPt4lNRKDPdeG2uJiFD9HmR1a3KNLsyJMJL6/kYyKaXRVIKxzS9ZwEl2nfDIA
 7GOxU1MuuDBX0q2ztoUfl8D2HcYHNQNMO2tO0i7Y1MnAFizHtWfot5BxYMG4NeUiFt1iud
 TomqtZaSEe6VUhMAabw+M5RjtifuakfkFmgup2pn2hfNWKkDErh/MemT7b7dyFW7MCDiLd
 eQAB51FIpGoYPzUCpiYSEfmX01SjFSS8HrraOUm7sMEdIGIbEbvt5AMLsvldQz3hTkrpmf
 98XuDY82IVO+5k/zPQJlWUq2hGnGTn8e0vgX6vHW9Uw2XMnXSPsj61tWDuZaugrEXELuT1
 CRx9p5FLjUayLeXUZDiMbNbYlp+LJVKeyFgyv8lsL6BB2QLUSlzzOkXtRfWcD0VzbaU+sN
 1cN6ihXYNCa7JIsVJXa8qpiOPfhsNdirAigw0RaqUJiWnnriwFARLUwzHEY6LZwbQwGqnT
 ELKBbOGMLnpm2fJBqvP+SQBBeAQQ7GlxdHwi/eHLi8OJyEgncdsPCe+Jg8SPKAweiyMbm8
 n2q1V4iq/qFqrYfxc+xWZfufa0s8YNAFsdLZZqa7xFBxJ93ktHE5QCIBNP1fjy2Np+ayEd
 f9aOkfMhv6DsKcnEDW/VvZCde1hiX1J8WNDm24g4YqUFT19hZPQ9NVJcVhL2ONcxkJLiXg
 aOhvVjUVfBhMYFoQL3WF5HXVFev5HYs6ghzebwQXQr5zyH/OUO13ToqkmEvYlocGM8vAol
 vdXFLAdm+BgFwGHjg0PgpnAEVd1Bw103nprjMWqSbztzsSFHWsFDJ3MIDZlpogG5ISEUZd
 6i21ITQCDgO4z2e7IhFAr9JDknF9ROtw2oBeQMmTlFeuWPGhvJH3M5GC7HqUGAKPmP0CX5
 7npQmkuTo6/G7vqsxbbg4qkvwA70mGMAoGc28owi3NsGHTaYY0QECxFS

mmc_spi_probe() calls mmc_add_host() before it requests the card detect
and write protect GPIOs. mmc_add_host() queues the first card scan right
away, so mmc_gpio_get_cd() can return -ENOSYS and the slot is probed even
if the GPIO says it is empty.

If a GPIO is not available yet, probe fails with -EPROBE_DEFER when the
host is already live, and a card may appear only to be removed again. If
the slot also has a card detect interrupt, that error path never frees
it, and every later probe attempt fails with -EBUSY.

Commit bf287a90ceed ("mmc: mmc_spi: Support CD/RO GPIOs") introduced this
order. Ulf Hansson pointed it out in [1], in a thread about missed card
removal, which this patch does not claim to fix.

Request the GPIOs before pdata->init() and mmc_add_host(). The latter
already requests the card detect interrupt and queues the first scan, so
drop the explicit calls.

Tested only in QEMU (sifive_u with gpio-sim), not on real hardware. With
the GPIO reporting an empty slot, QEMU's card was still registered in
1865 of 3360 tries before and 0 of 4480 after.

Claude Code (Claude Opus 5.6) was used to analyse the problem and to
write the patch, the tests and this changelog. The decision on which
solution to embrace and the parallel runs on 196 VMs were done under my
direction.

Link: https://lore.kernel.org/r/CAPDyKFodoD58zG3tN0_WT5Ab+hH2wXkpBTCCzSXp=_-ntc4SfQ@mail.gmail.com [1]
Fixes: bf287a90ceed ("mmc: mmc_spi: Support CD/RO GPIOs")
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/host/mmc_spi.c | 34 +++++++++++++++-------------------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/drivers/mmc/host/mmc_spi.c b/drivers/mmc/host/mmc_spi.c
index 5217d713c..ed3d7d56b 100644
--- a/drivers/mmc/host/mmc_spi.c
+++ b/drivers/mmc/host/mmc_spi.c
@@ -1249,48 +1249,46 @@ static int mmc_spi_probe(struct spi_device *spi)
 	host->status.rx_buf = &host->data->status;
 	host->status.cs_change = 1;
 
-	/* register card detect irq */
-	if (host->pdata && host->pdata->init) {
-		status = host->pdata->init(&spi->dev, mmc_spi_detect_irq, mmc);
-		if (status != 0)
-			goto fail_glue_init;
-	}
-
 	/* pass platform capabilities, if any */
 	if (host->pdata) {
 		mmc->caps |= host->pdata->caps;
 		mmc->caps2 |= host->pdata->caps2;
 	}
 
-	status = mmc_add_host(mmc);
-	if (status != 0)
-		goto fail_glue_init;
-
 	/*
 	 * Index 0 is card detect
 	 * Old boardfiles were specifying 1 ms as debounce
 	 */
 	status = mmc_gpiod_request_cd(mmc, NULL, 0, false, 1000);
 	if (status == -EPROBE_DEFER)
-		goto fail_gpiod_request;
+		goto fail_glue_init;
 	if (!status) {
 		/*
 		 * The platform has a CD GPIO signal that may support
-		 * interrupts, so let mmc_gpiod_request_cd_irq() decide
-		 * if polling is needed or not.
+		 * interrupts, so let mmc_gpiod_request_cd_irq(), called
+		 * from mmc_add_host(), decide if polling is needed or not.
 		 */
 		mmc->caps &= ~MMC_CAP_NEEDS_POLL;
-		mmc_gpiod_request_cd_irq(mmc);
 	}
-	mmc_detect_change(mmc, 0);
 
 	/* Index 1 is write protect/read only */
 	status = mmc_gpiod_request_ro(mmc, NULL, 1, 0);
 	if (status == -EPROBE_DEFER)
-		goto fail_gpiod_request;
+		goto fail_glue_init;
 	if (!status)
 		has_ro = true;
 
+	/* register card detect irq */
+	if (host->pdata && host->pdata->init) {
+		status = host->pdata->init(&spi->dev, mmc_spi_detect_irq, mmc);
+		if (status != 0)
+			goto fail_glue_init;
+	}
+
+	status = mmc_add_host(mmc);
+	if (status != 0)
+		goto fail_glue_init;
+
 	dev_info(&spi->dev, "SD/MMC host %s%s%s%s\n",
 			dev_name(&mmc->class_dev),
 			has_ro ? "" : ", no WP",
@@ -1300,8 +1298,6 @@ static int mmc_spi_probe(struct spi_device *spi)
 				? ", cd polling" : "");
 	return 0;
 
-fail_gpiod_request:
-	mmc_remove_host(mmc);
 fail_glue_init:
 	kfree(host->data);
 fail_nobuf1:
-- 
2.98.0

