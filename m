Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374444;
	b=F/uWC64zdlhGC7895IqnrRHb6vqR8s2h/JwVLcQ26pyRtsdrggmCFtJ7arv6HyAcx3bu
	 vBw9YlzbJ+JwZ9r/eLe2ieIGwEAq1VbzveIl6v4tVWpMcE1z/qCe4+uucWsDU5SaINfap
	 b1bZcf64u0c5dyu0pHldsVs3orK+TSnirF4uP1cBFqUwGxqyNnh1EdoH4z4wqYT48iqrG
	 z7ItZ7FYWF4dQjkHyfDGcdghO4MOab7imZnu9v052vPez6HorQQVNZIkY5jNDkyaENP6+
	 BxjEPNjXHT9XXwFautdRa3GCPPm2mphT8/0BsurYwIvrS3QtpR75kAXY5RPwTsG1u1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374444;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
	b=RJyx0FYw33rqATV7761fDcexqPCOS17n9j9yOzN5SsjP2nJe4mSyuZo5tOB7//XJ8o96
	 zLkig2OtT8p1ljhc1af4paBcB7yrkXNJnR2NXB+g2gB2Szqtnwk06vaKuhlR2DsTe2lVD
	 24HlPstyWT88t9ud+z/xcNVtxD5eTfZL81Plv2zHubQSpPIMFc/A7n8w1qMy3Iu3GFIkd
	 XsdiXOCrNml+l0clvhupeG6rLPwdpgSa7FBhUE9EWAXsfHhjzxV5ugWFKB+U0+cjKL2vJ
	 9LRdhpuFLHPogiJaiNeQvYuvuQey3GaRWLyQHmzXE3mPrhTZc0YaDK03KLixCewqXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C435E606A331
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C435E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1089907f8f.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374442; x=1797979242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEHtIfeDO94++EgIxejcIjvagV3ZgSErriaPZGzPtHo=;
        b=LCGplZcQ1y+6E3axcX2S+zjzFrQiCcp7UeHRgpom31PUtfyAWYiWOa1QX+12EWDmAP
         uvuXC1hPcokDwwhD9gRCslnsy5v1pyIgqwomiPRoKahxHTKVZk7S94NVJK5Bu7NX50cf
         td//x1/BE/EwBqkORyHZyeFTxypAWXscZUnJMECtIwgp4UeudkaIZiBlbv6ArrxewIw0
         xhEhq21MLLUIZDwsfr5H6HI94IlDNSeY/EtkjUpAQqAvxeBj6iXn0oCbefj755los1Ej
         FXLq6DtlhsBPvt88w3CLUfbRui/T24dsK1Fdghx0tLg8MSPAT8hyx6ohPPpcLS9pJrWb
         z0Ow==
X-Forwarded-Encrypted: i=1; AL+hErHKh6b7IaFA1XKt+q6PpKYJj/bvxzuqveGibtXRkJDduKDDzykAJCqHktASCXfVoy0DNbMIoANkXVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOyIGWB8GSUe9MxS7l1FQ9BBVDOv7Vpjc4pM0lEG8pemCD/IDZ
	cFr6IdYDjo7O6Dgjakv44lqQgGAilZClg1joHBtr2BxpEui4sZng682P
X-Gm-Gg: AZFdTZevCAKaI01t7TO1zxQCMTj9CQEIGXeZVk0aTET76aw6yT+fDSnrP4b1rBDvqtt
	mxO4VM4em27bbf/mQiQ/KlbdRDJej742iXHn8F+aWWaLFLTPqXnvjWm2+8BTNjBfaUbDXbSHaRf
	dcugQYarWdtnO2l3PIKRcGP8KrYwmQRPDNEe05M5pWicjWRMnRV/OxusJEjuElJQPBDANq0y+ly
	Asy+ZouTMFDbL/E4rqHX57n8kC0IDD82kaE8uDpomHczlF8NkaF/9xfD9jHxinWHBpqTc4z/WiY
	1MQ1WnJndB8CuWg+YLp+L4ndeouhevW1aZ0UX8kY5JlM/61IOhEhAj0Bie3XCv4XRk+I2cpEY6l
	2tsPIQRCXo2wsaZDTt2pYBWvt08lBz/qkUlXaA7ioBsHyh4p5riMgXx6LuPmCzVL5zxw6irg8s1
	e4+kx/YCZqwlb9dzzH9Mo6oWp1x+WXzimwIxGJLOvdzvtH7y39MxJhLy98+SVNV/+0X3bhFGRaZ
	3y+IsCoy7un1UJpohCnfNbbM5dCq+bQfBGw2771R1tTrVMHB7FOWXB+gG3Yibc8O5RvujoTjeyu
	quEStEBV7uwbJiTFLAH0g/kn7+QNgxhSJ7YnOLJddhGYuon7zNXRnaKiLRb10O6eVspiO/vAHw6
	c+46XeECZYNLWv0XSVtMaUzkQPg==
X-Received: by 2002:a05:6000:2310:b0:4e1:419c:c1c0 with SMTP id ffacd0b85a97d-4ea83b8465dmr470053f8f.22.1797374442208;
        Tue, 15 Dec 2026 14:40:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:41 -0800 (PST)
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
Subject: [PATCH 4/5] mmc: meson-gx: run HS400 at 200 MHz on the T7
Date: Tue, 15 Dec 2026 22:40:30 +0000
Message-ID: <20261215224031.292008-5-tanure@linux.com>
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

HS400 needs a controller clock of twice the bus clock. From the
1000 MHz input the integer divider gives 166 MHz, not 200 MHz. In
HS400 only, run the first input at 800 MHz. Other modes keep the
crystal, as their tuning needs a divider above one.

On the Khadas VIM4 reads go from 172 MB/s to 184 MB/s.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/mmc/host/meson-gx-mmc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-mmc.c
index a0655e04e028..bccc84fbdef7 100644
--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -147,6 +147,7 @@ struct meson_mmc_data {
 	unsigned int always_on;
 	unsigned int adjust;
 	unsigned int irq_sdio_sleep;
+	unsigned long hs400_clkin0_rate;
 	bool has_pipeline_clk;
 	bool has_hs400;
 };
@@ -167,6 +168,8 @@ struct meson_host {
 	void __iomem *regs;
 	struct clk *mux_clk;
 	struct clk *mmc_clk;
+	struct clk *clkin0;
+	unsigned long clkin0_rate;
 	unsigned long req_rate;
 	bool ddr;
 	bool hs400;
@@ -410,6 +413,14 @@ static int meson_mmc_clk_set(struct meson_host *host, unsigned long rate,
 	writel(cfg, host->regs + SD_EMMC_CFG);
 	host->ddr = ddr;
 
+	if (host->data->hs400_clkin0_rate) {
+		ret = clk_set_rate(host->clkin0, host->hs400 ?
+				   host->data->hs400_clkin0_rate :
+				   host->clkin0_rate);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_set_rate(host->mmc_clk, rate);
 	if (ret) {
 		dev_err(host->dev, "Unable to set cfg_div_clk to %lu. ret=%d\n",
@@ -474,6 +485,10 @@ static int meson_mmc_clk_init(struct meson_host *host)
 					     "Missing clock %s\n", name);
 
 		mux_parent_names[i] = __clk_get_name(clk);
+		if (!i) {
+			host->clkin0 = clk;
+			host->clkin0_rate = clk_get_rate(clk);
+		}
 	}
 
 	/* create the mux */
@@ -1505,6 +1520,7 @@ static const struct meson_mmc_data meson_t7_data = {
 	.always_on	= CLK_V3_ALWAYS_ON,
 	.adjust		= SD_EMMC_V3_ADJUST,
 	.irq_sdio_sleep	= CLK_V3_IRQ_SDIO_SLEEP,
+	.hs400_clkin0_rate = 800000000,
 	.has_pipeline_clk = true,
 	.has_hs400	= true,
 };
-- 
2.56.1

