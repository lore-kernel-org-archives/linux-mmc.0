Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055347;
	b=1IVrXiHuXrU3BOzBX6paz+6aX5kayJiSuhIkRH+GICgymdqmSdcwNb8t6nyMm8QBgOXE
	 6JQDrnpApUNP/mOC9Daqu6q3Dmx/Zvew4ZjWeXP7nZH7qs5CYJ2DWBtGsl+xCCIciprqm
	 oGfaA7O2kILxBPBJHcZ/LHI9eWQEV8bDaR5E6gE3Tb7i3fmgTtjjEBL3jjhqfhtU8oOcN
	 0dobP6TG2QNfHu7N2VASPEsU2LgvM4cusV0kg0ERlAwFzjz0OgWP+teqsrngSgEoUB9KY
	 Fo8tKEhcbKXpaQkyUClqaRKOHErRipC3ocqHH13Yz/z5ABiu2w1tyYErUCGIlfMvIug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
	b=a/MijnsNso+2osGjJrXyJRSRYgUiolMigd3NZguXQr+/c1nkoX0VwI2bJLUflGjU7Pkq
	 M/QRMAnCQacpZ+ralj/BUAhrgLQT83j1RdL//Jf+QfdmLVMoptHgAV4qwOTSS6Ti59GnY
	 QoNCQ7P9upqvsq3rSPaBZg0tCVXISTZFvAcLOOQbRUjtEjBqvey7+8PooE8zeFyEap2r4
	 gyStErNx+ua7mxns/n8FcqtbpBgkxZvoqq5YttQOn04LBc5XYtOyaPGOKMblyUKeyVjH7
	 k1b3AmGULfBxvOYyTQmOygVrc+bH+hwUZM6tN1DSp/lb1CXRygdSDHxybloDRUyKm4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QqM5UetY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTjieNHv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF36606A32D
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF36606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QqM5UetY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTjieNHv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjnbo2190702
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=; b=QqM5UetYb73/vIQh
	ZBMbJNMSDwwqz1ePml/PoHlkIYgtYOBI3pj5oazZ3QBhEsufK77ICktVnK+KwUx8
	XOXbe8T1fWpuxZ6bFyZ3nEA1NkFuPC8iwwsAGQC6J61vqlkMhFnm0XOrlfAmbpDp
	twh35tIPRZkofuWPhgO3nlHkUfNXJF0uNzPBm/WMyB9br1UjKqTf55mLTOqW1e+v
	/v5IWh6ppyLNBEcMb8vxnXL3f/zBdlGUmBfr/r0d4+mAeWWH7xrzzN83pPAvy4/c
	Y57Wx37xp5OSgIgvMKoMMvKaqfpUFbEKZtA26HDcwLeAh2k4uL2M2Uwvic8et/Ut
	Ci7HIQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dsfmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso8233945a91.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055346; cv=none;
        d=google.com; s=arc-20260327;
        b=gAwUa6zKnY4FHN9FGnZulgWaN40//92A95CwTMyo+SwoDp5X2FvLUi4vH3I0tve8GJ
         EqKhmpLhhXXhW8TBbAPIGEkh01i5Pzxv7Wnncyp2kWxlojnaJ4J7hYnP1/iP9Od7hpn/
         BxGqZi2SBOKcCbtGEgCTsl848wIZnMl21eo1CIOsYn8Qck+WBpj2RB3Ey54u0QVyy+ZW
         b+LZ9EEE5lv4LrJCH8y9kjH6AY9xGpyTboOMPEfbIUtsr3ITgJ0w3PRu7HcooUzq2MO3
         5WQVWjfVG3f23RsI4ebATL05HyJ/jMjKWjK+ZtdnhnChnSICiouqeR+yXHu2sItWLfi2
         9H9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        fh=dPas3v9JocjwDslFTt8mV3zNoKEDuK0j2oiIiIetbzY=;
        b=JLDScUtrlvMtQVl4HeSVMCjfxTSPFfH5lzMOCq3cVyq9C+r5Y+9w2UqSM01IiEtw5k
         9/4nKkzYFXxwyBhJCShyaTBPv1HacOAtHQQAKU8Q+SHxKFJq7+OcHQbA2mMDuWPHS9A2
         L3vd+NjTKAb+502U/hOAamHi1Wud0Jq8L/lGfTngE+edgQMRSgnOZL77ApsSGvRAs1D2
         SUMDul4+Oj9CcEVT4QzCf9TwzI14Ii+BnoEuJCnl62y7AvWi9HwgWR6p/65EQ+UH655s
         juQmtIOSTdeqdgti3a6PJo27n8/VDi7Rgg77wbPXXKOlA8+Pv79wpslIaor+mJkTbTeE
         N25g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055346; x=1796660146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        b=eTjieNHvn5o1Ns7d7aDpwGPbOxhifXhPirAIr1ev1gYdCJQ9gXBo3FvjHbR8VEzFvL
         drV3ZIbRt7iaOH2xro60lxKOdkR47sItlaNIU9ruzqAZiqJf3LuvO7yCJO1VcLRtSmtg
         zmK9PGQofMEDnGvSyJE3nFGJHyoFmmaffcVy515feg8zUl9XHS2L2IaO4OTiQODDxw+6
         PctPQ1U9sUeoNVtvNWSx8Q6T+q5hd72awK7+5QTecLuFarGjBoSHev0guSxWJI6uPJOm
         ruY/Rp2GX+kNnfHX7aOk5SMDb6ykeXdzPk506eo6oa05Ic0xNvB40CUdzRNTpy+w9SYP
         tdIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055346; x=1796660146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB51t7IGyD41ADf6kaX4o5jIxw3kJPk8+3S50xV07B0=;
        b=FOK7AwtgX5aW6ySHT6un1dFBT+53pXTAXwkYb/W1KPhhzFfb4SCVkoqRhFJrKXnVOG
         3ykukMlV9JBRMjBCSxhxDNMyXDyl25nmqmvE1twGXbs3lthM5b9aPC6P64j3yRQmkerh
         MmY8j0wtszHmzeWVfh5OrmmufWfokLNs6uKbS3/kBmENM5koX42qm0VxtG+9/69b+2jb
         p1MIPHUYU5iT5zJOR9sP+St2cpHzMB66PC7v+sD0catvSfKWMOsX4hfLJy3bbjXOTb+D
         t3L2ziH0jJ8lwqD47SD+xocdVznAq4cw419KXib11iHJnuGGRGV31mpYkHXf+7WNRFQl
         NwOQ==
X-Forwarded-Encrypted: i=1; AL+hErGu+H6kx3QV2To+MFMUnQXh/9UEgEwwYVojHbFicfH2ok4rGWBgAaP0I4MYrkMm+BABicftNWpc0xE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X0atQefGnD27nD+k7gmv1JYUtkd1IKtNBn5wmuxoOvD9vANjM
	MfjtsKfzVPrXCc9bsCEsQkL4IUgMLRbIPE42mpsm//lo+cndzmsZQ4CRHve/L9pwQxZ+8nnP1cW
	OsplZgJMGbHGOSryPGjhyXTfs3oXZZHfNntRvQsqO8Y73/mqTgzTvAXsC84ld1a58MNRvtnCUrV
	/ouOk1QCvWz3GUIdweOKaepo2ZhifIkv9V6ZUuYw==
X-Gm-Gg: AZFdTZfJ43wDdJTbHMvUKbVWKG7HJhAQuJfbl529U9Y5jqvO2TTPBfMvp1p68tzrE/e
	mjF34aU3RSiEvTjfUme8Dg62sBO6If9IMwKwdNS0qZPTizakKMzodEiAB/syHl+rBi4rfPxywec
	xJMxRtnyy9S3ImVjD+421PEmHISqheACTgQ8tkJ4ePyap9Bjy78wt55vz7oA==
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr31272423a91.47.1796055345605;
        Mon, 30 Nov 2026 08:15:45 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id
 98e67ed59e1d1-3b41c987b44mr31272398a91.47.1796055345077; Mon, 30 Nov 2026
 08:15:45 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020446.19927-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020446.19927-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:32 +0100
X-Gm-Features: Aa3M54rlKd2FofPXbb7YbP9IKNykpSafgjwTSfjZdYreHQCIxOaMz7z2cpTEGqc
Message-ID: <CAPx+jO8ZBGqrLoR=CAuUr6_TmuS9smseK=UsFY5UzfXS5Ss=5g@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci-of-at91: handle clock enable failures in set_clks_presets()
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Aubin Constans <aubin.constans@microchip.com>,
        Eugen Hristev <ehristev@kernel.org>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
        linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: U_n5_7o2nki70An28xSsSX3__WIohd1F
X-Proofpoint-GUID: U_n5_7o2nki70An28xSsSX3__WIohd1F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX904h5t2GKGi3
 soulr6taO35teX7KqId2CZ9u8ivrk8QjnqCbbzXW9QYABQk4qUK+RI2F1r9AmOjAnHxdklt4zJI
 V2cMRkflM9FQFMEmuCU5FNGxV9LUJVrz5jFehXEkMfh4afPcOKivMilvraobjLIDfjKsQR2OSaQ
 KFNggRi/NroshB003WESTsEtmqTQ9eYYE0DwKoVb+mnvIMNWrsSU5Hxiwnkp4IVC654XyyUxAQf
 MfabqWJmCzRhlC9FdAYo5+oKwCd3+i+EgmvrLBzHv2tZYo+K2f7dPonWrMLq/CWy09shJusRuYd
 mnUpa2Di2zmFMSf88Can1WFz0z9XCbuzj+CfXLMJ2gp9yLR6AEdQk1gOx8DdFvLqn0RyozTFINF
 9KwAEKjOuay8Pe8Ap6b7z0KB3Tf5e3MJlfwOGMmOHz+wkzm1h5NLedjL4TU06WiDO0uU5GHpQkl
 U9caXNPbrYtdmcQ6+0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX+fUIhyYL0ka6
 +tyS60/PLL/I+s+QsoUsPAMWtWd3Uq7i3NEtQpGb9/EIPAI0Mh0+9InAJ5uslcoY/qc7SJsMReI
 S1EzRTv0ThZWub9YZ+hf5YG2kkRe6sw=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0da132 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=R5C9hjxsAAAA:8 a=q6GENxCAplHb-EjahGsA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:04=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> sdhci_at91_set_clks_presets() enables hclock, mainck and gck but ignores
> the return value of all three clk_prepare_enable() calls.  It returns 0
> even when a clock could not be enabled.
>
> The function is called from the probe path and from the system resume
> path.  In both cases the caller continues to use the controller even
> though the clocks may be off: probe proceeds to sdhci_get_of_property()
> and sdhci_add_host(), and sdhci_at91_runtime_resume() calls
> sdhci_runtime_resume_host(), which accesses the controller registers.
> Accessing the controller without its clocks can hang the bus.
>
> Check the return value of each clk_prepare_enable() and unwind the clocks
> enabled so far when one fails.  hclock is enabled first and is needed for
> the register accesses inside the function, so it has to be checked as
> well.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/sdhci-of-at91.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/sdhci-of-at91.c b/drivers/mmc/host/sdhci-of=
-at91.c
> index 7c4ac65f24..8acf2ddf58 100644
> --- a/drivers/mmc/host/sdhci-of-at91.c
> +++ b/drivers/mmc/host/sdhci-of-at91.c
> @@ -173,8 +173,12 @@ static int sdhci_at91_set_clks_presets(struct device=
 *dev)
>         unsigned int                    clk_base, clk_mul;
>         unsigned int                    gck_rate, clk_base_rate;
>         unsigned int                    preset_div;
> +       int                             ret;
> +
> +       ret =3D clk_prepare_enable(priv->hclock);
> +       if (ret)
> +               return ret;
>
> -       clk_prepare_enable(priv->hclock);
>         caps0 =3D readl(host->ioaddr + SDHCI_CAPABILITIES);
>         caps1 =3D readl(host->ioaddr + SDHCI_CAPABILITIES_1);
>
> @@ -223,10 +227,21 @@ static int sdhci_at91_set_clks_presets(struct devic=
e *dev)
>         writew(SDHCI_AT91_PRESET_COMMON_CONF | preset_div,
>                host->ioaddr + SDHCI_PRESET_FOR_DDR50);
>
> -       clk_prepare_enable(priv->mainck);
> -       clk_prepare_enable(priv->gck);
> +       ret =3D clk_prepare_enable(priv->mainck);
> +       if (ret)
> +               goto err_hclock;
> +
> +       ret =3D clk_prepare_enable(priv->gck);
> +       if (ret)
> +               goto err_mainck;
>
>         return 0;
> +
> +err_mainck:
> +       clk_disable_unprepare(priv->mainck);
> +err_hclock:
> +       clk_disable_unprepare(priv->hclock);
> +       return ret;
>  }
>
>  static int sdhci_at91_suspend(struct device *dev)
> --
> 2.24.4
>
>
>
