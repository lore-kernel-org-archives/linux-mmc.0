Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701140;
	b=Y7Stb1GD0/9hOjRS0c7mhp3iJsDXs9GlQjEfO3XMRTe6TTl4Vhiti2ZqxHpqsX9MRD/b
	 Z7XvsnIh3HMtcMcLNeLfgy+FSA/Wfljc6joPihwKrlEztaqlq+UDLytKbAl5BoZDSqpEt
	 RotTSpEQ0gGdevQXMrSZphcxj3gQUFwYNsNWMZtniB7i1VryE3FCNvNeN3slBmxNZ595W
	 jPg+w7oZEgrVw8ZboEV7Pohf7Z3zQo4eTzihYtqzp+PwX5EaBBk/eyl6KbpWsk4//EzjZ
	 Cq2FVKEfqRIX7/PNaSQwUFyfGqvqW4HtegfpsPEiqAp56o66AhBx0sDzCISvwhkPeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
	b=poW1xd6XF/iMiDf1JQ6oOZQwspTje1SH9/WJ95kIdKgI7Dq5WP9h0HvvryilKrumMa+J
	 dgSQMdaNGnOcBe7ikJzXwpccuMltiet/GRLQn3mj1YnkV/mmZEtqcN2v1InXaKjvsSzn2
	 +f7zWUSF8OurYkcEbgj7YA8UzgqQSTKSdM+hRTLIIjdPMcCDogkHr5w3YdtMIkDnt0YIm
	 5a2taXQ9iLbwW896rUiFijn6ZlI599Uv93SGyfveCOd9hNZl/xlL1AQ9O5YYpun+SyfRx
	 2UVo/mPiTdNoFHRbttOrvC0QlxfT1D6ChckTArKbm17S9wJw7/o+mjRaGa2l16Kseng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFqwJ8nP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5874606A32F
	for <linux-mmc@vger.kernel.org>; Sat, 19 Dec 2026 17:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5874606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFqwJ8nP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso25459515e9.0
        for <linux-mmc@vger.kernel.org>; Sat, 19 Dec 2026 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701138; x=1798305938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
        b=JFqwJ8nP7/a0Oh2nJleLlBtPURhMXVrcVVrWenlzunYenNGvMs9TV/6kU75KIV7kZ7
         oj2hTqIysyX5efyyr9/uu9vdwkHGnaQgxdZMJd4t/ZX3Es+dnrVvsaLr07YrHBofmKLp
         9jRmwhS47b9w5cHAXSSLxcVOQQalt12EXXvSZwnh9lf08UJMZ6XQyI6b7fsz6mf+GcOE
         8ZIUPjzNlNzK+H8YDRMlfxx2+n112RXialvXLbW7U8kRgfVGY0JKDph86IZXsrseI2Ta
         NVPT1NswcjV3iDELVK4W4dwz4/Xzk0wPhA+IgjHeKPJ9al5nEGZ7lvuec2NL1+dm+Ubf
         xAdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701138; x=1798305938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hx/hmkWteb24fAeCfnYNKQ4w9aYxRBfyK64LQsCm/m8=;
        b=AYIxGDTvV24+hLGvRnXTy5//eSEn4iol316bFoh+DqN+tSNh8Jl9Tgz56xGBt2dKXv
         ujFMt7b1niOJwfkDmcjW9l1qT9iZPnw0ZoTqbrcAp2mqM65qkDklKqKci0EWwaDAtue9
         PWGWjIt6EEbgaIOAlZPQEyibwBBAQzVpY+Gm+bPb0J1TfOGzGA2hAh3ZiyUhaeCT62kG
         w/n5liO/3Ce9hwD1eVf/8us54zJYArZ9dpChhjNctB9gniuuw0s1tW6W/7V/p2ZueTON
         wcEKo5QGmT+WxBBQenTU2O6k6lv8KOsExr74qbOIa6DKethXO+M2U9hIHqSTMwf4JojG
         8lsA==
X-Gm-Message-State: AB4q+uH4gjWMfwUpZ3VfQGE9jFHV8zvlVDOunVe9+UkJkaUtfV3LKLFj
	gSEEhdbLQWmvJGJz++X3qO9ABTXzbgxBJAFOdHZqq2ZoFglW8cYNFkP6
X-Gm-Gg: AZFdTZfQGSBZxijcjhX9oRdjanQ4v0wzcr+EdtBuYGvuWJ4VdRroKVPHFvsVrfwjz9J
	DixIRX6mN2C0Xo0c3YoXSudGIm0Mzn836srjR3BIB+gBdCeVlh1bb5dg3AwjJdEFbr0MZfpp/jf
	d9RQR2mTAgUrcP2e5OgXds+XMhUlmGxslcOjBaZsSpvG1zAyRdxN/8tj4yuCc2WD3Vo5Q8jTsWY
	EmKP2CKWX/kspqSNjsSGV7q6i+HKZEjBv4TuWxPnyD0L59dcdZA3BtnG1b9uqtvDdw+kwDiUzN/
	R0DyW5n4COlK68QJl6qTTmxZQPQbY7ft/7Y17iEaTAu3YnhVcmDcRTYeaxgJOKtBRZfyf1TmUnw
	0pqxu/vq+/9bBxcp3rpyL2lDtiB1RhFE8TvuNe5M3/xujpKM+a32zzRybHicu5HeoUnGXa2RAya
	MkKVJZW9C2h2evexYsbRygn26E2+7KWNCKiGIn+G5YarcL8ac7BAUAvkbcOcTcddze8Ol/jwNMy
	GHr4+Zvignv6w7H+0W3d5/RXbH7ZPCkW7oxxd0/lnRGyFmJjW62W14xOniE1brcKDnpmxtzIrIG
	hPWRDB9HSpHSpFu14PZkLGxjxYbvseYX1NDz3Dc+oaGQMr6I1sDVUNS4YXLXnCC4PFUrdIP0
X-Received: by 2002:a05:600c:3e8f:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdb2567e72mr36030325e9.19.1797701138292;
        Sat, 19 Dec 2026 09:25:38 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm60728285e9.0.2026.12.19.09.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:25:37 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] mmc: sdio: Don't warn about PC Card CIS tuples
Date: Sat, 19 Dec 2026 18:25:36 +0100
Message-ID: <20261219172536.1359286-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The SDIO CIS uses the PC Card format, and some cards still carry PC
Card tuples. The SDIO interface of the Espressif ESP32 chips is one of
them: its CIS is in ROM and has a CISTPL_DEVICE, a CISTPL_CONFIG and a
CISTPL_CFTABLE_ENTRY. The firmware can't change them.

The core warns about each of them on every card init, so at every
boot and every resume:

  mmc1: queuing unknown CIS tuple 0x01 [d9 01 ff] (3 bytes)
  mmc1: queuing unknown CIS tuple 0x1a [01 01 00 02 07] (5 bytes)
  mmc1: queuing unknown CIS tuple 0x1b [c1 41 30 30 ff ff ff ff] (8 bytes)

These tuples are standard, not unknown. Add them to the table of known
tuples without a parser. They are still queued for the function
driver, like CISTPL_FUNCID, but without the warning.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/mmc/core/sdio_cis.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mmc/core/sdio_cis.c b/drivers/mmc/core/sdio_cis.c
index 0b818cb478cee..9a8adb3daeb54 100644
--- a/drivers/mmc/core/sdio_cis.c
+++ b/drivers/mmc/core/sdio_cis.c
@@ -232,7 +232,10 @@ static int cistpl_funce(struct mmc_card *card, struct sdio_func *func,
 
 /* Known TPL_CODEs table for CIS tuples */
 static const struct cis_tpl cis_tpl_list[] = {
+	{	0x01,	0,	/* cistpl_device */	},
 	{	0x15,	3,	cistpl_vers_1		},
+	{	0x1a,	0,	/* cistpl_config */	},
+	{	0x1b,	0,	/* cistpl_cftable_entry */},
 	{	0x20,	4,	cistpl_manfid		},
 	{	0x21,	2,	/* cistpl_funcid */	},
 	{	0x22,	0,	cistpl_funce		},

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.53.0

