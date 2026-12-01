Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113299;
	b=ZV+29XNqJ82uOBkNkXu8qVVGMk31csrHb5Iqjd6hK1qgS/YQbrga96aJEUvJRLP6Cou2
	 bZzgPYYOgByP33ObFKlc1ygEJtAi4sbjWVljn56LcYhxMK/43/cyT0lleoaF+cYPjADDT
	 T6hp+FkusljrLKfIczK67YPbemF0SReaD8ttoKQi6aCGM6lrN5I2XPIoGBxA0e49JSrWG
	 YMjIsZYL/1Cc/J7d0+lIYhjnpYaEuKczDwJKFZwVuJwXzJaYqWdMw87OI33gJlshMmlKd
	 6W51/DBtszc4motK2qURpmGWk1JEYsEvVTYSUt3+Cdq9Vi3vRVVM8in70xTAUSk/llg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113299;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DZwsd6B9XhM63dZ1U4S4pGPHEq9sX6rQvYSitZeekh4=;
	b=BgdJxOu8jY2rSP8Q5H3Am7A3Mnd4MIMbgopI8nA5sQ0aqMeJzdnoTHt6WMoHbeRxPGXT
	 Fm1ocpKB1Qt49ARx+TTHxyON+eNPRJsGaT89SMixyYm1M2MYHpIeltsCS6xmT29Ew7Sr5
	 ZwBNoDV9WpeB8tzjMVUrQnzzrvhSD9nZdXEiMkLKRNZexfdVc2HzIN3MHjMCLFUlB3cC2
	 j9iwRNFIh5VXgiB1VNs+6hAD0s0XGvvcUiUUnkiTACK50c0Z5e8/VWh0TgEXlyTQuae2y
	 +/UmXcpAZFMyBzfVTJ24WzgpywuTtbAijnT2BMq4iz6q8QSu24dSrnOJdr6HZH/T76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anjHH6wl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC95606A31A;
	Tue,  1 Dec 2026 08:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anjHH6wl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18F61F000C1;
	Tue,  1 Dec 2026 08:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113298;
	bh=DZwsd6B9XhM63dZ1U4S4pGPHEq9sX6rQvYSitZeekh4=;
	h=From:Subject:Date:To:Cc;
	b=anjHH6wlgt2UFYNklLwBUvBNW9p4ij4+Et0kXdn5OD1+rvBsc2PlLwrCCCuAln9Cy
	 V8/oi0d3HwWDSLPbwT002jkZdTnc8/P8Hq/zToII60qEYz+b4XWkeB9oQ8PHGFYKjH
	 XPZbDUbu+tSPG5AvYGQVInUDF6gQThOizcTzxm7auCdMaPNFBGGmprY8yMN43plswc
	 ioV0YMGe7T1AIaROLfW3LMW6cR2SRCL76CfYNYKYoqc8YMXwsAGBEShMeoZ2ouJ4rM
	 CgAkUqIB72veMM5V9jl0CnlxQQtMjSCDE4hse2J7hEauwmJdMbOi3l3iZosc2VIBU3
	 tDv9NAxOiK9Eg==
From: Yixun Lan <dlan@kernel.org>
Subject: [PATCH v2 0/8] mmc: spacemit: Improve clock and tuning logic
Date: Tue, 01 Dec 2026 08:20:52 +0000
Message-Id: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WOQQ6CMBBFr0Jm7Zi2Co2uvIdhYdsBRgxgC0RDu
 LsFdOXyTf5/fyYI5JkCnJMJPI0cuG0iqF0Ctro1JSG7yKCEysRJSBQa6wMGV1nGgl9oKdXaSWe
 0ySC2Ok/xvBqv+cZhMHey/aJZEhWHvvXvdXKUS+5nV3/2MQ6ikalNnSiyY+EuNfmGHvvWl5DPm
 9/Tc4iP99/Ref4A2ClQJdYAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1479; i=dlan@kernel.org;
 h=from:subject:message-id; bh=Unk27VRleTjR0h5Bj+zon0FJ4CtscI5hJroqrdGIWsk=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoNx5rzlD1pIkbmLL2qspIzZ5ddHh9lP2r9UL
 UDP44j5kA+JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DcRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2sBQ/7BKzO+PRR/OsBlj5vTAFnujyxDWq1Upv2LnOXK81oYUY1n3+zKNOHq
 nPN98C1H/OMeY2wOr4+1c0wq4wb6g+TCLTZOnClJdAGOxhDxJvGaO+MQs/YSdYakXXxzPQpYUsC
 1F1xPgFzCYBYWO9w0xSf7EI014xYI0yo2Z5QHclg0qPuSa287smg2eUuAbP68jmxSxMyxS3P8wx
 0kiXwqKnkuZOroEpljILmz4BjPyJEA/6ryXvroPu+ekAui7pDi64VsDcWiwjQRguZI6Esz6ePai
 i9p+Mq2HOObtp0xUtTpiMthCfPBLZ8TfLoladeNwi0QKJwNpoTM4VrIGMvR3HqX+lTRu252RO6X
 0bnI8OG9DvbzdvB+cxv3JsQ2D12UDO6s73VkY90n5ZoEiSgt3NF1ZlG1hCQDEUk61Ej7RuJnuaV
 ydhvZRZVlmazSJC7fjcXsyxsOiZsNf0LYaMW9Fmj5rvIswCOrUkqZN1loTc/XL451UNF4Vc58pD
 g9eKcjh+3EjXvUK1zsGfE91iYkXr+vyEHTNY/F7pAkGLSB89Y1egVb4qeJn471ZB4yvdffV7IdV
 w/phZYGwrp7Bl5vId3Fcqy1JbsW8GQpSApyfbudeBlQ9Z3ELl6KTb6xyP1aTtI9bCx0asf1WanB
 ViR1cxv3lcdNLMSQDR9rQtBnH7UPm0=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

This series includes some bug fixes and improvement to
SpacemiT SDHCI driver, which relate to pinctrl, PHY,
clock, tuning logic. Most of them are quite independent,
but put them together here for people to easy review.

I've rebased this series on top of "Introduce tx delay DT property" [1],
otherwise there is code conflicts when apply both.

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
base-commit: cafaabe9e6fd91d15c6265bf5858272aab8431b3
change-id: 20260901-07-k3-sdhci-fix-ce577d1db7b6

Best regards,
--  
Yixun Lan <dlan@kernel.org>

