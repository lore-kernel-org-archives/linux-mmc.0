Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478275;
	b=X728Efr6tDmcTW68AVfPDRfxVC59YHTdo6hRXX3aRkWwsSPTsv0NMsWZjzQlEIDv5fy5
	 t3Y/lG3UxRajmeCyKjlz1nW/0+frnbyk2u3p4CnSFAlLwTCwxI3vpxIypwGpBfRGIXzET
	 e5gyKcY9xJWiF1m7x/loMfsa3bzxdLwRo235HXU0+Mzqvv1nxODHrUG+NVp2eegVA+9+s
	 FHGKmlMKUCl/3+EIxYJvyeqo0GyMgP1I7PWxRTxqWGGdtAiyDor+D8QSUOhmeb5m9bv5s
	 AWarU2lAq3kjHpPsE3CrlFZjHhpBjwgA1723XvMnCD0OzjC25OjmxRxoEOG9NFRmwYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478275;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=RERVeDxG05QGdxm52o1kq3fr7Dq/4R67c8rpWz98hO8=;
	b=MfqqkSlZn07bkMQRKy+hKeRvzOdc4L8byorxP0pVWx17NwTLuP1QM0tIIsUItXY2ciPp
	 ocmT2FiSS2bO6sx5/hFArqPQ7xrUQauPbWoIiBQAAzaj63zgygGc2aKVcmS/WHjU9fOkE
	 JI4GoXYqBvVlcJUNjl9+ov7F2oyhs4nr6NqBMWBkRhkxergvRXp7cOfH+KYwhGEZktjYt
	 QBG8evcHon9o9/kun23+STiAgzKb5OP3plLArJE9wddA2LpJh2dtLQTgU+6jubPxLjkkc
	 4u76sY9p+eLYazY+kivpDDF8jVjF04cOqcR2dU7/fZMp5tR/6df/9+n61EOJ45H6G7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=vI+56m6k;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612B3606A335;
	Mon, 28 Dec 2026 17:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612B3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=vI+56m6k
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9B0C8178042;
	Mon, 28 Dec 2026 18:17:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798478266; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=RERVeDxG05QGdxm52o1kq3fr7Dq/4R67c8rpWz98hO8=;
	b=vI+56m6ktegBQbl20M1M/fj0xJOtAxYZkT17DcKrhHui7bfbqmQecy2BQ806leJ7aO01Lf
	afVg76gj4OBGWV+XvqtNWzt9NmJPead1ALlQvASVu1zVtzk+LI9uKhRmldTQgmgeULj2gi
	stUdyVCFi+UEotwFU/WF5T5Czbv9j1eumLeKlJ0mYvwtQKzIwAwt2jIWHR92JauUsVQy13
	msTf2E/kwGbv5bp50jTOXjWmgwBQJ2sp2ninxL1dN683hjtdJx9i4JdRBe6bPNElv1Eu5B
	LuX4/24t0JHUwOBjoPNVqIkTGKnki2yzrgvasOoAG5H15mcbxNzX3beGD5VJVA==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Marc Taylor <marctaylor700@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Mon, 28 Dec 2026 18:17:40 +0100
Message-ID: <20261228171740.1393396-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
References: <20261226014629.440806-1-leow149@lucidmail.xyz> <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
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

Hi Marc,

thanks for the offer! I have withdrawn this patch, though: the problem is
already fixed in the reset core by commit 586a87701101 ("reset: core:
honour optional resets when the GPIO fallback returns -ENOENT"), which is
in v7.4.

If you have time, it would still be good to know whether Wi-Fi probes on
your RG35XX Plus with plain v7.4, without my patch.

Leonard
