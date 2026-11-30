Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054036;
	b=1yAzM1b3B3/MWr32U35y7g7DA8Bvr4GkgstuzIiMWzovK05FbzaOZ9DqLShqmPPUugGf
	 nyv/stQ57433EZYRxgRGFRZVQrtMD3DW1aOiRKRCUEhOjoV9ePazMfLEXMu+JXiH4vHUQ
	 yItpEdKv5lbMk6SKlXbqSTjZOvUoIJbVRcJKit7Rk3aHDm8HGMpj5qPvZ+LNW1MxMgm3f
	 4xgQ+AjR5VnI4ECPGzuMTv8l4FeS/hXf83wrcnrlUtHyHRvFV9CFRjR2UM8cHB07hPMzn
	 Zj98KKtXTs6PW6KnKrHFtFsEKPlJpoVJ/1sMYTrW+1DCcYDD6vT/MKD1wS0P2KxCGUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
	b=iEWQw6C5u+IMFINaZRLNN6xTgcRfteFPVDHZSSdONvTizpiuLpa4l7iyAiIHdD3Gc/P5
	 FVEiPtih0aYFSRYtZVKXsfj6H/XxqVr6WhKb0l9C5uDftezUAdl7ZTnwrQdYikIqVmf20
	 qmFWqlZ6KjrHLxC9D/MyZEt4pvwSqu9ly+4q6cE7Q7pSxUlCvyoDuG/3wLKkKnKNnZAZZ
	 RZbRvpLovnxwbxzPjabUd8nblG2LZmN3zYvPTZbQPVgjYchP1F4uEXpNZrJ9bfg5fIcoC
	 XwH1SnGEs989WO41ah0Q/K6DoNc4UCtWXWunkyIIiaWXUTHQwu8TnWt35hnBDsoSO1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNTdT9X6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B67606A696
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B67606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNTdT9X6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkEG22837472
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=; b=LSxI4NKCcvDyD+pz
	4yLtpg3zQgN0ABxrr8pDXuIGQXCELV4xCJTQxGWBDE9rsfG2cSYhNb1dveBwR8Ut
	40+UxLOgLXJ8bQjK0Bk7a4/PtJr3EIhphbInZ+411ysgevXY0dOSeGyORvwspwlx
	47iwJL9eb7dRpD0p/xz7vwoVn3ze8S1BeJ1HHOMxJIKLcJfW3+L0wtQsDkOwFGKY
	LNeaIfmORS1OpLkyL98V0IIjMNgL4M88B4uyOOqFzcsT7bS5W98z1yhqAS/maDm0
	l129C2gDHcvPka5+Ycd1d6NnqbJ0whThW327UEj8SRfOmArnNALK/Y/2ktb2Igq1
	EPGSDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j5k3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 15:53:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so3021852a91.2
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054034; cv=none;
        d=google.com; s=arc-20260327;
        b=ROIAZ+h8xRiaarbnNYb2uJ4we75UbBvJJgwnqsH75OVfGzNpXALOFf+F6e68GkWeT8
         TqUeLjL6J/woHXZDDDaXVxOL5+v5sn5wMDEHgEk5yx5m48h1hC+b16yaZo5+P/4qGVEm
         9I9ZsjaUzUu6YohJ0xAKskQFueBJEYmEPW6VqvsQs+nhGwlI0HmZyeTX6+RHJd9mAdpI
         pUszYpef9Ck35FDKWjFAOaynMUggYI4xGO+zLtqtd1/cf2ts579+uG8CXpngECxTQMx6
         OjoVvS1hMWha19P2khG1NSGnfK6hbMdPiwl8ySJNYm5/bT36UkcZC0zWUNcI/bf4bWPJ
         DSLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        fh=1jGKXBcvyEqEgkU50THXmLGemGnWVH6YLnpbrUNfZ4o=;
        b=QQaN9Ghy1KLL+WKbXgna7V3AUeZMyYbm4M3DRnwBha51kaxy2Jn0fD2/W1ptArsKQq
         yg6otLKoeM01G+I+96nWqHeyOcgi3VHrJClPscpdmoKDGQaqUqdxesApYQqZA9locXeq
         DJCgau0QZdJh+MoDd5nYuHxpAc1orsuf67wFXlmddHYV9mTKsZAi1jZ3UeRLcygwdJhA
         xwqHd4xLhaQcnbjuRCsJY68dbbRFnzc3Jc3YKlYLQ89cpfX9Y529zLaU6eoPRZchfuGh
         MWhUcY6xCSi/hqpikQI4WC7JTQ+qRzcxszdk2HSBU7LFnTI5ZmWkXQYoRXutZQKvi9zK
         DHvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796054034; x=1796658834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=BNTdT9X6yINIstLWmDZKBva1eKC3/vnhSsgo9PmCQFduAOxKHfaacHEtkR8sjV0L44
         Fak+g1HgEOdFU52UYxQ/OEiRbzVj7Jxeh23NNGJaErJzpezpoa4mH5JQbINHE3PnTBzk
         ZoWBqsE99czELrmYyPu0JXUil8Hz5JxXFQQsdbpFTs58AUZIwIH59fRWMwm//TBynATy
         BWxm4QPPRiywDjkUXAIE9SZ6Vi9j4mqISRcHSZm3f7mbUif53sgSp5bbvQD/lbZ0WLGt
         XOMt/agpn6RKLXL3QCncYfSnr5wZAr8I6tC18w+jdD98C4Rx+z9PqUmgAeBpbX0sSNk9
         zRQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054034; x=1796658834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=ZTSeHkmUjUMpvPlCwZDPVLn5ouKrpqAC+pkOrquqorbMTPxsl7m75dY15+qR9KRRNw
         n4k9SfvlzcoqSUUehetxC3MyJPACga0vJgqTOl6lqaS5WGfgvgAhz7E7agcEGk+CG64P
         pbvm7gqnuKHrO/u62ukR6J4rCCYa6YuYAhXag5mDp0cnbuP2egn1fkObXgUKUVV6mMpb
         zMjybxey4E83Gs8pR3VIPLGMLtAWBwr/NV2qVGeXQMGcsn+IrPXsRjRQ62YsAFJN4Soy
         Lq/5Vtpm9MfAQGVN+RgJtdkhfjG/YWz8/sHcKCLlzKUv+1QTrBiS4MYxDH3ebcfBYH5n
         2/FQ==
X-Forwarded-Encrypted: i=1; AL+hErFKEVzjOyAnsBclMf2jPu0pwExta/pe80ETWTQdpsSCl2ShMY/hxWco6+bODxWkau3DrowmI6Cwxn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eJtnqon44xf2j3BPHTCyA/fBERR0ESd4tRFJIbBLWUwjR8XMZ
	/dp9z4565KAx/aQQ3ECYjbnFKB66DW7dl4+YwBcWkXhHIDRctEx1xvdRgLDt84j4k+H0Uzix19X
	JzrU7tO7ADrsW2HZHTqHAiZabZOWEhtAOcCzO/3brJMIpY8yBW6pfqRDL5RcmdhwUJ6fCePp/2N
	Ijyv3Ww2C0seh5QZJPi0W9XJr1tAICmBOEZ9AQ06+/ciGqeQ==
X-Gm-Gg: AZFdTZfcGK36eIowH3oH6m8OkFSLqkcE75jrj4i7uBR9rOnBIQ9IL9lX+TlQjYCPiyp
	B2dM5A5sfLMtU4LkqaQ8W0sRiKj1C+gSsPfkLsLSoH8MJget+A65t/EMy3WsqiuF5VgQDkkVY/V
	WFRMWb908QU9V+9+5aws49g81Fv7WXGW+6MJmj6M5OmiAZUb0IhqYaMiGotg==
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id 98e67ed59e1d1-3b41c9ba746mr31253771a91.63.1796054033578;
        Mon, 30 Nov 2026 07:53:53 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id
 98e67ed59e1d1-3b41c9ba746mr31253747a91.63.1796054033046; Mon, 30 Nov 2026
 07:53:53 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
In-Reply-To: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:53:41 +0100
X-Gm-Features: Aa3M54rgeCt7YoSMi-ablruM5UbNCOIcTsW8wu6D8djDBFN7wQr6DPv-GAgYPbc
Message-ID: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask (RMEM)
To: rong.chen@amlogic.com
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: E5jIDFEI_FE1Fsdo1tmQ5O-Mn2Dml7xh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX25Ufse5xP63q
 R10HeticmL9UVj0US40F5ORdVIzAGGznVs7+J30sp0YXmY0Ao7XiLWs7Gj54ldIPAM9qoJeZIfG
 yyKQusOmzg2/w1GANWx+ypMbchck2VE=
X-Proofpoint-GUID: E5jIDFEI_FE1Fsdo1tmQ5O-Mn2Dml7xh
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d9c12 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8
 a=RSESMYnETn-0nVrS6OgA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX7jCz7xnlosTF
 drko8BcOoi57xCrGpbJ+xxyuNbqs70+NxeA2KCFImyckfy7jGQh7aDs0K6yrHH8FQYu/JGjNkUt
 EKkA+IQ+u1UtCCvFrQDREG/8qKjOhnSlY9TiQsTLE0f7Zz7Etbe1eSNre6VRqvci47Us0HtvwRZ
 71kYbuod0sucn0U4IfT5JgMuYrGzlgs59VFowBe4XJzJIoJfVHuuG4XZy4ILQaxXsQjASSCtSaz
 BM9korsrt1a1H5XpM+3U02f7rzRmIxAxCW6+KN51kEYrG7VgMTWVKE2xoPfBbYnXKXvw/VMxgFl
 6ct1cm7lpKt76nJNyRT9r2r85oHhtsZmu7zgAbfmHhvEDhSTfwXtQG1IcllBrC0hAM2kfBiMTLT
 OqFxARAifVLT/7T03GP9S5biG5efnSmE3ip7G69iH5wY6DgDpYdWgr3d6ndi4vQ6Q3GiQKsZ27e
 7r6zcaiRzKG2WoVaIig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063

On Fri, Nov 20, 2026 at 6:53=E2=80=AFAM Rong Chen via B4 Relay
<devnull+rong.chen.amlogic.com@kernel.org> wrote:
>
> From: Rong Chen <rong.chen@amlogic.com>
>
> For T7 and older SoC families, the RMEM has no effect. Starting from
> the SoC family A4, RMEM acts as an interrupt mask for the device status
> field received in R1/R1b responses.
>
> By setting RMEM to zero, the device status is ignored, thereby
> preventing controller hangs caused by spurious IRQs under specific
> device states.

Is this a fix or just something that seems like the right thing to do?

If a fix, should it be tagged for stable kernels?

Kind regards
Uffe

>
> Signed-off-by: Rong Chen <rong.chen@amlogic.com>
> ---
>  drivers/mmc/host/meson-gx-mmc.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index 49df33bbd8e5..9d9b00b199b6 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c
> @@ -113,6 +113,7 @@
>  #define SD_EMMC_CMD_RSP1 0x60
>  #define SD_EMMC_CMD_RSP2 0x64
>  #define SD_EMMC_CMD_RSP3 0x68
> +#define SD_EMMC_CMD_RMEM 0x150
>
>  #define SD_EMMC_RXD 0x94
>  #define SD_EMMC_TXD 0x94
> @@ -1086,6 +1087,9 @@ static void meson_mmc_cfg_init(struct meson_host *h=
ost)
>         cfg |=3D CFG_ERR_ABORT;
>
>         writel(cfg, host->regs + SD_EMMC_CFG);
> +
> +       /* ignore status in response */
> +       writel(0x0, host->regs + SD_EMMC_CMD_RMEM);
>  }
>
>  static int meson_mmc_card_busy(struct mmc_host *mmc)
>
> ---
> base-commit: d2616724e01132376c78872b8324f38659af9f28
> change-id: 20261120-a4_mmc-dd4b9b36cb00
>
> Best regards,
> --
> Rong Chen <rong.chen@amlogic.com>
>
>
