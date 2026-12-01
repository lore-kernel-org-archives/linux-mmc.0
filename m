Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113167;
	b=NtRz/9Gqv9ehtkmzZzxVB9z/owh0ZMaUVwu+3fbeE1b8x6b8iAKcT9JXsRf4zidbM5ja
	 nE/Kc2GXG8r3Rd7bfdPM6luPQ5D5woN4P8GucKvT1z7KuysJvWPqfae/pREVmZPQous5U
	 A29p0rSMhilU+lF4bjLJSX2ut5SOk8Bpw9GcPdarurlc9S4c7iGfqmu5GnaJvZpQ+I2Vy
	 YZRQu1pIkRRLYNv8I9EPcDrXTeSM49kVJQ5Q9AoY/7tisxbX32gJoSCeBhA9ZL1LbxmcJ
	 P6wpZmIwZYA9OOmZo4vjCUxvzF4LN/8A+B+BsmuZbwT5YIyWg09RdOf11mGr104p6GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113167;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61RhRrzik4AAjk3J735hXRcOC+DwOfP+qHTFQcHuKZQ=;
	b=HbpRnmcRwNtGD2Q/Zo7Ovow+N/g1HQYalB2dwkNjzjTGGJXhc3zwnFj5j2KUit7DwLV3
	 8oBFuDojNLheSBzZHNCpWUDkbBr6DcrsoijOSeE5Cjd5V/ltLpt6jhw9BTvjOkL2JslE7
	 4nnQuk9DTn379ILuseo/i/kywkBhP4aqUpnSFKoNtAu8jFAqZJSZX44SRDJLyrDZF99IX
	 Rhce+c631R2W7sYH3v7kU1Xw2ql6018kmh1LD4ivap2UqhUKXVPOuH+3qzJwJzGg4nKOm
	 hHRyR/rxgX9kQ/RFsCKpbNcor2eg7mN6XfwMk4nF1r9HMibiwZo2kbsK4WP/qyCdMcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0FlZsoF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C77606A33A;
	Tue,  1 Dec 2026 08:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0FlZsoF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113166;
	b=QWXxatRoaSDf01GCzswvYRcn/QB+nfw4uaNb3x6rWTd41NfIxUdghY/giAb59lW8z068
	 Z7fEc1ts+ROl31Miaj+s7yBTnjIboRPrHQ7A7QmjKqG/FmTFQmT05Aag3J8139ZuRMPyY
	 ecR8lQPh8rD/5XqOA1o+vZ7R7qf7pE8yKDpwgFFcTmaF2JfocTZNndz86bSNWOG2gQ3a/
	 xqFzr+h/t79I+ncGBIDtJ/DiKuiLr7axPrfTex0pNK5zszPCrCpOrEsAPJb2XZ6t2mNrF
	 cXMT6kZ0J9egW21mEFSRdgrJFPz07RYu8embM8dbmH8H3mcRlG6hiqbyYFGFnXB5qNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113166;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61RhRrzik4AAjk3J735hXRcOC+DwOfP+qHTFQcHuKZQ=;
	b=xro9wZx3c6DY99yGdk6+9oQCc+3Bgvtv2H/ajHcOAIz9WmeYOW9KdQdvq+70A6sL7QkA
	 x0LotT4szXUoF00Yv8kIjgE5Wx+Zs0KkQ+USJiex5ucqE2lbwcTfoxvKF3aP7Zl870M28
	 PQjI/zf3VrUk86JV2LIaVWeu2bH64Te7J7siykmrwnhE0tWTr4S1VjR5d8ocOdt/Qv+NK
	 7auWSGbLpJSIEvYsqWZevinOfQr4b/utc4T7tgxrDadoh0F9IvRSc9pnPpHxp53b4xUJG
	 OMc3rqcLH0tOn1jSacG257CiNfsZRi8UagsWI9g3XS3SxvODDkjOsTdKEdWplcZAxYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6C931F000C1;
	Tue,  1 Dec 2026 08:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113166;
	bh=61RhRrzik4AAjk3J735hXRcOC+DwOfP+qHTFQcHuKZQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X0FlZsoFEwr4q7lpN77U5C/y5ZoAJq9R64g3c8gntYnRGCWPbIAoTxl4cdPxcwH79
	 8bG1VO0lExC68LTWEgHSLjZIUmnjm/tQGcB+F0FtgDFhNa5Yec7P9HaUI5H8HSkZ3D
	 +GTlcXbRFcQatAYG+oOib3aWdvKuiVImxdtuxJrIRYs05269rgFPQbmldKT/c30t+X
	 mKUTSTh7AVvnqmsXG13JpenuxeaDazlHlqSq8Yz4RzPSJCAHrvT4z+1DPrVL2Wpn7H
	 Hpc6HLkzMIL75qJdB2VFnzAHkUbJ8MOgtbDHAAMg5f01HIFGZJIAy3iJvOE0UHRQuo
	 9cs3WumwaPAGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 159F44EC4E;
	Tue,  1 Dec 2026 08:19:25 +0000 (UTC)
From: Athira Palliprath via B4 Relay <devnull+palliprath.chromium.org@kernel.org>
Date: Tue, 01 Dec 2026 08:19:20 +0000
Subject: [PATCH v3] mmc: core: poll busy at HS clock if CMD6 errors in
 mmc_select_hs400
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
Message-Id: <20261201-fix-hs400-clock-v3-1-7ea08df40078@chromium.org>
X-B4-Tracking: v=1; b=H4sIAAeDDmsC/3XNwQ6CMAwG4FchPTuzdUCcJ9/DeBhjsEVhZNNFQ
 3h3Cyej8da/+ft1hmSjtwmOxQzRZp98GCnIXQHG6bG3zLeUATnWQiBnnX8yl0rOmbkFc2VK0dw
 1vETDga6maKmyiecLZefTPcTX9iCLdfvfyoIJpuoKUciD1tKejIth8I9hH2IPK5fxk5C/BBKhW
 9koWTWt6tQXsSzLG7X1dF70AAAA
X-Change-ID: 20261120-fix-hs400-clock-99400fb042c0
To: Ulf Hansson <ulfh@kernel.org>, Ziyuan Xu <xzy.xu@rock-chips.com>
Cc: linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 palliprath@google.com, Athira Palliprath <palliprath@chromium.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113164; l=5770;
 i=palliprath@chromium.org; h=from:subject:message-id;
 bh=WTAEh+gAwS9sRRXST1Q9RGiu3BxfoUeinki/ZkcNXZ4=;
 b=dljoAodpeu9Ny7SJS8KMdS0SJ58IY/bAVYpvxkNyx68p1GHjlUBWSz0akBiLvxXmkSrSJrCrH
 oQidezLxzEODmlV1fK7nWy4YUls3AaBq46eg2VM0UDKw7lJlD4kkT4T
X-Developer-Key: i=palliprath@chromium.org; a=ed25519;
 pk=tumKET4w5oWCmHTf0TugEzwRThbeZ+jP/wMfBOM/w9U=
X-Endpoint-Received: by B4 Relay for palliprath@chromium.org/default with
 auth_id=1651
X-Original-From: Athira Palliprath <palliprath@chromium.org>
Reply-To: palliprath@chromium.org
Content-Transfer-Encoding: 7bit

From: Athira Palliprath <palliprath@chromium.org>

When switching from HS200 to HS in mmc_select_hs400(), some eMMC cards
immediately switch to 52 MHz HS timing upon receiving CMD6, causing the
host at 200 MHz to fail sampling the R1b response (-EILSEQ / -ETIMEDOUT)
and leaving the host stuck at 200 MHz HS200 while the card is in 52 MHz
HS mode.

To keep JEDEC JESD84-B51 ordering (send CMD6 first, then lower clock to
<= 52 MHz), pass retries = 0 to __mmc_switch() and, if it fails with
-EILSEQ or -ETIMEDOUT, switch the host to HS timing and 52 MHz first
before polling for busy completion at 52 MHz. Other error codes still
fail immediately. On this fallback path, read back EXT_CSD_HS_TIMING
via mmc_get_ext_csd() to confirm the card actually entered HS mode
before proceeding to EXT_CSD_DDR_BUS_WIDTH_8, avoiding an illegal mode
transition if a transient bus error dropped CMD6 at 200 MHz on a
compliant card.

Also temporarily set host->retune_crc_disable across the HS200->HS
__mmc_switch() and fallback mmc_poll_for_busy(). Since
mmc_select_hs400() runs right after HS200 tuning enables
host->can_retune, an expected -EILSEQ on CMD6 (or on a retried CMD13
while polling) would otherwise flag host->need_retune in
mmc_request_done(), triggering invalid tuning at 52 MHz HS timing on
resume/reset or leaving re-tuning pending after returning to HS400.

The retries parameter in __mmc_switch() was added in
commit 5e52a168be37 ("mmc: core: Add a retries parameter to __mmc_switch
function") specifically so callers where retrying CMD6 is harmful (such
as eMMC sanitize in commit 5b96247c68d8 ("mmc: core: Let eMMC sanitize
not retry in case of timeout/failure")) can pass 0 instead of
MMC_CMD_RETRIES. Passing 0 here trades off automatic retries if a
transient bus error corrupts the CMD6 request itself at 200 MHz, in
order to avoid retrying CMD6 at 200 MHz after the card has already
switched to 52 MHz.

Fixes: 649c6059d237 ("mmc: mmc: Fix HS switch failure in mmc_select_hs400()")
Signed-off-by: Athira Palliprath <palliprath@chromium.org>
---
Changes in v3:
- On the fallback path (when HS200->HS CMD6 returns -EILSEQ or
  -ETIMEDOUT), read back EXT_CSD_HS_TIMING via mmc_get_ext_csd() after
  mmc_switch_status() to verify the card actually entered HS mode before
  proceeding to EXT_CSD_DDR_BUS_WIDTH_8 (prevents an illegal switch if a
  transient bus error dropped CMD6 at 200 MHz on a compliant card).
- Link to v2: https://lore.kernel.org/r/20261123-fix-hs400-clock-v2-1-ad3b935bd9f9@chromium.org

Changes in v2:
- Temporarily set host->retune_crc_disable across the HS200->HS
  __mmc_switch() and fallback mmc_poll_for_busy() so expected -EILSEQ
  errors do not set host->need_retune (reported by Sashiko AI review).
- Link to v1: https://lore.kernel.org/r/20261120-fix-hs400-clock-v1-1-96522138aa3e@chromium.org
---
 drivers/mmc/core/mmc.c | 52 +++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938..49d96425d 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -1181,8 +1181,9 @@ static int mmc_select_hs_ddr(struct mmc_card *card)
 static int mmc_select_hs400(struct mmc_card *card)
 {
 	struct mmc_host *host = card->host;
+	bool retune_crc_disable;
 	unsigned int max_dtr;
-	int err = 0;
+	int err = 0, switch_err;
 	u8 val;
 
 	/*
@@ -1192,16 +1193,25 @@ static int mmc_select_hs400(struct mmc_card *card)
 	      host->ios.bus_width == MMC_BUS_WIDTH_8))
 		return 0;
 
-	/* Switch card to HS mode */
+	/*
+	 * Switch card to HS mode.
+	 * Temporarily suppress CRC-triggered re-tuning because non-compliant
+	 * cards may switch to 52 MHz HS immediately on CMD6, causing an
+	 * expected -EILSEQ at 200 MHz (or on a retried CMD13 while polling)
+	 * that would otherwise set host->need_retune.
+	 */
 	val = EXT_CSD_TIMING_HS;
-	err = __mmc_switch(card, EXT_CSD_CMD_SET_NORMAL,
-			   EXT_CSD_HS_TIMING, val,
-			   card->ext_csd.generic_cmd6_time, 0,
-			   false, true, MMC_CMD_RETRIES);
-	if (err) {
+	retune_crc_disable = host->retune_crc_disable;
+	host->retune_crc_disable = true;
+	switch_err = __mmc_switch(card, EXT_CSD_CMD_SET_NORMAL,
+				  EXT_CSD_HS_TIMING, val,
+				  card->ext_csd.generic_cmd6_time, 0,
+				  false, true, 0);
+	if (switch_err && switch_err != -EILSEQ && switch_err != -ETIMEDOUT) {
+		host->retune_crc_disable = retune_crc_disable;
 		pr_err("%s: switch to high-speed from hs200 failed, err:%d\n",
-			mmc_hostname(host), err);
-		return err;
+		       mmc_hostname(host), switch_err);
+		return switch_err;
 	}
 
 	/* Prepare host to downgrade to HS timing */
@@ -1215,10 +1225,34 @@ static int mmc_select_hs400(struct mmc_card *card)
 	max_dtr = card->ext_csd.hs_max_dtr;
 	mmc_set_clock(host, max_dtr);
 
+	if (switch_err)
+		err = mmc_poll_for_busy(card, card->ext_csd.generic_cmd6_time,
+					true, MMC_BUSY_CMD6);
+	host->retune_crc_disable = retune_crc_disable;
+	if (err) {
+		pr_err("%s: switch to high-speed from hs200 failed, err:%d\n",
+		       mmc_hostname(host), err);
+		return err;
+	}
+
 	err = mmc_switch_status(card, true);
 	if (err)
 		goto out_err;
 
+	if (switch_err) {
+		u8 *ext_csd;
+
+		err = mmc_get_ext_csd(card, &ext_csd);
+		if (err)
+			goto out_err;
+
+		if ((ext_csd[EXT_CSD_HS_TIMING] & 0x0f) != EXT_CSD_TIMING_HS)
+			err = switch_err;
+		kfree(ext_csd);
+		if (err)
+			goto out_err;
+	}
+
 	if (host->ops->hs400_prepare_ddr)
 		host->ops->hs400_prepare_ddr(host);
 

---
base-commit: d2616724e01132376c78872b8324f38659af9f28
change-id: 20261120-fix-hs400-clock-99400fb042c0

Best regards,
-- 
Athira Palliprath <palliprath@chromium.org>


