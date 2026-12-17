Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521944;
	b=UYBRCJsy8N5K2bUmaxlLfzqgNN3kZ9TnDFx/iTWW2nqwR+eHd8aCJXXW2e7/2tFXCMdY
	 eVdplURSyBi4CBDSmSDLOwpDQ8sAdIBROMOmQtbNf8xvQVBive27Nk0mTtlC4eJAbdkxA
	 bqjKVvUZHw2VoLCLocQaPVt4d5KdepyxJJYAX73gI7XqB+lKoQzl86rBGkg3v7/cY6Vzj
	 RNOYAw/5KqYEZ+yUiUWi5EoB8qLBChSRMf7m7SFZsu6GTrLjgxbkeF0Y3aS1XZkljRbuC
	 ruUD4ytBURO5rEN9T+T2EfpyV5tAUMrAGTcIBMxFyVxO+VHcJ4DZ26TBMaYE8J4iKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=G8WCwldkZDttrK7UYGRXm0nDXdgQ0EhWyZbi1Jfhycs=;
	b=s6jZas0tdf+oGFKjcJaBfP8mWydkZIwhPa/F0sqsfVFHLCzvbYdYgx27hVBir6390EhH
	 uyRgiV7WQtzAwUgVwLlbz+kyP5rjKO1hAp01+avY7m1JjfgEhgWyK/DyjyymNW4uwB2v/
	 e+yIQYFmzLcyuXieFwZou63RahPUBOsO0AAwXQO4E9k/l+5pXCxOUnXualMebu/fFb8fa
	 r+NQE1maABo/IC11aXLFHjYNwvxDmBRuPWpy0wdWEIAvu/O+xa4mKhZ+dLjclb7V9Wt6N
	 eHA4fM/BwRScQUfKv0QGj4/2Rcado2PxOnTQk9aOMCLW1K5X8Q21Wc/XpkasZ0SK7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gMpX/1CA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B84606A31D;
	Thu, 17 Dec 2026 15:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMpX/1CA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28F301F000D9;
	Thu, 17 Dec 2026 15:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521944;
	bh=G8WCwldkZDttrK7UYGRXm0nDXdgQ0EhWyZbi1Jfhycs=;
	h=From:To:Cc:Subject:Date;
	b=gMpX/1CAljuveSoIVZlBxR0lEhg2lJVsk8ZYKdmcXkyKxFgxc9ghslHFlQYgzOKWD
	 JO3EvXdKpaPGQ42a5Tz2BOXyhjLARHtyl40T2QD+i3lRg03Sc8TTFSE1y1n4xwUvkz
	 RMuqV9daeGPQyFDgJmzneCzNm6g/fykRA0YW7C26nK3BNdx81wAXvnBBF7hTFE0XeF
	 phz4BJXMZ0oZ9wZO09wYG2eTWgkTPZmbvKNLamRtp6eU1D+YdkrwzexvMIL2XeQZYW
	 N5vr6rqQju3RA1bzVbZd1/mENL9mjZQhgT/u7Z5yQAX29c6FiiTo3j8f9qLFuxMt6n
	 6kTQDyugi9TMA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Chris Ball <cjb@laptop.org>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Paul Mundt <lethal@linux-sh.org>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Takeshi Saito <takeshi.saito.xv@renesas.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Subject: [PATCH v2 0/4] mmc: renesas_sdhi: Fix DMA issue work locking and manual tap correction bugs
Date: Thu, 17 Dec 2026 15:38:34 +0000
Message-ID: <20261217153859.3079590-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

These issues were reported by Sashiko.

This v2 series folds Biju Das's Tested-by on patch 1, incorporates
Wolfram Sang's review suggestion on patch 2, and clarifies the commit
messages across patches 1-3, rebased onto latest linux-next.

v1 => v2:
 - Rebase onto latest linux-next
 - internal DMAC (patch 1): fold Tested-by from Biju Das, cite
   renesas_sdhi_internal_dmac_issue_work_fn() accurately, and drop stale
   sibling note from the commit message
 - sys DMAC (patch 2): add Suggested-by from Wolfram Sang and point
   Fixes tag to commit 51fc7b2ce74d ("mmc: tmio-mmc: Improve DMA
   stability on sh-mobile")
 - tap correction (patch 3): reword commit message to describe mismatched
   DAT1 accurately

Cc: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Chris Ball <cjb@laptop.org>
Cc: Guennadi Liakhovetski <g.liakhovetski@gmx.de>
Cc: linux-mmc@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: Paul Mundt <lethal@linux-sh.org>
Cc: Phil Blundell <pb@handhelds.org>
Cc: Samuel Ortiz <sameo@openedhand.com>
Cc: Takeshi Saito <takeshi.saito.xv@renesas.com>
Cc: Ulf Hansson <ulfh@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>

Lee Jones (4):
  mmc: renesas_sdhi: Guard host->cmd access in internal DMAC issue work
  mmc: renesas_sdhi: Guard DATAEND IRQ unmask in sys DMAC issue work
  mmc: renesas_sdhi: Fix inverted SDIO check in manual tap correction
  mmc: renesas_sdhi: Drop unused 4-tap division in manual tap correction

 drivers/mmc/host/renesas_sdhi_core.c          | 9 ++++-----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c | 8 ++++++++
 drivers/mmc/host/renesas_sdhi_sys_dmac.c      | 9 +++++----
 3 files changed, 17 insertions(+), 9 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

