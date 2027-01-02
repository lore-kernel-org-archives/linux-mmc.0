Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880431;
	b=X4DrjxvgyQKHpufYO0C4M5THYJRe37OxD4vXyDzoCP49kbQNulPEJKVOOjRsgGhPZMmE
	 3XpapEaXM78l3Ad/PFPlqzWq2agyCO4sUxwxOlFJRwq9Yfy36Ryyowb9/xCMeA+Z0y6Kp
	 YtAc4Wx2ysquAaMF4YA46gJQkCUXbTWR2ifbYWdbg9Y5fY7prv6F+FFIUq/B/PIOUVrWC
	 q/+PSbw/r5BmCHhpXfLsWa+3F5kesZdccQSrRzFncVUmFyRHCco4p/PCQYhm2fucMavTQ
	 q3MtAK02JbwDWjlQdDxwz6LL/tWdV4YILJfaySW/ZHKjpq1g23BZVFyRX9vxteiR0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880431;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Uvet4GcYfMGsxYXUjU52ufMg9D7pmzCdMfP8cW/b2Bg=;
	b=n4+To70eaJbuCZqq7reYNARsRfgN6hCO8/3KqNjCqwUGrrCWen3K8eJmyhPt2iPoVklh
	 vEAk3RhJbDqeU1iDueMiZgGVplM5IYZjx4kIQokWCovrvi93KQtTMZa8hlKLUHHwAbrah
	 77ckTZ86nRnk2mFhFbjH7ABhUVLAPNuX/1F0BEh2WO+ycmH53ek2/+V6r3ObjM2pxXH5q
	 exTEkKUxn4+auxV7Vnv5SEG58omDNubYhwMqRu7IfsY6IWC8rLLl7HFqpcMP2d0yYJ+uq
	 +K4H+j21MnLLEwYXy+BJcK4+pXZP370CxUwVJFCnks0EkGm2oFbGO9eQPbvU5P7fo9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOemDD0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D00606A684;
	Sat,  2 Jan 2027 09:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOemDD0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306151F000C4;
	Sat,  2 Jan 2027 09:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880431;
	bh=Uvet4GcYfMGsxYXUjU52ufMg9D7pmzCdMfP8cW/b2Bg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZOemDD0AL3+V9i0pjnAP87c2QfYrsWVtRf26fOuqnvOK9zxWEHYIIZLllMBii9Mcv
	 bp/dPrD9+z66aIHV2rO6Lu1Nr5BMyxoI5e3TOMNwjg8ClvIVwoaQHY3ypIpiVdlXIg
	 dHVO8g5nFPqjSxAkOjToOg1wV7lN0USxV79WRA0ZBGrDMJhOkXkjYw2gmKOGoua5lt
	 xECruKn7l1fH/nujLQkBtw6SBMqPIKQXjzYPTjFTHXdrBBI/WMBb0z1MOPqeHGDvE/
	 +dbsgwT/hhtNNJh9j/HwULtCwWYiMuCctLABfZt+Nqyr8D49mOQXaIU8WTuFTOYTOU
	 pDVujTXoV0qqA==
Date: Sat, 2 Jan 2027 10:00:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Sachin Gupta <quic_sachgupt@quicinc.com>, 
	Ram Prakash Gupta <quic_rampraka@quicinc.com>
Subject: Re: [PATCH v8 1/4] dt-bindings: mmc: Add dll-presets values for
 HS400 and HS200 modes
Message-ID: <20270102-sassy-vengeful-cicada-cc6c37@quoll>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
 <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-sdhci_dll_presets-v8-1-e74ed06bbc97@oss.qualcomm.com>

On Thu, Dec 31, 2026 at 06:05:08PM +0530, Monish Chunara wrote:
> Document the 'dll-presets' property for MMC device tree bindings.
> The 'dll-presets' property defines the DLL configurations for HS400
> and HS200 modes.
> 
> QC SoCs can have 0 to 4 SDHCI instances, and each one may need

Qualcomm?

> different tuning.

As v7 has shown, not really true.

Sorry, but review from v7 stays - I see no need for this property. I
gave you already easy way to prove that is needed, so you had plenty of
time to do that. No point in sending the same, you will just get
annoyed:

NAK

Best regards,
Krzysztof

