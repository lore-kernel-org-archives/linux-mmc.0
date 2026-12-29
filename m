Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576267;
	b=q5GuFIxxvp0nSbyQQ/7Ox3H65MXv8BnTiFPGoMqWI2eWEAvYUM8HFeB8BTCY2IdUFgD3
	 zv9sWTPSSO1thyw9YalX1On/kU2Thumy5VVy2brYI2nBsH735tIfza70a5uheyg4DlhPg
	 jHf8eRFBfD7OGVoxmF4QsM+yAzrTeKM39FkOUF0Feso2kd+t0xeoaNspqUF69gGKH5wU2
	 V0rUODXRlOTl8wNPiA1nsfv6QEDDP8ADj6xa6lpJ9qkhDrDn8DJerdI2D47p0xF4WuESL
	 SV8cQs9+/WDIKYmDTDdq8xwl1i8khfFYP4J4eoj1C3fWvCa1htFxs4Jenybciwb/IpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=Wmcff9UKeQaGoYe9Hf+twn2LvmUQfzZx6JKUH7bUTUM=;
	b=044zbuhDzBEtjimLHigV5qjqeTOpQswZgz2kJFA6AiY8+aUHPnS7bejbh+EEGo6rZDqj
	 LgHJbufDvE/npeuAwUY3iH3XgEnaqkNswGx0w0IidIvW7cC7bnr68P3jSVBlLiK9XjPst
	 md3+PpMwUsDJm92sEarHVjGpXsvN0EkbQVRM5MXpaOm69MvGjStttBm/piDAhns0bOG9u
	 wk404ixgdgtbHRNOXLOGF2eWvHk2iPZxHnIyeHvvU0HCzGPGidHICfriqn2ORF3jfCQpM
	 YiI9MJgqCcWkBNgxY5JzBbAtqMZsWmp0U9o6evwvi4BR6UBc6ZLarQ4YFGHA/zza0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=DCdg0SxO;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D0D606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 20:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=DCdg0SxO
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f156ce1844so3743799b3a.1
        for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1798576266; x=1799181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wmcff9UKeQaGoYe9Hf+twn2LvmUQfzZx6JKUH7bUTUM=;
        b=DCdg0SxOn3OkhFfFx3DIBGNKxO19CS95XVetB5FXTL/4vKEJrJS+CVG0cEBt3vJxF9
         mpc0BljxojH7jWaq8rkbZQWQo7wKdCuWLkQqDO7d87sZrECIX+MGdwz/fiofXsQ11dkG
         8sRiJSaFCln1VKUlsA3eMdH+01UXjU5+tSaQqk33bC+AdJNSnZR8DzPO1SjPxEabKaCv
         /PoADamjfkN9nDhGSAzbMxUJXFH/yfLri2bsHsRj0r+TpcF8/27I0+38pbbtL9PpKh1w
         mv6QU/KHvNI2msv8nexU8HOaM8cDJGeVE85p8cCwceh0yBaFWVJ3QyWE3TS2FdM6xkQZ
         Ge9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576266; x=1799181066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wmcff9UKeQaGoYe9Hf+twn2LvmUQfzZx6JKUH7bUTUM=;
        b=qP1+eK8sfwM5qGNu/qnO2ZFIoupOdrOkDhDl6QBcEvBWhSsUmiKDnRpDpnOGu4jitz
         bdsrV/yd7keuCMuLl5/UZYR3s+PYsz5JWO6nOy2Iyj4vX0++LcqdeZrDpTJlgdWErxgZ
         4s8fKx4HXrgSwywpU4tq8Y2oB8gPVWfEQe4HATpqAbHhVBA/uHx0TGuHTb9OApmPsBXd
         T34y/XUQBeNrkNeCyDh3CwXS8CX29NSLWTM0VK3xEgfgeZXfVg8DOTfc4pr90EHjNz5a
         d3xuYCurDMPhREmZU/lorELbPR3tayj6jNJvf8oKQ40gi0WJt5BNecmarrd8gD55AAVx
         eqHQ==
X-Gm-Message-State: AB4q+uHFzCwyGOaf1c4ApAHfB3r2J31JPIyGZXcjl/rwh3HqoV6Goqas
	GdLxuCPFZIsZcCxwTqwlKyPZUmhMT+Ssw+6mlOLLhn9gCSF0bpVsVX37QGDvoclTp0om
X-Gm-Gg: AZFdTZfcQfVnQWcMMFVeZ2bYCeUjiUl9aNPsxVGTaK3NJ+4uiwEx3KRhTZ8WOIIVxcv
	WHXsuTToXvi5A2nAAo4HcAwS/0OEyp1zDObjrRC2HQluXn6mEur9LHLaKc1iJGeKUPJ4Ko/lxkS
	naWHb+2gnfzrrDyanS6dwDBKoL3wrn4BdrM7Fg4zswQqEJMJiitZNloFzmfm0TGAl1qYT/YB3iY
	d0j44zwqQZjtR+k+8Y7Kjp5mrwIY7Tsk1feO2R9353IXcEjHnqqbw0GHq62j9D7RMRupQp4PTfd
	PD2+nVWKIXOYZoBC0SjYNh8ROi1cUVOcbU8SmtE9v0aRH38a+PJuU130fv0x7YbyL2N8s0tZrHg
	t49bXkYQ/cJFX2wYp8orKWDHAYEOKhd0jg2P7/WXvIqYXrm9Dt6kc+AgFc67Z8uPvE2f23LJIHC
	3X5p2XFiVaFUEYmfiyjUicaFLGasTLi6ICxgMfz8pT2Cr1OII0tAqBhaI4BL2NuHWjiQE5CFxvg
	YCho2pteII0MMmrqT5WVk0IsWGljICfvQQlO2p5gpDW3HVfbyMw6sRqcopN0/wpWGyjGvpL4tHs
	LGBqNkXp3Xy1pYPCcBdpXAwkXqOD3Tq6yNtG3ske8ioz958bi1ohtZ9QKbABsGi5vTr1z/PO21S
	h6i9Ae5ebFJ7VyfMNqerk1nWcA7lT0Pgm9WUDobuam0Do5jFTzgDZ4x1Q71QcVYJvdtxpOxAgBw
	E+geHJjB9y9QGnXXBMyYLFlz1ZZFylde1GYw==
X-Received: by 2002:a05:6a00:99c:b0:8e0:196e:9c98 with SMTP id d2e1a72fcca58-8f274d9d6d5mr19476586b3a.18.1798576266210;
        Tue, 29 Dec 2026 12:31:06 -0800 (PST)
Received: from ikotaslabs.com ([240b:11:99c0:1c00:eabf:b8ff:fe73:98e4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm23657239b3a.45.2026.12.29.12.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:31:05 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH 1/2] memstick: mspro_block: use the media unit size for the request queue
Date: Wed, 30 Dec 2026 05:30:56 +0900
Message-ID: <20261229203057.2565239-1-ryosuke@ikotaslabs.com>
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

mspro_block_init_card() sets page_size to 512 for attribute reads.
mspro_block_init_disk() copies that value into the queue limits before
it reads the actual unit size from the system information attribute.

For cards with larger units, the block layer can then submit requests
shorter than one unit. The driver rounds the transfer count down to
zero when programming the card.

Validate the unit size before publishing it as the logical block size.
In particular, the block layer treats zero as a request for its default
size, but the driver uses the value as a divisor. Keep the segment
limit in bytes based on the maximum number of 512-byte sectors.

Fixes: 9f633ecd4304 ("mspro_block: pass queue_limits to blk_mq_alloc_disk")
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
On x86-64, the queue reported a logical block size of 512 bytes for
all tested units before this change. With the fix, it matched the
media unit for sizes from 512 bytes through 32 KiB. The driver
rejected zero, 256 and 1536 bytes before allocating a disk.

Tested on Linux 7.3.11, 7.4 and ec4bfec84a86 with a synthetic
Memory Stick host and real blk-mq requests in an x86-64 guest.
No physical media were tested.

Codex helped identify the problem, develop and test the fix, and
draft the patch description. Gemini reviewed the relevant code.

 drivers/memstick/core/mspro_block.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/memstick/core/mspro_block.c b/drivers/memstick/core/mspro_block.c
index 7da1ca4c2268..fdd3c27e82e0 100644
--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -1103,10 +1103,9 @@ static int mspro_block_init_disk(struct memstick_dev *card)
 {
 	struct mspro_block_data *msb = memstick_get_drvdata(card);
 	struct queue_limits lim = {
-		.logical_block_size	= msb->page_size,
 		.max_hw_sectors		= MSPRO_BLOCK_MAX_PAGES,
 		.max_segments		= MSPRO_BLOCK_MAX_SEGS,
-		.max_segment_size	= MSPRO_BLOCK_MAX_PAGES * msb->page_size,
+		.max_segment_size	= MSPRO_BLOCK_MAX_PAGES * SECTOR_SIZE,
 	};
 	struct mspro_devinfo *dev_info = NULL;
 	struct mspro_sys_info *sys_info = NULL;
@@ -1131,6 +1130,9 @@ static int mspro_block_init_disk(struct memstick_dev *card)
 	msb->sectors_per_track = be16_to_cpu(dev_info->sectors_per_track);
 
 	msb->page_size = be16_to_cpu(sys_info->unit_size);
+	if (blk_validate_block_size(msb->page_size))
+		return -EINVAL;
+	lim.logical_block_size = msb->page_size;
 
 	mutex_lock(&mspro_block_disk_lock);
 	disk_id = idr_alloc(&mspro_block_disk_idr, card, 0, 256, GFP_KERNEL);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
