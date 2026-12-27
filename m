Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393958;
	b=ZElILTVNt+fczofsEGcADrvk6jKNCD9s6w3N8epMGaMlQHN2pGXFoblXw25DxcFyPiOa
	 o8m9iTI8pqZ3dVsDS9ydSHG2Lc88/BgafwI/6QAb04PErJDQSIy/CuRB3An7h064XTQTp
	 GVOLdtC3qFpQxH8Q/HlAvGE3bxbf2A7beyIsSQDc4j5PdxCD9OA2zlwSWxTA0Cq61l3fW
	 dsUAK9TEVblEqI4kiSiAuVKXWONW2O3z2D3h8IyxpZIXDvD219kw7Y8r5l4TWRiIIvPC2
	 jJIm3vrxTaFOc0GIvQ1pwkdEtbo4bf7AlN8EGNRmqFDFvlCh1Lc2zNk1F5pZVnPO6Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393958;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=gShbZ0uWQ0e/cXGqxST/lfwZGTLsGMpKWztszYu1vmg=;
	b=heRtRACMp670qV3u7Xh9u4cZp7eAEPN0VSTxIKgGKzWaXsII1KRTIGTPL6vR5G8uAhee
	 aJG+7oLokCloUDHJM1iqm9WTFptaqDCYTYksR0NqBe99bgO6eNL/tmQwMwcVwJNbgKQ9n
	 giQNm8cj2aVVd/G7nNaKiwhylshguRDO3DwxXZwPgzy21Fv3S7fF9YSkQKLCwKh/2JPDn
	 GjXSc96ifbFrYMRmpkuSRt9EURrQ0M35oPOSqJ/Yp9avME62QpnAtV97SYnl0md26P/tW
	 72mfZgJuAV8hbPHBo/1jdYrdxyYWQSpICz8WNjh0QxztyfTGJMX6dXJJ2AoNy6+ZgFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zrWoCyvV;
	arc=none smtp.remote-ip=57.103.78.157
Received: from outbound.st.icloud.com (st-2004a-snip4-6.eps.apple.com [57.103.78.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DBC606A31A
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 17:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=zrWoCyvV
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPS id 27BBD180010A;
	Sun, 27 Dec 2026 17:52:36 +0000 (UTC)
X-ICL-RepId: 01a2b8a2-0712-723f-9a6d-b781baff7323
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798393957; x=1829929957; bh=gShbZ0uWQ0e/cXGqxST/lfwZGTLsGMpKWztszYu1vmg=; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=zrWoCyvVGLlki9OmzBt62jCntQgaZUf2+En1rpPOlcreha1xmhT30x3atkbHt9C7oJMjY6gY0MNs3UDOUVfG0TMRrBclddJCafcWGH/0B7EWhw01qfsrATgse7cJrgOo7Oavr2mtYfbFlbTqOOeV+v4J6V5Fu3LGIbo/bkiGvyQsR4W6Pt0G/EquhA9kV1XRvbWbWLOICnaUaHCSE+v5fBK68laXWmoxgTuV9VB1XV0kshJPs7YIhaRuhoJlUyneiBXWKVavA90IBQFkCiuDEh4O3v2v9qGWDnkhdWa11s7ofLiFPv+9FVopdnBzqfWBiF9IQQ9NN3bepJcPdJ+yrg==
mail-alias-created-date: 1798386034529
Received: from localhost (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-8 (Postfix) with ESMTPSA id E293318001C3;
	Sun, 27 Dec 2026 17:52:33 +0000 (UTC)
From: =?UTF-8?q?Paris=20S=C3=B6zbilir?= <paris.oss@icloud.com>
To: bvanassche@acm.org
Cc: ulfh@kernel.org,
	linux-mmc@vger.kernel.org,
	adrian.hunter@intel.com,
	michael@allwinnertech.com
Subject: Re: [PATCH] mmc: core: Stop card detection before devices are shut down
Date: Sun, 27 Dec 2026 20:52:12 +0300
Message-ID: <20261227175212.601226-1-paris.oss@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <66213853-5959-4a5d-bb34-1646381f58b7@acm.org>
References: <20261227170911.424618-1-paris.oss@icloud.com> <66213853-5959-4a5d-bb34-1646381f58b7@acm.org>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MSBTYWx0ZWRfX7c07+x6HNvZF
 33sbcMs50ACoY6TTUZYizXS2JYCfI8lgbO1mcH/XnsMCPVp1zx7J+LGbAiDnqtZ4LIjUNWtUQXq
 dtDOSmeY03dsBmls9vTrfoblda3fqlU=
X-Proofpoint-ORIG-GUID: WegytApREs_wST-TCuZFbr3MvCvFHdnF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MSBTYWx0ZWRfX4+PM9r9xzh2x
 YYn42tHjTuoiZy0cYS6FKMppA4+3fSztNSjJPxSiIr0Fb8JpgXHpl6FKv7U4hFlxTjv3I133bT0
 qR7b/Rz5zkrOqVEBr+bJ/+CTcYrMOU1YbqRie8bHDJtVbGtUOoEzboPK4YSdJkxZiGW/yWVROdc
 Dm3xZdQTn++GGTkr1zcCUxdVcrxreYzaXEN9us/NYWA/H7lj53SqZesSUId7CX5ygVpPQ7C2WQD
 +3ozHAvitLFy+Rwn2o4MEcFOtlRqfkBRI73tZ9GmtXQjs05XtJ/o1VgIluAz0GkZhGlrNhFKmLu
 Qk3pdEh8xpsOgM9yRno5BAjhSC4hwe6i4CN1Bb7hqAL0gRwU3PtDI10+jo9XZE=
X-Authority-Info-Out: v=2.4 cv=X6LHu2Te c=1 sm=1 tr=0 ts=6b315064
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=x7bEGLp0ZPQA:10 a=F800Xm4j85IA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=871Mr51So83XRmefo0B0:22
 a=UNsGLOYpHzWeCDiWYVQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: WegytApREs_wST-TCuZFbr3MvCvFHdnF
X-JNJ: AAAAAAABbZvvxDRN/YDvIJMvixe+Yu/5SixUOjrJF9V5jLHNAngb5lBfsWbmLMDThqYrmZ
 yQl6BPvpqdgmhd39iI0N87dVyOhtkft2LH3VYKhNpYMuIRB7J28vBQyTksQnh+CbgqJNo6
 th3pmUSX9lVs7Zt7nvlxXp5ZSZOxjUDAhexnvFyW8dP1gfTyZ5dvHvKilo+RyUxTzHxHte
 mu3DUvCjh6nybnRCVCyAKGQ8Wm7AtGDn98M5+LSBP8QSn6QBo2j9W2kh/k1So4U4QZclvZ
 AisoyMYfXVCyn0vEDZazi4Cqke6xgH24v1CbsMQYg6JcrEpGFQQyGn71Rhj3RAVVPAOvjW
 NcSZdqShr5vQVAhLYrX1o91BEcR11u+q1nQbEVKYp71dXmMuIaqUmFX72yYTu8mlFa4vE5
 a8uYZgEcdzuUsddnQpuDKEYXFCWdKncJSoIEt/no13ZLbFa6z9DSIpEEwNgngaK5hihdg9
 O4KtTWiOQjyysWJ4xZCuqFLWrvfp96nTFeSQgsmXh3DzBKX2JMkFftYlzxRnNaKVcxhh60
 9r38x3jLQh9LfU/raQ+eQEVRciQ9f5MwhlaQiHOATrqIyozusjVF2RxLqk4HvZLHC05eVt
 aQDvuBSGXHF1LSAbjG/O8ZDPgA+QTExGXvl3wKIfmXktb0gB93ZXeXBDNL5/M8/A1XUoAT
 MJAhyYKKXyb2hh6J5IgBo4mmcgqgT0f/3OPwbGdzzlrXet6Ojg6zK3VneeV8gDKFv/ySoH
 tlaEqFYC6LKw2XWRR/twTLHWX05ACRFoPTbDEHjMMvFVE3tXHnEfINlcaDtRecQqQPXElb
 fbfB5y0Gu/ifdSZ4mwZIn6A1ypEF941PcRniFbh3kJn/15Av1Bec0HAD7MMq8WXxlpw8OH
 DC2VfagYS/g0C47cSHVIoCa/1kMRm91wvY+6gFz3nlnSofzDMzpTzG1QeHqARacq7uE5if
 h6RlszDyLUIwLLs3E6Sz8hxFrSQkgP+sDFB5yxYNQIioybIlcJe4V1wuTp40br/esvj1Nf
 Sx5T496z4YMcTZal4kfo3fPzl7J2HDGbPPmx2qjfdouHMbDp+6bgTnkMYgAi89srUNYNSh
 Ly6RSR9fJb3dSWZEJoKcwOd2jZ9oeoB7ZBNeowSRuu+L9sw1Rbfb2ikzasZebEGgaHpfkf
 hgNpc0OEVUzk9X14cm11XnFIen+DI=

On Sun, Dec 27, 2026 at 17:25:49 +0000, Bart Van Assche wrote:
> Instead of adding reboot_nb to every struct mmc_host and registering per
> host, consider registering a single reboot notifier in mmc_init() that:
> - sets a core-level shutting-down flag synchronized with
>   mmc_add_host()/mmc_start_host() so late hosts never start card
>   detection, and
> - iterates existing hosts via class_for_each_device(&mmc_host_class, ...)
>   to stop them.

Thank you for the detailed review. The patch indeed does not
cover hosts that are added late, and the changelog claims too much.

I will do it this way in v2. __mmc_stop_host() will also get a lock, and
it will cancel host->detect on every call.

> Thus, both a late-added host and a concurrent mmc_remove_host() (e.g.,
> hot-unplug during device_shutdown()) can still cause mmc_bus_shutdown()
> to dereference NULL host->bus_ops or host->card.

With the flag, a late host never gets a card. I could not reproduce the
hot-unplug case in QEMU so far, but I will keep trying and look at how to
fix it. I will also run more VM tests before sending v2.

Ulf, please ignore this version. v2 will arrive ASAP.

Thanks,
Paris
