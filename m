Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521966;
	b=JJV1qOYsSHQEl2qGo3yEnGww4osbNVi6JNtqie4WpFBfwJIuJmWg+ykcjfKNzCS0lzsi
	 xvZ0cIdxQ0+1iZnCWYe6vnZ0OO4yaISTOaTb+KKAPqNw7hTT2lKRuqfAO+2ZqpDKJUPgY
	 XJKokCqJa48cyRPul0TUBGWptlE0CBOpeyDdvaPzAiQ3X6b9jNRNbMgmiy4dY66RGI43k
	 R5XP6fOxfcAdK9kmMfeN8VfDNTYiZeG6HgBm0RTiLsQf4iZtVykaGZZn2aTDP8Dhyw3ie
	 hW1mZWgOjptZXvtlkU57tHJnZuDc1HGfJBo2GgBsAfaVDYZyQmQcP3I2EAcKy+T8O1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tUmQ5B1MT1Dx18iCAiKMHgZhOHRygXZwHP7HQkgkLE4=;
	b=IlJ7ZA9ke13HfR03iwexmvYRkWki2N373xOgHiuMe4oWqpwRQXlPz9xIYFXKQNUzwKrY
	 phdv+8Cp9MfW/SqyVIf3H/q54hQjCoF3rFS40aUBnbd4h96NEaYGhhiTd7KP+DZddyHQl
	 YX4Dzo0uUFLmjFLPZzvfjt5Rxr5en1PBrljzZlS0BRzcFrszR5X+lhYO1gBeTRW8iHTal
	 t3xDMS8doca4Q9kzClELC4tvpMHYDQIvtJUhnNsKJvOrmlLV6XhZvBnP141GpFJXQi0DD
	 nIFjl249shaZHoCVO4tk3OMSwMpyiwsXherk91+2xJ0anIiaSW5jWt9YSiyz0CgCHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz1iu1Uo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7D7606A31D;
	Thu, 17 Dec 2026 15:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mz1iu1Uo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8461F000DB;
	Thu, 17 Dec 2026 15:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521966;
	bh=tUmQ5B1MT1Dx18iCAiKMHgZhOHRygXZwHP7HQkgkLE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mz1iu1UofBQY5oHaGCKC8LLtlLHYnKV/3c28s96+FAbZsY/1vnL6CH8/2b8iTakS8
	 hxEjcYqm1NGOqUvpCrV3t5IuxkwPng/ijqy13fJmO7Iqqy3Qxdpbgz9QbZjTdHtKWS
	 goA0l6AUkcgu9vGVMn0gHXAOZuDQ6X/uXv0GigVjEhpRGqlTwdDwI2sv2LkgJ6sl/5
	 ppaHF8dMpge0OD5BS449MQrWNnjQnvJdXb684hO1qoMwJqNHaPe6jS2vCQu7io8jkq
	 FAfCNLiWltH7K54tTCkJZgXZ2cyOkT7v9mHtEESE0Pkr7jqU14DzkwvX3q/BIF70Ww
	 kRdUDUMGOEiEg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] mmc: renesas_sdhi: Fix inverted SDIO check in manual tap correction
Date: Thu, 17 Dec 2026 15:38:37 +0000
Message-ID: <20261217153859.3079590-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217153859.3079590-1-lee@kernel.org>
References: <20261217153859.3079590-1-lee@kernel.org>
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

In renesas_sdhi_manual_correction(), the DAT1 mismatch guard for SDIO
cards checks !priv->card_is_sdio instead of priv->card_is_sdio.  As a
result, SDIO cards ignore the guard when an SDIO interrupt on DAT1
triggers a spurious RVSREQ without RVSERR, shifting the tap unnecessarily,
while non-SDIO cards incorrectly enter the SDIO DAT1 mismatch path.

Invert the condition to check priv->card_is_sdio.  When RVSERR is clear
and DAT1 is mismatched on an SDIO card, RVSREQ has already been cleared
at the top of renesas_sdhi_manual_correction() and returning false
avoids an unwanted tap shift or retune (matching the original intent of
ignoring DAT1 mismatches caused by SDIO interrupts); real SCC errors
with RVSERR set continue to return true to trigger retuning.

Fixes: 30fa7d53afd4 ("mmc: host: renesas_sdhi: Fix incorrect auto retuning for an SDIO card")
Closes: https://sashiko.dev/#/bug/linux-735317da-fe00-4630-b954-5dcc1052aaa8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Reword commit message to describe mismatched DAT1 accurately
 - Rebase onto latest linux-next

 drivers/mmc/host/renesas_sdhi_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 5e649ef20990..d36c8d45b679 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -862,7 +862,7 @@ static bool renesas_sdhi_manual_correction(struct tmio_mmc_host *host, bool use_
 		if (bad_taps & BIT(new_tap % priv->tap_num))
 			return test_bit(error_tap % priv->tap_num, priv->smpcmp);
 	} else {
-		if (!priv->card_is_sdio &&
+		if (priv->card_is_sdio &&
 		    !(val & SH_MOBILE_SDHI_SCC_RVSREQ_RVSERR)) {
 			u32 smpcmp = sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_SMPCMP);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

