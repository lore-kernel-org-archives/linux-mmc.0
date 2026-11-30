Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.7.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060796;
	b=Jk7WNFFoJ4D3td3uLxHWIVB8i6XFbP2oiAc6BB3F7S5zinWu3wJQXcV9AG4BCrM/R4m6
	 /YOxnQIbZK/xCqc5g43BNOb/VwEZxpWSJ2UWnKKcrnNePpe6QO/jhqHpF7TCZvDoq1Gu6
	 pA2CcdZunwiqTKpP8tcPlKnzO9lPQxy1iBNsoKQx2eT94PvMTwT56thGDfV53T9cEoV98
	 TpksyFa76gGqRjTHXI1yLztZccD8OXv4Wus09tA1bcbjEr2hrHt2tp+V4XUhUhaM7xX8k
	 08kHrZy/1yhV3BmdumUq3aYucKXTN0f8AD0d7sVFvKMQBNkW/8W26j5oILWou0JIevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060796;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:Feedback-ID:
	 X-SES-Outgoing;
	bh=lsK5ORvX0V2zdGONUyZCr4KXtzl5dQ0ZTk6c7Gdtkpc=;
	b=jE11eZksFn1I9FDfFopCisnqhJtGLeRcNiwBbuhsMGcHRC8oIiV6LVNxF3JoOSRMWdjR
	 Uzhfci5zeb75OMRCVviMczmxbCV5xmHGKwvjRrLd7blLz7XX4ALoUHsBvzpIs6vq9fucO
	 FEfkLTBXkkh7Lo0EPQHMu9ddTuVwhVpS5jrjbVqARwJXJ55v5HgJBfvrQmrOaD6GpAkW6
	 Hcp43KCgRUAo5KDVOiVhnZJ73IesJJ4YV4Ypwg7OpHA0BWGMRjgn6OD9jz6xx1zBSEn6O
	 FbI+ZqGIgIR5+GsisfA3wtGwE+Rnodx4ANcJeuS/ysoOTkahPWNOTbNnzXBd1fJ68Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=merkens.bayern;
	spf=pass smtp.mailfrom=aws.merkens.bayern;
	dkim=pass header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=CW8YWHSI;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=hsBO25ef;
	dkim=fail reason="signature verification failed" header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=dBPKYB8D;
	arc=none smtp.remote-ip=54.240.7.10
Received: from a7-10.smtp-out.eu-west-1.amazonses.com (a7-10.smtp-out.eu-west-1.amazonses.com [54.240.7.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18D3606A320;
	Mon, 30 Nov 2026 17:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=merkens.bayern
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aws.merkens.bayern
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=CW8YWHSI;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=hsBO25ef;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=dBPKYB8D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=sxd6qu4rkiso4oclbuiwl7g3o642yive; d=merkens.bayern; t=1796060794;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=docxgyKwbhdpVTDyc472kAIZDrW66VNSGt0EpRF2fNs=;
	b=CW8YWHSIE4tCGWBSXzCq1V/QwRX9gTqHsTu2frnxu0tp7Z1qLF+K8HN1AN61/pdl
	1zMV3v9TCqZGNpOY96dYrNy6EgTm352UG0wCXRIGllHhWpoOn99cdRB382ZuvyEMEMg
	M+7+JnuUmqV3O4GAL6tk9iOuWlnYM2vdPf/tMabfPyAffcStkZAI4YgYPTgqpy4uWST
	9AiwFD6B2HuJU6PYQ3r8Nl2KCZjfaaKAvvd/gCsTTyDGk+mxz2M28K17R89u10JEvEp
	Y5hqOQwIRjO9wpoeNL6NB/WBycr6uKwsz+DczqBGhAS27MuvoAL06g51nCJdzpi8qEM
	Xudh2yB3RQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796060794;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=docxgyKwbhdpVTDyc472kAIZDrW66VNSGt0EpRF2fNs=;
	b=hsBO25efigAKxze2aN67svIJMeKt4j0Pc3Y10ruLpC/MwmkY8j/AzY8XUPkCBRSr
	C13eDN0ylhxlThcx3/kJSI5Qb47x8or5Ozu6jfOmqozhKJ8wTlUirlg5RrBSiQXAOSa
	u0IEX4lTGgpVW8kN+p1YwR8PbJGmFGzsyditkm38=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796060776; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=lsK5ORvX0V2zdGONUyZCr4KXtzl5dQ0ZTk6c7Gdtkpc=;
	b=dBPKYB8DBJgsbeUPq5Y6NnYPMMvNmBsx/3+w0/dnF+UGif6cHTpWfQ/gO9pAvCmJzEhYZy
	MVp96WlwcX3v9IsKW0VSBnBU8ay+LTv/KxJAFFuAoE+gcFJHHWFF26YeIz++jKxm5Nj6S/
	jL5YxKRpu46zRW/vIdqnipWQ9hU1V+5BTUo6N8WWp6/y/KiPjlkCZP0o5/OYGTahb8dgis
	Y50qYIqXj4KpMg+hAypPR7EYoGcUj281kR7IyClfsaxBb8uVD378RV+1CtWoGp78TZXUuB
	gt1HhSk+4pgGN0XWQgZgvDfo4nmMpH7BluPdHge66nbppymtBEuhCt0BOfacMA==
From: Tobias Merkens <tobias@merkens.bayern>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, 
	Tobias Merkens <tobias@merkens.bayern>
Subject: [PATCH 0/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Mon, 30 Nov 2026 17:46:34 +0000
Message-ID: <010201a22d90cdae-7d210d26-ef8c-4326-b6a3-c1b9db5e53b3-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3
Feedback-ID: ::1.eu-west-1.raSfLfvWg7+BIo8LfVzs8x0+/uPH57bm7LXSV8KYx0U=:AmazonSES
X-SES-Outgoing: 2026.11.30-54.240.7.10

On a NanoPi R2S with a UHS-I SD card, the board hangs after a reboot
until the power is removed. The patch sets power-off-delay-us from
commit 3c6f98b6e64e to 10 ms. The patch description has the symptoms
and the likely cause.

Testing
-------

Board: NanoPi R2S with a 32 GB SanDisk UHS-I card (SD32G), SDR104 at
1.80 V. Kernel: Linux 6.12.113 from OpenWrt with commit 3c6f98b6e64e
backported. I changed the delay at run time through a temporary debugfs
file and set it before every reboot.

  setting     result
  1000 us     hangs (2 of 2 reboots), default of the core
  1400 us     hangs (1 of 1)
  1500 us     3 of 3 reboots succeed
  2000 us     3 of 3 reboots succeed
  10000 us    1 of 1
  100000 us   3 of 3

The shortest setting that worked was 1500 us. The delay is applied with
fsleep(), which sleeps between the setting and twice the setting, so the
exact threshold is not known.

Not tested
----------

 - A mainline kernel.
 - Other SD cards and other R2S boards, because the threshold was
   measured on one card and one board.
 - R2S Plus, which includes rk3328-nanopi-r2s.dtsi and therefore has the delay
   as well.
 - R2C and R2C Plus, which share rk3328-nanopi-r2.dtsi with the R2S. I
   did not change that file.

Tool use
--------

I ran the tests on the board and chose the delay from the results. An AI
assistant (Claude, claude-sonnet-5-5) wrote the devicetree change, the
test images with the temporary debugfs patch, the commit message and this
cover letter. I reviewed all of it.

Tobias Merkens (1):
  arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S

 arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

-- 
2.50.1.windows.1

