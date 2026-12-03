Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316306;
	b=huYZ5qveZ2fmNT2Vy3V4+WnMOayWyaK6f+o03BjfI1Obo94IbdjYHT4DntG2VkAM5TQG
	 Nr6gbLf0kjgyJLoOl4d48WCAh6rhuEX1fzy4Cjv4nmNbf2GoviV+HoM5FXzuZx43Xknee
	 UmZkxoqh+gDzJr2jwyzRv6XxyF2sgz4856hFzgvmcs2LMCk+4J05xGwYWkcioLblUdG6m
	 mnwQBID3lRpaUhmyH18Y6RCDnMVDbglxVgR+NwpWCvsxwLNtlJg64NQRLsdrpOPKmOgIQ
	 tsmJ3CEKBw1pqg4NH+h6VBe8CQ53GppKhdJtsfcLaQ3wMYPEAqRGfGmsojyw8+YLcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
	b=xXSQuL1WvUorrDo1+2aDboF2Tw/6Ex02XXXxCecIlzL/nWcCIzzk7HNpYwt+SX4aobYS
	 ujXcgbt7yBQ6iGe6fROD4QqNX9XNqaCSzCBkaO2Gzzogte+YKdXRZrfga003Q16GQHCzG
	 xTMxperxmsbgNUJqZfrK/chAQtQKBR0LgpL/TPsjRGdg1DK5FCnLBYbAF2JNL8SvLhFSo
	 Mr5nNEYL1qvakPM4hbVvSIcGK6Vmy73EhLiUf8HJZYhVRFC1HURrs1TExkAvVdcjv0Imo
	 ygwaaJxB8V1l2XSG0tTTjRJUivOagkVEdxwcrSepWsGtBR0SpW8lWLtODLJ9rxh81+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F059606A32D
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 16:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F059606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnxvhPfi
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so526268eec.1
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 08:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316305; x=1796921105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=tnxvhPfiGRhXuzkJaTTP69zhI7+Zv5H1xQ/sr4FVMjXfroX4ETDgW+Cb0QQBnCYcSN
         Px4wzzWumUb7qA8bX5TFtVpoqjxOl4ndd3qQqLr+fHxOq8n6NAe0V/f1/5A1DdG3Z2Mg
         BncWl3PKdd6WgNIJeoilJ2p+rkBFAg3rYNrDlBt0eLbhoFlWbtSM4R3wjpBvc7arw5vw
         u9SbnoaECFbScdxf8x2oMcxpePUXWOjoiRWZuyzMh6N4RzoWNprJU/UhpBIjn25+QcCC
         ETfdRwWm2CPw0tQMzMwv8Hd1TMLws9G/bjk7sxJ///vUuG8gEBY10nuaGyXpmYCDS4nV
         gR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316305; x=1796921105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0lASSWh+k4U18y98zNpSXMicgVvIxHaPdLXlyzocZc=;
        b=2b28wj6ROuC22PTctp832ErZXjSxJRWix1qfDbxoqgMngaQ4S6WYz9iBrm9PwDLV2a
         +O5aZlwqtqC1DABhK8aUNjOVSbHHBnPuWBG9if8CXl0UEliLz2GbTTI9rFqljsUepEHG
         OH4rnided5Ylrdn5dL5uBALWHKbT9uWUQraHWInmou1oikcXD51k/j4O76FFWngmLZSp
         bP6WVb8uvzhgjFSa54fcNo4B9PwlZwh6gKO1Yf1cX01CWbt22YkoMmiNATuNLHTx4teG
         zbf6Oip2sOBmcpMZBHKTB3MrL5z7KyjNXaoo51E4tgAY4b+Gnx6HYUlUFuz25b1AEArE
         OhEg==
X-Forwarded-Encrypted: i=1; AL+hErFaT9pxFlXsuO1IBgIuKLmTAympRdQ2dIEIXVGXAeA5L1mAG85hpAbmcRHsWdWMoSZ9OYSopL5xQ3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z86NGHOXT8yk4ujkU4HeuN4w5vRe+jk2QRzmFYcWMg2fgMVj/l/
	uTCrJ1/VIEW8dEYhJHkKYoX1PlJW+2IPKWt8HD8hVa6KY5oRTTO0CCSp
X-Gm-Gg: AZFdTZcajFvBOMLTstn/HBz2LfA6HzgYL5gn0f6eXKxTA0dZaRJlJsu88q4a9/H2KOF
	A6m6Vas1oU3uKZ2zlKrC+KpLk4gL1UBFns26crQBAT9gTh798ZiKxW+0CDj3koWtlmma+KUYKu+
	8c6QfAHbnRN6GrjcQZgHDDSqHd/zwdjSYh1gBKthSKPkEW8xR8Su0mavWjhV3NYz2BgY2ASbu9M
	fmIObeBeaCoWlPMz/MS3lyFEz5uuEeYsYoeo7tDMPlF3PUs6p+yk5UPGJ4kw0kDQD0o6rkmJ2oY
	p2J+rlEvfWHdt1j4N/1awYhyOBqUJCfvtp61kBP/JyPFdnYXAE10m7i62MGcokH6P3V5eGZ6CDl
	PRvfRGxCK4lrydciZnioiLrKj9KlWe6TKv/CMYnYIbwfHdlvXFWWuQjorbM4P/YyIf4pzfVWbJs
	YSoT1GEj/3KW2p77HQUWCp2KW4Mvc5MUzd/pkrPaMvX3WejLeRp4cvZ85B95GesW4+an015I30f
	WtkwCimkZif9Ut9Bv384PXq5cTLLPj3yg858ekBAbfx42K3xjq02c0lcELwnHTHRy52QqY+FxgJ
	8L0OHabY2rdnrO9d8a9KC1a45JTnMLELMZcAWE4aVpB13rzcS+VYVYn528jV9L24GMbtbV0Fmi0
	Q3ZgA3U8vE3XKDMJefpc4QbN9vkr1zruFnRLdXBMfe5BPpIc6CjM0lgoB6R51
X-Received: by 2002:a05:693c:8957:10b0:386:b089:3520 with SMTP id 5a478bee46e88-386b0893ad4mr35157786eec.19.1796316304958;
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 1/2] memstick: ms_block: keep the power off during a full msb_reset()
Date: Fri,  4 Dec 2026 00:42:27 +0800
Message-ID: <20261203164240.31581-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Keep the power off for long enough so that the card properly
power cycles.

mspro_block already waits 10 ms when it power cycles the card to fall
back to serial mode. Move that delay to a define in memstick.h and use
it in both drivers.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c    | 3 +++
 drivers/memstick/core/mspro_block.c | 2 +-
 include/linux/memstick.h            | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index 151dffb636c1e..d3cae3a40dca2 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool full)
 
 		msb_invalidate_reg_window(msb);
 
+		/* Allow enough time for the card to fully power off */
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
+
 		error = host->set_param(host,
 					MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		if (error)
diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index 215f4c3759c41..7da1ca4c2268f 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -867,7 +867,7 @@ static int mspro_block_switch_interface(struct memstick_dev *card)
 		       dev_name(&card->dev));
 		msb->system = MEMSTICK_SYS_SERIAL;
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
-		msleep(10);
+		msleep(MEMSTICK_POWER_OFF_DELAY_MS);
 		host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_ON);
 		host->set_param(host, MEMSTICK_INTERFACE, MEMSTICK_SERIAL);
 
diff --git a/include/linux/memstick.h b/include/linux/memstick.h
index 107bdcbedf794..cec27e2372758 100644
--- a/include/linux/memstick.h
+++ b/include/linux/memstick.h
@@ -202,6 +202,8 @@ enum memstick_param { MEMSTICK_POWER = 1, MEMSTICK_INTERFACE };
 #define MEMSTICK_POWER_OFF 0
 #define MEMSTICK_POWER_ON  1
 
+#define MEMSTICK_POWER_OFF_DELAY_MS 10
+
 #define MEMSTICK_SERIAL   0
 #define MEMSTICK_PAR4     1
 #define MEMSTICK_PAR8     2
-- 
2.56.1

