Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722869;
	b=GUSSPrltpCaYL9kOz3stnTIWHpBOLg0WPrCawmal53m2T27a5eKzR9VllbDFZE49CmsE
	 LwGhjtb5C306tVQNdPuOIIf5aM0oWT4F1bQ9CL+YRZU3TsDwuxq7IcNcrcNf1IojV8IAT
	 Aunab0q+yQsF0Q+p9/HP9mZq+wvTXEE6p0P7iz5RIK56kDdREH5inqDyZxnbWf1NBhdUi
	 CeCeWQRmOTawTzJbC6ZGiGvr4xrUINeBYeRebZwWiCzvwZcrfS/QSHvFG3k37Bwl8HRQS
	 EremtYGhLvigHrw6c3e+YWHNzynlZ3WElPk53o4dSG3bV3Z4gz0JSXM5GwV4xdK8a5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=;
	b=QS6ousRcZt9zrLUSgkESAH7rT+AvViUmJVHxhZXJdD8OmlFFwag1XgmDBr0yQlsI4zhA
	 VWkKAx4IcLNRgx6VyIPgJWu+lESUdbQLYc1HR/MlY4Znj/CRJNyi2oG2Qk5+a/NpLRgYE
	 k1iftmqr+KailjTXdnAPzECO06usFjnELXA2viCoet6Ik+TLOog9SfGimNfYaUCBlUb+l
	 e71XkSiOqsZ9HAZQ2pskhZ4vJS/yYtlIHTrR9vR59P9Y3zoTT0YyKjLvHdhN144e/V6u2
	 bk8hy1nNJ3qZptxxtaI9DrjzBrf/VvA3zfeiGbH2MVTL1e3zzz4wu9dNGkSD+j4/iDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYtrUDi7;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79641606A330
	for <linux-mmc@vger.kernel.org>; Tue,  8 Dec 2026 09:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79641606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYtrUDi7
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso3102375e87.0
        for <linux-mmc@vger.kernel.org>; Tue, 08 Dec 2026 01:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722867; x=1797327667; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=;
        b=DYtrUDi7lwizP1cgnagHoEBt3ZKYueXE+HKgdqfX5g5QSabzK7SXLtRYn8MWyfdXSz
         6E9LwvcQNNerXFN2GBSP4mL4EZGHJO5KVh4A2Xm4LkWx9GB726R0mtxZ2pAJQ48B9JoV
         kJtLvffv/3HMZbITt2MgQtqkAEnPKEqy/kTlh1n5aNm3cWmByK9Eh3aabbHEtBSgnyB0
         o7TMjCSJdLDOCc7pMd9AEkEmzxGpCy1g3PLIKIjldJeXN5YQttwidxnhveM7S300pgEm
         ZwbbXM3TlbdBle7uQqJAyBbpFBzwox7uKKwgeWM1S3e8djp433AqQw3hZb9C9AQl5s6O
         Jf+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722867; x=1797327667;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u9u2EtoN9LK+ZQQG2KTnbXZMbpLoW3vwMYhCkl/ja0s=;
        b=XlxEwHV/iedo88zNlb/fP0KEzD12OrG4IPPgBgMO0uFyfvYF62OtBLAtcgyE00IKy0
         DOFxcVcR117kkCX8o2cBGgNWAifhyPUZ2sUUMDbFs8WfrQ3B8ILMJBMNiK6cBBMK1iZU
         jseCcdtSEdnac1uNkMu+T6ZEQf45+WysI4mkI4E7zSv+4tzZMU5Uo/s8El9kX43nmctw
         Ufr8MqRAzR03+I7ZZFCvHwv89YUe7YViXqkX61n1glnoqfhv71KyL/IJEw3vPPXt6Y6g
         gt78CQM78nFICbVijG+Y3u/tEW27ZmeAnKckkNy6HYnlfQQ+rEb5ATswmiyCs0NZfjPL
         hLmg==
X-Gm-Message-State: AB4q+uFH324AG1oq069j84EIzbXaKzGQBoUYJ+jpvObdV1Wvnadow80D
	xzwWxG1kKVuVF3qWJCdgoz7dF/mXKAiCcB0YcWggjoZ7V6q+T5Dj5dBu
X-Gm-Gg: AZFdTZeqj6i4OL+wp2lq03elyqDV+KfF5qT3A+Q26/Pf9Txpavc8oo0Gs8ZuQfSx93b
	XtpAKsNWQuZr1sTTEBlXW6YX7snHJrIAXCTzdkgPkz0zVCgqu2ac3HlomWNESeUTqMomXxUpfBd
	JYifAZXDjf26Q68/a0ByNmb0FLL07ntgRZ95CQlLNJHAPmARaWwZcQ1GQBHyj1NdRqyYd2FDyNY
	/B6IjaHkdO+Z9KtDfX4SMhf/FE/mNplaf8l66ChV6tZRCaip5fENPi3RkMVpUg6Fay4w5twTX8k
	cnQIotYn+AxIcZFKiL3unsTr/Mryh8SY7uFmMMrQjgsg1luhSDoZj2a31LxK4T+YFrPpfUoCcFP
	48z+6nEUw6XmTiq9yR9UAZX91wkrl/ux7L8iLcfGwp0yk0F/P1pSnrvqpX30NR15N1Je+nl3mbX
	UcjcacJ+YEoL1IG8kaZzR1n6Bc0L4F+HeSandm845k3zwHONH5TxgKaK3FBjui7vF+n18gmvxoY
	OK1uLNtlakwl4FZNhq6xUKbXHBu4YzVcw124S8vTozzkd4flfRspxMTlnFIUl98PiohTiqseENm
	tqvrynLCCn1bKR/2dPdL/Tv8U3U/RUHlq8lYbIJ0qw==
X-Received: by 2002:ac2:4e08:0:b0:5c3:4b2a:bb66 with SMTP id 2adb3069b0e04-5c3861d6e26mr3316858e87.57.1796722866359;
        Tue, 08 Dec 2026 01:41:06 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a4cb10d9sm899163e87.33.2026.12.08.01.41.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:41:05 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Tue, 08 Dec 2026 11:41:02 +0200
Subject: [PATCH] mmc: sdhci-brcmstb: wait for forced card detect before
 power-on on BCM2712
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
Message-Id: <20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQ7CMAxA0atUnrFoAiItV0EMsWOoh6RVgqBS1
 btjGN/w/wZNqkqDa7dBlbc2nYvBHTrgKZanoCYz+N5fnO8HJM4+OI+SMyMnXOaPVDyFgSjwmcY
 xgbVLlYeu/+/tbqbYBKnGwtPvZu2xyPqCff8CzLoZjYIAAAA=
X-Change-ID: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d
To: Adrian Hunter <adrian.hunter@intel.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, Al Cooper <alcooperx@gmail.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Ulf Hansson <ulfh@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, 
 Andrea della Porta <andrea.porta@suse.com>
Cc: linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Artem Martus <artemmartus2012@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796722864; l=5045;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=Gx/QRv86Byv2Zuyy9f8y+mcbUUKmrmHNJrsXfofeSLY=;
 b=47wg+60nCm64lbWaIVeFSLWQq5pSIwBejp4kgX+w6YhKnsv3OyVHSnq11vlJNVQ7WTCa7toQc
 KKUUS1m014pBp7d2UcOLb2IC92g2Pe/oHmD32/dULlB77dO5p07JjxU
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=

On a BCM2712 Compute Module 5 the eMMC is sometimes found only after
~134 seconds. Until then every command gets no interrupt and is ended
by the 10 s software timer; err_stats shows 13 request timeouts.

sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD test
override (SDIO_CFG_CTRL_SDCD_N_TEST_EN) for non-removable and polled
slots. A bootloader may hand the controller over with the override off.
U-Boot releases before v2026.07 do so for the CM5 eMMC, leaving
SD_PIN_SEL in SD mode and PRESENT_STATE reporting no card; U-Boot fixed
its side in "mmc: bcmstb: Fix non-removable check in bcm2712 init"
(8de24e226d74 in the U-Boot tree). After cfginit turns the override on,
card detect debounces for one to two milliseconds. The core switches SD
Bus Power on roughly 1 ms after the reset, and if card detect still
reads absent at that moment the controller clears the power bit again:
POWER_CONTROL reads back 0x0e instead of 0x0f. sdhci_set_power_noreg()
caches host->pwr and never writes the same value twice, so the bus
stays unpowered until mmc_rescan_try_freq() runs out of retries at the
first frequency and power-cycles the card.

Before switching power on for a forced-present card, wait up to 50 ms
for PRESENT_STATE to report the card present and stable.

Tested on a Compute Module 5 whose U-Boot predates the fix above, with
this change backported to the Raspberry Pi 6.13 kernel: 40 of 40 warm
reboots found the eMMC at 0.9-1.2 s; without it, the stall recurred
within a few reboots. The tested build also re-wrote the power bit if
it read back clear after the write; that never triggered in the 40
boots and is left out here. A diagnostic build caught the drop on a
stall-prone boot (POWER_CONTROL 0x0e right after writing 0x0f, card
detect not yet present); after waiting for card detect and writing the
bit again it brought the card up at 0.92 s instead of 133.9 s. Mainline
has no CM5 device tree yet; on mainline this patch has been
build-tested only (arm64 defconfig, W=1).

The diagnosis and this patch were produced with the help of an AI
coding assistant (Claude, by Anthropic) and reviewed by the submitter,
who ran the hardware tests described above.

Link: https://github.com/home-assistant/operating-system/pull/3700#issuecomment-4430229511
Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Mainline was build-tested only (arm64 defconfig, W=1). The hardware results
in the changelog come from the same change on the Raspberry Pi 6.13 kernel;
a pull request for the Raspberry Pi kernel will follow.
---
 drivers/mmc/host/sdhci-brcmstb.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7c17a3cd6a6c..90474b08e9e8 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -293,6 +293,38 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
 	}
 }
 
+/*
+ * sdhci_brcmstb_cfginit_2712() forces card presence through the SDCD test
+ * override for non-removable and polled slots, and card detect then takes a
+ * millisecond or two to report the card. If SD Bus Power is switched on
+ * before that, the controller clears the bit again, and
+ * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
+ * time: every command then times out until the core power-cycles the card.
+ */
+static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
+{
+	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
+	u32 present;
+
+	if (!(host->mmc->caps & (MMC_CAP_NONREMOVABLE | MMC_CAP_NEEDS_POLL)))
+		return;
+
+	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
+			      100, 50000, false, host, SDHCI_PRESENT_STATE))
+		dev_warn(mmc_dev(host->mmc),
+			 "forced card detect not settled before power-on (present %08x)\n",
+			 present);
+}
+
+static void sdhci_brcmstb_set_power_2712(struct sdhci_host *host,
+					 unsigned char mode, unsigned short vdd)
+{
+	if (mode != MMC_POWER_OFF && !host->pwr)
+		sdhci_brcmstb_wait_cd_2712(host);
+
+	sdhci_set_power_and_bus_voltage(host, mode, vdd);
+}
+
 static void sdhci_brcmstb_set_72116_uhs_signaling(struct sdhci_host *host, unsigned int timing)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -342,7 +374,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
 
 static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
 	.set_clock = sdhci_set_clock,
-	.set_power = sdhci_set_power_and_bus_voltage,
+	.set_power = sdhci_brcmstb_set_power_2712,
 	.set_bus_width = sdhci_set_bus_width,
 	.reset = sdhci_reset,
 	.set_uhs_signaling = sdhci_set_uhs_signaling,

---
base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>

