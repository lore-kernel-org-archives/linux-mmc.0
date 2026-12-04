Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365368;
	b=OetkuFIKynA+B6Gz/nHDQXVfcAMkk9YPhSXeXslLkMEE/IDBXlia37HeMpDDLCoRLNHb
	 ryUty30INKoDPs019KA31OvVf5QeRt3n1c63Iz5nuLDulCniw8KDYEzJRCNL0+mTYrIN+
	 Err/A1h4Lo2rP5AdvAgLgV943jUnlwXtoL66h7nUnTrHNhkeEViBol9vbk38VBUdNHZ+C
	 xFglSb+koq8YY0GPmA9N+vh20zxVlougN0nnpt3FayCjFr/boDigB8Wpf27MuKgtGglkP
	 wKlopNZ9sQ3SDnfJ0AbWgQ1RybZOQHEUlbZ+JDs6jLrw7Dm7PTp/7NC/4tUbN+kpvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pf1B0pCYwg7QThdGYjRPRMUk3KxiMXewQc8ASXOOocA=;
	b=JeqkjOjBD+iaHY79GGswqkGfl04b6HgKOS6GDkWnkE8ZRk7eDHU6VSDgUw0z2gQdPPxa
	 vBrpAf7rtE+LwTesc2Ifw7ou9z0XuwLaQvj5oqmRnN5qyEjPI5vMpz/E8bp9yxj06CVQT
	 phy0FVKPjZK6XnLRdualZn708ZCKJ3KJn050ZPYC2T5R4jvvxvQufmnqp4NAFGgmzvroh
	 b46Zi8YZknb0RaBA0XhsAxJaPsMZ9Aomf57JaeSjjG+2sJsrBv3m54d3xbQ+XPzFCeU7s
	 ncB33luXROBJWWvq6NtDPYDqNgwAifBzWJ3FFtLlNLT4cnSzFN1aTEWdVz8BUWbjw6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/yJuj6k";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55CA606A69E
	for <linux-mmc@vger.kernel.org>; Fri,  4 Dec 2026 06:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55CA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/yJuj6k
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3201045e9.3
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 22:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365366; x=1796970166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf1B0pCYwg7QThdGYjRPRMUk3KxiMXewQc8ASXOOocA=;
        b=s/yJuj6kE5KSyR2wIhILp3kV9uZLVUNDkbyF1Shv+HblKy817RjDA/aqrHC+yFC08v
         V9d126NbJgW+XGncix619lMhrvmgUQ6pvyV+UnrNHR7KX2ubAzNJQPMw/ZolIGl4Hj5X
         CypYFLwnFFNW1KAXw7H8MOykjJ1d7Lfoltd/pj/eh/Tdty6+HBEzSk+g0Ieo45D0D3Fv
         MsGFvndhqvx9O/GMo+Cp59Giu93FflhaR5C5ifM+u7Z96lI7yrdDOBX74CM37+aVSd1p
         PIDVILbl0r/g8CHhqKIL1s2Sk6wPj0tGkZg1n1urlCF9AYhAJJnbcS3wnA8h+arnx2yW
         OAyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365366; x=1796970166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf1B0pCYwg7QThdGYjRPRMUk3KxiMXewQc8ASXOOocA=;
        b=GHmuDMoBGQPC/g+sXiqTcSDKbdwZRSknC2J9B+UyFZHraBbTQWWolBga/SRRQHV5G5
         xhOW1T9Qv3sV1PxPlxGTwQqVg0DqR/ng7YN0S0YN2vrS9G9Vu63dgvqNnhQtst6TYlIz
         43PR78inZwe67ZF/vIOTCXUEbU3HslytrZTsCG6YeKw7yuXJZJ5knLubMHsyRR1Qhpmp
         S24GrfkiF/hwQOM785MwYn+PDftUR1fTLSgl+aYW8yWoiewGhIDEephe7ByDKMkoppub
         8ZN91sW/Ipik1l3I5QRpb5WTxaa9GtefyYrcWXX+cibj5JZ2bSoU+cHIGEmwKKg4uhZg
         1uug==
X-Forwarded-Encrypted: i=1; AL+hErFfcHx+e8Mh3MkdJ4bGkld9G0epiOAEtKX9yZAMqAUAl/7E2gG/WQJ9KHaL1Hj33IkuhgWpHxj0MRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2wDXATI8mg5hoGFgltHX8HzVPpjsOHQMf85D6mdg8hDSnl7ha
	imb8ty5aMIhinI3O6iUQp08O8U/6Y3dXkNLF+1wDdhlsrU0yv9z6iDk=
X-Gm-Gg: AZFdTZebg0mlos3S+6i1BOrjpfdsE02Ldp7wQ1GHUbZnMkcf9zK4OF6vqg+PgHgtXxE
	/udFu0GWG2i+w+oLhjCVWBeuk2ZPJ/VzQgOWTLMU1RGSVbQtemnUD86z3SPMKdzmGNPbBHgMIkF
	IhtI9/XVYRpfsK2R74Y9VbC95p8+YmWVfkd2xkyZM6+ZfRQ6UshxXzFiq4N635lmounkbuCqXYE
	VtD7+hN4+TJTcw+QpGDKTIfExETMar3zoWdg01EeZRqyC3dnLaCfQMcgFOchFEdLnrguGJI4O32
	JHIPGyRnQf+I0OrN9xc0C6FJw9qlr8kGg+Tsq4bb2dBU1S2YqNECwUIL3Scxs9whiS9qYa+hZgb
	QkeZw2u4ryR8NtS5OgzBMarXkeHGY9Cvi3lB99JtVG2r/p2MUDPEbGYvDK0abnFfgD+vA6B4B8b
	JuRhZSLWCT0Efnuu9uwg6UBGBvt/nimV0YmlVtuLpn/086SkYZ3+u03HlxtTBWV/q+4QS/IYeLJ
	T1RzoRI4a/f4HpyLosnzL3jFop0gjpU6ENvDcbWCFLevHlJQB4JzHZuexpGBscd+defUiuZP12B
	kNy8n94YvaW9RF4gq6RQ+0puAQN3Ocj3WDyoqFGI95xdNOcOxmOJbcy6LgTnRwY7mdMKcKqSZsf
	B2vFVgJT+PhU=
X-Received: by 2002:a05:600c:3543:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bbeb8cf033mr14016455e9.8.1796365366045;
        Thu, 03 Dec 2026 22:22:46 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea29f8casm31453425e9.9.2026.12.03.22.22.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:22:45 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Shawn Lin <shawn.lin@rock-chips.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-mmc@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] mmc: dw_mmc: Demote the data timeout message to dev_dbg
Date: Fri,  4 Dec 2026 07:22:28 +0100
Message-ID: <20261204062230.10387-1-pavone.lawyer@gmail.com>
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

Since commit ec0db371236e ("mmc: dw_mmc: convert DTO onto the central
watchdog") the driver prints a warning when the data timeout watchdog
fires:

  dwmmc_rockchip fe2c0000.mmc: Data timeout, state 3

On a ROCK 5B+ (RK3588) this shows up once per boot, while the SD card
is being tuned. A tuning command whose data never arrives ends in this
timeout, the request fails with -ETIMEDOUT and the tuning goes on to
the next phase. In 17 boots of v7.4-rc5 the warning was there once in
each, right before "Successfully tuned phase".

State 3 is STATE_DATA_BUSY. The old dw_mci_dto_timer() handled a
timeout in that state without printing anything, and the data errors
reported by the controller itself are already dev_dbg(). Use dev_dbg()
here too.

Fixes: ec0db371236e ("mmc: dw_mmc: convert DTO onto the central watchdog")
Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
Link: https://lore.kernel.org/all/613ac7d8-4bce-4764-9234-7686351200fb@rock-chips.com/
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
The "Command timeout" message next to it stays a warning: I have not
seen it in these boots and the old code was silent there only in some
states.

One boot of v7.4-rc5 with this patch on the ROCK 5B+: the line is gone
and the card is tuned as before (phase 70). I did not turn the debug
message on to see it.

Claude (Anthropic) wrote the patch and ran the boots on my board. I
checked the logs.

 drivers/mmc/host/dw_mmc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
index ff0b25d287a94..897936252ea08 100644
--- a/drivers/mmc/host/dw_mmc.c
+++ b/drivers/mmc/host/dw_mmc.c
@@ -150,8 +150,7 @@ static enum hrtimer_restart dw_mci_watchdog_fn(struct hrtimer *t)
 	}
 
 	if (host->wd_events == DW_MCI_WD_DATA_EVENTS) {
-		dev_warn(host->dev,
-			 "Data timeout, state %d\n", host->state);
+		dev_dbg(host->dev, "Data timeout, state %d\n", host->state);
 		host->data_status = SDMMC_INT_DRTO;
 		set_bit(EVENT_DATA_ERROR, &host->pending_events);
 		set_bit(EVENT_DATA_COMPLETE, &host->pending_events);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

