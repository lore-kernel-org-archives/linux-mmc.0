Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521973;
	b=CX/p6nLEYjeJwLk5sjm/Za1aa43S/kX9ZfkjwkV+TvzXhrXjVnCN2Dr2v9/36K7EXTQ0
	 ScBRDOJ6W77ZUzajy6+GUUg0BO9i4AmOdS6MmybcvdITmRhMEEGldwbrZMPxzYuJFwwlq
	 MBgO2H6CCj9TMBHBLLg663yTECrpCIIU+SvDLYQMPTt7O3ryEEDZfjoX+f3dWpaYaG+Sf
	 XyQENmFfMezahVSFCOryiZS5TgsnknAhA4wLgYnka/3xS0moR1+Xt75Z8KoEyg0dqFAK1
	 qwBImndmXIkaQK/6P4Hn/IHxwWM1KPy057rUjXeBTYzUhYQKxJfkf/mGxVjIxs1Saqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IKBxmqDCuVOaYynwCZd8yqcq8969xW57gbhGfCPHjtw=;
	b=PSYVzRnyhKEQXnSoeWc0WMjkHXuB4bjZjW41smxHZyG/6tISWWB7EZj0yHZjGYvVbux5
	 lo5b6q7SLrxj9dbevgDPruRKbEkHIFNlpr5t/T6TZfdrsiq67HsTuo/vYVj19W4JMQdAQ
	 vvnGi8mwD5yCL7q3iB24QUV5uGLNAr4zMJtdQSw0CmQ6BBg0+yqmDmKZQkUsRscdnJRvo
	 NJ/GIaUtbY96tH/MplfbLa7Ie38bOqyrZA3DZNfIipWkaGRRb6rAwM9f4NP3+Mt5sSF7g
	 JjgSN9oD9nGF68SBSa+WOXdATDmaElKiaAEAV0M8pTtPz9P1UrjGsSM9WiU1JuJO34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLbZpa7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5770606A329;
	Thu, 17 Dec 2026 15:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLbZpa7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37A31F000DA;
	Thu, 17 Dec 2026 15:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521973;
	bh=IKBxmqDCuVOaYynwCZd8yqcq8969xW57gbhGfCPHjtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLbZpa7TLrjcwJ4K6N4q9YKXU2SBgN36sKDrzvhwShq5pE8ZIj4/3wE39BH0fwSr5
	 Q0kECp18YtOfhjLlMLqf2GBIOVwsOEHh/CIGvQy4KM+n8secW/hdK986Z7gEe42CBn
	 TBYPXkYnk22R1zhA6TtzdcASaOy3c9+S+rEMzjzvMtchqRm39PebdSrsBfLB/JDWCD
	 coyD0/s7tsRbTQYJczD1eibaSEUYul/kGh1HL4o4hmtfuk1Lj0xfSO7qeSGo1fAhXe
	 e6WPlBqBk/jn45MHbbp9ddeqwQNcFkQPDBH6b6rf89hfQVdphtUn+Z86uULW1Fc8f6
	 d6Z3VRhRzx3PQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Phil Blundell <pb@handhelds.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Takeshi Saito <takeshi.saito.xv@renesas.com>,
	linux-mmc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 4/4] mmc: renesas_sdhi: Drop unused 4-tap division in manual tap correction
Date: Thu, 17 Dec 2026 15:38:38 +0000
Message-ID: <20261217153859.3079590-5-lee@kernel.org>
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

renesas_sdhi_check_scc_error() returns early whenever the controller is
running in HS400 mode with the hs400_4taps quirk, so
renesas_sdhi_manual_correction() is only ever called in 8-tap modes
(SDR104, HS200, or 8-tap HS400).  Passing use_4tap into
renesas_sdhi_manual_correction() and dividing priv->tap_set by two
therefore programs half the intended tap position into
SH_MOBILE_SDHI_SCC_TAPSET during 8-tap SDR104 or HS200 transfers on
SoCs that have hs400_4taps set.

Remove the use_4tap parameter from renesas_sdhi_manual_correction() and
write priv->tap_set directly to SH_MOBILE_SDHI_SCC_TAPSET.

Fixes: 11a219606a9b ("mmc: renesas_sdhi: Add manual correction")
Closes: https://sashiko.dev/#/bug/linux-735317da-fe00-4630-b954-5dcc1052aaa8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/mmc/host/renesas_sdhi_core.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index d36c8d45b679..3c0e5dd3001b 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -820,7 +820,7 @@ static int renesas_sdhi_execute_tuning(struct mmc_host *mmc, u32 opcode)
 	return ret;
 }
 
-static bool renesas_sdhi_manual_correction(struct tmio_mmc_host *host, bool use_4tap)
+static bool renesas_sdhi_manual_correction(struct tmio_mmc_host *host)
 {
 	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int new_tap = priv->tap_set, error_tap = priv->tap_set;
@@ -881,8 +881,7 @@ static bool renesas_sdhi_manual_correction(struct tmio_mmc_host *host, bool use_
 	}
 
 	priv->tap_set = (new_tap % priv->tap_num);
-	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TAPSET,
-		       priv->tap_set / (use_4tap ? 2 : 1));
+	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TAPSET, priv->tap_set);
 
 	return false;
 }
@@ -933,7 +932,7 @@ static bool renesas_sdhi_check_scc_error(struct tmio_mmc_host *host,
 	    SH_MOBILE_SDHI_SCC_RVSCNTL_RVSEN)
 		ret |= renesas_sdhi_auto_correction(host);
 	else
-		ret |= renesas_sdhi_manual_correction(host, use_4tap);
+		ret |= renesas_sdhi_manual_correction(host);
 
 	return ret;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

