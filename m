Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764677;
	b=aS5zy2sTl/gAtjISobhRA/7M+HqoqP5EbV7LHK+Yn4YAHOqbdOEDq26v3/n+MjSNuoV9
	 8LFNtEJrC1YwEUFEl/Huxtl4ChvFoHE+jL0b2gr9BULJ2VFLj+VxKLcz7JHaqc1i96L5A
	 HOQMLRuZGuaGqcjt/cFl9xBFAW3+PKJzBRRCqBXpvxc1viQsD2UtUNnAUvPTjgBlHbXFS
	 YFXsYmSGeisq3gC7OSpN5GLnlOjQgCdQlnbP24UWwp8qMdD41R4LHGPSmIqKQW1vW4xPf
	 3dZViL+JZTSdoTfp0Z9II2xKyCu1Z7F4WWduBOC+1UNRVin21hfxnYyd/V3JACsPMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764677;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=lRwlYCy9iZfAaH8PqJ+MOoGHI/XZaSUlFO3I8hG2QFs=;
	b=tlat8M43ZeCAQFHS6Maig7EdlHyb/nmtHPc6zYjuS2JxlPTTI63yMHPdg9bk3OENxZc1
	 jgM9BzX9glOeGHDOsyWKyJ83iVviEwB44dA+wzCrhH05pyf4R8UlDdAh6qQwDm+aMzlab
	 zOQMlFUwHc5rIDMXgllmQOjju1Mm+I3D0sQ43MVQJXUv17PKxRtw6BnS8mTTxBcAxq1Ur
	 L7CAessnQ7jMOTI1x3XXbUbtr+ujoe5m/aU/VUM8ylyvyYIywa/le7Spwb/wZrOgK1TDL
	 vorsM8VhuaA3Igkb1hVqyhUKOKa9JUPt1botBjpzakUzphCqXFzIhC8V8hpL/eydC5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AQDN2+2+;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78E0606A686;
	Fri,  1 Jan 2027 00:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C78E0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AQDN2+2+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 56AF3177FA5;
	Fri, 01 Jan 2027 01:51:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798764668; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=lRwlYCy9iZfAaH8PqJ+MOoGHI/XZaSUlFO3I8hG2QFs=;
	b=AQDN2+2+b+7TS+cv0VfHw5kv4RA8uFvYVYTp4/Pi4cVP2Ynef0hs+IvIJhKQo6l1Qwv3s1
	m1Bd/1hrUs1Ob7b4ytcmA4kXaaLN4M5+wZc+u3+JRvIoBO/A/QVmvkSG8d3dSnQcPVAL0P
	IsJ7GaHiomVc8zgQt9buoyHvzfdiorbqG+DYehRba2N2Z3VE18fW8Ys2G2PCjnG73Uu6IX
	ZtO/nkiXGSAJz6viYc8Wtl3EDRQ/82lP9Wh5s5kS2yTmhPhVSa5UYKMRMo6DtBLV5Uscfp
	DF+7sovsBTG7i95/rQIGa/t/zv1Cd6P4qBg9AEiPrYR64KtIyeee/zqkSwJ8SQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Marc Taylor <marctaylor700@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Fri,  1 Jan 2027 01:51:04 +0100
Message-ID: <20270101005104.2984094-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
References: <20261226014629.440806-1-leow149@lucidmail.xyz> <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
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

Thanks for testing this. So the fix in the reset core (586a87701101) is
enough on real hardware too, and nothing more is needed here.

Happy New Year!

Leonard
