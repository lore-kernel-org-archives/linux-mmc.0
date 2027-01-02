Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890743;
	b=WHRrJ6qWp4cNqHaurpZh+La+Puh+HGYzX2aMwL2zAJKu/xm+aOPBgIoenhNmerY9eq++
	 5hSKotT8uYlKMc19CssHFO5fYqHOGljymgouIqd+xaDGdhBOglBSesRTvNpjR63Zp8tiE
	 fGzGIsyF4fQgdbBn+Cwynhe5qMMll17oOFlO35L/ZrCAeqXJu1SxAaCQ3wr2Tm5VOH7i+
	 /9j8aWc3ktWy/MuizaP+Co4mQ2R4vp39g66CieApQr0FXKMNtz0nZDivzS4amZhDvOT7K
	 mFaVHluQYRdsF65zMhvRcgnSJ0S2uGm9x8Lh98cnaBurWjpJBUa2hum/lkCZVzj299Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890743;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=hXyAtD5tHCOc+Rr97ltYkKzW00iWmBO4ng/an6T+Ahc=;
	b=rdghzGinbldusLGPlChv1MJJHGefJqlU0PZ/tKn8l4yfmtyLMKhSYMCuOoV/PkGsKGDa
	 bXcKicTvYLElv9QIL20KjqGJeJt9UP9Pc5SvGHi6gQSBkh5hrjdWWHl0Jkn8mPhk4Mik9
	 gS4qg9VSGs3HSw2zetASwvqlYtdPQT9TIZCAj/UNS2xF/s/5ktsVA8SjkpwlWiypDg8D/
	 rOdYEHE9jUgqMvoJwRtafmzwuCbg3qhQfS8xqP/OZnDKPqCo/CHHjSCF2VGatwydUm9DK
	 6h/1FA2jhYl9Qev3PuxkPKl8Do3395wyITPu+LahBUwP9thdAPRQMyG3BAaa4q3vISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Dh6wUhj0;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DB7606A31F
	for <linux-mmc@vger.kernel.org>; Sat,  2 Jan 2027 11:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32DB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=Dh6wUhj0
Received: from abreu.speedport.ip (p5dc554f8.dip0.t-ipconnect.de [93.197.84.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 9FF484C4DE3C41;
	Sat, 02 Jan 2027 12:52:16 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-mmc@vger.kernel.org
Subject: [PATCH v2 1/2] mmc: sdio: Define macros for the argument of SD_IO_RW_DIRECT
Date: Sat,  2 Jan 2027 12:52:06 +0100
Message-ID: <20270102115209.173009-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798890736; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=hXyAtD5tHCOc+Rr97ltYkKzW00iWmBO4ng/an6T+Ahc=; 
	b=Dh6wUhj0Hz+fEHt5CELk2bZkrIKqys03opL9XWhzoguqdTjSkOOZ3l1tYisJYlkamchHTw/xLFTv
	gYEXr1PtCr3YLNxeR3UwliFwwynbQ1Sx+f54ej/yqKPMsVi50/pim+yhFUfxLERFmRGmsij79LH4so
	kJekKdXmSPyKlsaQbDzmoqroJx0LS6zqTC+z9z0Aya83UT60TH9k/ltTLmQhLRnbQUzdHIXa7mfPNR
	HwsFC31os6aJ2k3t5DTyTA24vRkIXBlkKpI5FYshqvpTxMlhnMp3frOGKSBhySmeeEe/WChA8vSXb5
	9iwQC4XlVQwyIRcs03VfphL3F+hPN/wQ==

The format of the argument of SD_IO_RW_DIRECT (CMD52) is only described in
a comment, so the MMC core and host drivers like dw_mmc and sunxi-mmc use
bare numbers and shifts for it.

Define macros for the R/W flag, the function number and the register
address, and for the bit RES of the register SDIO_CCCR_ABORT, which resets
the card. The next commit uses them in the driver mtk-sd.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    v2: New patch
    
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code).

 include/linux/mmc/sdio.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/linux/mmc/sdio.h b/include/linux/mmc/sdio.h
index 1ef400f28642e..2eae849fe2fc7 100644
--- a/include/linux/mmc/sdio.h
+++ b/include/linux/mmc/sdio.h
@@ -8,6 +8,8 @@
 #ifndef LINUX_MMC_SDIO_H
 #define LINUX_MMC_SDIO_H
 
+#include <linux/bits.h>
+
 /* SDIO commands                         type  argument     response */
 #define SD_IO_SEND_OP_COND          5 /* bcr  [23:0] OCR         R4  */
 #define SD_IO_RW_DIRECT            52 /* ac   [31:0] See below   R5  */
@@ -22,6 +24,9 @@
  *      [25:9] Register address
  *      [7:0] Data
  */
+#define SD_IO_RW_DIRECT_WRITE		BIT(31)
+#define SD_IO_RW_DIRECT_FUNC		GENMASK(30, 28)
+#define SD_IO_RW_DIRECT_ADDR		GENMASK(25, 9)
 
 /*
  * SD_IO_RW_EXTENDED argument format:
@@ -92,6 +97,8 @@
 
 #define SDIO_CCCR_ABORT		0x06	/* function abort/card reset */
 
+#define  SDIO_CCCR_ABORT_RES	0x08	/* reset the card */
+
 #define SDIO_CCCR_IF		0x07	/* bus interface controls */
 
 #define  SDIO_BUS_WIDTH_MASK	0x03	/* data bus width setting */
-- 
2.56.1

