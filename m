Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374443;
	b=WseVlhn5EIBVnZyuGYBBF1vZJ4LtirnjuQaLgWxiyTY5J7kHCE9knrmqedmTuizZigge
	 +UfFlxaSdFszJcn3HcV+IPmxxUCMZmb9x3RLUJD69mh8lJPKQ4WcaKHADBjd5mnBme64h
	 AwmQsf2PGrqcJC6b7fCLd2KIF2ymUejMuBX1jO36XfbevERU1yys9Vd+m/1XsUPqKYHZN
	 /z7V7sb4PqfhdLRxfWBS1t+igEINk0A2hQoosIkVfmTshlwf74U5d6kFcaXlno/N0EkGe
	 2nDGdFkx7xjNqWavXGcSA7zzT5T3+SGqqUkzX6lzBE08he6LBgXTI7z88ZS/FMpW15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374443;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=;
	b=IdsdlMZMEIfqbp6dXaT6On7JeKNeJPs1VU9BZEgUSwJ55rvjQaP15hDA8lCGKBR/KzqJ
	 E5lwKi3eUIDyhwhTbdID7RAe6pYXBlLTutWlpX4XDz4Nv/M9GrhyOIPPbU1UkyU1XQebF
	 OlPrZlEudHFsMP+pMrRN3Yy4l0PFvVGyFvlix/FiyVzlOhhuS4J9W8eIycII8A2aITWJb
	 K0dt0DcI3tJ4SK50dkZMkBnBZeYCfkN9fXfGeQ0tXuV7zAEX7T6gcu5U4evbqvnDsNPs/
	 +CAdi4cI0Iid0W0EE5o8Y2qFyoYftfiyBd9tAkRBEZN/3ESc3d+X+ZvtBjxhw4PvdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C098606A332
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C098606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so9710855e9.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374441; x=1797979241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzinG0haioFkGZaZJTZ5pd/0prV4U8tf6DLDsbqio2Y=;
        b=aAmDXWFhLAkFrmPYj7VJgk+vkII4P2tlPMOBbAAzqe2rvrinOoRS9wEE5pFDWt0pR2
         yXsrIr+gWmQEPzS3WYPmPtTuMxS/v3mvSQcoElUsLrJ4goMS67jutdSOIIBTw92u5/Fi
         ficoArRgCUXHe1EXMW/ZRQNWWjtgoH77zLI1bnJjQfoGbK/b+CexXN8ZZo+biCFTgAQV
         mfhuE1Y6R/mDLvUz16Gz+4WsjUCMdW9jfZZUUW76tK2KPJxTT99yJ5S1ChIxRyaqTZsA
         Se22JI6lQFQA/3Nt73bf86j/zDQyAbmepEGVV6kacS3FMOctiZ5VrkqzGE9b/VlaRAux
         aMsg==
X-Forwarded-Encrypted: i=1; AL+hErExkYIGoP7vK9dAf00Yxh5jYc+inb5yhRPNFVgeuE9I/pI7PBCRI3Pl0liDQa/5D3nghpb1QeuiOwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCu0B28Rn3fE2y61pptVzzdCex3Ix2ols7KItS7VOFNRi5ihUP
	RJ+qqlsMBcXG/QIYYm+7eZb7O2KLrKki/p66/bhQ429kF04p0NPbC5bM
X-Gm-Gg: AZFdTZcIgB0QVM52YQVOLg8fIjiaf1U3RBBOT7zgOQKpreqUgWaDbMxIBcd7jxl1hx9
	nP8siMFraziExGfEMf9Oo1SmaRZcou7JXjzzk130YHyuEgfDkpZcSc3eo6mTP+gQDw+7S0ZWuoE
	Bj/L1fKwmtivsLbf4Coldw2plZZFQOGa8rLkqwgJAiFEkSlNM+Yi0vdQGmK7rh0ZqMmmKgqTOY1
	0bdxAQuiEHLbGCrJuKV0nuVVmJLJuz0pdLQ+0iPqPyHTM/7Ovsh9UCY/fS7yhED3TrEk9OljtKA
	cdnfSVE0iRyMdhMFgeXhckZSJBEu1R3PNNR8oLmWETImjz9cC4hXcB1/clFCvs8sdkF2pVzLd7U
	1Btw7CwYBFSYLsWXyWLBAiYqZjuBcIaQmfctag80GTeBskgDAsCcRh/v2u82NOYUOD+y1KtLsMY
	ggxp8jxv+82BtS5+4IF2B82bCVig3peJSLI14Bxym2HcZ5CB1k8wK+kFpY+W48xLXzT/7RkSlwE
	l3/kBb6hICaUEUjxh0etdKCaeJ7FMJEcHy7fGOrEdaI3fVPLcnFK/ybwD2PRJkTFscOb6444Po/
	sN44VbqLP5UmlGW2pbbZUoLfRtdE1xfhITYCLLYY/cLGfzRbVcPl2fL7HbOErCut330Lm3czvZp
	NWjIbxZE+V3mak5RBVtBi5yKI
X-Received: by 2002:a05:600c:524d:b0:4bd:81b8:d7dd with SMTP id 5b1f17b1804b1-4bd92d30348mr13022075e9.21.1797374440707;
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:40 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 3/5] mmc: meson-gx: tune the CMD delay for HS400 on the T7
Date: Tue, 15 Dec 2026 22:40:29 +0000
Message-ID: <20261215224031.292008-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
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

The next patch runs HS400 at 200 MHz. At that clock every command
response fails its CRC check, so the eMMC is not initialised. Tune the
CMD input delay before the data strobe, as the vendor tree does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 81 ++++++++++++++++++++++++++-------
 1 file changed, 64 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index 9c5ace847586..a0655e04e028 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -63,6 +63,7 @@
 
 #define SD_EMMC_DELAY1 0x4
 #define SD_EMMC_DELAY2 0x8
+#define   DELAY2_CMD_MASK GENMASK(29, 24)
 #define SD_EMMC_V3_ADJUST 0xc
 
 #define SD_EMMC_CALOUT 0x10
@@ -608,6 +609,9 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 		val &= ~INTF3_SD_INTF3;
 	writel(val, host->regs + SD_EMMC_INTF3);
 
+	val = readl(host->regs + SD_EMMC_DELAY2);
+	writel(val & ~DELAY2_CMD_MASK, host->regs + SD_EMMC_DELAY2);
+
 	val = readl(host->regs + SD_EMMC_CLOCK);
 	val &= ~(CLK_CORE_PHASE_MASK | CLK_TX_DELAY_MASK(host));
 	if (enable) {
@@ -621,25 +625,53 @@ static void meson_mmc_set_hs400(struct meson_host *host, bool enable)
 	host->hs400 = enable;
 }
 
-static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
-					  struct mmc_card *card)
+static int meson_mmc_hs400_cmd_test(struct mmc_card *card)
+{
+	struct mmc_command cmd = {
+		.opcode = MMC_SEND_STATUS,
+		.arg = card->rca << 16,
+		.flags = MMC_RSP_R1 | MMC_CMD_AC,
+	};
+	int i, err;
+
+	for (i = 0; i < 16; i++) {
+		err = mmc_wait_for_cmd(card->host, &cmd, 0);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+static int meson_mmc_hs400_data_test(struct mmc_card *card)
 {
-	struct meson_host *host = mmc_priv(mmc);
-	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
 	u8 *ext_csd;
+	int err;
+
+	err = mmc_get_ext_csd(card, &ext_csd);
+	if (!err)
+		kfree(ext_csd);
+
+	return err;
+}
+
+static int meson_mmc_hs400_walk(struct meson_host *host, struct mmc_card *card,
+				unsigned int reg, u32 mask, const char *name,
+				int (*test)(struct mmc_card *card))
+{
+	unsigned int best_start = 0, best_len = 0, start = 0, len = 0, i;
+	int err = 0;
 	u32 val;
 
-	for (i = 0; i <= FIELD_MAX(INTF3_DS_SHT_M_MASK); i++) {
-		val = readl(host->regs + SD_EMMC_INTF3);
-		val &= ~INTF3_DS_SHT_M_MASK;
-		val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, i);
-		writel(val, host->regs + SD_EMMC_INTF3);
+	for (i = 0; i <= mask >> __ffs(mask); i++) {
+		val = readl(host->regs + reg) & ~mask;
+		writel(val | field_prep(mask, i), host->regs + reg);
 
-		if (mmc_get_ext_csd(card, &ext_csd)) {
+		err = test(card);
+		if (err) {
 			len = 0;
 			continue;
 		}
-		kfree(ext_csd);
 
 		if (!len)
 			start = i;
@@ -651,21 +683,36 @@ static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
 	}
 
 	if (!best_len) {
-		dev_err(host->dev, "HS400: no data strobe shift gives good reads\n");
+		dev_err(host->dev, "HS400: no %s delay works, last error %d\n",
+			name, err);
 		return -EIO;
 	}
 
-	val = readl(host->regs + SD_EMMC_INTF3);
-	val &= ~INTF3_DS_SHT_M_MASK;
-	val |= FIELD_PREP(INTF3_DS_SHT_M_MASK, best_start + best_len / 2);
-	writel(val, host->regs + SD_EMMC_INTF3);
+	val = readl(host->regs + reg) & ~mask;
+	writel(val | field_prep(mask, best_start + best_len / 2), host->regs + reg);
 
-	dev_dbg(host->dev, "HS400 data strobe shift %u, window %u to %u\n",
+	dev_dbg(host->dev, "HS400 %s delay %u, window %u to %u\n", name,
 		best_start + best_len / 2, best_start, best_start + best_len - 1);
 
 	return 0;
 }
 
+static int meson_mmc_execute_hs400_tuning(struct mmc_host *mmc,
+					  struct mmc_card *card)
+{
+	struct meson_host *host = mmc_priv(mmc);
+	int ret;
+
+	ret = meson_mmc_hs400_walk(host, card, SD_EMMC_DELAY2, DELAY2_CMD_MASK,
+				   "CMD", meson_mmc_hs400_cmd_test);
+	if (ret)
+		return ret;
+
+	return meson_mmc_hs400_walk(host, card, SD_EMMC_INTF3,
+				    INTF3_DS_SHT_M_MASK, "strobe",
+				    meson_mmc_hs400_data_test);
+}
+
 static int meson_mmc_prepare_ios_clock(struct meson_host *host,
 				       struct mmc_ios *ios)
 {
-- 
2.56.1

