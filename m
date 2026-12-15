Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797311433;
	b=DmR/sSa6sbXpMAH5vrE+MOc8c1vUGNAmqNMsGcefhJQOrtdOlP+ICtirhvqYf3qvf9x0
	 OZNmmvsj17+ZFwYZlLfYFs8HdxLF5bztetJTCUoPMhu09PsE2zArZDAqcWhjerc5vu0r7
	 aE9dD7I6I0PBwIiJ/7ze9+Fle5i3bwb2DF/VoB3PxlhT9vHCIGofJhxqCkqH+UXp8mL5e
	 SaBIE+ZMMBVaNLkyGCFRow36ITbioPpnaED/h3V++TnvgHQN9XyakSUKaMX0bdsNwsF7Y
	 x7vk0mHZ1KLIFt0buW0Nxh00ugNRcdXgfk9EfPi0IarG44uZ0LeAsPlpOja+9R5vKBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311433;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V0YM6rYOX8UgOBnR58Fhk6mSsnz5Pvh8OZe1b53P9+A=;
	b=kjDwWwvNNVFpTBX7g0eNk6lzYITp6+QMn65+O9w7S5VtYKQW9lVMuKseYLNouhopx9H/
	 AJ4vrhseKueyLCrbMoDWZgvs0tz1OrCVxPvu2aw0RJjV5JgApiG/YMs0yBNRszXxkHJNI
	 4MMkVepKp6xhLA8zyE16AucVRkzj4N/w1f7Z7oDQMW4ZcwDMttj6V7ZJX6pI+ziRsQips
	 iOtdoYpb9qPXnno+rP7DI8t8KYMLHfau+MHNoSGEE5rqQpVrRbbzPQNo+oU0Bksh6+Iev
	 D3NmzXX8VlQBNj3Rlr0yjSNDtn2HaqfLTjpiCWXm0s47G7n1WCMemfEm6ZssrusDyCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3zIlHVj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9E9606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 05:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3zIlHVj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797311432;
	b=n3PN/d7LvPacdK5aaYaPiqF/WB6PLUQ23Q6TAOhF2EFjgruSzqcEwBlxuXUB9Hamo83t
	 bTQu+5xHWZGAt2p4anharMNVVaBR4p7dsILOwB4x0i9G7XbXn9/q/vZL/+78iGeGzv461
	 LrlAoOX7OH7083nXXY+NjZLSLAjOvuSoI7gGk4ireO3jVt5Kq9as83cFvQ+faPhNoIXts
	 0ZRc7sfm7LxgkLXVCY4bMX/isUm3Ep+lzMKNX3rmdAw6vaeYH4ohzo1DzXGyq53Qvzo31
	 lue5txmIi4VFXZ3Iiuy7ys8348XSjgmI/YRQXEOBDjGTCP15/+m8PISH4MK279rXKEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797311432;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V0YM6rYOX8UgOBnR58Fhk6mSsnz5Pvh8OZe1b53P9+A=;
	b=dkE/W3t8XVCJX1BeUBFVGpf8Ke7P/E3se15hB352npb1IIRp3nlhtjHlk8ROkJDKejv2
	 mGIW828dQfQCFV/SHa/WP3M22s9tgTlbA3ckw99HOgbjEHw2OTb8iBnHR0Md6mB+b9CNJ
	 Eof5Pjjpq4fQG0jiusOMNhr1HK3rulAP/0D7FyyxOK/vnsvXbnBGK/WmKYqxHc+4h0RPf
	 akU6X8W2LIeAmB8V/trC/QhPG4TRUBnXawv/cjANBvFykju8RTQMlRWZFKLxL9aKkIGrB
	 SphQbU4E+ldwze8OILg4WvQXDbOb8PYGJ/LFWI0umuGidM/cz1zNTXYDB3i28L31lxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A7681F01565;
	Tue, 15 Dec 2026 05:10:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311432;
	bh=V0YM6rYOX8UgOBnR58Fhk6mSsnz5Pvh8OZe1b53P9+A=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=J3zIlHVjhu4CEOa7PMxKj4w1qdLNhfBLlqCn/QaM9P7CeXYVixaQFS1CLQ7FYBmWg
	 4DpzUNV5TKsBbfnd3Hmq2zb5RR7IFxUOEMV8+YmRClFEoz1+VB5oAVDcJ5E/rJJWae
	 /camydzKAJbU6aTx2NdnL9MMN+LNoiIK1JPXxxyrcn15l20se0p144hNvv29Y6L0dU
	 3YSYDl1Z4YrsUVBaFKRF9kVrhTHR0Zs7BwPFKn4MN8T6vNCskElQ007s3yUTeoCZuS
	 /XfklM0WhOWYrJMRyN0286MNfICLd2/D6hZH+suFpGhPTPx10fO7tvA/ttsfvBCvVs
	 LDcbySBMQD21Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3D4C53F8E;
	Tue, 15 Dec 2026 05:10:31 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 13:10:32 +0800
Subject: [PATCH] memstick: ms_block: check pages_in_block against the cache
 bitmap size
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
Message-Id: <20261215-ms-block-pages-in-block-v1-1-44e23ee574ee@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMfLIGsC/3WMSw7CMAwFr1J5jaUmUgviKoiF47qt+aRVXBBS1
 buTAFuW8zRvVjBJKgbHaoUkTzWdYga3q4BHioOgdpnB17513jV4Nwy3ia840yCGGn9YH9p+z9m
 groH8npP0+vqUT+cv2yNchJeSK0YgEwyJIo9l+hcuGmzbGzRtUymqAAAA
X-Change-ID: 20261215-ms-block-pages-in-block-086f7c215ad5
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, Alex Dubov <oakad@yahoo.com>, 
 Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797311431; l=1657;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=KrserLVVq1ZeINVzYhuoxXhxecjexMC0g9Jav1RLoR0=;
 b=zHfxt6658LxMkKQg/32u6Ygz1YFIQafB9B9K5OO6GtettFGm/6tuDIsYMjcS30SUBu6m8heWK
 lUKt97J/LRUCclM/qFTTdXdzGLFIZujLXfgPTq9U1W0W5X0aiSJjBgJ
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

The write cache keeps one bit per page in valid_cache_bitmap, a single
unsigned long. pages_in_block comes from the card boot page, and
msb_init_card() does not check it against BITS_PER_LONG. For a card with
more pages per block, bitmap_zero() in msb_cache_discard() writes past
the field at probe time.

Reject such a card. Real cards have 16 or 32 pages per block.

Noticed during an LLM-assisted review of msb_init_card(). Reproduced in
a userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/memstick/core/ms_block.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index 5cc57a3eb870..334cc9e5577b 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1748,6 +1748,11 @@ static int msb_init_card(struct memstick_dev *card)
 		return -EINVAL;
 	}
 
+	if (msb->pages_in_block > BITS_PER_LONG) {
+		pr_err("Too many pages per block: %d\n", msb->pages_in_block);
+		return -EINVAL;
+	}
+
 	msb->block_buffer = kzalloc(msb->block_size, GFP_KERNEL);
 	if (!msb->block_buffer)
 		return -ENOMEM;

---
base-commit: 2923819d61f8c81e924bf3ed73a5a136a5df5e22
change-id: 20261215-ms-block-pages-in-block-086f7c215ad5

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


