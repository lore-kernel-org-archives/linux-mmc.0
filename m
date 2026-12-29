Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576268;
	b=JJbdE6b5Qt6V296XgF2AM8F90kCmzWFmdL67fgANT4/dtZ1O0eWz1vw1QtzP6CXDkFlV
	 hJUbAh59msdXs8qejRTEXrLeg3dCFSjeGIo51qLYzhPQYk6zlXuACUX0RDRw6rpAX49Wa
	 AFvx5T3Nusn8sd/3GgGWnbWBsZb/Qtmy9cJa1Uq2BmZkmU7GO02tWVQ/L8B68GhNUmohe
	 xlS5ChctvtDreVZxwNL3uxs/nO1pRcwtnsUxNKZStgvAOH1Bt98jcLSVlyaHP86rup2WI
	 dMVGCrQHmZsGFLPRiYqzi0MrA4z+3G3mjFgF175oJXGq+BOC7ZSs2BXCA2hdekRMwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lo7susDkHZqhNKocPtAE2jbpP219t/7kKWEqlrKochA=;
	b=gWhCupjvlq5cprM6fiJ1naDjILjgXoB5JEN0FIcfFayHzY4C9ufpVWA239RFEObyi8at
	 Vg1GC7yvJ8MgWrICwcHpL2pBqTMhEP+cmPCW4J0TOYEgsxny0PXML3OuGRAWRJCz4wpuw
	 OmSNarVU/8hGC4jevQte2vD7UJFOIwhQfhxQ3Cq1Rw2PH8x8ruf38gZWYEzIMinFx+/km
	 ADMLF1zoYY8IRLHxk8Mew3wjaL4yL80TQSQdtOzO/61MqItex8traquOvrtf34oTt7h02
	 T0ypvnzIu+uQ9nXFVAnV/6Eurn4Hb3+9iyi98kw5M/h1Q60GDsZW8EsCve2eSaGpQuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=edgjX9Se;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7542A606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 20:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7542A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=edgjX9Se
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f712c0186cso38335835ad.3
        for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1798576268; x=1799181068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lo7susDkHZqhNKocPtAE2jbpP219t/7kKWEqlrKochA=;
        b=edgjX9SeKqRXFsFlZ+GffKgwEpkemSeBk6YSCeugeCL0A0NkmTkLeyGTOQPWiptG9W
         C+ly85xmfNlHGGenGefEuAVEIdoO34+hqnPyDnQbIPCDY0wn8hzLvy69CcH25KVFjxpn
         wPddXFcFmnzmOsAOv+fWUPpL4gcQdzFwQgoQmqRj2DohHHUTGtvf+JlFPkMPsibmIm2h
         Pr8UEtohM0XnpkId0UFxhNH3H8vGJL1D+Noq7yF0Jtrk3c//FPAbqUBGfy5tJmD3c0CR
         prtF+TGiXaAHRt1iqhFQYoXU05B5MEmkkmSHvpuTKKCDlYZRviPoxAWQI5TUqXrni0dO
         2EKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576268; x=1799181068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lo7susDkHZqhNKocPtAE2jbpP219t/7kKWEqlrKochA=;
        b=g/KjiyLB1xpNkMOC9ma6tV+kVUhgtIFMsD1p6LQUmZWNZ6BDZKvciy3TH4AOuVoK7v
         kvt6OBPyoqKQQyw0BcRcs95QR+cK21Jf9aT8dYzcZ9mv/JXcpsB9joXpzpNRSGQJPC2N
         5sLYU9JLsajZWg928JisbDNFgKz9GJiv2Xhe6gxpcytFaNdyqkyqgnJTv/ozYmSJu4vZ
         D4OHo55XsGF6TQ9HykBjZgd9H1x6AHvEXPWda7qQy+guwyuFG5rFXhr1qIV4nDvube+g
         jfjKm8DMEKslgXKGzBTvfOkvWOPADo6wWPNNcW57sK1Pf/vIvCTZxMMD2xz6LhrxmGn/
         +dVg==
X-Gm-Message-State: AB4q+uEtM7ASsQrlFJdTVEzGhygpJXiRtXqkeVunFOml69b82LRkQHFA
	gjgmw/hv5kw+1go8FZiq0wHkcx0BHpwuyBS7pXboywOzlrdBEFHSRL9JihOrb1ZlQNJjgU+CvDJ
	L5OCtlm9B
X-Gm-Gg: AZFdTZc/CHABiGNLse8/V2fynPkLm6ESgonfdTnKL78BM1pzrzblPxEzcBoIYXv9Nni
	bz6FBMJ+6cMB9SS2X9f7wIu290VRUfysdzUjeAu+O8Z/0xk6sNZdd7vNQKA+Wh05p1jNIpAXaGH
	8aGx436HUF6dLCFjJndOzp5jaHhAjgAOpL+OpBDeO3R9rxypp2I1V+eI2tyV7I6ObujBn1z/Vii
	ApGDlNRbz5Pw6vHhQ10vpuMGvZd/naZ8ZLuai5JSGFlNrkyvo7F+GvXOzZQLnAd+IqrmqIu3Rg/
	c1Vu6B46TXFf9uLcRocPqb7QmXsCD/J2vrC2i0rFFIfrSJU+wqt54s/xLDmdC4WSEw17n5vpNBC
	lFq9VpDv/LT1NcGLqf7EWBPF2jeSiFGXE/MxQH5rUJT4L3q9/czHn8549Abv61rUPnuMR/zBgdf
	+fef0dePuUGt3TX9b1sG6EM8GPy2wUwkxEdIUC58jGnugmifKxU2CC80PnrVOdaOisYXY6r6oSB
	C9ksCBXNuUyT5kStxtdCVhQtnBPU60tT8zwxe0s4o48LCeEttV3pEBrtIBt74QfN4Www9Tjf4Kf
	WsFbB74AeABRBvgOkCY07bx+1ynB0OsHD80ESsSHw2TuREOVtkCkU6EP46jBX9RiyoboN3XDAb/
	qiC/8OcXI3AjblGwib01RiBCMTZvKAuSEmWpoUlDbuNUAIfR4XlLuCCxq9jJlL118myQ1KOzYHY
	/hvYESeDrLeiwUIRpr7WtuzclD4/apimoh
X-Received: by 2002:a17:902:d587:b0:2f7:7126:4ccd with SMTP id d9443c01a7336-2f77230e507mr183286945ad.58.1798576267629;
        Tue, 29 Dec 2026 12:31:07 -0800 (PST)
Received: from ikotaslabs.com ([240b:11:99c0:1c00:eabf:b8ff:fe73:98e4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm23657239b3a.45.2026.12.29.12.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:31:07 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH 2/2] memstick: mspro_block: reject partial units in scatterlist entries
Date: Wed, 30 Dec 2026 05:30:57 +0900
Message-ID: <20261229203057.2565239-2-ryosuke@ikotaslabs.com>
In-Reply-To: <20261229203057.2565239-1-ryosuke@ikotaslabs.com>
References: <20261229203057.2565239-1-ryosuke@ikotaslabs.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Each long data request transfers one media unit using a single
scatterlist entry. h_mspro_block_transfer_data() divides the entry
length by the unit size to decide when to advance to the next entry.

This discards any trailing bytes. Worse, if the next entry is shorter
than one unit, the driver still builds a full-sized transfer from it.
A read can then overwrite memory beyond the entry and a write can read
past the end.

Check every mapped segment before programming the card. Reject the
whole request if a segment cannot be split into complete units, so a
bad layout cannot result in a partially issued write. Checking only
the total length would miss a unit split across two segments.

Fixes: baf8532a147d ("memstick: initial commit for Sony MemoryStick support")
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
This depends on patch 1 validating the unit as a nonzero power of
two before the alignment check.

With patch 1 alone, a request split across two partial units still
reached the host. With both changes, the driver completed such reads
and writes with BLK_STS_IOERR before notifying the host. Requests
with whole units completed normally.

Tested on Linux 7.3.11, 7.4 and ec4bfec84a86 with a synthetic
Memory Stick host and real blk-mq requests in an x86-64 guest.
No physical media were tested.

Codex helped identify the problem, develop and test the fix, and
draft the patch description. Gemini reviewed the relevant code.

 drivers/memstick/core/mspro_block.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index fdd3c27e82e0..e5787130ba95 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -621,7 +621,7 @@ static int mspro_block_issue_req(struct memstick_dev *card)
 {
 	struct mspro_block_data *msb = memstick_get_drvdata(card);
 	u64 t_off;
-	unsigned int count;
+	unsigned int count, i;
 
 	while (true) {
 		msb->current_page = 0;
@@ -643,6 +643,18 @@ static int mspro_block_issue_req(struct memstick_dev *card)
 			return -EAGAIN;
 		}
 
+		/* Each long data transfer uses one unit from a single segment. */
+		for (i = 0; i < msb->seg_count; i++) {
+			unsigned int len = msb->req_sg[i].length;
+
+			if (len && IS_ALIGNED(len, msb->page_size))
+				continue;
+
+			blk_mq_end_request(msb->block_req, BLK_STS_IOERR);
+			msb->block_req = NULL;
+			return -EAGAIN;
+		}
+
 		t_off = blk_rq_pos(msb->block_req);
 		t_off <<= 9;
 		count = blk_rq_bytes(msb->block_req);
