Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113308;
	b=h0OG7gDkhRuqO66R6BODvBJZ7W+33n893m8M40whNHY37Rjmi1Y7pD+xNuDdLygW/4Ui
	 vS0Sy/uBtz51NBYt/lgBw2m3+NjzCpZKDeeAky6uB0dDZU7A0Qkfl9Fd5SCOvsALwWqxW
	 hQ+MTcGXGVR/Vg1aVppfafBNFK39bcGSyQY1J+eA7uUYibEGULQQSbmIGP5Alam15qUHe
	 oiO/690rArk+Gm6r1dcXqWqF/v8Oyd+1mrzu4exUNcL1t9mbc5Qvdj8ZG26VSC5KrEWYL
	 qd/d9GJwZJzGO/4Eox87Gega/h3Ilhi+xpR7nQzeqhDnladIMEtJxBXRCTl5AA/jzEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113308;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a3rXEsydWVsu8tEPqWhQpSe10GbUMD+fvm5lBkYiBRc=;
	b=GNZ3QtemmJXF71ZiSIgzEcppYC4MHf6K0Z+mtdbnSPzM71AjKi8V1lyRfoanq0KkdcdO
	 2ML6j28OMmSVrNj+FY2eAjkZIus2Da8yqeGpWqCEWksDoQXVeDZOS2LfLgZEXcMxhssGa
	 EpnlanSJ5/mq/NxyzXUIHNhlNcgD+tuo4eZxfcVn8t815yrAjlmxEzAXsM5+R0DVgm0gc
	 5m9eaKl/Xf7pz9XGIO1WNKxoxzqQUKU48Crdpsw7I7TWq2MmE4SrfPs68OzxSBDxziLfl
	 vwbtgS8U9GFC0crh1R7mx6N6VG8wbv6Q8vTwUQk6SzJuzVXk4PRkK0xb4Nv6OypyMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+D83418;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4530A606A320;
	Tue,  1 Dec 2026 08:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+D83418
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0461F000C1;
	Tue,  1 Dec 2026 08:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113307;
	bh=a3rXEsydWVsu8tEPqWhQpSe10GbUMD+fvm5lBkYiBRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C+D83418GpMlAhBcg5Za3o6Ls4YLteMdB64+6oA3pCk/0CmZtID5Nz1EIn+6JQi6D
	 WPrtP88tp6BG/Blmc3yfvzK2Pl02xV28g/sKvBUg/OMrgM8wcD89BFNDRqqn47SSfU
	 Hx9kRyMggQmGmIB5RzPJPCgmnSHVsQhJjJw62Yk7juSu9K/OkEHRE5oln0fc6uh1VK
	 6I6E/kzxOPcJo3TkNQcwA5mVNByQ4OY+ZepvVaPAEK9tUYKPoS8uZH3EoKFH5J9aY0
	 q8p8SL1YKiueaRYzXOnFD82VtCJx9/ByBa2mZzfUnmbFGbxt/ROK5wyWjZI5HlOy6h
	 0znZm6Gc+utpA==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:54 +0000
Subject: [PATCH v2 2/8] mmc: sdhci-of-k1: Handle clock probe deferral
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-2-539d59063418@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=964; i=dlan@kernel.org;
 h=from:subject:message-id; bh=H/gEW1lCsC6YJYW2uhKW/M82355+3vn6gjHh2b27QtU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN4prrbuHIgEeGLHTtMhewe7UVrqTP0EgbAc
 98SBl+9H+KJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DeBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3v8Q/+KEVlSmqo8D6r8CPSnN7PJ0uCQ/nsrg2YFwEZOAmf7t3nUxZ0BDVQu
 BsK1JJkc6ds49UjPtVuarNoi7LbgjvTnHf298GJNjw9MCSTmMtiyksT0hWS94LmshmIHwEARMtq
 7GuGTQS3gH/8rkg8xgc8iPSAPnmXcKzATrul+4jYs5Aq/eIZxV4FkqLyFTq6svXuZDiQzoJ+YZi
 yFv++veMwhuxQeYYLTyMYRnMvkZ+fzWO5ycpGIKWYVcICdBHHC63JyAh1fqOPgbJgDTHXWTtmyW
 Nm4orpeQZFGF6hzzcQpLS6g7IokyB9/V2iOOUrMPVRbe45gVBYVqx7DBnlr1mXHF+258NqyPP39
 ABbpKsCWCMvalJwcJ/8TXG0PvuuaR3FCvygBZ/V8awYETLD8hoOdoyKAqmMfTXQVy8lIka3c+El
 MuTCgfa4DKeEbuJMq+Jkmt5ubsB7mbxUCuTBswxMjow4AdThenyELwhtKZhqTGItuTSOMtRTOCd
 FcQ4uF4SfpjVZIl1zn2bVYyPabwD+WkGNVMTHxk69PQNvi+RiG5zq6LKUSaeRPOde25eFI4UI4/
 VdK9obzRGUioTLtveJcyRlSuBVzu/kH43x5mKxc3kl4QGLhjFKcoi8h5d2mhyFoGSFDXdDBpT3M
 4K2vgcu03LauOmfE12zXiK65ATgnwg=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

Propagate the error code when clock subsystem isn't ready, so
it will fallback to proper probe deferral mechanism.

Fixes: e5502d15b0f3 ("mmc: sdhci-of-k1: add support for SpacemiT K1 SoC")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index 010a871c7f25..3169f360399e 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -449,11 +449,11 @@ static inline int spacemit_sdhci_get_clocks(struct device *dev,
 
 	sdhst->clk_core = devm_clk_get_enabled(dev, "core");
 	if (IS_ERR(sdhst->clk_core))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_core);
 
 	sdhst->clk_io = devm_clk_get_enabled(dev, "io");
 	if (IS_ERR(sdhst->clk_io))
-		return -EINVAL;
+		return PTR_ERR(sdhst->clk_io);
 
 	pltfm_host->clk = sdhst->clk_io;
 

-- 
2.56.0

