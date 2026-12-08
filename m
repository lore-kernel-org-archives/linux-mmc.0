Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722961;
	b=cW/ZFXsYgGdSXNk8fTZiWu474HRrx0qi3aVjd8/ky+dqy1s/FbnMk8QqpPsDjcn/yUlo
	 8dt3fHm82q4bbgPZnjUZDrbza3rXZHg2YYMDN3f4WJ23YQ+YTYPmLv0kMBEBZExI0aKRu
	 uy11X4j31360YrdRMpXP95u9a4cmbChWMGHnHw5yQC15ZijatlrGZzrrTas/EENnVqChf
	 XVK4n/2OL0AM5/wlWcxFxxzWXT3VsGlmaa6x/bl2WWxTPVpn5AqGaxnB1TRvGTVc4bGyc
	 7Sl8Ty5V0orYVst1Ma2JZhwn6WMFB2IQ46i6l+w9vffiCYxeqakNauOQ60YQ10qVrxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722961;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tMvjdKnHJEWVSCvoH022AdivgiF4PcX6Bv9u+iJLLuU=;
	b=h6nQlRN0LnK9pmdc83igv+Xon6yPDa+KtRoCLWnMLvpbANlQdxuVaNxEW+eXcpCsfD01
	 bRrWoEuF3DuCriGGOO9TrDGzxaFyZjgajMPMx83QIJe9s2IsO46yMV3rhj3JmwLQwHF07
	 7QEsPuVcvF/nWxozNVAnq04IthihOZ4CsV1mIOt8JzhDMLRXHoUWU2T03gXt/D1QCqQRW
	 paAGOpYpAdGLDnN4MoLlx4cB2a0RR8IseXtujJpyOoiKHd8cEuktEKqn/SlZ+8tnMzzae
	 pHksAQxeJHQ/8BwvHwfds9gRls+XvnX8tqPMF9w7vKFAlXGvWF+iNvr/UKi1EuzUb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGw5vWB7;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38ED5606A31D;
	Tue,  8 Dec 2026 09:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38ED5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jGw5vWB7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tM
	vjdKnHJEWVSCvoH022AdivgiF4PcX6Bv9u+iJLLuU=; b=jGw5vWB7LKqGMr+pBP
	ZvkuB9alpuLhJYsvNqkEW+AvSyWt8I1hLaHZ0zeQUOW0BQUfRsQNwzDotIjR3hYN
	6CH+F41bF1dbIhEucZMCDwJng+BBD+dcAMTVygjBjJ9RZSn4e+OyckGYJF5yFpHj
	aAoFGcmsMVrqEpxWdSN3/XLTo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDnr9_00BdrCtcAMw--.36126S2;
	Tue, 08 Dec 2026 17:42:18 +0800 (CST)
From: GuangFei Luo <luogf2025@163.com>
To: linux-mmc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	GuangFei Luo <luogf2025@163.com>
Subject: [PATCH] mmc: sh_mmcif: fix NULL pointer dereference on mrq->data
Date: Tue,  8 Dec 2026 17:41:56 +0800
Message-Id: <20261208094157.171-1-luogf2025@163.com>
X-Mailer: git-send-email 2.37.3.windows.1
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
X-CM-TRANSID:_____wDnr9_00BdrCtcAMw--.36126S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw4fGw1UKFW7tw18Cr15urg_yoW8ZF4kpF
	W5JrnFkrWDJ3WrK34Uta4rZ3WrAFsFv3yDWr48G34fXr4vgr1jgr4kKayvqFWvkFWrJw1F
	yayrZFy7WrnYyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRdpngUUUUU=
X-CM-SenderInfo: poxrwwisqskqqrwthudrp/xtbC1BoTrGsX0PqTKQAA3d

The rework of the sg_miter handling added stores to mrq->data->bytes_xfered
in two places, but mrq->data is NULL for requests that do not have a data
phase.

sh_mmcif_start_cmd() sets host->wait_for = MMCIF_WAIT_FOR_CMD for every
command request, including the ones without a data phase.  When such a
command times out, sh_mmcif_timeout_work() takes the MMCIF_WAIT_FOR_CMD
arm and then unconditionally executes

	mrq->data->bytes_xfered = 0;

which dereferences a NULL pointer and oops the kernel.  A command timeout
is a routine event on a slow or wedged card, so this is easily reachable.

The same problem exists in sh_mmcif_irqt() for the MMCIF_WAIT_FOR_STOP
state.  sh_mmcif_stop_cmd() is called with mrq->data == NULL, because the
condition guarding the call explicitly allows !data, and the error path
then executes mrq->data->bytes_xfered = 0 as well.

Guard both stores with a NULL check on mrq->data.  The
MMCIF_WAIT_FOR_READ_END and MMCIF_WAIT_FOR_WRITE_END states are only
entered for requests that carry data, so they need no change.

Fixes: d372d206e6e0 ("mmc: sh_mmcif: rework sg_miter handling")
Signed-off-by: GuangFei Luo <luogf2025@163.com>
---
diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
index af7106e..a3463df 100644
--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -1258,7 +1258,8 @@ static irqreturn_t sh_mmcif_irqt(int irq, void *dev_id)
 		break;
 	case MMCIF_WAIT_FOR_STOP:
 		if (host->sd_error) {
-			mrq->data->bytes_xfered = 0;
+			if (mrq->data)
+				mrq->data->bytes_xfered = 0;
 			mrq->stop->error = sh_mmcif_error_manage(host);
 			dev_dbg(dev, "%s(): %d\n", __func__, mrq->stop->error);
 			break;
@@ -1391,7 +1392,8 @@ static void sh_mmcif_timeout_work(struct work_struct *work)
 		BUG();
 	}
 
-	mrq->data->bytes_xfered = 0;
+	if (mrq->data)
+		mrq->data->bytes_xfered = 0;
 	host->state = STATE_IDLE;
 	host->wait_for = MMCIF_WAIT_FOR_REQUEST;
 	host->mrq = NULL;

