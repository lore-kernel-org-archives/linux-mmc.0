Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841467;
	b=i1O+INZAnN0k570I4R7w1MDqsBHtVo1Uj27TkqZZ1dUVEXc/678Lcc6nJ6O0lt/M72A3
	 Dn5hfJupo77NYrhVv9VydwiljMtKtark05DUEq1WQxbMtjj4iCeOijjS+pAYIVyFmeL8i
	 UVy54u5L0oIARvHi9FreAs0iUEmFlK0H6Dg7083S/bYTS3G/32m1S0N2ohnFXsfT8nnZP
	 0MXf6UWRWWpv5osry3ei705ogJEnBT0ZB94gVU8fRh1vkj8KDXbEbrPXeP4IBH1jgc7Vf
	 ZIXuc2zRbdZB9QhofPfO5CPP8hhanMUNtizSEhQAqK+kaCeyQiSmYWmu2XDJXYv/gdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=;
	b=yTTukeZg1R67F25OyL+ARtlXgZHdkmoCmmtajwjfvHUXkMqoZtBv4+VCJt5I5496EIfF
	 0WtyJbYd8r8tdy76m8PaaJbFAm7+nYkE8MbpnVR+ci4dPQCVhfDgH0aztdcYYhmYZA5xa
	 daHSGfwcJdRKIxXR41wXgVRj8/EWCRedkV1cpeoyu47E0+e+xviopWuns0zb55lPbautS
	 3URVIZjX0P2eBX4/kcOwjWE2FiFStVEvXMv5BPkIMPc80208ldQmz/OL2z5Gl5ROXxZQt
	 SvNEld5XmiXyf7hxL/V2XrDU6quV/o/3N7+BSq9pE6cFLU4kDdYf7BXSWurIO7hroTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlA2fZ64;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7248606A335
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 08:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7248606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlA2fZ64
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3bc37829faeso1668501fa.3
        for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 00:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797841465; x=1798446265; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=;
        b=qlA2fZ64cS0YnM9FV1wohRVvUFwy5I/XXwDt/Tsd8e0LvlYbeSSlJtIN7nhXePF0L6
         hS5Qlp4lBhXUMrep4PXVCyz2HDHsCvESOFvdvx2lP/lucU7Qr+aqB55aNjHLG4rs+VgZ
         8m8FONDTuX0tniz2OT8qFY84w5y8ctB9QDo6h4Tg/Y0jMfvjgldmMPjh0sq8upKYXASY
         XhVeEVdterClAHg6EvWcL2pPHJQilB7GpL4l2I6xOBtdyarj5aAE4ydvcdjCGhPKBhr+
         wDfyqCIFw1odLzZquTGxmZEShTLvuX9VC4GcftXC3D1R7g2DM7Lup0d3PaxetemhBtwL
         qkMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841465; x=1798446265;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qfe2Z+SX1/1Iwa5bSuFrPW9fxYDFnKzH0POMOXx2qTk=;
        b=x+MXXpAWMUrPj46QUH1Q3VI6a05uHFGY90tCzPnba/+XFPbUnFOLeTwuTyNi1tlRl7
         KMwpZysgxBH3uNEsnMt1EV50BKa9C6M/K4xR9g8xZrLRKjDghLxKFyuvbJz2RnKORytp
         ujM7UZ1bx1r+ZQgumBivBDEUVKAsKT6VO+d1ZW/XukF6n1aNGh8igb86C+lnK+RGJd7u
         +n6j/mJOKS2o5eL917s76JEluzUekGuzSYAOhM/Qdycg22t4EFdoURmUsdEZu4zF2mta
         hGqZ4bDYNkzCuZDgxrpcncGB3swbi+aEHCJWMT2OwZ6gTVLeGet/lplfGgbsrP1aR+DD
         FUoQ==
X-Gm-Message-State: AB4q+uGDmQ42Qn48GyzTBjOhbEO4nztbgXkgxl4VZBvwK7vol/4R2BEA
	imdC5IOj5L0cYvzR41hw2Ay3DApjb+XbMv58NXBILfLyCnElLrxxy5Kz
X-Gm-Gg: AZFdTZc6Ptb60/n4Lims4+JSCiFUugsa/Izr9XoW3eodtzI42rsKxWyTos1Mcs2rFwP
	eiEUQhzyGZgJxa+CsXeC4fEXo6R1E2blAapTCYbrX4NtU3anAqoAHN2cUXMEIb8iUDFmOqCLASv
	N9oI7RyN9MpFvXqHrdDf3+ZzZcmtP/u60tiyHLYKa+9zbqAmS6CS+lJrlwbAIHLJPNh1ES/P1Gx
	1mA1mnme83OZIzn7uWmFbuFk9xxbgN9YQiUzSlLhlxCZ6jqvywR8eGyuy3lBYCNVuqkQPlUUK3T
	jvlpPdIQ5XvCMhKnMPRV18+2GhBD/OZzhL/Tz/25I0pqV+vPprgUjzh079zXc93Ql7ziUqCDZMG
	9RpAYo8w07wWeTtNl4pjWwpzNrxKcRFvpp+2JlrRR78NHsP3x90EPruTHk6jsT7httxawnr4Z1y
	rhXYUHVC0J7OtE22n2hT4lntV9AQg+2F7e0Z1xTylV6MYt4r0hs5bzovnc6Atpfvg8/RRA+Z7H+
	SgFg4dBTevioponM3Nbh5gv60EB4VQUg0oTtS1RItSbLaYyJsPMUAgMZQimwPQzOSFu8fvH4UtE
	QuIUuEHb+QtRMYUBD2a8vKvvMJZXf1F9xw9mMhTuYmef53OagK5/vhiNeKcpgA0=
X-Received: by 2002:a05:651c:a1ac:b0:3ac:4b79:5726 with SMTP id 38308e7fff4ca-3be727151f7mr13467271fa.17.1797841464521;
        Mon, 21 Dec 2026 00:24:24 -0800 (PST)
Received: from [192.168.110.140] ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bffe67b54dsm8197341fa.35.2026.12.21.00.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:24:23 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
Date: Mon, 21 Dec 2026 10:24:19 +0200
Subject: [PATCH v3] mmc: sdhci-brcmstb: wait for forced card detect before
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
Message-Id: <20261221-bcm2712-emmc-cd-power-v3-1-042eb1f10b98@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOyw6DIBBFf6VhXVrBB9pV/6PpAoZRSQoaMNbG+
 O8FV26aZlY3uefcWUlAbzCQ22klHmcTzOBiyM8nAr10HVKjYyY84xXjWU0VWC4Yp2gtUNB0HN7
 oaS5qpQQUqmk0iezosTXL7n08Y1YyIFVeOuiTLbJXh8uUqr0J0+A/+wczS8C/sZnReCWUVdtih
 aK4d1aa1wUGS9LYzA8Wxn5ZeLToTGvWgGKlUEfLtm1fi2PDLBsBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797841461; l=5782;
 i=artemmartus2012@gmail.com; s=20261208; h=from:subject:message-id;
 bh=lVPesh4tlSdrsFUWKq1ZksCWKJuu1ycGJfNwwWyhlcA=;
 b=4Uw7nJwDT4DweVb0EQ8VkAZtUOPiw0D8gMIa/HHzkE4Tv9n6jsl6sl7RDziqV9eICsZwVDJ+p
 aTFSXBf+3NvCeb7oNxCwU7MQOeJypHYJ0t+hH+LBvWppibfhVW59dac
X-Developer-Key: i=artemmartus2012@gmail.com; a=ed25519;
 pk=/sSmEB5RJcv57mQk2ahLm6x/m5+7VFZOSR4MaZTa06M=

For non-removable and polled slots, sdhci_brcmstb_cfginit_2712() forces
card presence through the SDCD test override. If the bootloader left
the override disabled, as U-Boot releases before v2026.07 do for the
Compute Module 5 eMMC, card detect still has to debounce after cfginit
enables it. If SD Bus Power is switched on before card detect reports
the card, the controller clears the power bit again, and
sdhci_set_power_noreg(), which caches host->pwr, does not write it a
second time. Every command then times out until the core power-cycles
the card, which delays eMMC detection by more than two minutes.

Before powering up a slot whose card presence is forced, wait for
PRESENT_STATE to report the card present and stable, similar to
SDHCI_ARASAN_QUIRK_ENSURE_CD_STABLE in sdhci-of-arasan. Check the
override in SDIO_CFG_CTRL rather than the host caps: the core adds
MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO without an
interrupt, as on the Raspberry Pi 5 SD slot, where card presence is not
forced.

Fixes: 78d08697e393 ("mmc: sdhci-brcmstb: Add BCM2712 support")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Artem Martus <artemmartus2012@gmail.com>
---
Tested on a Compute Module 5 whose U-Boot leaves the override disabled,
with the same check and wait on the Raspberry Pi rpi-6.18.y kernel:
100 of 100 warm reboots found the eMMC in under a second, with no
request timeouts and no warning from the wait; without the change, 10
of 10 found it only after 134 s. The tested build differs from this
patch only in the helper's name and in using dev_warn() rather than
dev_warn_once().

On mainline, v2 was boot-tested on a CM5 with eMMC in a Waveshare
CM5-NANO-B carrier, with next-20261211, a draft CM5 device tree and a
test-only logging patch. The eMMC came up in all 9 boots. Card detect
is already stable at power-on on that setup, so the wait returns within
a few microseconds; for the same reason the failure does not occur there
without this patch either.

Raspberry Pi kernel pull request: https://github.com/raspberrypi/linux/pull/7836
---
Changes in v3:
- No code changes; rebased on mmc/next.
- Replace the paragraph about the AI assistant with an Assisted-by tag
  (Stefan Wahren, Adrian Hunter).
- Add Adrian's Acked-by.
- Add mainline boot test results to the notes.
- Link to v2: https://lore.kernel.org/r/20261211-bcm2712-emmc-cd-power-v2-1-d0dd19cb157b@gmail.com

Changes in v2:
- Wait only while SDIO_CFG_CTRL shows card presence forced (TEST_EN set,
  TEST_LEV clear) instead of on every NONREMOVABLE or NEEDS_POLL slot:
  the core adds MMC_CAP_NEEDS_POLL after probe for a card-detect GPIO
  without an interrupt (Sashiko AI review).
- Warn at most once (Stefan Wahren).
- Shorter commit message, test results moved below the --- line
  (Stefan Wahren).
- Link to v1: https://lore.kernel.org/r/20261208-bcm2712-emmc-cd-power-v1-1-15c56ffe6e74@gmail.com
---
 drivers/mmc/host/sdhci-brcmstb.c | 42 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-brcmstb.c b/drivers/mmc/host/sdhci-brcmstb.c
index 7a50ee4b35bc..5549e32b79a6 100644
--- a/drivers/mmc/host/sdhci-brcmstb.c
+++ b/drivers/mmc/host/sdhci-brcmstb.c
@@ -293,6 +293,46 @@ static void sdhci_brcmstb_cfginit_2712(struct sdhci_host *host)
 	}
 }
 
+/*
+ * cfginit_2712 forces card presence through the SDCD test override, and card
+ * detect then takes a millisecond or two to report the card. If SD Bus Power
+ * is switched on before that, the controller clears the bit again, and
+ * sdhci_set_power_noreg(), which caches host->pwr, never writes it a second
+ * time: every command then times out until the core power-cycles the card.
+ */
+static void sdhci_brcmstb_wait_cd_2712(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_brcmstb_priv *priv = sdhci_pltfm_priv(pltfm_host);
+	u32 forced = SDIO_CFG_CTRL_SDCD_N_TEST_EN | SDIO_CFG_CTRL_SDCD_N_TEST_LEV;
+	u32 want = SDHCI_CARD_PRESENT | SDHCI_CD_STABLE;
+	u32 present;
+
+	/*
+	 * Check the override itself rather than the caps: the core sets
+	 * MMC_CAP_NEEDS_POLL after probe when a card-detect GPIO has no
+	 * interrupt, as on the Raspberry Pi 5 SD slot, which is not forced.
+	 */
+	if ((readl(priv->cfg_regs + SDIO_CFG_CTRL) & forced) !=
+	    SDIO_CFG_CTRL_SDCD_N_TEST_EN)
+		return;
+
+	if (read_poll_timeout(sdhci_readl, present, (present & want) == want,
+			      100, 50000, false, host, SDHCI_PRESENT_STATE))
+		dev_warn_once(mmc_dev(host->mmc),
+			      "forced card detect not settled before power-on (present %08x)\n",
+			      present);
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
@@ -342,7 +382,7 @@ static struct sdhci_ops sdhci_brcmstb_ops = {
 
 static struct sdhci_ops sdhci_brcmstb_ops_2712 = {
 	.set_clock = sdhci_set_clock,
-	.set_power = sdhci_set_power_and_bus_voltage,
+	.set_power = sdhci_brcmstb_set_power_2712,
 	.set_bus_width = sdhci_set_bus_width,
 	.reset = sdhci_reset,
 	.set_uhs_signaling = sdhci_set_uhs_signaling,

---
base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
change-id: 20261208-bcm2712-emmc-cd-power-378bb7c4b99d

Best regards,
-- 
Artem Martus <artemmartus2012@gmail.com>

