Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.74.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405438;
	b=XRoF4s6MOsXdhvNq0+DqvpSUIkwa53JHprkGK3StsCep7lFB69+HnxO0G0jpxcQN2PeK
	 JuJXvIPBGSfgYdY1N+NVGvU2MPvPHTl2x7WovL2owBgYNYJ/fcKKaciBYsfzUaGuA+bD1
	 f3P4ypASLd9yqlfKpFohszxxHIb+9uvyPPl/AuzQXJ6iInh+k262ZCeRAVFNrRaa+lleW
	 Fo0KpRtKIfkwN4hxL/qXbn7SVIMpOpN0O8mw/bBRgGuxBjPX0ERarCYXJjzL5omQyep66
	 hz0LIdtsqC0JUw9YglRo597BEEVwgE1p7m2y5vEt+2eorkYfxN203j2wVt0oakuMZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405438;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=g6ep8vtRzrNeFF0AS+PcFkqmAp+LAE3QB1gPXrIaaWI=;
	b=5PjS369sykP7CAPHLnIz+HkFJj7YcuvzoFMxfz3XEr5kidJriEilXalb5nnbAO3nHcQO
	 9F3g+IVv4MHCfrn4S8N/rhyMTIVKqLxBpRqFMPFqWzlVWrIKz8nptqx/GZSP06iD2lyci
	 Lljt1dhBOIC1PPFxobgml/lnJkQxLbDsq2LoVEvwJVsyqibqy+Y4hxhD6Fo0sGoSOk58S
	 AGga8HAUWaT4bgXqHxd2OfZjsvBw5XIjcEFA4kZ3RX7BOw4oGmFrxbiNEpCXixzOo6vYF
	 h0atJr6Hgb8Wy0bfcOlJrsDMImgNghXull5YZjHgaGJn0T1TOfJidY0eZLHONMaWgdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=nr89prbJ;
	arc=none smtp.remote-ip=57.103.74.211
Received: from outbound.ms.icloud.com (ms-2004f-snip4-11.eps.apple.com [57.103.74.211])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB4F606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 21:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=nr89prbJ
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPS id A013A180156F;
	Sun, 27 Dec 2026 21:03:55 +0000 (UTC)
X-ICL-RepId: 01a2b951-30c5-77a8-979f-964a0ff47d23
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798405437; x=1829941437; bh=g6ep8vtRzrNeFF0AS+PcFkqmAp+LAE3QB1gPXrIaaWI=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=nr89prbJ0jWTUkqm0fQj3IxXAB7Q9mX+Tl9ovEg2qBbEhsbk4Qz0wno5rs2Sy2PpHbzwFaNP4QxTfMIL3xcET6uQpGs7qKth7aP27LH0uoyPr3uEooxe1Yj3JvkCm3Czh4YOYJdvNnPoaZ/y3Tlv5U2uoHaR6OGGjB4axFuApkSvvt8eA9RwJ3I32gWPrunE4ZINHICBgfJwrlVRmSnI8rtceA32zJrnhtlz4b3C2mvhAhLw/bDkl1kKPjBLNDzi0+Urvwt3+e+ieMt6xF9NsBqB5CRIJ9MVpRQqEnQu9eQiIRGgEq/JnMUSUfi6X4D0ZGLe66ABO9sToZnN9vSw0w==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-2 (Postfix) with ESMTPSA id BBA4C1801567;
	Sun, 27 Dec 2026 21:03:53 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org,
	bvanassche@acm.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: [PATCH v2 2/2] mmc: core: Don't shut down a card that is being removed
Date: Mon, 28 Dec 2026 00:03:28 +0300
Message-ID: <20261227210328.774104-3-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227210328.774104-1-paris.oss@icloud.com>
References: <20261227210328.774104-1-paris.oss@icloud.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: KniaAUzZf6lIp834cep_ITovAHvr-Rxk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX7cg0K1TEdEQL
 dIkX7nMI1Ae50sHv3sYGSKoIR9b2Y5fYsVPulL0bqtLbXXxpq/EUKzVSHrm1xb5v2uPBEqzR2Av
 xfJSKdKkEsORdHsAHs4IcHQxKIJN9wQ9hPNwKw2Pb8xqrSlJPJBT/PBz0MxalnqhlNe+y+zbXk0
 qy30i+nZC9JQvCjKVjGE83N5rirRfUGlrTBP73xgBVHZH2kZ7oj0Dxi+4oX4c1FBn46O2a2UVpz
 i8Zp/nSL7Gwlckz0MGtN0fjVoD3jbtNAOK4KEBl/AFK5bKzEQ/Hqf8LjhgKh60bE2/qV3QcAbH6
 zML7Rt1W49ObhMFdJYbT1eXXLzeYruZKLKA3p6EXBMonYL5UybGYpXYsbExfYI=
X-Proofpoint-GUID: KniaAUzZf6lIp834cep_ITovAHvr-Rxk
X-Authority-Info-Out: v=2.4 cv=M/PYuCws c=1 sm=1 tr=0 ts=6b317d3c
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=PzO6kgHvDVgH5d8B:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=S9oidJ0X30WSrBQ5NySO:22
 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=v3ZZPjhaAAAA:8 a=FKtZ5EiqNRbtW-p1u2cA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MyBTYWx0ZWRfX2VaUuJC8X01P
 1slv7LzqG+/6STo8n5J4p+hxTm//t9vqthAh57oaCmcZrE7U/6fKYEVZCi0zc5rgqLuQpAxxnpi
 v3AlDeectSr/GwseroN1U3dkyVfwUH4=
X-JNJ: AAAAAAAB6u0ddzNZo/BkYQzHOLwPUskVYQt6d1ebSraSitpyTesrObFDab8oRbdiIpl6OD
 Imghlki6VvBo6d1BZkIbd2sPkqUX7r+k8aIik5zpexGhRRWJDEY6+CaNIWmZT0IUNsY9yN
 J1SOU9emkespAq4Bs++xy/s4+6DjC8tt/kiw871diD7xA8l6rC3mkYWmA6XTrmh9Z+zE5g
 DTpJVBIjWz2b77yw9mKsPceHxqUGq9gi0QJJ6IJZNXNT2FpEd3Stla8q9DKjAVBgAb8dcO
 xc0eB42jnKFVLmVsvOYGJ4uC1suufDiK9sWLGhrAAf1EM78OiRwKta7uXkL1i/Bq5pLDW0
 7xQU5gMPW3taKsUw0udj34SMbQpO/4v28CRiUV0rnn9kcUfs1I2ssCzofNNSBMSFoKgkpx
 67GshI3BXtGGyxQcYVoBBoiX/dCkAzepu0klTQ5/FxDd2k1uREwTpc+AoMCTKCoxUg5e4D
 Z1BLwfuh9qrvl+mWH+6EOeWk8vI+wikbAbPSxefrADyR/GxdG68YOzxrYwcWnSmxe/g0l3
 yEyyZuesT4EYM3Amk9abpZ18oYAgAyHAj1EgQNBlvDMkaBxIOa3ng5v/ms2v1NTI3CjpiA
 nv9etr1A0UVyTkd66PXSlkBPscrosA8zo40VbTGRhQQ+JGvOGooiPbntmE6GX/yUFMzrNi
 2GPhr5ZeKczyVARnwwln+hM8xS6NagrvzGaDAxnTxZ12lnrJts5nzAHYE86yJ8Jpe8f+MC
 J+YQ7OohKXH9L8+XqYVHk+mO9rwbu/R5T8QylQ4kk4khSeMrK8o8emeI+wqz8exMHPuupY
 3ob5m6qVWQGy+Q==

When a host is removed during device_shutdown(), for example because it is
unplugged, device_del() drops the device lock of the card before it takes
the card off the list that device_shutdown() walks. device_shutdown() can
then still pick the card and call mmc_bus_shutdown(), while the other task
goes on to clear host->card and host->bus_ops. mmc_bus_shutdown() or the
->shutdown() callback of the bus then dereferences a NULL pointer.

Clear the present state of the card under its device lock before calling
device_del(), and let mmc_bus_shutdown(), which runs with the same lock
held, skip a card that is not present. The removal takes care of such a
card. If mmc_bus_shutdown() gets the lock first, the removal waits until
it is done. Nothing else uses the present state after the card was added.

Tested in QEMU only, with sdhci-pci. No failure was seen without changes
to the timing. With delays added to widen the race, 10 of 22 shutdowns
oopsed before and 0 of 66 after.

Claude Code (Claude Opus 5.6) was used to analyse the problem and to
write the patch, the tests and this changelog.

Fixes: 6b086bde7124 ("mmc: core: Extend shutdown sequence to handle bus operations")
Reported-by: Bart Van Assche <bvanassche@acm.org>
Closes: https://lore.kernel.org/r/66213853-5959-4a5d-bb34-1646381f58b7@acm.org
Signed-off-by: Paris Sözbilir <paris.oss@icloud.com>
---
 drivers/mmc/core/bus.c  | 9 +++++++++
 drivers/mmc/core/card.h | 1 +
 2 files changed, 10 insertions(+)

diff --git a/drivers/mmc/core/bus.c b/drivers/mmc/core/bus.c
index cc2bea658..e4fa8e693 100644
--- a/drivers/mmc/core/bus.c
+++ b/drivers/mmc/core/bus.c
@@ -147,6 +147,10 @@ static void mmc_bus_shutdown(struct device *dev)
 	struct mmc_host *host = card->host;
 	int ret;
 
+	/* mmc_remove_card() got here first, the host may drop the card anytime */
+	if (!mmc_card_present(card))
+		return;
+
 	if (dev->driver && drv->shutdown)
 		drv->shutdown(card);
 
@@ -417,6 +421,11 @@ void mmc_remove_card(struct mmc_card *card)
 			pr_info("%s: card %04x removed\n",
 				mmc_hostname(card->host), card->rca);
 		}
+
+		/* Keep mmc_bus_shutdown() away from a card that is going away */
+		device_lock(&card->dev);
+		mmc_card_clr_present(card);
+		device_unlock(&card->dev);
 		device_del(&card->dev);
 	}
 	of_node_put(card->dev.of_node);
diff --git a/drivers/mmc/core/card.h b/drivers/mmc/core/card.h
index dc99242a0..5b3ac390a 100644
--- a/drivers/mmc/core/card.h
+++ b/drivers/mmc/core/card.h
@@ -34,6 +34,7 @@
 #define mmc_card_ult_capacity(c) ((c)->state & MMC_CARD_SDUC)
 
 #define mmc_card_set_present(c)	((c)->state |= MMC_STATE_PRESENT)
+#define mmc_card_clr_present(c)	((c)->state &= ~MMC_STATE_PRESENT)
 #define mmc_card_set_readonly(c) ((c)->state |= MMC_STATE_READONLY)
 #define mmc_card_set_blockaddr(c) ((c)->state |= MMC_STATE_BLOCKADDR)
 #define mmc_card_set_ext_capacity(c) ((c)->state |= MMC_CARD_SDXC)
-- 
2.98.0

