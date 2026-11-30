Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004713;
	b=I2u1iCtqenxicBOEz1jogRkXg+/y+M9gv7klI8qemSA/LX+GPBKPSQv146DmPNbyZYvT
	 5dbikzCo8FRuKDIhb0AC0tNn52wIypWHy2mvp1HEovCMsxPOiZ/ok9dU74uUgH51DLnvU
	 H9AqfuHEUSSE58GCIZAk8ILhysfiwmZYkKxSxoi697eviRc1ZpZ0K4m4h5M04wqvsArar
	 RTMD/+v8zHkPCtVl+cwrClf17pt7w1EU69dfwzSdQJjI2pStHyHpt2avTyq+vPntCiAYd
	 +t6CRcXSg9aeUYQRJ/V6qpFymW9dpyXCE6N8RiOec77AF+3paUFa3KCCuAIEXo7oefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aNPrspYmwcnmglbkNngTRoB1A8Xn023TMGY9el2E0FE=;
	b=LGgA1RNOtwHuc1jYL18mhlIRdn4+X6IQzcqDqFJQq1xLich6NZLboFsgHtSGFwClEukR
	 jJgdymUHHBNklTr8AJtmpvis818FLKmnAurhReKMO1zb4z7o7YVoKNrfc350USCANcu6Y
	 378AdNIjhX0KRKt3N6YAUSslZ86QuOZfHvgldveCTIyo9jgM6NAcLdCPLOESAiuWAiHza
	 BMwI0gWvZjXfiIqPu9V2WJ3jNZ+IgbyGDdWszhxjbRwSm4kqPnB5O41Q4E+TZhlbSLY1C
	 xXwYvDDGU4G5BzVevyUnYN3+NXxj8JGqDs7R1vTGPlkN7QT6ezr30DiaUxrHW/uvcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqRKBRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65307606A696
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 02:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUqRKBRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E9A1F0092A;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=aNPrspYmwcnmglbkNngTRoB1A8Xn023TMGY9el2E0FE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DUqRKBRf83bmqkZTvNR/dC0nkQ0LsQ3ZC0T4T10x/rJZ5/Rxhri1+Q9SjuKArN6XS
	 WHk0WCELKkEeyjF2yRrd8pU5DpmgtlsYwoEjsz1OGkZ/zfM55BbsuUyY6yqmAINHo7
	 ZxR44s6ed9Hy2z81uzY7XXh1xG4j6rNmS7dLqksreigb+ZynWsEpUBbfGT1cRH6b0Z
	 y+1T2+zoqTU6wSADhO+mjQZAvwa8jvifjsoK8G7ObUEYqIyv9uL1xVuAe/GBQ4tAsy
	 lfR0exn2P4HCn7M8XUGmjfAuQ77X+kiSVidHy7hsh69tqws7W/573pl8M/pK/rSg5P
	 naQW/+NI1SlLA==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-mmc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fix clock cleanup after enable
 failure
Message-ID: <20261130-calm-formidable-smilodon-8dbf0f@quoll>
References: <179598033743.2.9505410530891651581.pattern-ext-075.9@gmail.com>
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
In-Reply-To: <179598033743.2.9505410530891651581.pattern-ext-075.9@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> An external clock can fail to prepare even after lookup succeeds. For
> example, the RK3399 Firefly uses RK808 CLKOUT2, whose prepare callback can
> fail when updating the PMIC register.
> 
> The simple power sequencer sets clk_enabled even when
> clk_prepare_enable() fails. At power-off, clk_disable_unprepare() then
> tries to release references the sequencer never acquired. This can
> trigger the clock framework's "already disabled" and "already
> unprepared" warnings.
> 
> Set clk_enabled only when clk_prepare_enable() succeeds so that
> power-off releases only clock references acquired by the sequencer.
> 
> Verification covered source inspection,
> an x86-64 build of pwrseq_simple.o with OF and Common Clock Framework
> enabled, git diff --check, and checkpatch.pl. No runtime or hardware
> reproduction was performed.
> 
> Fixes: c13045b1e939 ("mmc: pwrseq_simple: Add optional reference clock support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/mmc/core/pwrseq_simple.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




