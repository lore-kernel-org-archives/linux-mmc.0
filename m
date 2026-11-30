Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055340;
	b=Rwwy1VUxOa/Kt+EPJ/izuvp6/uqgngBzzlEZDFbyaUpXpSfCV4e+erTHfNuJOhfg7yAJ
	 0HxhvP8yFVTYu2bpWEeNxqCTTeQwj5qx0Eyz711XZz7/5fr2KYBhK8hRNb6OCoRowbosk
	 JyiQLW1y2xeq8L5AMmz4uSTeXSyKESj7fA/5s45+nHwuz1cnrXSJ+ylJPyqCQ/u2pyoxH
	 cMuRM9GGh6u6tpAexNflid47jwBojXhzRrwax4lT2Q1clXlFFObzxE9yos0Q2B691Ny4g
	 FIpVp2VSUTqDGMP4uIKeH4V2mJV5JIRIi6O79cpTULbTBow/oxN2TD3sWVaHtvuLVkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
	b=dPQLFGuHGFOOLJo3QwPcmaqn9eKlVhg2560c9SdyZcIgoZFCfaa0Ki0u1XIg7dUZ0bqT
	 UV7pGaGKj9AKruJL3nA8p66rqL7Zg3JpiJf8WDZr+gt4qjlLoZpSyvYuaXjw2kjnQLiza
	 TslQflPs12kS8WirqoUK8wJXpDXtEu79JzbeLdpn1WUvVJRhLD+W10+GSKhE86vkYcHX6
	 d29byuKRrLKwul9oIviaiOuSYJAJ5eFpDX/yleYh9say0066OMMGJ7E9aeEVkaCk8YmjA
	 ENOV+0se51A1G92YM3ovNn3Y65w8Z+QTWUTkFvG+2LNwrFGE4o78h2FcvFUW+ENds8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKW7jnAB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgeESFhZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06F5606A320
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C06F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KKW7jnAB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgeESFhZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjxS73851717
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=; b=KKW7jnAB2N6z00yu
	5gm7jzEj/jIHJv/xQzcz7UzxNjndZwJ6uC2Ei7/t7yrOisqf0Xg8Kp1Ehish18Ed
	YweMWczp3bNtt/BOjWzUzPq9+rfSK0yFSlAdxRqAb+yTci6SdLQPP4n1WDAXZVvN
	9Gai+nxmS2TGi7NbA2j/qrakx02v/kdobEY/1KvNAzCxA9JTQl0Zd9u79lUh/3Ga
	ALAkEb9lYvc8yE365apne5b9ScjU4DT10PTqXkxaRhIGzCY7GyZ102kb2NfmHXZv
	TLvNUJgagoLGU1BbwbGs7GL6tKBCJ0g9zfkDTYgbW52p6OkTPmqQkli58yOLB/dE
	6HXwAg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpjm8b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:15:38 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0e347ac3fso1620091a12.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:15:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055338; cv=none;
        d=google.com; s=arc-20260327;
        b=rwXudLTc2t6j+58pDDqcwuQ8QlLK7sORKDASOdMWuQnZwI11PEUfNn6pbKcm4W7GD4
         ACPoWiTDx20PFzf9h/fGkkQA0Oiizh+0T6hwPFiZTu9T7cLAR9TvRvLL08hd9eVxusZi
         hwVHjcelGWLYUqetH3gXq3nADtEjBtk0h2A4euIN6bfpfSkxBnhk1cISW4fb8J93J49o
         L+xBfMf7M4rXCq4mRjgMSiHNiA+MqLQIsOy5EfcCVNulV1kvKCPWrYgrWOydmNDZRB9K
         vzAeqeoR4rmA//fMjdV+BQRwPtGzicnvPL3sA7JHwlu2rYgY4PXllXi/DXrOkpIMJZQs
         DbYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        fh=13ODG7vZ9islgwNs9R7b1kCtqQEo26+vsimgfJJwJXE=;
        b=Gm3noAG+t99JjpxocxQZFTD4cU8KzPdF3ihD7/RclTc/BcVsGrGWsOYRiDXj3KFyN9
         6lSkFm2uHfP0QOUChQyUi06TEVZTOi8806rh2nQft2ZIQQ/Nz7kwcCIcBKfpiJ6lqvkw
         MBW+svPm+Gf6Yal8qDNGW0SX5Sx5ILQi0PZge/gjcPmbDgxWDAOKeZiXEuJSM/Nr9PGv
         HpqtQcRm9LYvAMviQ5IwIdnCkanw9lNc6bnSNg9S5yr2W/GP+Fqvwa9Exe7DIzBorDpk
         ofdVeEshDVUssn1hcgWPwpRnHfy/3EfkbFZaYYX76qWJHmSYN1TQqyQAbjtaBlIMSZ87
         2bXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055338; x=1796660138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        b=LgeESFhZh3OwrKy8Lu7YtciGOqt03V7+o88ymHahXtzgbQcMN3wJX6wq0kcQgvVJ0p
         0tmA41HvpE17r9g4SzvxAHTyAX+oLUldlVoKzApV6O8lU/E6Dr3s2Z7e1eTnL0SzrR30
         YovCpZHVtzUVlk/ToDIRectUorGCSRwygQ7lRzssXlzoiAAW16EKafbN+bN792EMTg52
         9LzrECmDWRN8LDe/K0tiPs1T7BavhsF00gZjZVu3xzmEH656iOs6/8a6Wv73Zg3SX1wh
         0Aw1awSRLZY6w9encyqp/WCGO/WDu0K3e64X8XsZS/eKEJh3R9vFYy+HtVWGUlaJQRGL
         TPXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055338; x=1796660138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kierhYwIcIp6UQymJaFzR8xH3a6QXSfMHbayA6ZXvRQ=;
        b=wIWNUrHaSgW2pkR2TWxFoLYSv8wSHNge8+Tx5eS4i7HcI1MBL3rTW20GqeRy2bu2Wv
         Ae0jPtgFUXDlXmYx/DFlB5cfI0K3gaksVb9OZ3mYvb9GxkawTCQ+WZtGDDie0Mmueu3J
         zPr2LaPusol8smp84Ei2HgxadM1GxyI2b7kwsZTCoRaBN3qMCgpWXHJYLGwiMT0GLef9
         0K05BgmZYNn2ILdv2zEu1CarO73L5w/W6jIROZ4ex59jGjG7kZOR8N8JRVlM5XmxR9oA
         bbeqyZKSmla0Fnx3+jBuZOdK+AeR8lskz1/wA/yISNc0XKnoruL6Qeamo0R/VSzKaib+
         ZFLw==
X-Forwarded-Encrypted: i=1; AL+hErEnyGX+Q+aw0/zjZnYBl48gKtKZqcHDQG+Up6zQRQYPgf/Hi6ufjeUArAK57ovJvTCZ0IPx5gwTN5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pc5WsWbzc4QTCK7DbvITPqVkulVAuKFZpEmU3wGJkpBJIzjAE
	ksEk4B3OBh1zJzgvW66LVNqymlgnZ995fYvyCQZ/fYGlhBCXp5nPM9pXs0ua8B8XqgcRY1L5pxf
	vRsSW5QTwW/6MOkT1jWfrm0l0Gq9AOyVF1epYDsHttNYSHnnmvCY/uX48136SJ37IknFjxKJYIB
	96r61VQ6sbEqowyeJcBhpi0uRi05jApTwR9+XboblqB8+OQw==
X-Gm-Gg: AZFdTZfsOW6fTH+QIcg+GK5q4brJLXktmorN2wJC7ssBt6M6FHsLhYL6rd/UvbG3S5n
	/6uYYTPuxhluWgCgCGSnVug6EYbD3Sm+AJ6Tsu47VIwijTiHJpttVeUUoG+uLhW21SfLstg0SuE
	q+TELtjUtN/x9k0qzmERQKl45/VDbvzjKF1TPQvd/VZKN6faUjNIns8LSOMg==
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id 98e67ed59e1d1-3b41c7e118emr34085836a91.5.1796055337531;
        Mon, 30 Nov 2026 08:15:37 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a0:9640:803a with SMTP id
 98e67ed59e1d1-3b41c7e118emr34085797a91.5.1796055336826; Mon, 30 Nov 2026
 08:15:36 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020751.20250-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020751.20250-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:24 +0100
X-Gm-Features: Aa3M54pIUcM_5APtmxB0VECFKAKwWhETml0rxmzGk3ZJikCjNj2DwOjBv2I56r4
Message-ID: <CAPx+jO-_c8U_VME7abFYro7h_mVQkt_k1JXf+ocbkhuv+WRo0g@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmci: handle clk_prepare_enable() failure on runtime resume
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: aaAimxS7D29lEWeURxFvCPKgGtWLsyXS
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0da12a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=R5C9hjxsAAAA:8 a=ELVfnqcCVIcjofMVUC8A:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX5R1bytNBnvjB
 Ax/5cWdiWhvDdRRRcXQKhOzZCppAmv+oeUUWQXE18iTMZqV4PLFo3YzoyVqyx2fEIJ0S41oNMdr
 b9Vs+eRgoR1OT3DPPPuWsOvXD+aOB0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXytB8JA612/pA
 s/m/xkFGo5Jj+nIivxtdV5NOZT+Qx+0XXbBk2G9xuNINdyc96vYhiL0ulmInvnXry18sEyW+u76
 BinklQ2RXwGGyGZFtrr2EvfoqRF23qYpalMaNK9iPl3cNQe/5ybDArNPKlugz2+VkV+Jvokn1ov
 wRyimWVUUQeKf323XqpwEZGHbSvf8yLVCel0zVv6hzo8RZgSOAE64aBjzdf6afDo0A7hhRVosFp
 tOe2YUulIcfIy7dihh8k2aRFuavAtXvU0U4Xj4qr2UNu+qJKTgkW8j8rzaXtSLh/wLEU6qhlid+
 v6kTbUuVj5oxy7vXYoHYstOUpqQ1yWIB8owu6fm7J7EeDbSBMGXxwgGE3D0JJMGe6ZZKVnThecV
 aklK3HnFPoIxXNW1llUSmID3JvR+weZTFIIkiQbZpHGFFumbbohcH58xZ4f/b1RO9NJNs6DhdOK
 LaklK9y4olmFwj4OZZw==
X-Proofpoint-GUID: aaAimxS7D29lEWeURxFvCPKgGtWLsyXS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:07=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> mmci_runtime_resume() ignores the return value of clk_prepare_enable()
> and then calls mmci_restore(), which writes to the controller registers.
> If the clock cannot be enabled, the restore runs with the clock off and
> the PM core never learns that the resume failed.
>
> Return the error before touching the controller.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mmci.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
> index f5ee793dda..16c8cf57fd 100644
> --- a/drivers/mmc/host/mmci.c
> +++ b/drivers/mmc/host/mmci.c
> @@ -2578,7 +2578,12 @@ static int mmci_runtime_resume(struct device *dev)
>
>         if (mmc) {
>                 struct mmci_host *host =3D mmc_priv(mmc);
> -               clk_prepare_enable(host->clk);
> +               int ret;
> +
> +               ret =3D clk_prepare_enable(host->clk);
> +               if (ret)
> +                       return ret;
> +
>                 mmci_restore(host);
>                 pinctrl_select_default_state(dev);
>         }
> --
> 2.24.4
>
>
>
