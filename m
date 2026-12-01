Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113334;
	b=crqHJdaBc2dBA7MMYICwjbJ/Og568r62ryGCDHxq78DcqF5xuC1tXNndG7XX6MlNgE2F
	 HvQE7BLYUo3Qp+2hebW/zgXJJajwm55wdlZHXh/o2RTxSIvSNwZYI4raXPidzqExyyEz3
	 E/in56d/BgmOui4MRvNX3ijXrWUag3UMYUY21dK0osHiyMImAWvYpq9jWefDTWPEgWD51
	 yTH1kXbHqkFZUW2+69ejvnv9So3ToykJUsPWQBapNuNp58BjwCti5gNxSrmLldh6CNNNJ
	 Gtt0ZCvkiI90BCAuAtCcNNsXlEcw8r4QZ7fmw30Jpe2E2TJvAGCTHDBlB8/jsfYqRaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113334;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dVSUHXJ72uNbhq/hTUULBmezkqjH+VWMpUHzh+BtPLU=;
	b=ClGY4LDbzQD/k1hl66Zv4M6iSlMBZyDRQgcOYNMZqwdKdO/zoerB7TJRYyebJZGW0m71
	 o6we6kMX0wT5UYCwy0zLkzYlwFq3iHXFJkZ5p1/YDCJYjPVqSRMXUIX9Gl159vd4KGHwi
	 yWa6GzqbSbM89OdyeGv8VFCsLW5bdf3elCRhZw4QoltncXo6/7Kqr5QZzQFy8p7Ko8Y8h
	 6YSsRTCT8wErLK1XmABLSSaURueU1J7JPMwt9rZ2bApJxZTStQ3hzvMryzXkPbaJu3m8L
	 VosGa3D1YOUmTWBUVn57+FVM2FYJoofe/PXNhk30Oc5ZYmmd71/uQQOX1BbrI8EUI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG+iZAZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC4606A329;
	Tue,  1 Dec 2026 08:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nG+iZAZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8381F00923;
	Tue,  1 Dec 2026 08:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113333;
	bh=dVSUHXJ72uNbhq/hTUULBmezkqjH+VWMpUHzh+BtPLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nG+iZAZrX+kmf7sWgi/UxcNLUUBBNEBJd0+8K5ON6R5ZIHP4Scws1TJRh9exWvrXR
	 z1+/HivMg0HWLnCysmqwa7gyXP1sPRRsEem8tpvlIIOXUsgOlGJvYRzntyKZvHwP5M
	 wi4/6w8RPyRypUjNDo/2ydfJ4xzPY63OJsV+mRWoksBLlDpqXajOLPZl7OYe3wCxUM
	 zPRBLytv0oNeI5GQVp8qirSh2vhR0tpyGwkV3tZBkV4URgqpDD0OjHS/IBoWh5Zofv
	 xfQR4bEh6OlVoZUIF8MPb8kXKas/sq9h/+gqK4/CqwR1u9qOxZCW1dY787gXNjdbeP
	 429QEKeYS1qJA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:59 +0000
Subject: [PATCH v2 7/8] mmc: sdhci-of-k1: Improve RX tuning window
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-07-k3-sdhci-fix-v2-7-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Long Wan <long.wan@linux.spacemit.com>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, Vincent Legoll <legoll@online.fr>, 
 linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1387; i=dlan@kernel.org;
 h=from:subject:message-id; bh=3QDqBh/UTQLA7j0zY2v3QCF51icbzwngmT4rDj3CkjM=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOIpp9HTncDGRwhu96RqEqbd9l33nSxZ1743
 3pcUrG9YcmJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DiBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0C6xAAkVoY6BrWi0uZZBkz7FijsbTVLESOsTZkXecod9VGw94C+5mI43/IK
 1vfX0qYttIqbBOX+2jrK/QufiVypEJM1wwESdMmo0ISKy7EMm8E/CRBgj+nepdk0RwKiuR0AkgL
 0ke2jFKuwxw7VOzCJE3rp4xuyKzzpw/J2vXXy8WskG7KodT6u/NraIoj/+2Z9MF551GJECcVQgu
 WnYmMurIIDgMHuZioN68WNWAZFdRkDZz+egblSR2M0/kCPkbNzjjUfK+2V+Ysynu9w66qh18JXm
 NF58J76daCA+DvoGDy7fN4/gFt72oaUTuE9acI8RQtX62TVaiHr0IVMAU6FWwXVvzTk7C6xJEyF
 1pDK4VOUKuO8Hg+mKITaqxn3HeXwm8EA1sDYNg1qXU78+ZFFrbuSZYvwvsmsZUp/TG8exkWy8GS
 /5u5gSByAl5cKU8QxJ1eqyxjs8/Niw2TwzNpgY74nnfGbLUpaZ7caFDNAAZxt9LlwesRl9eNP/W
 cYPbMcaP9D4nF3oHxqzWkAoXo3SYp6/ThcMqsJakAQmdlsO+sDV0Tj7uLMF9K03bL0ms4o2mSSa
 iGbc4PmpgvJWOVHuhAfQ4rIPct80CB2kk+7PYp+4UC9AaqY+LmAnQ7g3Z15jzF8mDa7CFUEFlAu
 xFmhaQD+ENmh4FZ/blkuc1Y3uEB1hg=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

From: Long Wan <long.wan@linux.spacemit.com>

Raise the minimum delay codes of RX tuning window from 3 to 50, to more
accurately retrieve a valid configuration.

A window of 3 codes wide leaves no sampling margin, which will result
tuning tests reporting success on a configuration that drifts out of the
window under thermal or power variation.

Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 3e62c6e708ca..e573d739f350 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -87,6 +87,7 @@
 #define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
+#define SPACEMIT_RX_TUNE_WINDOW_LIMIT	50
 
 #define SPACEMIT_TX_TUNING_DLINE_REG	0x00
 #define SPACEMIT_TX_TUNING_DELAYCODE	127
@@ -320,7 +321,7 @@ static int spacemit_sdhci_execute_tuning(struct sdhci_host *host, u32 opcode)
 		max_pass_start = current_start;
 	}
 
-	if (max_pass_len < 3) {
+	if (max_pass_len < SPACEMIT_RX_TUNE_WINDOW_LIMIT) {
 		dev_err(mmc_dev(host->mmc), "Tuning failed: no stable window found\n");
 		return -EIO;
 	}

-- 
2.56.0

