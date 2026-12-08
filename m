Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743312;
	b=zbRq2a78PYOdn7BiSbpQmzUMa369MlFpeB51z+DTnEAihet+xwdoDP9Dx1VqYqqYhBJS
	 KIu4BAglhF6wNpeGYIsjWdCjOa8gHFXQGigH62+eTQMSGq9PJE8WI6nnkFt1eHoTqoi4C
	 bcD+t4csP3D80Cdt6xkc+gngZr5P71QrwcrExWi3goT94o726akFabofSE1OrE+8p5Z8M
	 2ZXr7CdKEG/rJKzOw0KkYHz+bw6mHtcpOJ/uXYeG62szXjVZ6H8xqlOugnzqeGRk2iceT
	 RUhGgEv7OwYqb8aeCYki6MCnsElZZ5Tdu76kX1s5MjxYUOP0INP+tqD7NvFtzmq1Fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743312;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=iRGvHTf6Wt8P7+R/020gHkppYUSPYPZFIfMdXRvUFUM=;
	b=zWanPAQiFCb8OJJq0HoClwbopPG8ge7sKVUqCZ6kz8GUk3GMERlpzKeA5GHCsgLU5MTY
	 snnlBnrpABoSSGbIixUmFI6e9bgXBqjXznu5dTuUwblBrO5GmWL0WJLj79AbOh3OSUZCn
	 6N39IgihIVYVjqlLXFBpW4OsdGwhALtgYsmHbYHbrRYtYVDlx6RLEkIoes824KOQrX0e1
	 Vd1vqKN1tlJNUr4U6v922/7sAobwVCojc/BzIYkC0+rpe+rHwU4uK+iKIqGa1rXbkyhgO
	 /Z+UeJbzy75imQ57theec1f07RgkrpzvMAiB8K0dxI4MheaYc256v31E05HimQyNpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lzE9vjFr;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EB7606A338;
	Tue,  8 Dec 2026 15:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EB7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lzE9vjFr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iR
	GvHTf6Wt8P7+R/020gHkppYUSPYPZFIfMdXRvUFUM=; b=lzE9vjFrvXhz7t/FHp
	2/3BTrGp1o35zyVzBxJu+P5LRnpZgci43Glhx197FemMVKE0R8hi4dINpthJQR4V
	ZudJXYWpfHIwD1fCtFr245v8/SCc3y8p6q5BblfvtqaYeUf7DRYHvZei9MSCpIYL
	snCBUV+JfdBMz7LPYaINzJpik=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnT19zIBhr7LkoNA--.55399S2;
	Tue, 08 Dec 2026 23:21:25 +0800 (CST)
From: GuangFei Luo <luogf2025@163.com>
To: linux-mmc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	GuangFei Luo <luogf2025@163.com>
Subject: [PATCH v2] mmc: sh_mmcif: fix NULL pointer dereference on mrq->data
Date: Tue,  8 Dec 2026 23:21:08 +0800
Message-Id: <20261208152108.1636-1-luogf2025@163.com>
X-Mailer: git-send-email 2.37.3.windows.1
In-Reply-To: <20261208094157.171-1-luogf2025@163.com>
References: <20261208094157.171-1-luogf2025@163.com>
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
X-CM-TRANSID:_____wDnT19zIBhr7LkoNA--.55399S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFy8Xr1UXryrXrW5XF43Jrb_yoWktFX_u3
	45JFn7ur1jvrWkWrn2grW3ArW8G3Wqgwn5Wr40g3yruw4rJrW8Aw4v9ws8Z3s3urWUtrZx
	urs5Zr18J3y7AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiQzs7UUUUU==
X-CM-SenderInfo: poxrwwisqskqqrwthudrp/xtbC1BUGn2sYIHU8bwAA3t

sh_mmcif_start_cmd() sets host->wait_for = MMCIF_WAIT_FOR_CMD for every
command, including those without a data phase, so mrq->data is NULL when
such a command times out.  sh_mmcif_timeout_work() then unconditionally
stores to mrq->data->bytes_xfered, dereferencing a NULL pointer.

A command timeout is a routine event on a slow or wedged card, so this is
easily reachable.  Guard the store with a NULL check on mrq->data.

v2: the MMCIF_WAIT_FOR_STOP case in sh_mmcif_irqt() was guarded in v1 as
well, but that state is only reached for CMD18/CMD25, which always carry
data.  Drop that hunk.

Fixes: d372d206e6e0 ("mmc: sh_mmcif: rework sg_miter handling")
Signed-off-by: GuangFei Luo <luogf2025@163.com>

---
diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
index af7106e..58822cb 100644
--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -1391,7 +1391,8 @@ static void sh_mmcif_timeout_work(struct work_struct *work)
 		BUG();
 	}
 
-	mrq->data->bytes_xfered = 0;
+	if (mrq->data)
+		mrq->data->bytes_xfered = 0;
 	host->state = STATE_IDLE;
 	host->wait_for = MMCIF_WAIT_FOR_REQUEST;
 	host->mrq = NULL;

