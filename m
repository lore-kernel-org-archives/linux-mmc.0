Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225099;
	b=RD2x+CGF/6KiikBuTAVXseYWS4j+GiAdoPbmZNBGJso9JlHIB9j25sd8ic0DKZ28S8bX
	 BAsyMTxHoVME90p0t6t7uHss6eHKAbpFbYZxnRlsivQxjZeRawidbjCe++hKKvJXzaARq
	 Kg9b+tk2N0LzeNKQlrCdFEwMUgJqygoM8aF+8dV+V5rNM9y9u3sCOwWJRipMSuwahSZsw
	 AtELhUDrUowBFaO0QBcltYPpJcxZkxNKpqaEJRZqxqi8VXO+JpnQd34YzaRtbxIToHnD/
	 QNbSnfOdfsaQjUyXqrfcvG6RGVN37meum7H75MEf2FYIB1YsuGhXLbDvGaOsPOMYVpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o/YKopx6e8yp4XGT/9kKJxO3M8S+itWVBy46PVg3E6w=;
	b=ZgHkR60uf3mVaod8IsuI9rpgymSIk3hm2iQuHX8/VGElWckY83uyGjY03hBvdC4MyNXc
	 i1YWsUDS1vPRgP9KO4LaIvurlKKzVLXc/VxvfCSWQx6QQzGvaCsgM/h2n66u6cD3ZAom8
	 irUnSNxi/3cLVNATjfMzuKEiDHd6Ro9reuDxrPBgMfra2mqEESNKvZOJV8H0Ao8owlwRt
	 tFSGRcYDsqBJ1VhzKlqRegl1ohOZqjLoT2J4A5tWiE0qxpu08jU36ubuOsh5pR78dGRic
	 u5kzcSk137GFF16wMuUEfj9XH9OKzG5CTfTP99134tROhFnOjrEEDiFDTLwCTsgIIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi4VrBZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55504606A323;
	Wed,  2 Dec 2026 15:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi4VrBZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DDA1F00896;
	Wed,  2 Dec 2026 15:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225098;
	bh=o/YKopx6e8yp4XGT/9kKJxO3M8S+itWVBy46PVg3E6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xi4VrBZXz9mO7ayGIRigdzRzkk+TcRU5o5fwt9+g+VVW0G53JmxGVFcRoPtqHTjN1
	 /QJlOjhDZxMZfpm3vJpah4cPFzlKfCi+/WqXJpJMzNiiwaHyUHc3x2/MmNd5LKKc6R
	 NnUCZFPNzWl577Ck4nMZYSG68XMCmmnMoni+el76FYQXrLsYwREMhES4OBDhXOLAJW
	 /jjDqrXpYlW0KQtnuOnq47C0i9CwYQKQOdJ7OtCtGq0baWMHb/Xw58epgvKGMYHG0N
	 RZ2XkZuOgeHq3kq9uy6kJeX61J0wwDAUaVn5F8KmK/lAA1VF4bHcNttaGw0ceS3IpP
	 PMwBkztjXkBZA==
From: Arnd Bergmann <arnd@kernel.org>
To: Robert Richter <rric@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	=?UTF-8?q?Micha=C5=82=20Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Tony Huang <tonyhuang.sunplus@gmail.com>,
	Li-hao Kuo <lhjeff911@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Thorsten Blum <blum@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Olivier Louvignes <olivier@mgcrea.io>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Andrew Gaylard <ag@ffroot.co.za>,
	linux-mmc@vger.kernel.org,
	linux-mips@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 2/2] mmc: convert sg_miter user to SG_MITER_LOCAL
Date: Wed,  2 Dec 2026 16:23:49 +0100
Message-ID: <20261202152437.664948-2-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202152437.664948-1-arnd@kernel.org>
References: <20261202152437.664948-1-arnd@kernel.org>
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

These mmc drivers all use the sg_miter infrastructure with the default
iterator using kmap(), but they are safe to use kmap_local() instead,
so use that to get us one step closer to removing kmap().

Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 drivers/mmc/host/cavium.c      | 3 ++-
 drivers/mmc/host/cb710-mmc.c   | 4 ++--
 drivers/mmc/host/jz4740_mmc.c  | 2 +-
 drivers/mmc/host/mxcmmc.c      | 4 ++--
 drivers/mmc/host/sunplus-mmc.c | 2 +-
 5 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mmc/host/cavium.c b/drivers/mmc/host/cavium.c
index 37a88f2a0c86..95a45062a674 100644
--- a/drivers/mmc/host/cavium.c
+++ b/drivers/mmc/host/cavium.c
@@ -719,7 +719,8 @@ static void do_write_request(struct cvm_mmc_host *host, struct mmc_request *mrq)
 	u64 dat = 0;
 
 	/* Copy data to the xmit buffer before issuing the command. */
-	sg_miter_start(smi, mrq->data->sg, mrq->data->sg_len, SG_MITER_FROM_SG);
+	sg_miter_start(smi, mrq->data->sg, mrq->data->sg_len,
+		       SG_MITER_LOCAL | SG_MITER_FROM_SG);
 
 	/* Auto inc from offset zero, dbuf zero */
 	writeq(0x10000ull, host->base + MIO_EMM_BUF_IDX(host));
diff --git a/drivers/mmc/host/cb710-mmc.c b/drivers/mmc/host/cb710-mmc.c
index 31daec787495..1e6d567c1edd 100644
--- a/drivers/mmc/host/cb710-mmc.c
+++ b/drivers/mmc/host/cb710-mmc.c
@@ -274,7 +274,7 @@ static int cb710_mmc_receive(struct cb710_slot *slot, struct mmc_data *data)
 	if (unlikely(data->blksz & 15 && (data->blocks != 1 || data->blksz != 8)))
 		return -EINVAL;
 
-	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_TO_SG);
+	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_TO_SG);
 
 	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
 		15, CB710_MMC_C2_READ_PIO_SIZE_MASK);
@@ -318,7 +318,7 @@ static int cb710_mmc_send(struct cb710_slot *slot, struct mmc_data *data)
 	if (unlikely(data->blocks > 1 && data->blksz & 15))
 		return -EINVAL;
 
-	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_FROM_SG);
+	sg_miter_start(&miter, data->sg, data->sg_len, SG_MITER_LOCAL | SG_MITER_FROM_SG);
 
 	cb710_modify_port_8(slot, CB710_MMC_CONFIG2_PORT,
 		0, CB710_MMC_C2_READ_PIO_SIZE_MASK);
diff --git a/drivers/mmc/host/jz4740_mmc.c b/drivers/mmc/host/jz4740_mmc.c
index 49bc72f82708..b2eaefaf5c79 100644
--- a/drivers/mmc/host/jz4740_mmc.c
+++ b/drivers/mmc/host/jz4740_mmc.c
@@ -750,7 +750,7 @@ static void jz_mmc_prepare_data_transfer(struct jz4740_mmc_host *host)
 	else
 		direction = SG_MITER_FROM_SG;
 
-	sg_miter_start(&host->miter, data->sg, data->sg_len, direction);
+	sg_miter_start(&host->miter, data->sg, data->sg_len, SG_MITER_LOCAL | direction);
 }
 
 
diff --git a/drivers/mmc/host/mxcmmc.c b/drivers/mmc/host/mxcmmc.c
index 16d3b91fd472..4487e3a8e9cc 100644
--- a/drivers/mmc/host/mxcmmc.c
+++ b/drivers/mmc/host/mxcmmc.c
@@ -270,7 +270,7 @@ static void mxcmci_swap_buffers(struct mmc_data *data)
 	u32 *buf;
 
 	sg_miter_start(&sgm, data->sg, data->sg_len,
-		       SG_MITER_TO_SG | SG_MITER_FROM_SG);
+		       SG_MITER_LOCAL | SG_MITER_TO_SG | SG_MITER_FROM_SG);
 
 	while (sg_miter_next(&sgm)) {
 		buf = sgm.addr;
@@ -597,7 +597,7 @@ static int mxcmci_transfer_data(struct mxcmci_host *host)
 
 	host->data = data;
 	host->datasize = 0;
-	sg_miter_start(&sgm, data->sg, data->sg_len,
+	sg_miter_start(&sgm, data->sg, data->sg_len, SG_MITER_LOCAL |
 		       (data->flags & MMC_DATA_READ) ? SG_MITER_TO_SG : SG_MITER_FROM_SG);
 
 	if (data->flags & MMC_DATA_READ) {
diff --git a/drivers/mmc/host/sunplus-mmc.c b/drivers/mmc/host/sunplus-mmc.c
index e947c84eef94..088e4294a53e 100644
--- a/drivers/mmc/host/sunplus-mmc.c
+++ b/drivers/mmc/host/sunplus-mmc.c
@@ -639,7 +639,7 @@ static void spmmc_xfer_data_pio(struct spmmc_host *host, struct mmc_data *data)
 		flags |= SG_MITER_FROM_SG;
 	else
 		flags |= SG_MITER_TO_SG;
-	sg_miter_start(&sg_miter, data->sg, data->sg_len, flags);
+	sg_miter_start(&sg_miter, data->sg, data->sg_len, SG_MITER_LOCAL | flags);
 	while (data_left > 0) {
 		consumed = 0;
 		if (!sg_miter_next(&sg_miter))
-- 
2.53.0

