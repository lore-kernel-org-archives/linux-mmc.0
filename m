Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261382;
	b=47pn++qNb8HJokfIatM2y7J5Xnehg6iz1SjdH7sLgA4WAMYcWSRcgR6IkbZkMZ91pNp/
	 ACpH4qMKXsUvbb0aObJ4IiXrsTiUcsWt6jXxyz9uF/fnxWV31ThFvGLagurJkemwCrzs6
	 ga1JjIRBD+CnHyqzXkswaWOGy59xCBY3bqrJpsyZ5UWnBehJn5nKTcZ2PrlYw2j4HhxHO
	 L8eXKHmxESEzPlsF+7fk6CTH5qz5ArP32LV0LAyM6YTZBoE/MjvvcrdR89V09eqy6raiJ
	 1SKrgBbQq3sRgXBu8JW3cExIB9E+1BpFOotxfZrcha/VZnxtceeTVkCDwj/uAvg77Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
	b=sw/feO8/YQhRj2x4/rL9op1cXfBgs4SDbi0xeSVjgc8IllpMLMi31ViFNnKfiG6fzQ3S
	 VyMe0ssA6ZqlAlHAjlCV+c6SBCQBXqNEq8uglghNhiP5mMzpT17FD0me9JRXB0GyzwjhJ
	 8owIIFiJsh4uyT75fSIjMeBe0iJ4SLo8I+Wc9rcgjBkqhH0cLYLS/7VSkLpsaAnh4r80v
	 ZtbZUqVg4b0D8poC4B7NzesuTjNuOlQ1ASfyhvVDZMvJt4wPFjcxS4aH7X/CpafEwN6rs
	 P3pMVovJQulUJAdHoQGgBbY5/MvgoVJxr/yhyTfTw3uNcALtKQyzsjMrCkLY6ynCiAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90D0606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A90D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk68P3114101
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=; b=dyJD8g9bh9Z/kPR6
	X36/h4TaLUOfpVAcK7GVdQ6rWP9gFotpb5U5bytReRIsZ0CmHNhvHaHLHsQ4QAhS
	6HSRF4H4hP0cecKbWSxDwbG4Tlscke6rSKyHlMvqBryszdX+fMVhadgYd4EMyJzn
	VtxNfT48e4nGBl0yNSN9fNWj9eTEtuDzNjMaq5b0m9qFNykTjBXcY0j6YXlv8VbS
	EcovPXbSJWVnyn0lEqBHXaIp6oBEVq3ZDVtRSbk94BFqH1lUxSb1Vij/xJyusdPJ
	MuOvW3sWL/Hc4HZ6B4Cq/LE5KcU1BmI1OMfac8jCh0e/sKL72FnBiIReTi+0NyOQ
	OKlhwA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgj41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05b674e3eso33841665ad.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 07:16:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261379; cv=none;
        d=google.com; s=arc-20260327;
        b=nI420i2fqjtMaa4LJlyY20bRnt003Yo/EpjCBajIEWJ90oOawg9yMVAOuSc9c/nXQ1
         1hcj/CVSYVqCCdyV8NBdXWTDjSWNvk7w9a1x0BLFl4LrP+N70RTMmBgBpS31NL8WSQw4
         OsCDk5U+/aDgsJhSqu2NnJlGNZk2e/KDChPvde5ilbbu8v57QjGf4sB/9pMu7qN8Khcm
         2pCSQTTaDwBKIZxiIsTk4yhEe7725gBUDbZTm7utmLjLFG6TG71s7z6gepUWAbIpcPSA
         r70RoBkdRh8Ich98wF34aw37H7mHDPXdaAZqu3s6AAZ+P4+irYCG5u3Ti/nvYlvvNwGg
         KwlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        fh=SkkOANO5yJ+6B5AvrBQDHj8VHybFB2ZSGadF9B0QHZ0=;
        b=szbw1bETg+zeMjSOv6Mw6LgaDsdL1cU5AO4yKC6BdYt28EqCHVYpxPFfBviwx8P7NP
         r6Le0vvynW7Pu7HuWE93iG91nyZYMUx/KKHvSF6J5L3mPdzkGTKMowg3wu7buVIHq8DD
         pfLbYhB9Nr6l9SiA0hywen6fCpR1QHZOMhv7U7asdbz/Td5cwbzahX4Xe9qy+NpdxFsl
         SCOkTGO0Ixv/9ZPVODL+kKDfG2pPJmdwCI5LdL49kRBB7GTCeSZRCVXrt5JHrwbSirWh
         p85gSpnFevYnWHBNF7H1yjbODWZkI2ZatDeBupA+dLrkLg2ZXWyQvpVyO00mPDipAQSG
         3/qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261379; x=1797866179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=ZLHA64cNd/maP54MFIdMOfxrsMrU2U/wOMF2WJVr+9X2iMm/08h2hWOHA8obT6qwkM
         wNO8/Td0M3YRu5LmFMvtBuCGPCY2WjlZai7jxU9gvvkdNP/URaVohX2hn7GbSkLgY0eI
         o+3DnGXalAXq734FRDANV0xFyv9DylwDrdEug0FMnmXngF85GFjP4zUO5LxjTTVensvu
         uYWF/W+2Wgk54yaZIreinmvLv5BvgYaEMR8WIu8y1ZKcwQZKoqt6NgBAyJiNwFUtI4Vv
         LbBcFMZXCtzhtsGGS6N/WuPLvVMrK61Ai4gY1DsvGBDroVHPv6BnxqrY3scQTmHpbtjn
         bYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261379; x=1797866179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=b2MN/TXzkG+Wq9G1YsIZ8ygipc1D86LmhTQVWX4T8o61SblLWdXGxPWdz7syJOhP64
         tj1jnPTQg4zG/zLNp6xjxwhq6FBcXoAZXPIYITJQyi3jMfNZnJg62q+oKxFBuddsRq6a
         5aiQtCm/fPd/ZXrdRH22OuXY6CpS1L68tJRVEFeS/5d0zCJPpIQmrWJIo/wPxeCrAFk6
         oJFdBdN7qprNXQnlBkfQaAdQLEGssIRaLEOshDaauxzgNU4Sgg6NMl6z3xaHbduzy1Lt
         ipxOGKRhewLgdyrnA34D1o03Cr0ScTTH/LY/p1x8Kbb3J9M5AKgNvCXNDQVquO3wssbD
         c8bQ==
X-Forwarded-Encrypted: i=1; AL+hErFF/2aUoYMouYE+EEg4sPMActHA4JMr6ZywdW1UYvWj9rR5DXl/Yy5jBpzjGUFhlcnOqfTifzE+m3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FlG9zww1oqQRrHKZ0UDhT8e2reLSGzELMy3cejNG4rcWHsspU
	Q3QbUvPFjzXazdyXwApOUPcbthruHe00kaCuVm99NvydGKl4qBFKsXwGePUmvLcomaDKLloUltF
	0iS3WfMBkAEeJ6rfPnC63VYMb1fECHrKKsPWfXTWONJVgBU3/bmt95iR8qBl9QT9Myk8WDF0asp
	4vHSfNX9K5rqjfe7rdnESeM4ubQNZVjMU0lz3nZw==
X-Gm-Gg: AZFdTZdxXaXJ4e0sWuxq4t7W93iTQUM5Sz2ExxqPYzBDwocu327PhKKaL2UNX+yG2Tr
	SVY0M0EDzgo8Dv4TR85XnUXlcJbraA0NOj946ERzE/5TkLvpykYpTLTUYnFrmqPgsWhXz9QjEjk
	IaWasQ5zmBg4dgZ/9yr1SU0+gtUjdXt+kYUz82TrsKHTpaP3eoJa/v0S5+30RSayksf1uG
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f49f57a322mr62913565ad.11.1797261379023;
        Mon, 14 Dec 2026 07:16:19 -0800 (PST)
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id
 d9443c01a7336-2f49f57a322mr62913185ad.11.1797261378547; Mon, 14 Dec 2026
 07:16:18 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:06 +0100
X-Gm-Features: Aa3M54qJ9StWqHQRQUv24r1jgmeLsxf8rE17lXzEc2FwzI-uMqKGKqEWR8qZ5O4
Message-ID: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 900zXVVcuwaftZ-stmxiAWiVgDZqMVPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXwypwuGOD+vxt
 9NRKzrew00Ac1HLjgFjw8iysKrET6zxSB4ou9KXN4g9LzSgNlHbpjcvyNA64lt2v05GUFd1Q2u/
 qHgT4AVGJTU1X3lW69KosLVnPhB6lm5EMjVLHyli8f4jt4xCVAFQnU0xgSekHwXVOe3TL0ixYHl
 HUP0WCp3N+6CSSiuWLcRB2R7dXOebTTJYjroMX8oUIBFtonz42pqEjAoUYZhNrwowzytSM1a1Hd
 hKyDhzQ+3xuFJwQ/Sw0AlpV7O5yBOHeL5rYJpbD4IyamDermvGvTtQazTeT/EWhkA/cbQb9Figj
 CDAP+XmR8ugQHJT+dnKBA3ARNQUYrg+DiE1YNUDGRjRgtZFthUihMpQGOxsn1VsIJPNeZSoScvt
 eLLO5Pn7RMsUH8v/b3WmAvYEor4ZV2zvGiPdSFDMkaGSZSI4hpq2Dw8iDxk03VYRlCK4h5HLJ/P
 P9V722bdshS05WzAD9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX21q6xVdNlLJ/
 FbyS/QzKN6JAAV9G39wlWV2JJCgZ6N+AptoSpUMnr8En1mg6UeY8ryjtbil3qpcVKoymnh7QnPW
 Ec3RijjdOUnwAA+7XoAM0bt1nb31aJw=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200844 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=Tc4twOOBODc1yNlsKecA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: 900zXVVcuwaftZ-stmxiAWiVgDZqMVPo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com> w=
rote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
>
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
>
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated =
dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
>
> sdhci_msm_runtime_suspend() also drops the vote before disabling the
> clocks. I left it alone to keep this fix small, and can send a separate
> patch for it if you want.
>
> Changes in v2:
> - Disable the clocks before dropping the OPP vote, and drop it with
>   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
>   touch the clock, and calling it first left the clock running without
>   the vote (Konrad)
> - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed65=
69f@gmail.com
> ---
>  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba4..967843a30 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct device=
 *dev)
>         if (msm_host->restore_dll_config && msm_host->clk_rate) {
>                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
>                 if (ret)
> -                       return ret;
> +                       goto err_disable_clks;
>         }
>
>         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
>
>         ret =3D sdhci_msm_ice_resume(msm_host);
>         if (ret)
> -               return ret;
> +               goto err_disable_clks;
>
>         spin_lock_irqsave(&host->lock, flags);
>         host->runtime_suspended =3D false;
>         spin_unlock_irqrestore(&host->lock, flags);
>
>         return ret;
> +
> +err_disable_clks:
> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> +                                  msm_host->bulk_clks);
> +       /* Only drop the performance vote once the clocks are off. */
> +       dev_pm_opp_set_opp(dev, NULL);

Please use dev_pm_opp_set_rate() to be consistent with
sdhci_msm_runtime_suspend().

> +       return ret;
>  }
>
>  static int sdhci_msm_restore(struct device *dev)
> --
> 2.43.0
>

Kind regards
Uffe
