Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981192;
	b=qpRODY0W9ve7KJkB1De3aQ+BKa2+aZh4D49cOA0HPOwQIGr1adDlVMjl3X4tW4P5le7M
	 FqwU3qrDbdZtKi5j4qfLI+lT7lsWuMSTAo6Jvb+/z9Y8mMAXqfhN3iE0MLS8ZkQN+9kqU
	 4ongtYralS6sPA1SMMP2exsBR8PTcr73eVPJGg7yiK6pfPmh+E4sVD6uB/OkMG1zHpqRf
	 6+BoHlwA21yRgVhbwn7rgOp/bxnDH2uxwUswzHffX/OC+Onc3kPiID6iYHDS2g8Ilkx5v
	 C8wgOycGusfxgC3kz9AF3ikT8iZHLYOZviyvbzsgCCJP76IuKR0cPMVL+QiKTxUWBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OLCoWn2Xry7JnzrVR2Ru7Nw6qtG7DgCDdEc5K8fjukk=;
	b=x4Dyp9BI4SZt/kV3wrNsgCq/Vt7SG97+0mB9uxwGYBdJNUqs7dcd8JIfhY4keGQ8Vmb4
	 oQddE0NrYFMcu95V+dxGA0qYQCwa8zUBsZ7sghz1Pk1kkjxVyjaE0R6ks5Ex3I5pDMmVr
	 kWuQ+LMe8R3ree8yiNyn/uNhVhydj/Tun6IcseDbuy1aAyTiUCKd/pSCSfk3/17xjB3W2
	 mnOW6YnYtFsrOz1eIG6NiZFShnfS1+MMOEJc7nngPTMI7DwWfq+nDy9TxEBWhBFo5CF9T
	 MYPz+HHoHwR8vtPsX26Yc5M5OnmfB+zDERkSsO+gTzItScrMCT+WeocRlEFjJShUHjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwNKrwtn;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC206606A31C
	for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 19:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC206606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwNKrwtn
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso6644544e87.1
        for <linux-mmc@vger.kernel.org>; Sun, 29 Nov 2026 11:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981190; x=1796585990; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OLCoWn2Xry7JnzrVR2Ru7Nw6qtG7DgCDdEc5K8fjukk=;
        b=YwNKrwtnrtISREFC6VcjV8lnXg628Lf/iv08HGiwuGS+PHKOzalRApuWnTqjdaBU6+
         ibotUsgFCUtuarx4pigIdXTEG4tTk3DG/Ss7LWfsS5SHNyq39c8OH2O8E6H07QJzpU8/
         v6p7YNnDzJ2cnj2vrkUy2aL2tabNJ72Ar6xy9oO9yUMn5v8H+8Ck6EcBt0d4GarDiiTQ
         yNU7yWLUGIAXQ0ZJ3+6gkU8st8D6vPiDUpSRdArizpxEnXRkXIIADYNHsXSmB3bMKVHK
         5uEE1WcyqyyUghnfVATTmg05D1+QwANKVY2qH1/YGUY98gk+KdY6OYXfspcaqP2Cr1rz
         exHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981190; x=1796585990;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OLCoWn2Xry7JnzrVR2Ru7Nw6qtG7DgCDdEc5K8fjukk=;
        b=wPjJrtbIhHvQ/u+KJlwQukLP3rPoWryU41HVSrU0J1PfIG3JQezS9CMtWyUOxI6odt
         ka8cSEc63qqdzAWeihJ/w7XL9y/a1PgYDcWiXBuKWqd1SMnT3i8HzdOEZ+LIlabOSthd
         pD8cT44ZyGrIZ0v4SNtxEveFZ1tblFCWRNp3ArrJPdcYJ/RZMZSB5iibK/g5A6Ow3vCu
         uXJV9KIejxPJ+Ziqz3PX9SPQg9uxpn1FDplARBYduqwQ+sHt0I2nJ1HRt82HTJrITBI7
         qXRU0n6xGDmmD/qIPYsTVnv8biW3kN7L0/9hl3Elp2v8lgAp+GChr+2hlXMIfH2rQxZi
         68Ow==
X-Gm-Message-State: APuU4Z/2M6xvyk/ieYqQZUfNHQTUW55xSK3Y4u6a80UFJaZtDwXXggNF
	RXao8n9pY5GvgQBDplDW3PzgikfBf1iX2pPHhzvPv5Ssmbtg0M8RdVlF
X-Gm-Gg: AZFdTZfWcAh6v0ZcLCjbjc7gRLlDhZYt1Wgph4PyczzGtbtV/LsNClIcN26TyIdHEGl
	hY4BHQX6CrC4Gzcseh80M9puiL+z+veMz24Bwa+l61PbYbPvYbqSe6zqulI4G2yTBsQjvJR5n45
	92GFCJ/jAZuqNYjV1TdX7fmd/QoOq6dTbkoulx11FrtkSlk33lYDj+VgekKDWqm6rszzYsXTsMr
	PPU+80JP5aVYFP/5ZEG3HfIH8iBetHpEyigLgfkerUGZny7sdnnhAlSx9Iemt3Fr5Kypz3uTxCw
	/vy8tQZ1RGEswBGUpQfTU1O5WBUGG6n6DftL6cPuynCKv7TgL1zdgSUqVToZG1eweJBexaBUNaX
	T4sVZvtfGWzUosb+Mzy/H6oEL+HP3Dts0nOR7hhf5ZQD9AlpkgE4IJ82KDBW1ltHkKZuzM9L0CE
	vAwIl1kZ5EfbSFjdrF1P1zbqggX+n69MjKlgVuVn5vSOfDHZsX41k22uu4uGqOVfdllqCBDg4p9
	gxZHDYE0fCkjIYtUDsgOy9RZ7yTgyg0wreWzdSeEjBR1VURlwjz0K9MgtW1dbCDWglsv6FbYVzN
	+pKtwL9ClJKbyWn8qv55cXAkiXZT6Q==
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id 2adb3069b0e04-5c33a8b0b9dmr2967865e87.63.1795981189965;
        Sun, 29 Nov 2026 11:39:49 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:39:49 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jaehoon Chung <jh80.chung@samsung.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH] mmc: dw_mmc: Abort probe if reset deassertion fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034342.2.6213921454473425771.pattern-ext-142.25@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

dw_mci_probe() ignores the result of reset_control_deassert() for
devices with an external reset. On StarFive JH7110, the MMC1 node
supplies a named reset whose provider can return -ETIMEDOUT if its
status register does not confirm deassertion. Probe then accesses the
controller registers and can lose the provider's error if the internal
reset check fails.

Report the deassertion error with dev_err_probe() and abort probe
before accessing controller registers. Use the existing clock unwind
to disable CIU and BIU and return the original error.

Source
review, diff and style checks, and targeted RISC-V object builds with
reset support enabled and disabled were completed. No runtime or
hardware reproduction was performed.

Fixes: d6786fefe816 ("mmc: dw_mmc: add reset support to dwmmc host controller")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/mmc/host/dw_mmc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index ff0b25d287a94..234538f473338 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -3246,7 +3246,11 @@ int dw_mci_probe(struct dw_mci *host)
 	if (host->rstc) {
 		reset_control_assert(host->rstc);
 		usleep_range(10, 50);
-		reset_control_deassert(host->rstc);
+		ret = reset_control_deassert(host->rstc);
+		if (ret) {
+			dev_err_probe(host->dev, ret, "failed to deassert reset\n");
+			goto err_clk_ciu;
+		}
 	}
 
 	if (drv_data && drv_data->init) {
-- 
2.34.1
