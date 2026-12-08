Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740494;
	b=xqwW1mRqcPrGGqPPdJi3453I8lw5scpS1t9hRw+RauVEVnCimAdGljjB/9cKm3oz060f
	 7Pb/iKnS6/45MbomTzFdzIHbLi71ikG59v5KgszLXv6Ia8tHZ8+pq3AWn1piY3V0Alzou
	 +0FhKW9RlS4z5PMDLIGM7XUbhAoQe8FgPxwoUWpQ1o9Ehx1v1oATd//3hW7r6m7jpttcP
	 Rb7g15C4F23+R1aEnGhGI1x5P17kKeftJrGEyPOermz5OlXPwYFKduiTLtSRBsC+lbmy3
	 EYfriedE3uLXVmIvQ+z7p6Oc0t8RpzOlks8hM3pfsZ3E3YKZriDw+ttSTb+gW/Af4bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740494;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=skNs+MTSnW18XpmuByVr+/DZDB9cS2eJcVjqEakIzdY=;
	b=UXKrY/Xwv1WbAaeUYT7wckycA6NvFCYs60D9go3kC7CzNiki9zG744h+wSBo+nYO0Pd7
	 j6hv2dBpx7Edj+jl1CLEffKYODyRrYB67aBGf3xfQllsGvBPInbvVL8zYT8vkqlIQcjWe
	 n/q/M+CiVO7gQBCYM8f9eU82gq7MFg1Z5VNoPYqchqAGBuc/6B+4n1XTY+eSRicXU0XOx
	 5Fxj4YsZCbtvUbDWn96iRvXxfg6s4reYbO9YJjTzQX7kPgwLsXRGFBb1iWN9HhhyDm5Bx
	 wvlIs0QAG8dKJRZ1kZcf4N0tuONvENT+LOIKtPCpdVjCnN4jjZyGZCs/MtkEuVPFbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hqHcEp70;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70172606A31D;
	Tue,  8 Dec 2026 14:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70172606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hqHcEp70
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sk
	Ns+MTSnW18XpmuByVr+/DZDB9cS2eJcVjqEakIzdY=; b=hqHcEp70Jh8fj7srxy
	Y5skOgBWm1KtRIj9vRhyTHwTTPebQooEDHo8TBo2i6j2imeIhWKn1QM/Pka3hY9K
	QXMg8vyqIFfzgdWsppKK25EVd3NTaSbuHKsYoVtV5uJkslLjXYanskLpwIZpBacJ
	RqGGHSICzUs+FbVFtfH7shD3w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09hFRhrRlmoOA--.36186S2;
	Tue, 08 Dec 2026 22:34:09 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mmc: sdhci-of-ma35d1: check pins_default before pinctrl_select_state()
Date: Tue,  8 Dec 2026 22:34:08 +0800
Message-ID: <20261208143408.2157112-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3l09hFRhrRlmoOA--.36186S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1rGryUXw1xWr15ury5CFg_yoW8WFyfpa
	9xAr93KF47Zr4FvFyDJ34DZay5Wa1xXryjka45Kw4xAFW3uryjvrsrKa4UKryUGrWfXr45
	J3Z8A34kuFs2q3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMWl9UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wI+0WsYFWIQuwAA31

In ma35_probe(), pinctrl_lookup_state() returns an ERR_PTR() if the
"default" pinctrl state is missing, which is then passed unchecked to
pinctrl_select_state(), causing an invalid pointer dereference inside
pinctrl_commit_state(). ma35_start_signal_voltage_switch() already
guards both pins_default and pins_uhs with !IS_ERR().

Check !IS_ERR(priv->pins_default) before calling pinctrl_select_state()
in ma35_probe().

LLM assistance was used for code review.
Compile-tested on x86_64; runtime testing was not performed due to lack
of the required hardware.

Fixes: addc9ecb9ddb ("mmc: sdhci-of-ma35d1: Add Nuvoton MA35D1 SDHCI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/mmc/host/sdhci-of-ma35d1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-ma35d1.c b/drivers/mmc/host/sdhci-of-ma35d1.c
index 2a826de97..1c4507918 100644
--- a/drivers/mmc/host/sdhci-of-ma35d1.c
+++ b/drivers/mmc/host/sdhci-of-ma35d1.c
@@ -229,7 +229,8 @@ static int ma35_probe(struct platform_device *pdev)
 	if (!IS_ERR(priv->pinctrl)) {
 		priv->pins_default = pinctrl_lookup_state(priv->pinctrl, "default");
 		priv->pins_uhs = pinctrl_lookup_state(priv->pinctrl, "state_uhs");
-		pinctrl_select_state(priv->pinctrl, priv->pins_default);
+		if (!IS_ERR(priv->pins_default))
+			pinctrl_select_state(priv->pinctrl, priv->pins_default);
 	}
 
 	if (!(host->quirks2 & SDHCI_QUIRK2_NO_1_8_V)) {

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

