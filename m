Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.76.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456610;
	b=YDFGY5oAejzZXKdQYz2YtPTwLM7RrD4BqCYulJ8kSXpo2TWaaQF4F5nin00DqAYD9iGa
	 WEGdOugLiRL0bEGx2L3r0Wi3OmRVFBlyWe1wh/qVRRf5w+KPxbwpCQvxc3RTOwsSwrwme
	 HUE1xjZKHjhU8ARhulwa+vAwxyOfbZ98eIgcY7EP5+dSHV/bpHY9bSn3/rgyTK/cy8mwC
	 KpBHve2FIKIxfB9YbN3K9n1gdp9KglLFJtp85ExtrqVZH633jzHvBrMq2Hy3EMqrpJuJ/
	 jyI3RNOT0H0tC2ZKJTK71/XkKxwp/r2aC2+8f/p4CWRQL8+Pgteej49I+ir1TJ8IuhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456610;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=JRzQuXd6gjhaQn3YnzOL53gzaMLunQvjAM+n9U1IYa0=;
	b=GlYwM1S7QZJD1H6PpeSKeqOaXk/lXfEEeFj2k9z1I7IRQVNAu/ww7OH5XfIvegpfoj+W
	 mAK+HFCraXUtOyuFRIaqUmQKnFq2VwdB95q/K6ym6a0D7bPlq8u/OT4WT4/uf48dACEgq
	 6/7Lyu2WG8fg7kySgu5tV0Sgxd24AtrU+fw0D4bulGHjRkh/zjX5Qh3YRJpEh8cjitUYb
	 L3XNLkMDi3MRu4dD1hRzXVWGHDRC0RXm8CS3KVft5CaHIneQ86nRH1B8oE/HMPN/Jj51i
	 wyTC5K0nbAqDCzPoPl8dJPWeH0y2LD1qqcP5CiKeB4H7+qT0neJ4m0X/uAcN3M6oiLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fgO2bO05;
	arc=none smtp.remote-ip=57.103.76.183
Received: from outbound.st.icloud.com (st-2006b-snip4-2.eps.apple.com [57.103.76.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA24606A31F
	for <linux-mmc@vger.kernel.org>; Mon, 28 Dec 2026 11:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fgO2bO05
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-6 (Postfix) with ESMTPS id DEC9F18001B6;
	Mon, 28 Dec 2026 11:16:46 +0000 (UTC)
X-ICL-RepId: 01a2bc5e-006e-7a10-9657-973ae8d1312e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798456609; x=1829992609; bh=JRzQuXd6gjhaQn3YnzOL53gzaMLunQvjAM+n9U1IYa0=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=fgO2bO05j6RzL0g19h3a0WjIeL84czP8TPXLqrqFao9hcUL+pnNLdAPdMj/V4xXESIWfKoQzNWiajMvTj/VCQMycTlGjl1Tmo/iNZcrde1h964K2wEaKWIWrZsrr6T5soTsQaTXHrNPi8gTSXMcBae2KjP6FrW7ocgGqQe9FsLfV5F4z06QlWHwf5+/FT2vyduDuYKvO67ymbGF3lqQ/+AOphrRHx7vS4Ztfu/tT4TYyzhHbxU68BIhO9Ov/6W15fFT4PGRUozwn/49BS03wdc6P0hWAVOaAwj4QArAP6cB7cgIASAGdQP9/WUeiXuY1UTdNpMl+HPq9ctC785X0LQ==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-6 (Postfix) with ESMTPSA id DBE1F1800183;
	Mon, 28 Dec 2026 11:16:44 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: bvanassche@acm.org
Cc: ulfh@kernel.org,
	linux-mmc@vger.kernel.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: Re: [PATCH v2 2/2] mmc: core: Don't shut down a card that is being removed
Date: Mon, 28 Dec 2026 14:16:23 +0300
Message-ID: <20261228111623.486786-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <04773e5e-9610-42ad-b06b-67f42f1b0536@acm.org>
References: <20261227210328.774104-1-paris.oss@icloud.com> <20261227210328.774104-3-paris.oss@icloud.com> <04773e5e-9610-42ad-b06b-67f42f1b0536@acm.org>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: QO8kVOEWar_h0dHlD6AvIZi_mfEDUcYt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MyBTYWx0ZWRfXzKceTpEl2//v
 CczJ0zzGvoXCSDmI7cj9UydNMBj57q4r7ywwak9svnkX6W11nswVa9iIXTEmxLhSVCQgiFDVFaC
 8zL/9CXpi2JsQBTnlMJD8JJ6hDDtSRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MyBTYWx0ZWRfXywW/N708VsAG
 E8Eg8Sks2mIQyp6DCPdRsTf8jVmW2tNLB0SxCPF74yzM3vJsVizZm+hO3ItFplhBWPv4ABoa+JE
 r2dDgBn5nqG8YKse+TMroDCgP+1IevXOC+dvD1IS++zoajLS12XVvdSJuvFlRqnq/I/3at2wyIm
 wrQamVD9P+PqfhZZFUP6h+iJ+/MTFCJ4lMqffw6lXlXAU/rcdzIWUgNJxrB2SawhJStbFwlUDuR
 zHRj8x1YoskyE7KnKdhfUMOgTBD/rvlqpvDKBgCoKfR8WaQYTlHWVyOD8HamUH1efqOIJcO2g7V
 UdT3QD7ELZ8BBOMUPkrr+U/MdOuA3RIWZJgz4DPaStxDNW4ZYntnH4gI7W5aqE=
X-Authority-Info-Out: v=2.4 cv=IOGXmQvG c=1 sm=1 tr=0 ts=6b32451f
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=PzO6kgHvDVgH5d8B:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=Da-wPGOzCPo0rgK0bsWi:22
 a=EZuVbDtorrq5C5K2_gMA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: QO8kVOEWar_h0dHlD6AvIZi_mfEDUcYt
X-JNJ: AAAAAAABAonTqOymBQwN8H6IIji4KVgEHLKqSyBFQvr+1tmMnfjLhG2eRwn3NWJpacQbUg
 vq2ZIVYXiOfpunaDU2PSfN1O/YoxWHcZsrA6lffmIruSBHfuUZjiLmm95HGIeOCWwQL9g7
 PJhUYJGPz+PbC/V9upe16hvVXuqhBNf49p/VRKUa/HYMe282ZKDdfp+AGaRcfVkLBW8mSE
 2wtxtWtMRUnll1wFtqa7EoKmfCI5O9FhgSGik7fNL9JCD7Ho0h1unBKn7QtLeQCGcN47Yo
 l/sk+Lq9IbFM0QJgdQFMgUleazbbjc6MZbyX6Z9HfN0krbYZjNCdSqJLe29RCHWMmUMhW7
 EemY8UZl7z7HSBglTPEXxmVVy1MHTAhbTttRlHV8aiR9Q2WstZNsqsg+hh7Mq/+FzFOoOa
 bLiDam4CFtNJ2l4q3i3FMMpbQKaCJPTmXQY2+acMUMC1SGauJAFzkjlcoMiQmmTJuHunU4
 lfQsEDYMZU73Z6roO8dOQYZRTwmzPwWucMytKCjVmbHtK2Sq+4Wh7FEM/h35c5pUHd6PPY
 BiWMhTCTNLeurrFv0DipYGx82w8Y9pUjXprOU8suOwE3nbU9z5Mi+jDQ80Ot6b6itYiv2/
 LXf7TTpkxUSQFQSqt0H5DY0lZCuwNuQTi+yPPd7uQb308VdN2QMEidcw8qwWXfVaoybj8y
 g7pADeGaOClddQhxc+FHFLgDhm4kmJa1mGV5Vn+uw4vLULa3O4e61K4mSs8hHH+HJmBASI
 xtfRp9ZB6CX8S92m8yohhR64dRpK24aLlfT+monYxBCqrosD6b8ANsdFnHrFq4grIx24Hc
 zoVVACxl+CL15bsqdvdjpL+I0S9VA3rINpIXcHFNth2Uw2tqX95Sx3UbApgHlct0rJTKFf
 ZVpmrDGUcbcAhT3/NGV1PsJKP9wnCcpSLO2oatmVYfnZWwKBsXy9N5oJXJVrkSJQ8Atjp+
 k+Xdla4Ao3HeXGuYybJB6yD7rJJhdnkuqpUEM4QtU8w00lmed0sJlE0Ox2AZ+1PBRlRgCM
 UGQQ9rI64Wrr3ztiNhMelj+ntU231sVWOL3uwFJ1gwIlGmu0xSiBNghXIcLeS18VafsMms
 uMOxAazzBoe9NqleYNXeFW2tyAkCwVBQjGbbZcdPikHJohWK7T4+282s/znzQbWlKsg7sT
 c7aDaGe5o2ff17eenRs9wKCBjVu9dTkWkrt7lpsbpTYlEUxfKYG+oVp05K6LS/hmNwk6YL
 pmYkyz0K/40ETgvcnKRvzhi1ImWTFh+BI19L7PjgCT4hckwyq+nCM1w=

On Sun, Dec 27, 2026 at 21:22:32 +0000, Bart Van Assche wrote:
> Using a dedicated bool in struct mmc_card (e.g. removing = true)
> read and written only under device_lock(&card->dev) would avoid both
> issues.

Agreed, v3 does exactly that. I could reproduce both issues in QEMU:

- With the two card->state updates racing in a loop, v2 lost 72 of them
  in 2.8 million tries. With the bool, none were lost in 1.4 million.
- With the notifier chain ended early and mmc_add_card() paused before
  mmc_card_set_present(), v2 skipped the shutdown of the new card in 10
  of 10 runs, and v3 in 0 of 10.

v3 will also have a new patch for an older deadlock between undervoltage
handling and card removal, which came up while reviewing this series.

Thank you again. This patch only exists because you pointed out the
unplug case in v1, and it is much better for your review.

Thanks,
Paris
