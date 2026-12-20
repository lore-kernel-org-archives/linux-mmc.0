Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789383;
	b=XGmvmlbeUlR3gHaIyWnlUo0aVF3d8//QkZDClFgT5Ub4BBvJ7LN9E7PCeSd3BnbA7pVN
	 orZcZV/YqmXKojjisAKMU/jdob5YCft52BFqmQI1aR1uYxnrYX8Os6fAuVwCCu4ph8Gyl
	 OgivG/nZUMjgx1oVlOOw9ox9zpF2a/7kEmSDlOlyc0R01K1sXTLlJNaErfW+t14+LiLR3
	 1Ze2m59iUOtyhp7U5UkMSYOQ74ipxuDhDE31UuY+i/sxriyRoHs86yS1qWl1kFYa2//Jf
	 FDWRAIq1poI2n6LF//XOo0D6vXGAHJJxISpQnTZY7CTwcZ8oPPTuYKmFP1XxIkhQ2lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pUlsTSiVaY+oVjbkKxYhlarvK9iX9T2NcEzq6twe94Q=;
	b=KHtp0/e2ftefTSd5IEfcYHWlKqVu4F1DyoPjz5d1Ys9Cjcgx2KbHBDrfEfRWOMFDirXW
	 p49Y3j62AM9y0M8vEr6ImQ5BILlX2guGzAOJmK8aTUoMsR99zlcVWXV10+7tZrwk+VwRk
	 I0ZS4aa3h2YoEnf8of5QGvX7khpgQP7ak8n+f5UOSx3nbf+FX+B5Cr3zmaiUN/hR2wHzj
	 xnDEg1K3G4u8eM4fAWAKrUGLuifVbECQKH/jyE3Yp3TlLOqUrV5xTwWjnn+/lw/nwgLWF
	 VBHfsqlUz2h57eKQpwRbqpPHeDxenA4phen5QkgAe93GUcaXzRHvqCah2qbC4HZLqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGwUBXu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEE0606A31A;
	Sun, 20 Dec 2026 17:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGwUBXu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6FE1F000D9;
	Sun, 20 Dec 2026 17:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789382;
	bh=pUlsTSiVaY+oVjbkKxYhlarvK9iX9T2NcEzq6twe94Q=;
	h=From:To:Cc:Subject:Date;
	b=cGwUBXu6BMjY8UjvPPJUew0ErOAFS2ujEPZ2+ojt4+o/y1zhr20mRr30BSRXFfks5
	 XS9axQavr2ktweJbpgOXZXsy0Oc5NOBSJpZVZjs+tHz4Uc1Dkaq6Dob9qEdoddC6Jt
	 /5h0A9HeWYq7RwxujaXrzkcWUcitHwjxXqBIIvEaGw1N/NHGdaw19V8soF9knB4F08
	 X2BO8UwguWsp8qEsE4QaiBnfDDXkSFCKDu/2yinjoJx4yUbaV398umCAH9nexFP3JY
	 HZ99elMvwsHx88Xs1tUgN7fBp/9ImITKl6iC2Rm14RzzhHzCBXxeHp+UKikoFBIHAc
	 InufLcpuwIqdg==
From: Sasha Levin <sashal@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Robert Jarzmik <robert.jarzmik@free.fr>,
	Daniel Mack <daniel@zonque.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-mmc@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] mmc: pxamci: do not complete the request from the DMA callback
Date: Sun, 20 Dec 2026 12:56:20 -0500
Message-ID: <20261220175620.3713638-1-sashal@kernel.org>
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

On PXA boards, SD/MMC and SDIO writes under interrupt load can make
lockdep report recursive locking on host->lock, hang the MMC host on a
PREEMPT_RT kernel, or complete a request while it is still in progress.
A tx DMA callback that runs late can find the next request's DMA in
progress; it then calls pxamci_data_done() with host->lock held, which
takes it again in pxamci_disable_irq().

Only mark the data with -EIO in the callback and leave completing the
request to the controller interrupt.

Found with slockdep.

Fixes: 6464b7140951 ("mmc: pxamci: switch over to dmaengine use")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Based on mmc.git next (7cc687aec9c3); does not depend on any other patch.
Also applies as is to mainline (1e61db4fe7c3) and to next-20261218.

Build-tested only (arm clang, pxa_defconfig plus MACH_PXA27X_DT, with
lockdep and with PREEMPT_RT); current QEMU no longer has PXA machines.

The branch does run on real hardware: in 2017 Petr Cvek reported
"mmc0: DMA error on tx channel" on a PXA272 under interrupt load, with
the late callback seeing the next write's cookie still in progress, and
Robert Jarzmik suggested then to drop the pxamci_data_done() call from
pxamci_dma_irq(), which is what this does. Unlike the January 2026 patch
that dropped host->lock before that call, it leaves completion to
pxamci_irq() alone, so the two cannot both finish the same request.

 drivers/mmc/host/pxamci.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mmc/host/pxamci.c b/drivers/mmc/host/pxamci.c
index 2d94844b7c762..cf860688c46c8 100644
--- a/drivers/mmc/host/pxamci.c
+++ b/drivers/mmc/host/pxamci.c
@@ -549,7 +549,6 @@ static void pxamci_dma_irq(void *param)
 		pr_err("%s: DMA error on %s channel\n", mmc_hostname(host->mmc),
 			host->data->flags & MMC_DATA_READ ? "rx" : "tx");
 		host->data->error = -EIO;
-		pxamci_data_done(host, 0);
 	}
 
 out_unlock:
-- 
2.53.0

