Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347827;
	b=eMr0i6a5yDEwOhTp64N7IzvmYMzBzBYvZmv96hx3+lS+qA1YjEmA1yqYcuyLH6aMqvIk
	 CBBRqE4qnaCgu55StetqLyBflNSwUR92XE2Go6sqBVnKQYJzd6bV3I1lAKlCbL334vpP6
	 SxPFfFiAeRGTFmAlerPV663SwoIcIbmt1bFLWURlF0luzzyPXBFG0M1vKGV4TxFQJ1Vwg
	 YOI2PrGRMDZuxbr2PzC0PNR5btXEtNZDhM5r+hrVNUSeRVIvN2U/p7KgSQbpMUIDlOswS
	 ny1vywG+2BKppVB+G731WqcRcpS7HJPkMN6IxToMn2EKA1zRRbduK/LKt6gbHBwGeQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nXDt20YMv3dQ+Ce+kIKzoxrnHxUkkTqmsZikphdqMis=;
	b=FO6N1jXZUVIz3vRRCOtioygo5Vxj+6ugUyjH9ZitQdRu2VOfYD1l8KVrOoEAvQHAXzdj
	 iKwbfNJXiG2QS1AVXr+WOl6qJnS/IvjvE7g7EODwIh0wSUU185SbNhqmlnRu4WiN6T4Zp
	 Zux9X48QgHGr3Ktd97djmbHlEA4eLQSGLCtwSr+FQPj4bC9uc72vlSJCSi+syXElnCo6S
	 51Fgdft5QSPkgfGR7ieSja4UEJhPKfaG3pbMfMFaOndxW2JCfe/iYKLMyGur1+wr7k05U
	 SpZxexw5AZ0OS8O7o9tucu0bMDpAeRyYJTNTtLWAokOlyE/8+Q1HxvJdlH5bIMvrlmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7rZ83n3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSGDuZAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078CE606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7rZ83n3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DSGDuZAy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WSg065301
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nXDt20YMv3dQ+Ce+kIKzoxrnHxUkkTqmsZikphdqMis=; b=C7rZ83n32d53onix
	DCA0qicH7T1HMzTnXCtBD0wl7lDwhrI0UrJd7PSIN4NWQkItFNY8IGaDW/ncDbXL
	8+SaG6yZ4+F7CQ29OyHi7UIoVkw37e1pd9dgUJzvc9qkTh1YSn9p1J+7VyhVjVX/
	0a4lLIMiclYYm4EspBizOyzvilgFKpeexoLuvkNhXicIXi498O444lLPqpYB/F5z
	OcfGGU+RzgxCkOvi2nIL9PHmd0ZXWUgG9XzJ33kX2OE8SJHvlLLO5dbu9pjz+JwI
	pPVQM1hjKKuOLPj7riisuI58pn19mOIg0k6wxJ3TtVqOfRfVhL8uxM8T3WtYQAYQ
	fcJO3A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52ya8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f022026e60so11579745ad.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347825; cv=none;
        d=google.com; s=arc-20260327;
        b=YJMiPwm3aLzfrPLTH90PvxCdYnoB/Ledx84UbKcNzv/IslOoMVf32v8N1cLqBPysaK
         kuPsKHxZqpFexUHoPo5w5+o/pr9OKnVuF9faRkIJXrBzX16kq5BfS8vz5FivNvjFtGQS
         ajfjUiT9/CNirQeyZR2drdovR5AusSNX+gF6gKIzDJDYLQN2yesJ4sxW/k1DZtNWLx2v
         hhrtvVvuWPXzd7tndYFd981uagV9Qm2AeFLZJXx7+nR8YLpIGUHJgtqz0xpAjySEZeeL
         q+vOruTYlSsDDdCF/FVipL5vCtIfEzUlE+YRu1BfOxkzjfbbQeGXkfKi4VH70bt2n6WA
         nlvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nXDt20YMv3dQ+Ce+kIKzoxrnHxUkkTqmsZikphdqMis=;
        fh=jCU1E5cW6s05aQ/+sBfQFMu36XCgEfJhtp5LCzaUsRc=;
        b=LWZnUFbcTtbuOvvKlx1L4Fkrx77lYphDLE6FUwiNeH5FraOdHWF4d8/DmVlJ+9G/vI
         jRpkEAe5h9cbpY0iQD8SqWW70uGY6eVbJhMUaMBnDFiVMSXhl0IRFOreTzaI5+dw4MfA
         5sFpnfbI9T5olhLbhv9gSyJXOBbCaOnO6INPoL0caCKYRvFcro6wIlJB8fYswaZ9+BiL
         qVhB4iB7tfb33YcjKT4+G/cMwAnAoSlZ4LBjXGyb6gvhtotlyZr6JERbCsrC2z9vCe9d
         HHJsgTCD4MsQw6eBAB2b64xlD9cebpWO+QLIOMhd6gKmrU3w8dIinMCsDOHW7G+ekn1H
         7PdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347825; x=1797952625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nXDt20YMv3dQ+Ce+kIKzoxrnHxUkkTqmsZikphdqMis=;
        b=DSGDuZAyOYIdzQYZEn3ffgkVneKDUMWH/HEIWcBe1j9Vxn8qh3qH+Awj9fFbf9XkHr
         zvOArq6XOi6thK5EnRN1kbVWVFvkHthzS81WYxRgMp+ka/qlfKxqz17CuAywMLRd+5vk
         K1LeRTFZ0DowkxBwtYFRkR5qOpKmJmIqG1NkpFQOJJcabzTmDsuUbvK2njusJiSSpo/O
         IhcPBkPRqo4N6ZRJDL65E+vhMlAlilJlPARcwEWr6NrxDqlDc2e9ODm78dFv8SAbpR4e
         6Za6guriLjgTd9gCNK9OJRoUcyLSZ2ARM5iQnzsSc6Ao9LAbZGJWpMmk77Kum9w0FgH6
         Am7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347825; x=1797952625;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXDt20YMv3dQ+Ce+kIKzoxrnHxUkkTqmsZikphdqMis=;
        b=si0EXGJhdz2zMrjku62PIzwUsPtGrbarUq4AfsxwsYGo6Y6lMs4xMdxGbkNzGIsLma
         FKyvelEktWN1cJwcw4o12cJBiezJnzoXD9TdkjvngNGtiJTcGHJnzBwdAJxau6FU9KuH
         wT/Gfp7IhGbCtb6WGTCL0JV+EhmyyMQR1Y3AvwEc5MP2Ngx+yjN6vtSlXJjJNOYq9ake
         wEnwVoSHiFBErzQt7CyYqftOAlqYGhCTXZpshFK13OutbkYZLkRxV8iHGDLlSXWcYtzj
         50u9ypcj/Kz41o/CWKkk+33bTqcNdk5UTSXZo1DMKbq1U/KoTh6KkNdImlJxHEGUHPAe
         //1Q==
X-Forwarded-Encrypted: i=1; AL+hErGZwP5V9CmJquAIabexhKe7fNTSLgvuD4vkkpEMHfdgdkONOOuvDnIMVSj5vcw82TCd9BI5HgvyUI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmjA1t3mYTxLdkb1GHgarVsXIGUQvBjeBi1AcKLZBpq+pMC1XX
	iZzj62rUPvT5qCZLA1baDfNXIETtgVUDviA9fuVGnsP8fI7xs898pL44PAsi5DBDTYe3/mgzmBG
	J4bJAfWxJM2q9lK9FfKRgVRWtddRRKE5n9oERqbQRr8/4+JebIeaxsRqVJElKrgzSAWxCoAe9er
	7phVYibkjXdSVSAAMlgMS/bsinUL3wuNcyX5YVcg==
X-Gm-Gg: AZFdTZcrlht0TlePRlA8h+3I+21Vp+pM8iQPWrXyiIFi2vkM+WkSLe6YfSYJoTv9qcB
	JHZvVCwn2x5djIWuQON9wEcn+b7EnxN6REIjafSDPBVJHTyUXw3pd+hSrQybM7+5m2tNrdI5vN0
	rxorwEU207F/Z7+3dDs/ywYleUTEgQmWdxxQAcYLee+Y51E2mV0uPCYJ+sVbN1DpmT2qsU
X-Received: by 2002:a17:902:e549:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f504153a8bmr20784285ad.25.1797347824786;
        Tue, 15 Dec 2026 07:17:04 -0800 (PST)
X-Received: by 2002:a17:902:e549:b0:2ed:1cb7:79a2 with SMTP id
 d9443c01a7336-2f504153a8bmr20783775ad.25.1797347824252; Tue, 15 Dec 2026
 07:17:04 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202152437.664948-1-arnd@kernel.org>
In-Reply-To: <20261202152437.664948-1-arnd@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:52 +0100
X-Gm-Features: Aa3M54o4AMIxxjiZtsUmq6-d_lNGY6SqomXIC29Rh7YFRLhsJsYuBNuUePhOS0A
Message-ID: <CAPx+jO8YqD=_VtzSm3C14Zh2_9ybwtfX1yxJMhEibXxV9PmydA@mail.gmail.com>
Subject: Re: [PATCH 1/2] mmc: sh_mmcif: fix error handling
To: Arnd Bergmann <arnd@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Frank Li <Frank.Li@nxp.com>, Runyu Xiao <runyu.xiao@seu.edu.cn>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Samarth Narang <samarth.colleges@gmail.com>,
        Pan Chuang <panchuang@vivo.com>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2159f1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=TkO1gkbbTH_XnI2Db7MA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+gTHPdMFaleS
 Wk+i2DVcU9g0gJPdjSM/7E10yTS+t4Fp2Wdqbn+R0cJh71cND+WgXc5P44HoyyDxGPa6vrT71b2
 cpK3gJWbs7RnbC4kcCVcPf1hlT/TkUeK+NH0xNKdLfr7xTsfYJQz5s1pklST8Su3HwAsR3jbAss
 b7Tm80SvNBXTj3RHrqATg6aKffFhB/35+v6ABaFxLPC8fR/thbbv8x/9DqMDF0rnTvLuf9tr5yQ
 NxKjFwWNL+BXVO4Bk9fcmKUy51UzLDuppKHDF9B2yjmLYbPI/+sp1szMtocG60FQXTKjaYke69T
 R5u/VybeWgo7dcnGnb0PHR4DvdSt6MsCZ4sXgN9tnsu8tsHrCuuNd0yAbZUx9epRAE7VoxhVFfI
 No6yCtJ1BdKYyts2tkv0FRPuvKQ2VXIqjmFDo/fyFqkAYESNQErZL5AXzr5OqCN17MOLkQDsXe5
 qWd0vcfsahrgstUBnyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxdeidLUPAHkM
 cqYuCjzu1cndmtXv0nEwXzGK7OaXmMUMR46cS4TVY4tz74icADs3Yv0snrEsnzr/pIowMbdvMFG
 Pl/WOmG1zZC5JG5TZJPa9LVGnQuoqBo=
X-Proofpoint-ORIG-GUID: xw6nehoGGbfXAj2jq67SHfoGSNYE_Mpf
X-Proofpoint-GUID: xw6nehoGGbfXAj2jq67SHfoGSNYE_Mpf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Wed, Dec 2, 2026 at 4:24=E2=80=AFPM Arnd Bergmann <arnd@kernel.org> wrot=
e:
>
> From: Arnd Bergmann <arnd@arndb.de>
>
> My earlier patch introduced a bug in the error handling code,
> as Sashiko-bot reported.
>
> Fix this by only resetting the number of bytes transferred
> if a request has a 'data' member.
>
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Fixes: d372d206e6e0 ("mmc: sh_mmcif: rework sg_miter handling")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Applied for next, thanks!

Kind regards
Uffe


> ---
> If possible, please fold this into the earlier patch, otherwise
> this can go on top.
> ---
>  drivers/mmc/host/sh_mmcif.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sh_mmcif.c b/drivers/mmc/host/sh_mmcif.c
> index c6033c6596e0..9850d2ae6f16 100644
> --- a/drivers/mmc/host/sh_mmcif.c
> +++ b/drivers/mmc/host/sh_mmcif.c
> @@ -1388,7 +1388,8 @@ static void sh_mmcif_timeout_work(struct work_struc=
t *work)
>                 BUG();
>         }
>
> -       mrq->data->bytes_xfered =3D 0;
> +       if (mrq->data)
> +               mrq->data->bytes_xfered =3D 0;
>         host->state =3D STATE_IDLE;
>         host->wait_for =3D MMCIF_WAIT_FOR_REQUEST;
>         host->mrq =3D NULL;
> --
> 2.53.0
>
