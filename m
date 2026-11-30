Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.7.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060784;
	b=CwlXdlbxq/Vxe/tmjqi9TdImpaF9BKfYtxx7KkilmEnG4KX5FPYmWMTGHW6/B0GtooiK
	 835CqsaORKOcCXMMp7FFCaDLOgsS7yDhBR6ipPWFYII6hFui8DSb+wiWEerjoo47KKXzW
	 r+5vNq6WdLpW+ky0Y5IFbEbcZQDh/hH54vAdf/8BZa6ViV93eE+EIeEm5E9ONvQ+gr1/O
	 CYbkIh1sOpVXzk+OTkrm1Lp+AtxVtU0zHxWsVIOky4KYZr4q6zi/ipTtaSyw+Qlalui08
	 wycmJ5MrZCxE6OwaFJXLQNzLe3iLqUD8FBfUUxYnDRR/EMfFWyIQ44ENyBD32VoesEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060784;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:Feedback-ID:
	 X-SES-Outgoing;
	bh=0QbUq0tBCq7UcyocA51D7sWhlC709WwF5cLICjiXAG0=;
	b=pmlTuzMDJNOs/ft43z+zMfhUR0iLKthC56PloGmkd6wb4pKu4vb2mT8z0M9MiE7vaDHN
	 Sy6IWzWMKPoPTQg93MmoMwhyxmosLCVGS92v39EUO8NarmAtGOC75wY6zLAy3GX0dZIFS
	 VqtdHTzMo3FWYHIzcHoDo7l2voJII9TGfTaTbEaHJzRaWso2VAceD4Qez9puuv8Tm3b23
	 Z7A/ijYNRmNxjo0f4AGVHhYeo1cfGQOhvsQXAls3OnaQ8zsZLbaZopV9iD0rThVg8J1lI
	 YoGmK9eXCnxROmITz9XxTwP11jJAW8JS1bDCOJc1dtS+V1V3xHDTGkCvhR9N3/NSh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=merkens.bayern;
	spf=pass smtp.mailfrom=aws.merkens.bayern;
	dkim=pass header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=4cFSAgSm;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=yw2gMbsw;
	dkim=fail reason="signature verification failed" header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=TGMbPyse;
	arc=none smtp.remote-ip=54.240.7.20
Received: from a7-20.smtp-out.eu-west-1.amazonses.com (a7-20.smtp-out.eu-west-1.amazonses.com [54.240.7.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6AE606A32C;
	Mon, 30 Nov 2026 17:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=merkens.bayern
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aws.merkens.bayern
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=sxd6qu4rkiso4oclbuiwl7g3o642yive header.b=4cFSAgSm;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=shh3fegwg5fppqsuzphvschd53n6ihuv header.b=yw2gMbsw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=TGMbPyse
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=sxd6qu4rkiso4oclbuiwl7g3o642yive; d=merkens.bayern; t=1796060780;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kbMUvsFTS4UY7oONLeTr9OX8Wl0LkxnU+QT8qS6yqrA=;
	b=4cFSAgSmk4iImudNQZTdXdUTvaGQWQprB6mONrdlN34lAF/gkfMlbdejHvqJBA6l
	UwM/IGd2+qNVqXQwGpvcuPAi5bin0T8Ho3iXBOrgPGW0N9yPOmwuFwnV2xueOXO2qEy
	n5qB27omVAwkMvJL9gxSjoYsJEgW+QpzI1YsHpdZcWk3jHAC+F46h9G/9jeEubs29LH
	l0Zq1Z2bFGpEHeO2kCGIqdsBROc1qkRaU+QOjRMZEgVNjDN8qYqxY9apvC3X4GmtabF
	JYRmvQ1LSkeyg8YijXIFAkQDhulrp0z8EFhkQREsxO205aWwFVuaDsOydBXN+cNBImw
	8OCY2awNVw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=shh3fegwg5fppqsuzphvschd53n6ihuv; d=amazonses.com; t=1796060780;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=kbMUvsFTS4UY7oONLeTr9OX8Wl0LkxnU+QT8qS6yqrA=;
	b=yw2gMbswPNT8ZJn+L5943sQhO+UlGGySy1npUu8JLSi3kC/+CtxHoN04denwzN8Q
	xm/FuSTd6T5OZIOd2KzjYk9kna8QuRJfRXVJz+NXfikmkMRdSlm0ZmgM5sV8gUlXIMK
	ljNAFThEamdk4ZfEKb1KMkEiU1yegI29CbE/4to0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796060779; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=0QbUq0tBCq7UcyocA51D7sWhlC709WwF5cLICjiXAG0=;
	b=TGMbPyser/jd4IadpDoYWljgsspV8vkMkBsmayqYCTj8ChqQkjXjD8i5dtc1f1/9NO8meN
	LYG4eN23zI2KJ1NbKbeOZyVpK8tI0yTLGhD5nVNM5UmeTEPRAg348pbb0BLDQ3CoUw1opE
	3hJ7oqFUWivVH/Y8ilFfgzUbGuqxe8SL7S3p9TkM/eUc7Jn2bBXxo943566UarJCaZrbEV
	aKAJEZsZyjqii4Wc7rnmyyONbVbQI/QYCwl3MeDCwrrTo7Qd1ddHuPgzWgJtLlYR38ErUZ
	jkUqY49Qi2AyAkOhkRCgaWjfVa2DqmAevwWxuvQ02W7mf1+dStYUK8JHxrdfuw==
From: Tobias Merkens <tobias@merkens.bayern>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org, 
	Tobias Merkens <tobias@merkens.bayern>
Subject: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Mon, 30 Nov 2026 17:46:20 +0000
Message-ID: <010201a22d909746-21eeb94f-7a0a-408b-8c55-24572d7a64ea-000000@eu-west-1.amazonses.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130174550.2304-1-tobias@merkens.bayern>
References: <20261130174550.2304-1-tobias@merkens.bayern>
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
X-SES-Outgoing: 2026.11.30-54.240.7.20

On a NanoPi R2S with a UHS-I SD card in SDR104 mode, the board hangs
after a reboot until the power is removed. After the reboot only the SYS
LED lights up, and the board does not answer on the network.

The cause is not confirmed, but the likely explanation is that the card
is still in 1.8V signalling when the SoC is reset. The boot ROM and
U-Boot then cannot read the card, because they communicate with it at
3.3V.

Commit 3c6f98b6e64e ("mmc: core: Add power-off-delay-us support") makes
the delay after switching off the card supply configurable, and its
default is 1 ms. Set the delay to 10 ms so that the card has time to
discharge before the SoC is reset. This keeps the UHS modes of the card
enabled.

On one board with one card, every reboot hangs with the default delay,
but every tested reboot succeeds with a delay of 1.5 ms or longer. The
10 ms is about seven times the shortest setting that worked.

The devicetree change and this changelog were written with an AI
assistant (Claude, claude-sonnet-5-5). The submitter reviewed both.

Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
---
 arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
index 308e526..cc53a3f 100644
--- a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
@@ -27,3 +27,7 @@
 		};
 	};
 };
+
+&sdmmc {
+	power-off-delay-us = <10000>;
+};
-- 
2.50.1.windows.1

