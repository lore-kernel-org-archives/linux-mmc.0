Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113328;
	b=T13rmIrRwSsWpN8t103NEN+rhYy5ydVtwIEcGxVaU5Kea7xIHNoRXKGPre0ElVCTaSCv
	 tkHhVYFinNaP62VCswoY7mT06wswKCRzwZKaR+M5ZPbpvzADw8FVEBzUvf/1OMRrWo9GZ
	 JRsYFOTc3OLHq+hpvOMvWlEXtqWhNEBu8eZUb3Tvx82OaKq0maBT9imldKrpBPoEWHR3y
	 yp2hQWIKzZsH3QeTaSVjfhgTRSRf+qCX4bVvI/uU8qpCkbmuoihoygB6FIQt8qLmIeerK
	 Did95VozKvu7qXSvEwC/ZT64IgkJGKgjQMr98XqA77qBoPzw1BUgNzKNwfM/rV4IlBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113328;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9Jlnwvao7bIDgyHHz9dALJY64KbctYz2H2r9ifD5SpM=;
	b=2vBkIP5Rwp7TV3JoDxAk5viRw4MFBcj7zJ3hVhl/A1YyNBZLgZtuKFPzTDlqPvZsEXYK
	 PvMPfLrd8TOcOG0zb+v3a44X49o3OofVJEwxdfB/VcB9h1cwXoKGLYV3beEmxiKi8/8eG
	 laNm/uOB7aPOPMTukUNTC7rzztGAyJQPk6RjY23TXmZ5pi3EZQLr5T30Uw4aHNBY9ODUL
	 HqzlXTlXu2Ym8soWdr9s+EzyrXkIYSGNAWGaeuJLFaQhchwPHnDFNldcfAht3F0YbNSat
	 10r4mQzNbDrAFtyV7W3f3thY/KtFJE9QqTQU2sNpJSs1RoLnjrm9Y62IUddBaFpq5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOOUkVku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C731F606A327;
	Tue,  1 Dec 2026 08:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOOUkVku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E251F000C1;
	Tue,  1 Dec 2026 08:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113328;
	bh=9Jlnwvao7bIDgyHHz9dALJY64KbctYz2H2r9ifD5SpM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TOOUkVkuSUFJ0/kjr3DVwuxSnS8lCbXmfq+Tode/cRY/pl91GKG2ye4RWXDrx0IIV
	 wJ2IAhUUOwCXBSSY8ycE9CllLsa1/6GOl8lHMFA2VBvYL6lHpi/+OYB53Emg4EJFT2
	 UsfMEWhF9IHOHGyvWRD8dp2iYwlKKARhT5jqI+JbYJtqDB2fKFga7BPl0G4YBmwkTG
	 eZAAGdGqpkrjBmkEJlSbwYQXI+6A5bLpuQlNoEfEaAQosLxZxAf6dj29pwWi1+7dJd
	 pVisoUzKKwAu/MOW1a5aPJi2KgVqAY+vOIWagWVwLsY5d+es/wntAO3eqoWGhez5xd
	 +8HgMlWba9D1w==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:58 +0000
Subject: [PATCH v2 6/8] mmc: sdhci-of-k1: Use finest delay granularity for
 RX tuning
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-6-539d59063418@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=956; i=dlan@kernel.org;
 h=from:subject:message-id; bh=J11bFd+DTkmhF6vSFS1PLqyTHd5zpvbb4SuIQlz0PBk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoOENuPl6XFlxhSuTDPk0IZCu3UKRfXvILrUB
 5QJbucTqVeJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DhBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+28qxAAmt5y4VFbBZgnILfgeEh8f7EjjrYWLYN0iyBkXziks9AKKHKorlY8c
 NgfDcuCzyP0NgFjCVt7b/NYR0g9VpRRZ4gm+1vE+PVNhI61lLMQafM1jnVdS96Y4NtmkEPbmSLM
 g/gGNj3WC2/MBhnTlXAUNBJFzDqWKuNmSw4Y6isA28YoesT4dHFr1KGpat9oPKhKH2TTcoYz7dW
 h81Uj/ZaUCMjKzOmyVRMG4C/T8Ed+zaLaBGgWhx/YA4w4EQRJYgkYeDraKN+dyBdKobzcb5oekf
 BpG6tgRQA08NUsDLHMB5N/B9UjpJKIznlezDCMWEYR2zAOijnfkaCvk7bU8MLd36L0Agp+Q2koc
 IK83c0JVt/1okkLBHsm5gYQkBbAio6Yu/p7GlsKLwFpJkTxHuU32VV1k71tW5+cY69Bf4uvYkTQ
 dymOcCGkVVIpo4D3spsG7ru3CSJRRbpA1PaHlfPbIGw+sMAxoZ9yBqZbHpxOjm4IjG4ReSw3yGX
 GAPLlM7CFSFjlYuDQwVRU6e81Wo7bigiyj5+8WyO6z29XKZFlFNkJgNuMoURznMN8E2ZdVprz7i
 VyhZzAHXP0Pgq8XeK6R7slgJWN7TvwKlOWEF3jYLmVA2VrS+l95LWuvdGCmwTJYyu2iK64Qwtws
 iRv1oD9Aq9nU0p21TXKPg7bj6mHCcI=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

From: Long Wan <long.wan@linux.spacemit.com>

Initialize the RX delay line to 0 (finest step size) instead of 9.
This improves tuning precision by allowing smaller delay increments
when searching for the optimal sampling point.

Fixes: e9cb83c10071 ("mmc: sdhci-of-k1: add comprehensive SDR tuning support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 6e8d7cc381e4..3e62c6e708ca 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -84,7 +84,7 @@
 #define  SDHC_RX_DLINE_GAIN             BIT(8)
 #define  SDHC_TX_DLINE_REG_MASK         GENMASK(23, 16)
 
-#define SPACEMIT_RX_DLINE_REG		9
+#define SPACEMIT_RX_DLINE_REG		0
 #define SPACEMIT_RX_TUNE_DELAY_MIN	0x0
 #define SPACEMIT_RX_TUNE_DELAY_MAX	0xFF
 

-- 
2.56.0

