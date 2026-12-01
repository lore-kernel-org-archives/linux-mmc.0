Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113320;
	b=CC951tinBiMU+5IxwKlobpZsG0CurrLTD8Go3MFr+T/Iaz5zlBhYToSmtiD5Fsq/DIvk
	 GpeqC9eXpwwL4uP2mjT9s0od8ZnGj0F4G7m0jknX1EzWZcwJWB68SS9Wk4TttabeCWlOR
	 wSNnKSUBsQlEHdPbLFeRT2jcSoEj+2YtIO67Rh6dQPV1/TTkjZbDn8gTZxrTe/hC1e65q
	 ZFMOCSUdyogliWxhqO0OT1E0ipEuKV2XdNkklwslc1cjIPhKrbtl1ewD8NiSsJ6Br+Mk8
	 8jGrRw7gxYi+7nxqZg7KX+1XTOI4wQNU2vxTtu9JEjtmO3ykOYG+i3yGjdEVYQozXuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113320;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A40sJbv0qLk9VI+EEOQj3hQU//aui37Bb1hInZiQOS8=;
	b=KgBzObSUR+ge0iwbiT0VdBZZ9pGnlob6koHZ0Uj/emUGpykfYHfhcAc/NkjlFF920O7I
	 0KqjbhJpd9PTtQ2noJkGmZPUGeJXXQ0CxzQaQLBoaxOXJDPLkMW3ZLHdiFvAIwKT/raxS
	 WYTP56iwnWMmPGIKTcpNRM63BpgGvaTgrtqoSRcw1Sy5WYuaqWpkTVkzGwu0SxZJ1KCJP
	 i45n0GBjhLTYGuLvMfFYsmNS9bUNDWn7N11+sQOLMu+Wd6EK+kEtFdRImmsY8Q2vQgW/k
	 UMU/hbAz7LibB1jLBFEbjBbdX8BuGM0UxMVWZ+hrH1jkAvdrEk+Jz5TAQyyI4HeuWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oAk6/+DV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E98606A327;
	Tue,  1 Dec 2026 08:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAk6/+DV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431941F00933;
	Tue,  1 Dec 2026 08:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113319;
	bh=A40sJbv0qLk9VI+EEOQj3hQU//aui37Bb1hInZiQOS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oAk6/+DV7qbBeOKRe75CYbUAKljXET3SDcvemVJH5p6xJSvyuKK3vouiUGoMj+X8X
	 H97dyh0dGN6mTFoOwSFwJIpFvPmFrSnfvyh/uy6/a+IEfEkr64hLetfIut9eSwSc9/
	 i0rJa9j7XGItCzjNjmvh6vSRLhEbqupjdgsomhbFYS9lWb/4XCzI0h49k/z2n/GONu
	 /AmpUr49SyUHnmFSQ2PA3JN1addWFJuxSxqq8UNztCeLGCfrzFkvgI268q+o9rw1oG
	 pSCtqBoUDRJRsJh3wruIFfsybySO/w3ms5LvRwrA4xkn1noI9w6x7VLPS0mwdzp8MU
	 Etbm/d59SkCFg==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:56 +0000
Subject: [PATCH v2 4/8] mmc: sdhci-of-k1: Improve power control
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-4-539d59063418@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1065; i=dlan@kernel.org;
 h=from:subject:message-id; bh=giUGHCnlwbheW9WnO6er+l5ezdEg2whvHDz4VtxdarA=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN+sBXwh63zh2SWhD+sD4QXJfeZYJCynaoYe
 wRyOC/M0AWJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DfhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+2OEBAAhaL8A1SBdEVs6cVm0oh+BuANCsNDKKqXNoH4tvkDjP14U765DcFoI
 8z0bJW3IskvwYceLHcETxa83OU0ZQ6VKDL3hnzN4uwOZorZ895qw0ayx7NprZM9l15Gd8en1yCT
 u4/LCSG/a51hXE6XEFQDJuVxWnF+ShuZNv5D/KlVK0KMZCI1CsvBRmf6QEiOCVJxZjSvjcsD4OL
 tVzfXlG5TOepoC3PuXO/y5fgwn0t4x288UbbJXRhjZxWVfDJS6+hKRCl0orHfw2NzFCdwYGTAQz
 MlN6aQfE2n1XBWwnHZ6ntNpQkiO1Iw9Q97BpxNkk2LobwmYT3EEqdZIO+sX+B6EmUC29dm1hQBu
 Sqbki8ElJ3aG2xxl4Y4cpwgjmfRWkVyO5fu3v+XN6vskSbTBoyd15UsPpUAD6TXz6jjjqWSNyyy
 WIJ3POOdxE78Ft9MSQiXE1J0IVQDkDhOWnJxVNNsaHGOI5QHjwaz0DcgpR92OWIDuKqisbHkYuJ
 5dqFvMx4x0zURewmdFm45ce/TfaYBmQw1RUqD8KmutQIMfWOYMGx+kktAD0+ZacHTA5zX9qYpux
 770ooulwOvWjH8q1mkifYHfznvvKBz/i5c47GNXSSMhBETVLUIPrj0+PiHLY5opqLa7QnWrpImU
 F/l9K5k+JBLiqlChON4oheZ7aqkDOk=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

From: Long Wan <long.wan@linux.spacemit.com>

The default sdhci_set_power() skips the SD bus voltage select field
entirely when a vmmc regulator is present, leaving SD Bus Power in off
state of the power control register. To fix this, configure the bus
voltage explicitly.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 9baa82ced321..ce0c58e0b3c2 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -512,6 +512,7 @@ static const struct sdhci_ops spacemit_sdhci_ops = {
 	.reset			= spacemit_sdhci_reset,
 	.set_bus_width		= sdhci_set_bus_width,
 	.set_clock		= spacemit_sdhci_set_clock,
+	.set_power		= sdhci_set_power_and_bus_voltage,
 	.set_uhs_signaling	= spacemit_sdhci_set_uhs_signaling,
 	.platform_execute_tuning = spacemit_sdhci_execute_tuning,
 };

-- 
2.56.0

