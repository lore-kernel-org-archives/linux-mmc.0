Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122527;
	b=xL5pk8+8ZFAMEo+CJBtrTR0CmQzvGhZvtFGHnqlzvWIXnr2CxUDWNkOWtsk/TC7xMjLl
	 vsGfZZfV1Z6VflB+67rH4uNr7ccR9IHtHQndyOY9s70sfAr7L8o+FHFdl8nbY+BOzjQbe
	 mtitB3sXtknRlPi7VgLSWNZMyxviYbcLsR79u1DFvRgzAI2AmRIgitjUm7gSqQ9vbwibf
	 vPGlaeBak2l1VQWXS05mYsH7YrNIOH7/ak20gKq0Tuz1vhD+LS0uNAtNfaHRs0HugEGDT
	 WihM648npvHJIxtSfRIngjrn9a9YB5N/BR/A7SNFymodRf+lTglf62wY1a2wRFPbV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122527;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LF/YpVFaPCLqhiWxY3FJ0YdOK88p0WMidBzOX2SH4Zs=;
	b=guok/Nf18savUmCerCPFHukfI7EZi8im5pEmYWpHjgoq9q6k/W0Hn9Tv35ST5ELREE4F
	 K96IhBZGodh6e4cds26SR3WLjvm428RhvULA2IBmY4mAvp6+tQSs0zhCrIqFYp2tmJWmj
	 i5GYBN/kIq/+EL5JuZ4/K+KQIFEf0BX30OkNpsLFZC2d0mptiGRpMeVyeS0pIzfETlkkt
	 owNRuV7M/bV4yofhew/M/fTBgpSp8Kg1dxmDfKUjwSi/1avIvtXSlGJJUzMKFloSLdgJc
	 AWaPFxcug9WtiOWTPc4DQRtr/nc/aUmpzbwaSVfOYnXNipMyjbltcseyCiH6W4SO4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxVxX0hP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD3A606A31A;
	Tue,  1 Dec 2026 10:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxVxX0hP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9271F00893;
	Tue,  1 Dec 2026 10:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122526;
	bh=LF/YpVFaPCLqhiWxY3FJ0YdOK88p0WMidBzOX2SH4Zs=;
	h=From:Subject:Date:To:Cc;
	b=IxVxX0hPrgPh2zpqcLFvxshwUcKZgJjaNnZ03uiA4aMNcDkMQ7BS3mbjK4ISgBlL6
	 LWf6eZxv4lMHIYoI2d5VhsM6tnNhtjXuWVtdQAaLrQg1ZiloiEaMj1pCiggsqzd9El
	 zYORjp8nmjsZMLHr7oU5b7KevKuUoUSN0Vsykl49adAbCQfOslOnZ0jrEXjhI+Hbes
	 rHRvDXyIolNIvcxAhMvABEnOR9b1SUcIyWeoS6OpTkbGAkf9Mqw4Mf6TtM9Z35QlHJ
	 CMRTxpaDNl9PzurcNpFVjpHuWjkVzucIY/dVr1oP2T1v+ZJf8vvwzdt7DMddbwkhb+
	 LqKaoSYMn1c7w==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
Date: Tue, 01 Dec 2026 10:54:39 +0000
Message-Id: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QMQ+CMBSE/wrpbE1bKIiTg6wOOhoG2z6kYkBba
 DSE/24BY2J0vMu97y6vRxaMBovWQY8MOG11U3vBFgGS5ak+A9bKa8QIi0lKKCYJrkJsVSk1LvQ
 DS+BJoqgSiYiRv7oZ8PZEPKJ9dsh2W5TPvu3EBWQ74sZkqW3bmOdU7eiUf7ewnxbni7GgXHJFi
 jgq1KYCU8N12ZjzhHfsA6Dsz0znmZiHqeIpicOIrr4AwzzQwL3zH2jn9fkwvADN10KuHwEAAA=
 =
X-Change-ID: 20260901-07-k3-sdhci-fix-ce577d1db7b6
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1549; i=dlan@kernel.org;
 h=from:subject:message-id; bh=btsMh3oSeW8GpmEk7q+l/56lXfnZPnFviW+LOrxyEUc=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDqd9gtyh28/xbIwoQMIy1aokSt0mQHUIpRS02
 AXjwPZZRBaJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6nfRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0seg//YmCQVGgIv8CSmTIm2Jc7j+Uh9FT/bkYwIp0alag1D9btnmLjW/Yts
 8BN9QpMrrUS2oweN4bUZD89P04t1Rg6ckzgyrokIOGiRhcvGTIklJEHv7nKr7D/fpxyxfGH1JqI
 gg9Q71uQNykBbgSdD8oSVFtrYAZ0cdwAXYNyMDSv62HIAIE1DO0NmqAMPTbUZwQvl/yPU23H6Jp
 GPTlqWNy7s+bXqF05CSY3tRHMTaZV5Eq9eRC5QFeJtcC/9Qz8IsY1lku861xfPWDzNT1ty/EHen
 1Xi9fuAY/A1op1QuS0cgj1Q2BKsQ/hMynPlplgT/IeEa5FB8QnpWCaKQ36iYlXJPr26ZohukRO0
 M0zAc1f55l2cddQ4tw5NYLtU/UDUbzinH5GJxFgUAYBHzi8KesGsRPVaV6FTkVNIkBW5zSQCKrD
 a1lp1uwbsLDOv/7h2goDopKoQZqISSwkOAKRJo/HZ1dQ/hZUVXtUv6VAL5BNVBzRxIjxs86skVQ
 /0E57053FWc4uDEtceHJ3zqNCCas2Pxtvv7qte91KdjKX/e8pCTjslCGRgVYUP6anx/lcU/yaLb
 4mJy9718Smaguuse8+X2Op/rZeJyKPQ6jY7Z5IuHMv5pgODXEmsE9f3gAh0iq8Jhrr6BAjeoxib
 QnJemQDlzRVGAo7myba8LpvL2aE3Rc=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

This series includes some bug fixes and improvement to
SpacemiT SDHCI driver, which relate to pinctrl, PHY,
clock, tuning logic. Most of them are quite independent,
but put them together here for people to easy review.

Reason for the RESEND:
 Rebasing on top of "Introduce tx delay DT property" [1],
it would make sashiko bot fail to apply [8/8], so decouple 
the dependency and resend base on tag v7.4-rc1.
 

Link: https://patch.msgid.link/20261125-07-k3-sdhci-dts-v2-0-a069659ba025@kernel.org [1]
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Changes in v2:
- Fix clock defer probe error
- Fix pinctrl state check
- Add macro for tx_tuning window limit
- Link to v1: https://patch.msgid.link/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org

---
Long Wan (6):
      mmc: sdhci-of-k1: No pinctrl state switching
      mmc: sdhci-of-k1: Improve power control
      mmc: sdhci-of-k1: Configure PHY mode
      mmc: sdhci-of-k1: Use finest delay granularity for RX tuning
      mmc: sdhci-of-k1: Improve RX tuning window
      mmc: sdhci-of-k1: Implement SD clock gating for voltage switch

Yixun Lan (2):
      mmc: sdhci-of-k1: Handle clock probe deferral
      mmc: sdhci-of-k1: Drop duplicated voltage settings

 drivers/mmc/host/sdhci-of-k1.c | 84 +++++++++++++++++++++++++++++++++---------
 1 file changed, 66 insertions(+), 18 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6

Best regards,
--  
Yixun Lan <dlan@kernel.org>

