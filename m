Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736387;
	b=F2kRPYiDRWWSxfxcuFv7T9P5qM+0p0YyCNU+brdKZ6GMLm6x783Xqywo6rE356RKC+GG
	 IYZxix3eDxJOJmIpcXxQW9zESlsMqVw9q3V8n0ztvIvSxUM7oLn9SGC2QjNDjooj/H9Wc
	 svrLX9sL3p6IpxXoj4EHZ5w/wf2w/elNYjhAYXMNB3st+br61XrluaFv0zRfSj6jIjG0n
	 eKeF0h8eVcGN1ytcwiCheZINXBTo0r0a2YgF60OyRQnV2F1SHOC0XtZ6Srec/BNEZQ8qK
	 q6dEd1neACktfVQPL1XoeWZeOuLwg20GExX8/5giiyZA1iz0fKyZ6lVRwc6Ylg3UloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
	b=wQIsuWfWxwZ4LD7xAFwG08z24GQL2KTRe8FZvusSeJaK8oyXMVnUKhoVnP1LGdaEHCV/
	 Yadvm93SD7uwK8l387pVxfaRTucTq1c2HSEgCqk8N1Ejvgps+ZM0N2bFg7JgaZwIqh2GP
	 kY/9rLZSrgUEB2OfTcF9IzTVJpCAoTGIf/jhhhxUa6uQA6f8BtFlx7X9UWDS8lEIyppBO
	 5Ms+XT/ce42mOP2FXiip1afMEWKa6nAkaNVunbdu7VdgSJctyxtuDmUdftEtLs3kmtIhV
	 xUMR4oM5gFS63hE64qdiVo8Dk8EoRzSxbLv2IZKxvzhm93rPVKT3YI/Euxvldlp5ixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F80606A31A
	for <linux-mmc@vger.kernel.org>; Sun, 20 Dec 2026 03:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKby1tTL
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so1662299241.0
        for <linux-mmc@vger.kernel.org>; Sat, 19 Dec 2026 19:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797736386; x=1798341186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=jKby1tTLSNeXmG9N6F+VZZtj+mg3EmqQmWpvEYNX//q+A2VjnEBECejpn1e7zzMAwF
         bonhkwFat+luDhA0cmwa1uczQYjMu23kRZaApzlFWOJQaenJQH0KZl+flWxdVtWzlWIA
         JdBbO4R1YryDYeEsVX0Ob/T6WvzOIf4GC9RV2AJ3LGqJ/65i3fquoA1+PK39xnpInxkf
         G1aT2Aw3flj9hZiZ2RhbvJf2L5w5aSN2kaJaOP0meDytHLc7T3w/dobaBDNLz/0YUtkB
         mbAH4nIFo4aWPLXfVrBOccansjqjHqW0g008j+fjbVvUXe4eQCRVxudH+wydaueCruCh
         4/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797736386; x=1798341186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UvjJt1o92r64r+kxdruRB4UDpmJ9qTFR2tbhpJrN1pU=;
        b=iSEMrSLk3TOqSl/cDBya2RFDpTgoJlgOSaw6fz/aQ1YujkOH5oWjH4JeZwk2WDaOtN
         3rnO68ZubOfP7a2P7iULPmuzslueF5jK/Gjy0P5xPboAL1wiGvXKC0JDkIgzueIJ6VJg
         6IneNdc2H3OOzs4l127NZI/2CGwc8aNmziJFr9HkevC7QXGG3GfmVfkFZwIBbo2eZ+YH
         8PDAeaULbHgYCCSwDZXK7VZjCZN4/XpvqwuOmTjG+xoQ5cgzq4q/d+O4hTZSrLw/hZxZ
         8UMxNKCqmAu0m9qknYGFcGvQEWDzIbJ8vsMFiD9sjQx22HBDZYBYAJqJbS5Cid6Q5ffO
         cneQ==
X-Gm-Message-State: AB4q+uEVW8NvXIIcBOqYoknBWGLHfsjMR+rga4GFQgb+iMfGpj2soxBZ
	aEdwJoiVdiTVHX620q4pKB3q5l3Llqci/Fea1ZgOOLcTBOc7ZdFIPVJx
X-Gm-Gg: AZFdTZd6CDTiLThUBrDRMNi4xQVIRpB3KICkWnkGm0+fRDuKwuLxKaAySKRXF/+T4p0
	o6y6LDt9dPayKNNVgmyeC6OmmXvb5sNP9mTjj7kjHdDH7OxuIa3JMRB9hOmi0YPsk6I5z7LDtuZ
	C9dFedAQRuwY/iDOMmFzbU7/NNvRs/9jCqKZGe/qRpRAf+hG4B4lsfStLVUGRrGi7cxmlNYDoyb
	z4WdfSaBPtm9jRPGhtbfzaJ7Pv1Jp74n1/h6loaz8AqCRMQowNypXpdOalSZmnqCkDOgwOi1ffq
	7EYweVgAiLBwoxU86jjf/9/DUy+Q8sAW3RiuVmiWEeiV/X7MrcjJ8Wq1/dOsA2LZlD+qLKiwySP
	lfQbtYtgPc71lUFGFr0eLQGmFdL0fJAa7X4YTOeEJOSJmDfLFdmQGoTlssvhBe97YwFeZq80BZ2
	bAR1RoM5JxEPi1rTWBzLPuecl6BtY5ERUyBjBzXo+Im4rb9qGHR7MbYArAOi7H2wKQN3nmdOMXn
	u4GbKCgIKK04En2hD7PkNQKzsFnuWOwAhMgPQXz2kW4NNHSyy231yZpbHmSh23jGCZ6oniB/qzu
	g8DTtILjC0Vl12tUjT9ePi229pZpy4Il+vSr/SEEhDT0xD9/CrTO6SHOeXgv/CL/WNwUTEAdYTP
	Tk6fLaftriAYl0a8XAcfTGDFLOKE=
X-Received: by 2002:a05:6102:3ca6:b0:7db:12b3:1ec1 with SMTP id ada2fe7eead31-7dd908f8bc7mr968850137.16.1797736385713;
        Sat, 19 Dec 2026 19:13:05 -0800 (PST)
Received: from srne0-hpgaminglaptop15 ([179.19.24.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm755368241.10.2026.12.19.19.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:13:04 -0800 (PST)
From: Diego Medina <diegosistemas29@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Oleksij Rempel <linux@rempel-privat.de>,
	Diego Medina <diegosistemas29@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: alcor: remove the host before shutting down the hardware
Date: Sat, 19 Dec 2026 22:12:31 -0500
Message-ID: <20261220031231.7594-1-diegosistemas29@gmail.com>
X-Mailer: git-send-email 2.56.1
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

alcor_pci_sdmmc_drv_remove() calls alcor_hw_uninit() before
mmc_remove_host(). alcor_hw_uninit() masks the interrupts, resets the
command and data state machines and powers the card off, but the MMC
core is still using the host at that point: mmc_remove_host() has to
remove the card (mmc_stop_host() -> bus_ops->remove() -> mmc_power_off()),
which sends commands and set_ios() calls to a controller that no longer
raises interrupts. Every request then has to wait for its timeout, and
unbinding the driver with a card inserted takes from tens of seconds to
minutes.

Reproduce by loading the alcor driver with an SD card inserted and
running "rmmod alcor" (or unbinding the alcor_sdmmc platform device).

Tested on an AU6625 (1aea:6625). On this machine (HP Pavilion Gaming
Laptop 15-cx0xxx), the chip does not work with the in-tree drivers (the
link drops with an AER/DPC event when the card is enumerated), so the
test used out-of-tree changes for the chip initialization. The remove
path was the only variable: both builds are identical except for the
order of the statements in alcor_pci_sdmmc_drv_remove(). The unfixed
build has the statement order shown above (plus the cancellation of an
out-of-tree delayed work for card detection, done first in both builds).
With an idle card, "rmmod alcor" took 40.9 seconds before the change
(four "Timeout waiting for hardware interrupt" errors, 10 seconds apart)
and 0.04 seconds after it, with no errors. With the old order, rmmod was
also seen to block for up to 267 seconds when a card initialization was
in progress (in mmc_stop_host(), waiting for the detect work).

Unregister the host first, so that the core is done with the hardware,
and only then cancel the timeout work and shut the controller down. After
mmc_remove_host() no new request can reach the driver, and a card detect
interrupt that arrives meanwhile only schedules a rescan, which the core
ignores because it has disabled rescanning.

Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude Code:claude-sonnet-5-5
Signed-off-by: Diego Medina <diegosistemas29@gmail.com>
---
 drivers/mmc/host/alcor.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
index 892a62a19593..61ff2a1e3788 100644
--- a/drivers/mmc/host/alcor.c
+++ b/drivers/mmc/host/alcor.c
@@ -1121,11 +1121,12 @@ static void alcor_pci_sdmmc_drv_remove(struct platform_device *pdev)
 	struct alcor_sdmmc_host *host = dev_get_drvdata(&pdev->dev);
 	struct mmc_host *mmc = mmc_from_priv(host);
 
+	mmc_remove_host(mmc);
+
 	if (cancel_delayed_work_sync(&host->timeout_work))
 		alcor_request_complete(host, 0);
 
 	alcor_hw_uninit(host);
-	mmc_remove_host(mmc);
 }
 
 static int alcor_pci_sdmmc_suspend(struct device *dev)
-- 
2.56.1

