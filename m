Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113315;
	b=S2HbcOI345C+SKoDaO/Q0ww2Lzkt0VAsrdL8BV6yj4swzRoKvtWEr7WKyjvTgIC48Zle
	 w9MptQU0TSM0bvdNy6+hf98MZVxnd0QvE7ekgOpZb5HOxpUElZfw6UMhTOe5nxei30vss
	 Rm092e9EKmh2Yu2sZpADNF70k7zPS1FZEaDzecN8zELZM8ulgyV+mWAneGQMEQfOTmE1O
	 aDUIA7PvIMXreLNLoZLlvjl/qFAr2f26imUOmLiZHlNkomXELa8jsXtbQqzYow1QtCZl1
	 rO8hlPPCCFnrq9dgh7vRlOiOCuIaUjyqs8NHCpt+YYhRF0zKo444wP+e0vMehJSBl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113315;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N3na5IaHU3SNraH+zQ7iwvfm7aECZPpC2QY+huKfTDA=;
	b=Sxoau36r2QmIouR8UG2UzCWyVakAOQ21EM5VKRCZSrG278/KNA7suh10Vr9VFGVN5oh5
	 dCzyfr0wlcFu3g19W0GdqUJuJgCNpnF9JloCwRESEl0QYuCLQO4/WHyM0dXBOzuu4S+4o
	 Z/9HWaVRT+iJa0kewjG0M3Wymoq3klKSVNzbXVMAfVdwTKna02wGd1Os7zsWhtl0/ci6U
	 WoE5iGKf+pO/vOpBKzF6SgI/dZ+1GwHX8X3PIWhKMtTRwL7rvO8eedkhvdWcZQKOUkYvr
	 ogycu6bMwSlwIw9kkz9kKK1PNlgLtzMcSJE44F1SmFlSv3LzwwwQdyh2QJn8d3aayKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgXyvq3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A02C606A31A;
	Tue,  1 Dec 2026 08:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgXyvq3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E91CC1F0089F;
	Tue,  1 Dec 2026 08:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113314;
	bh=N3na5IaHU3SNraH+zQ7iwvfm7aECZPpC2QY+huKfTDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YgXyvq3VuhMDlKKBKNkEgKA6+wwS4JMymAReS4MgbLr4cAyfqAZD1dDvFvvqzCrXV
	 CDqriCFJJYsiaUTpDUhZJBxRl40xjCKMyUphhXXYdlzwexlR0gwdX2yoMfAluZ8lMz
	 dJMldaKHtnzgQ2kKl+UES7psKU/oQm8jl0hKVE/AgJoiudGLxt1Z6wlLOcog9f1b+q
	 msJRnBi3d5zjYaOfFkUlqMCxTK4uoSqV48crTj4OcGBcVszbP/JKVZu3dPDnfbne2y
	 eRgcUZPFz+Z2dAJ6phgCyx9bZeIT+uPBr8BMIhAeNJAwxvhxmnRGKCJiFV0kteWJ46
	 /5RwX9y4MIazg==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:55 +0000
Subject: [PATCH v2 3/8] mmc: sdhci-of-k1: Drop duplicated voltage settings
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-3-539d59063418@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=984; i=dlan@kernel.org;
 h=from:subject:message-id; bh=1Wg+0hs/zxkuZlw4P17ZQtbWt1WjK3u/ZutyD0I8jE0=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN783yF5YLapne1mSi6d7f3bj7eDy7WEl7VD
 8MC4j+aQB2JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DexsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2FaA//byfzMYnmIby+/YJsY1TKLkBwMdKGgK3HEZ/vX85sbww438a0zCR7N
 8b7Z/CX+acl1aT5+03t/xZk4X6UI15J/8z+2v6KOdyIimfhX5UbsusRK+FKBrSUOYc9qPrjG33C
 mhO1xkQ3vPEXEhxROGtkLuO9MJA1w4pCGS5FOJPmq8jHHTN161tRnm984dicYISf5VoWIrRBBIN
 +ZqNjPcTjZu/LAemC1B7820bweWJkQ22h3IX4eUnlseiMeNhxDzS4mBVmkmj3veA2bKXGt3kl+H
 ApawoXWMOCHOjDoYiDIBTffl1qft2mqh2Wavb1M3e4n+YmtKG4cIP2xWG3hpdq8Zgb/aCtUl4KE
 m+OirQYEuIPOZuYkuDdPgIvkZ0SaAGFtcU6sA45GUkRDD/MSyMw3hzas9dRFIyMKDjBHQJ9R8eg
 JNseMVOxzbZvQMtAIn1v4aLAQU4+maN3oK9I0m+/3qayr+XQClZNw/uR4i6C1ZwVhdCtff1TJO7
 KgtVlc2gpAJUG3NLgvsrSJzwYFoVrv2NhQ0S/KtLz65DBK/dgpbMUOEsjmPGrmH7GHDfO3Ur0PZ
 53OZD4PBh2qe4iw2UyABS8bWwewt6AbPcmCniRIHr61szbQ0TVEJxhYUluWAj5X3uvpYHzRtk3H
 GRCJn4nS7spaPwpWiIvm4ODQuRoINU=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

No need to set 1.8V Signal for non-SDIO hosts, it will duplicate
what sdhci_start_signal_voltage_switch() already handled there.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 3169f360399e..9baa82ced321 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -196,9 +196,6 @@ static void spacemit_sdhci_set_uhs_signaling(struct sdhci_host *host, unsigned i
 		spacemit_sdhci_setbits(host, SDHC_MMC_HS400, SPACEMIT_SDHC_MMC_CTRL_REG);
 
 	sdhci_set_uhs_signaling(host, timing);
-
-	if (!(host->mmc->caps2 & MMC_CAP2_NO_SDIO))
-		spacemit_sdhci_setbits(host, SDHCI_CTRL_VDD_180, SDHCI_HOST_CONTROL2);
 }
 
 static void spacemit_sdhci_set_clock(struct sdhci_host *host, unsigned int clock)

-- 
2.56.0

