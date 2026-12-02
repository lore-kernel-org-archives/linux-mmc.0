Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225083;
	b=ntue37kWxDH9wkqT/+uJCLSU+P5Vrw53C6Bf73xOGJAfPAZHTeIFZOsvR21LwE4L6WeO
	 TxBvFTUFAsWLaZSvvrV6d9QmH4qluJ9zqsCrMkuHOEkF6e5VpYbrhpaZAKvQm0UzU9PAQ
	 R2dUpHSRaYcA2CjZr+ZemUFYbbsdKssLI6lUrjUTfslD10B2h56/sSu9TFcSrYgvtDfCW
	 a3Vb0RLnUnQGlFslDUGCREISlBtlDd4IJfmaHZ17XmtmV0i4H7RPxDCUAl476zIIGJ7Dd
	 Vg/OOBKKir0GpFeAK3IkfIM0OEYNeyfdn13GuxXNgsVSxMNHOBpCGFJm3YGKwPFlI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ny0IypW8S6a+dT+IXAJIf9p3psu+sMxubSI3fxa+wic=;
	b=BV4v4rU2Q3TVHNG+Ag5Xym2TGPHIpXXAgGbBZQEj/6Gf8HpQBmQbdfJPFiyTRovOpLGN
	 TntH4tcbcmy4E5KMZPCBDJHWzxEDTwzJ/ndDzecS6jM5jsdxXCYrBoAkcfw5qTC7e0bu4
	 /vM0jga6PPRyZoaZdQFFBORSCbrEt4JX2CEZ+ClcvTO1wGIciETlkU+qEIQQ27aj+Ej/g
	 yXzAgGU4MUOFU0/Ka4HSLcghCqRAoFSK/ftkGDubmVr79xwY4RT1yU57WgSJLNJVMdY9w
	 4rsGCn2O8q5G2V3X4RPvv6Jx3irV18GlNkGHTQxmXZdaXA9SPIt8lgrzUSafKamqgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i52Y9eqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25EF606A31A
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 15:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i52Y9eqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 129431F000C1;
	Wed,  2 Dec 2026 15:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225083;
	bh=Ny0IypW8S6a+dT+IXAJIf9p3psu+sMxubSI3fxa+wic=;
	h=From:To:Cc:Subject:Date;
	b=i52Y9eqjGtJLeKvtRqmE1F/n7q4a4kbgqgz0ZSnnpzLVBaorFO626az7bbNAst3f7
	 s5ellRnzherqEFoDLE+WUa0TMpjTv18A+l2kLf4k2qmYvzMFUs3XVyWwrYT14Xf9r5
	 cbzi3QtMKttEzfhkSuaezPxTk7DODNYpIbrB+iMemkVfvXc9f/41TGm3K0uAVPwsr/
	 zpVPowR0SWo984O++Knqn6JVQU8B7rXbO9Ug6XeQJtJkimv44vPWkgOABu3pPrYOpa
	 5sMgfCgitzDjsWZgSYQRFpAKy1OC9ZlsQnYSKCV23CQJ0V8DxsjbxWKVuQC3cHXPG/
	 OyWy+tdW9q6hg==
From: Arnd Bergmann <arnd@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Samarth Narang <samarth.colleges@gmail.com>,
	Pan Chuang <panchuang@vivo.com>,
	linux-mmc@vger.kernel.org
Subject: [PATCH 1/2] mmc: sh_mmcif: fix error handling
Date: Wed,  2 Dec 2026 16:23:48 +0100
Message-ID: <20261202152437.664948-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Arnd Bergmann <arnd@arndb.de>

My earlier patch introduced a bug in the error handling code,
as Sashiko-bot reported.

Fix this by only resetting the number of bytes transferred
if a request has a 'data' member.

Cc: Linus Walleij <linusw@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
Fixes: d372d206e6e0 ("mmc: sh_mmcif: rework sg_miter handling")
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
If possible, please fold this into the earlier patch, otherwise
this can go on top.
---
 drivers/mmc/host/sh_mmcif.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
index c6033c6596e0..9850d2ae6f16 100644
--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -1388,7 +1388,8 @@ static void sh_mmcif_timeout_work(struct work_struct *work)
 		BUG();
 	}
 
-	mrq->data->bytes_xfered = 0;
+	if (mrq->data)
+		mrq->data->bytes_xfered = 0;
 	host->state = STATE_IDLE;
 	host->wait_for = MMCIF_WAIT_FOR_REQUEST;
 	host->mrq = NULL;
-- 
2.53.0

