Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797627072;
	b=1+QAtpQvgriyG9W4MSZKcVEzJ6/193GBj+U3gBZ59Zkyovu5AB6BrTh6raAqeCzLiq4K
	 Q+bxUBthwWXLRHx4DGODNMy5xqnxGwh3SA6cM8tFQZ8CoiW/mjnOexvMr7/WAUXFyX/6O
	 qtjw4MzpX4R6qxh+DfhLyjH2cogLYKfsvv6Qf7TuBwlXBGuWXHtKjFjDSH4Duv4CEJUiL
	 sjM2PZiXj9+q5646YyRYiKNM2jYLCrreCQy6Pbk42yOa9cRGjnKwULTW2xDS3O9yYCnWG
	 yxiYE8F5OmzyCAfXzVGSHaV7dQcJn7NIRRqF5ZnNGj/QoJ+6DkrZmdDoYcjLWEAs1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
	b=ZHclAKeF6kMAwFEt9dpPot3aAxPrCAb5mLZ1atbugsvsP+VfS7gTNmawDCv1kRwVpzak
	 IxhX5rQ/hohVwFjNHsCk9Zxy6NFTUDS4oPjqTNrajJqkWaakAY90JyIgnk/HFe4UGnYSq
	 rkKt/npL0ELcNhTx1mzyXgn2VePKgrMR0TVN12V+sVg1MiRlQK2rL5uQaC26Qwwhbr+ci
	 L+0z/lEY/XHqOuuu2L6e09TIm/cJobTioe85oDuZyv2wJS0R1Wwg9kogxTTaqqdupnKxp
	 H5gtnt5jHnU+awtZp779hnfSmbw08xch8T7sP0JR4r3ZbZK0dgc8nP0ZVbABFAYQv1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W66dNzSj;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1161606A32D
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 20:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1161606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W66dNzSj
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so3087717eec.0
        for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 12:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797627071; x=1798231871; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
        b=W66dNzSj7y80gUSZ8LQT9JAhoV6Hoi/iBgIyySF34Ti4JIUSdZ05pnZUH5QwnuCVrb
         hvBIsi1bpfo/FNPj8EIwkY83yHR3DUQYPe9jqi7Oq4R/Agu0pfYH5ZkV/fUyORP53ic6
         Tu38wP0tGXp39bDGDw0Sh5mD5/bMl2Aq43z+0YQiRy8xCAYWaJ9YdYbBnYb8jIfsjoj7
         KY5kyCgikFLbVr5jUp/Wv+F5rd9lZmo8vQxTx/6fqB0IKHvJyNS3MZAdEa0+Mj4xoylH
         rJ0hia48zaKiQkyQCwku3iLgptNQ2gjWAHoSUvRsMZeODWc0Lhf4g5rzmWwHbS9ebMrP
         L4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797627071; x=1798231871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tx8jMfF0VbZ0gD6hIrwj3jRIs0fx4JNGDr0u1/B/8Pg=;
        b=gy9utbzdK0HMJhsNqfTXZqjDdRHYa7LpCtmkP5GK74GR8dogxHX9dcwvM+tRsdJQcR
         Ig2Dv71rctQHAO61W+NAjvuCDWOVrss9VrnD3N45dFRXiWvM1QOoiL43GYO087OdR5wU
         yEvuvOEUNpQnSn4w+jzHOO+TjPpFLH+0NiCfkmrkp2bXWKxMsWwWhPctA3IgFVxkaJeM
         blaa6TKHwG3Fd1V0lzvEUCS4MKm49iGAl39OepI6kVylOigMY4dhUy7Pjz/qEn3nyGsI
         /k5r4unEMeKcVBbfwaxBKxzimIrI53o8giVQH1KUubDK8kD6Jdc+iZzn5vBRGWs0RxTf
         7v4w==
X-Forwarded-Encrypted: i=1; AL+hErEoQ8LUqme8ubxofDpZy2tZMZebRyCnT3rMw8XahM8ToAeMuEC1DNNOXiADpcsxgaIPUhj/aVxM7VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ExH7flxZ2DN1yrHTYeGb9HhumGRyk1ez/XNtvSL4n7IHSah/
	ZKWKut2NskHwZRx9fk4Ky2srhL/qnclUOkP8IWPhTh4MeFHLsnVoa092rGGPe/2oEwWSHl1JAZv
	Sjt0/1u88RMzbQQ==
X-Received: from dycue8.prod.google.com ([2002:a05:7300:88:b0:387:4468:72c7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:3251:b0:383:600a:4577 with SMTP id 5a478bee46e88-38a72670a72mr7840303eec.23.1797627070299;
 Fri, 18 Dec 2026 12:51:10 -0800 (PST)
Date: Fri, 18 Dec 2026 20:51:09 GMT
In-Reply-To: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
Message-ID: <1797627069.series_3_mmc_hs200.v2.elbadrym@google.com>
Subject: [PATCH v2] mmc: core: Reject 1-bit bus-width fallback in mmc_select_hs200()
From: Mo Elbadry <elbadrym@google.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Bart Van Assche <bvanassche@acm.org>, 
	Ivan Semenov <ivan@semenov.dev>, Alex Hu <alexyh@google.com>, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On a 4- or 8-bit-capable host with MMC_CAP2_HS200 set, if an eMMC is
wired for 1-bit mode or fails 8-bit and 4-bit bus-width selection,
mmc_select_bus_width() returns MMC_BUS_WIDTH_1 (0). Because
mmc_select_hs200() only enters the HS200 switch path when err > 0 and
only runs error recovery when err != 0, it currently returns 0 without
restoring the previous signal voltage, and mmc_select_timing() skips
clearing EXT_CSD_CARD_TYPE_HS200 and skips falling back to
mmc_select_hs().

Convert an MMC_BUS_WIDTH_1 return from mmc_select_bus_width() inside
mmc_select_hs200() to -EBADMSG so mmc_select_hs200() restores the prior
signal voltage and mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200
and falls back to High Speed or legacy mode.

An AI coding assistant (Gemini) assisted with analyzing the mainline
code, drafting the patch, and compile verification; the patch was
reviewed by the author.

Fixes: ff3206d2186d ("mmc: core: Fix eMMC initialization with 1-bit bus connection")
Cc: stable@vger.kernel.org
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v2:
- Dropped the redundant MMC_CAP_4_BIT_DATA | MMC_CAP_8_BIT_DATA guard in
  mmc_select_timing(), as commit e98f926e5a2d ("mmc: core: Validate
  UHS/DDR/HS200 timing selection for 1-bit bus width") already clears
  MMC_CAP2_HS200 in mmc_validate_host_caps() (per Bart Van Assche and
  Sashiko AI).
- Narrowed subject and commit message to the remaining ff3206d2186d
  regression (4- or 8-bit-capable host falling back to MMC_BUS_WIDTH_1).
- Switched from "if (err == 0)" before the switch block to
  "else if (err == MMC_BUS_WIDTH_1)" after it, with a brief comment
  explaining why -EBADMSG is reused (per Bart Van Assche).
- Added Cc: stable@vger.kernel.org and moved the AI-assistance note
  above "---" per Documentation/process/generated-content.rst.
- Dropped Shawn Lin's v1 Reviewed-by due to code changes.
- v1: https://lore.kernel.org/r/1797533676.series_3_mmc_hs200.00.elbadrym@google.com

Testing: compile-tested only on mainline v7.4-rc7 (ARM64, W=1 with
-Werror). Runtime testing on a 4- or 8-bit-capable host with
MMC_CAP2_HS200 set and an eMMC wired for 1-bit mode (or failing 4/8-bit
bus-width selection) has not been performed yet.

 drivers/mmc/core/mmc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938..f7d432059 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -1538,6 +1538,13 @@ static int mmc_select_hs200(struct mmc_card *card)
 			mmc_set_clock(host, old_clock);
 			mmc_set_timing(host, old_timing);
 		}
+	} else if (err == MMC_BUS_WIDTH_1) {
+		/*
+		 * HS200 requires a 4- or 8-bit bus. Reuse -EBADMSG so
+		 * mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200 and
+		 * falls back to High Speed / legacy mode.
+		 */
+		err = -EBADMSG;
 	}
 err:
 	if (err) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
