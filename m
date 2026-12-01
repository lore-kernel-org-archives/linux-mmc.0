Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106995;
	b=xLJQC/Na8O4300sic+6BSMDlXKlbVQmiBXEV/Qa71k4kEMH3u2ElJP00918r5L00pNlA
	 RaIIJjkRBzJm7srjYsNKX8qccHWbsHGT4Q7N02Hj1dU6fayIsTpzMcFqWTobiGkkoLrkh
	 0bC8YT8rubiOqH4wAg6Yz08R5HXAicX93mdvgWzuufadbkrtF2UqBBQIPJVMlLtI1Jcl5
	 4HpXfWlcAVbG2krQ6kgK0u3RKyGiiiQv672vdiTxriQkEgGp4vG7QC8sFKPO1A213FyR7
	 YTBsxtn+LeHpodX2Rp7IBJLY3xw5tSl49l2m7CDchASS+7CeKkV1O484hJj68TbGjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106995;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mQnPiBNIOywt6OBaKRFUzPeXc+/nfxbgwM9wj/KhgdA=;
	b=JTeCCnxATTuppSC9qaA22LZS/Z6PcIuDLiHmzonRN4z23iu/DHm06ZWghA40v5u3+O9p
	 9qdT/WiQke2DGiqIPoq7gzk4U+319k0bSAIzktvrUZ/Dbmqku7XkwSMyyEigBEhoJVMz4
	 pMfke5nlBOniYiKHGgvf/FHi/ufrHsmlSfwK4YJtt4lelYp9lwXNLVQqnDpWd9KBvDRr8
	 YWV5dGZBJnhp2XFCAZtMu4CR5qK3c15wrr7auViJIebH3Z8x8Ov84fsnha71cnft1XfC7
	 l3krvnk37gIDDdC0EnDb6yd4MRVnXbcUi6KhClxzzUauUsMftO7jb7vfCWl77DJuvIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtBb9xfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78A1606A31A;
	Tue,  1 Dec 2026 06:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtBb9xfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CA31F00893;
	Tue,  1 Dec 2026 06:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796106995;
	bh=mQnPiBNIOywt6OBaKRFUzPeXc+/nfxbgwM9wj/KhgdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JtBb9xfkKRjPPKE6iV7AVEV7okfVbwCESA1e0bFv6f1zAsbW1rBw9LHpATjfm7Br4
	 jw454LjbQyPnDNXW5uxuILH/1u0UshtrSTjt1hwxVLt940b+ih7+03hhsNE7CD7ZEn
	 ZRcXImtcbOThXdh1xhcf2XZGJRVoyXdoxyXME4YdYal0kKz++rReXldcBW20bAziY7
	 42PhfWEl6vxo6YERBYZy77X1foir4uxRvhbfgma+Oujz2NgnAt5nE8wCkN5BmBXg0B
	 IB/o692XySGXAmBVYnztwWnPmcemhdIY5UwjaLMb4hzLA3hLhhALBX/aNUFpqS/FPJ
	 urBeP6dCoEa0w==
Date: Tue, 1 Dec 2026 06:36:32 +0000
From: Yixun Lan <dlan@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Long Wan <long.wan@linux.spacemit.com>,
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 0/7] mmc: spacemit: improve clock and tuning logic
Message-ID: <20261201063632-GKF27669@kernel.org>
References: <20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd@kernel.org>
 <3973e934-df9f-457e-bba5-7dea5f782931@intel.com>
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
In-Reply-To: <3973e934-df9f-457e-bba5-7dea5f782931@intel.com>

Hi Adrian,

On 11:40 Wed 09 Sep     , Adrian Hunter wrote:
> On 02/09/2026 11:04, Yixun Lan wrote:
> > This series includes some bug fixes and improvement to
> > SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> > clock, tuning logic. Most of them are quite independent,
> > but put them together here for people to easy review.
> 
> Please cc the authors and testers of the fixed commits.
Ok

> Also have a look at Sashiko comments:
> 
> 	https://sashiko.dev/#/patchset/20260902-07-k3-sdhci-fix-v1-0-b15c5d0f64fd%40kernel.org
As I've not seen any reply from sashiko to the mailing list or even myself, but
only got above URL link, so I will just send out an new v2 with fixes, then address
issues if there still complaints.

-- 
Yixun Lan (dlan)
