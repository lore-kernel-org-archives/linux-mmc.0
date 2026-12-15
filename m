Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374435;
	b=TrZdYbPaoqbF5pIo3WjaLLTM8yDCPHg34TvZEwpxUvIMFSJ6J4CCyxP54+QyVr/OIZ3z
	 4FLWfwHrzm+cznld8/nQS34L3uJXR15yqsDAyFDRCHG2SEt4HOfe+mVRbsCdrK/mTWRMU
	 bBgEQEhFBCbrtxPUWUDzyDRpfqdgc3FpV+wUSa7NuoITDOiBZwBiNlQC4TJsVVOSumwvT
	 Vqogm5p+4VFqwrM+qBjpapCUnpPSlGVMLW7K6y3r+hImit5v9QSx8V716gpxbCsCbv21F
	 SyqGFhqtKlPVnWaW4t5W/zcvVD+YYp8GwHSF0EaUIMPOuLXb/BgoGnM92RSFP1/dbRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
	b=MeAJvMs9ut4ghTfBP6ZYKpeNspB6z2tj7PhIG+cJyqf4z6vlvetp+woiilBilY0n8WFB
	 0mKeWPNuZr3fd0pBBHuXJ6XIPnnwkWouhpkGbOIJg7rqon+y+bIXGcMT34ZQguE3EagT9
	 EsIz3NrbfaBhEwxEfDIn2D0TDt+081A/WdAqvLO/e3WBDN0JFaS/W+eYxWD4qjZqGXZq8
	 N1HMftNu/kDYqIx8ACIEHCYFgtZJ98kKguXLQrxBdwe/ORbQbeJLRQwZ0mknLUJP49wpA
	 X0gxLvC+SkjCwqkIgixyDPrEN61bpJhWk0hplKa5C0aeAd3Hw8SP4PDMIKIPVNJVHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="In/AlB9q";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49444606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49444606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=In/AlB9q
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so2962856eec.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374433; x=1797979233; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
        b=In/AlB9qIEFS6g43F6JN2Iuwv+VaB7Nj4Yzy030sPqvPAqp2g/nnBXDS0K7cVyoSZy
         LPdHq3gS2uFtf+2Dd7MIhpqcRjOoeYCihPyn4kolsh7TEdZ1E2T4hxcFtkdHSO+W4zLh
         qMtJjHAa04pqjuMxBIgtGtbfjG8obIPezKaYQJVVGohk6V0PfzTmaBoOJfb2WLdDp1/u
         kPet7IL9y7PEC3lMHb7xab08JO/ieHm/DSA7o3y5Agt5bQzzzsCD0uMeAkVcAcy0SrQ8
         n16u/Nwr0ky1IqkaHe8FagweYZUU26ZVeB3nqXtDuWXkJ4ArL8t8ucgul3umueydoJYa
         Jq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374433; x=1797979233;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O2iBGpP5NYz7oEmxbMgKldkIsFw2na8o8z0a/sdGLD0=;
        b=ZITCsspbk+WPVpy7Z/4H7wIh887nN3OuxcppPrFdRuw6HMjZdCYJJRfrigRA0D0FUK
         giGs0ETHoqZoyVJr4K2c6ofpg5oOSv/IHMM0J4YM7UjXxihaVssxS7um6MuZL9X9LVn6
         4WciYlL01HRwnxn1dDtRVRug+ZujGn7jwsMKyI3DECgjRhR/QFyJQrQgrFgUMmwKeyoU
         g+vU9I75FvqgNDnPFwoWA1p95JEVNTtnB4fU7Y9688sVJDX6PGtcl4s0t6/dklcKjN7B
         +7Ja5iZIc2qz3S7gC1nTlpJR8LXGwrzwmhqEAm0fufKSwERPXvPapw49rgXQqFGEpKv+
         BbHg==
X-Forwarded-Encrypted: i=1; AL+hErGdQm1vMiGw2pphFbDKZD5wBsOsVm6UG7UV0bOmZW3Nc0MUW9WVzijIdc1V78ZCQn4SwrHhdRR3t2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvIckiWftELZri8an4SsqzjWLopiAKa9DX7GXLmTdVXHrQmJZS
	SXSlQ07ktJ3qpLotJof1K8DDW3kgix3MIFPleazQbekLBQS7qyXN1CusQ+OLcFy4rwGQfcD2r4K
	ZFs05oixE3g==
X-Received: from dyev5.prod.google.com ([2002:a05:7300:4305:b0:38a:4dc2:34f7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7315:b0:385:c28b:a4d5
 with SMTP id 5a478bee46e88-38a5769b3bfmr114955eec.17.1797374432628; Tue, 15
 Dec 2026 14:40:32 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:22 -0800
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224022.2177470-1-irogers@google.com>
Subject: [PATCH] mmc: sdricoh_cs: Set .owner = THIS_MODULE in sdricoh_driver
From: Ian Rogers <irogers@google.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Sascha Sommer <saschasommer@freenet.de>, Pierre Ossman <drzeus@drzeus.cx>, 
	Dominik Brodowski <linux@dominikbrodowski.net>, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pcmcia_register_driver() copies driver->owner to driver->drv.owner, and
pcmcia_device_probe() calls try_module_get(p_drv->owner) to pin the
driver module while a PCMCIA card is bound. Because sdricoh_driver
omits .owner, try_module_get(NULL) succeeds without taking a module
reference, allowing sdricoh_cs to be unloaded while a card is bound and
omitting the driver's sysfs module symlink.

Set .owner = THIS_MODULE in sdricoh_driver to match other PCMCIA
drivers.

Fixes: 6a36913a33cf ("mmc: host driver for Ricoh Bay1Controllers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/mmc/host/sdricoh_cs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdricoh_cs.c b/drivers/mmc/host/sdricoh_cs.c
index 481cb552c2b4..0108257c5060 100644
--- a/drivers/mmc/host/sdricoh_cs.c
+++ b/drivers/mmc/host/sdricoh_cs.c
@@ -505,6 +505,7 @@ static int sdricoh_pcmcia_resume(struct pcmcia_device *link)
 #endif
 
 static struct pcmcia_driver sdricoh_driver = {
+	.owner = THIS_MODULE,
 	.name = DRIVER_NAME,
 	.probe = sdricoh_pcmcia_probe,
 	.remove = sdricoh_pcmcia_detach,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

