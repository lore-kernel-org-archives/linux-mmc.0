Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347822;
	b=RdR6WdeOXqF7+qPOmOgqzGt5HfkhtsPXN55532K1yBzDOJOnFJmDbYQUKwKkOJ92yDos
	 /hTtYLQvmMzyrINJPTPxcIqcLiM0B530IKdHbQtPLINY6VEb3EDGIbx0lnxaPNEkvG783
	 3CXnWAOgkUde0YmgSQFFswbOAlRPIeZemQNAiAyyjaf3dTcwwlYphufqjcSy9jzuWnZOa
	 ZvOHcxdOpSNIxYi2zEghwqC+jQl9z74ngSYAmbALNps8DFulxD2Oc0IWeh4ZeKLHVPqM+
	 6uk6Jt7TpusK2KjOuZLSK0zTzDkbQILIrGHP9N1nK9NlFz1oB2USnjxxTzB+6Uhg6QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
	b=3Lezh3Zaz70ExFiphcYQCLvjZTgofXAGOlof5sF8iMKwpjKgb04L3pYy2o1V5ApwC20e
	 WbYOYYzogYIjwAxyPpoo2ZVidAyci3TvUiK1eiICNNSazGMaKw+cfGHaYeBmHYqo6/tv0
	 zLsPUDg4Hyfbi/mGIQnr6ea/ho4hgv9xnRZ7IqrkbRxrj1Ftcmo5M4bCsZ7pL2/1IOeVR
	 OesW6lCPmfOj+8WkcukwXCrcaiKmAgdf+9cy93fKLKJmDQ94quIQN+DDuEwx8ypPik/gR
	 x4dAmAQYxL8c2tQDxNvzharpRynt+mgleq0tib0UJBkirEB3fjLsCuAFmna+pMauULQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7AQnyvk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxXOA53S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64311606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z7AQnyvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxXOA53S
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1r7x469295
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=; b=Z7AQnyvkNhFed3dK
	TjfrlDaDhOUg51aK1brljQqIADpbXPQKw6dvmwoplN/ESj4cnuFk9nSI2DvlwtBw
	minv1fTdssrkJnZyeyr7Lw3l+g6QPpYvnrjTCdxZQ3qDVXm6dUsAzLvhKqK0TuVz
	sJxoZyfJtblKT0NOBgqV2zUnmAnhxE/h+Q+ZRrAelu2uefO8Jd1thmfcabqryCuS
	BX/zo0W+3GZCOTgayzTCxxYomzvD7P+iYEX18v3F+qbLFYTMZq5TBNrxb6Yl+EIy
	t69NaY9FSnFo5oLR7kNjG79l6yEkB3rpfZPn4lo8AyfpuLcCgVrY8EWeNGAyyrkA
	whQvgg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt27x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso1074805a91.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347820; cv=none;
        d=google.com; s=arc-20260327;
        b=OJoLOfX0/cdobAoZtge/iFVkb/wd1NI5ziIRQtcchBUosIlzsb+dz17NK3gqPSlED/
         /tmf+mj+KYjCYntsQqXDd0aqItpQAm+axOiCMxxsVVFX3hR6VEDcTJc3DqeJyd5BdkbH
         60wp4C17gUFq1NNLcneXUFlDOXao2WK5CmRllDzdw7z7F57+vcRihb+sp6vtO3uECViC
         9rt6Rq0MWzZglRlMIZ+lZKj2baJrEv35UZGzdKUeknInTeogXOSXB1tJCcqC1T324M9H
         fSkyqZ3Ik15uTvLj7rH+DlvukPqp64hxdRIWseTGjLSIv9YAZwm77okH6y5WlItrL9nd
         comA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        fh=5MbrkkIcmoHtl+9+uInXuHoVEwtCBnyHRxb3DxhZHuU=;
        b=KEXxt7/jTSkLiir31wr/dFjNEilzEQxO99FaJgkx/oTFvTc64YscHsVWSV8GWpSjEd
         VdeowuMdOrEhFMaffNImgNWgTvJKYwNrcR5JJnkhktH1dBcJC5KQLUZcJ9PJqtwYM89F
         JGYkjIA0YB1PrpWxsLd4W8iBP1M7Sna2+UHdPGRSshmQh3wncL2gjlL2a/Qq1yS7vL3t
         uaCzd4Ete4VSC8/x2NFjCoN+WTyMyslHJP0yWpQ0LgJhVrOfOUeQAA3WF/6EjpNA6f6T
         IB7lWgGpJnZEbYsdbRmThZQx8SuS9D2xIeTjnU8EDovt9lPTxTUf47JmHewnFXe29pKD
         3D4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347820; x=1797952620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        b=IxXOA53SZFCGZSRGCgJnjZhSvHBSy/6Lv4sLer8y9qrFTNgGi9ikTC9Yd3c7h/kOqO
         tq14kAiCT6UAKezgzuef657debUMhaP62AeyaGs12WWEjjSv2EBc0B23fmRbNxN9/N9X
         0FY0d1g2EHb+oUlgJRGfowDMBtGSY4Hhd8o5Z5ax5wzHndiMG4mbAu8obWCcNd8unf5E
         gvfpP+fTtlZVi+MCLOg/9NwTUJaV3S0MINj9pNqyAYPItbhVVcE22mVBSDpQiSHK8m8k
         9GFl1o2nUfq99f6miHHCZIIn659c2qFY8sMKeIcy+DKf9QEK5k7+W73Dww87qP6KExG/
         9yRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347820; x=1797952620;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqSJ3ij3Keco1/IxloxxMPL9bEJgCkTewOSVcmcwerA=;
        b=K5dBYTro/YEGeS3/QlknqfDvDYMLpizUmhwz6O5AxXuW5/cOHWAhgN1iwUkKlMWh6z
         YGSyjuiCYm8a3dwj+iUKSlQlanWLzAcj5891S1HKqGO/O4zQQAPyXVLtE4Ep8KyJgBRm
         daOLwjdVqnh8/+rlz3zw+rEhNKjA42K4NQIhtf1OP3flqujIllK0jNdLa5Ga7AfZV4d2
         RPa+Q24+jlRsuM3IVywfrsofAp2BNmNmoxzBTz3PWLcd62P7Wy5dv+xTcIMRVJ5Opveb
         EkXOzhsAB70cVtwGFLS+hR7DWS9WS/pnD3mzbUsrNCOPToVcjhUIK+kt5veiink9epu1
         iX+g==
X-Forwarded-Encrypted: i=1; AL+hErHBIZj3RvhJblLWeOuWWTXY2NZECcz09nLs/Gsd5YTB+VRP1j2vv/bWeJI1OcJajqqaNoIyViUTrTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl7eN8q6BMYnbKhVpyutkV1Vn/VpJDbcPtG9WZSP88+fVY1xRP
	7f+8W31VUoOG1rmuthv53mTLOWiqI8qj8gX/NL72DxnhXbMAdFdptJdEkyp5OxmtgfYa+SNfKnn
	btS5Dw6ZCuAKzbF5jbP3Eq+Q/GJXu+6ItVVVcwmj/0xoeszXcE761B/VBT1VG0Oj5vsywFf18Y3
	k3K8/J7JSiCl2gmtItAQSOFS5neu/0lJCDCqzLUgPUcVeeMQ==
X-Gm-Gg: AZFdTZf1Sxp2SRSqxo47LODoZK1DOjzp4nTUMkQ/h3IZGMulvU+c62UL7eV0PxBeTj6
	fX9YlAZDk+iSTpzmbEK3Y7oO0b7le/nDbn+BmCfniHojNT7Ceo78gJkIL6HbPwVGF/AV0SiWe2w
	5wJd7P9X0pt9C5VtrI/vFmkgXpHlZCZp/zArWWRV3VUz4g848vGsxshkchYTKTjyQpKCjq
X-Received: by 2002:a17:90b:5586:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b931d1437dmr1587938a91.32.1797347820499;
        Tue, 15 Dec 2026 07:17:00 -0800 (PST)
X-Received: by 2002:a17:90b:5586:b0:3b3:c6b1:2277 with SMTP id
 98e67ed59e1d1-3b931d1437dmr1587903a91.32.1797347820003; Tue, 15 Dec 2026
 07:17:00 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202031647.1690622-1-ericcurtin17@gmail.com> <20261202031647.1690622-4-ericcurtin17@gmail.com>
In-Reply-To: <20261202031647.1690622-4-ericcurtin17@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:48 +0100
X-Gm-Features: Aa3M54qdV-VYaLh_025EqbLqCuA88bb1vpn2IjE9Xiv0AidTOXFdqQwVo5dAuT0
Message-ID: <CAPx+jO8cEwfnOmqqrhrsKJAQewNUm_v6oCWUAcLxt5enMi9ypA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/13] mmc: mmc_test: Allocate the scratch buffer
 with the test buffer
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-kernel@vger.kernel.org, Eric Curtin <eric.curtin@docker.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: eUpje-R6G9JxME2FKhOkfVKQTyt69mHb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyWq8PRhm0xSZ
 gIuryANlWu/dZr0IGPtPdX0D3zIBAAiMh24DMbdadUQRfAYJ6BMuvq/6P/jOvKp1EsM0ZMwkl+V
 9PF5tHMZZIw9fiYBDX/6mHlZ8XuAgWw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2159ed cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8 a=n6MYwUk4AAAA:8
 a=LuhRuMAktrtqhxw71J4A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX2dzUpD8E33zb
 93AT5APwUye+/BvXbLkiiOd21QSlAdxgRzlDE+tPgO71xfNvDD82tJXIGRAeKuaKLGyP7+to3Ix
 CYbrojdlnsUTaUrEpEqzT1c8g7hRNQMVCvykV1fsZbrQgeQY8N4NRezN5DyG71B2dYVpztLvzEI
 8dsJ1e+GU9P17sCq+njzYFgcY/c48GZQQ/YYWJLjsaixSBJuDSuoEelOwBC0rJLROT9QjVyRG44
 k2lGcGMqd5OYS+JneONwvdTi23RIugvRJSDHy9Rnq3SdeG6DHwWco7R+Z5ttOmdXGeJ/2/YJv5K
 vab6Sqcx6uOYwBQPCKpyRDROdC34e74XOW25s/18znDDdtaim6M9C+eDzaXeq2AbGZfYW1hC9wg
 eMo1LEfqK2G0Q0gxQTAnJrSE6xe2qDvBb6RMHpn4oZvdgQqTvFwAeVVw3ilNO0Uul95qtxarFqC
 /36ie67ivVkrDALb67A==
X-Proofpoint-ORIG-GUID: eUpje-R6G9JxME2FKhOkfVKQTyt69mHb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Wed, Dec 2, 2026 at 4:17=E2=80=AFAM Eric Curtin <ericcurtin17@gmail.com>=
 wrote:
>
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a
> compile-time constant. BUFFER_SIZE is derived from it, so struct
> mmc_test_card can no longer embed a scratch[BUFFER_SIZE] array.
>
> Make scratch a pointer into the same allocation as the flexible buffer
> member: allocate 2 * BUFFER_SIZE in mtf_test_write() and point scratch
> at the second half.
>
> No functional change for compile-time page sizes.
>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..686e91b36ab6 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -138,12 +138,12 @@ struct mmc_test_dbgfs_file {
>   * @highmem: buffer for highmem tests
>   * @area: information for performance tests
>   * @gr: pointer to results of current testcase
> - * @buffer: transfer buffer
> + * @buffer: transfer buffer, followed by the scratch buffer
>   */
>  struct mmc_test_card {
>         struct mmc_card *card;
>
> -       u8              scratch[BUFFER_SIZE];
> +       u8              *scratch;
>  #ifdef CONFIG_HIGHMEM
>         struct page     *highmem;
>  #endif
> @@ -3088,7 +3088,7 @@ static ssize_t mtf_test_write(struct file *file, co=
nst char __user *buf,
>         if (ret)
>                 return ret;
>
> -       test =3D kzalloc_flex(*test, buffer, BUFFER_SIZE);
> +       test =3D kzalloc_flex(*test, buffer, 2 * BUFFER_SIZE);
>         if (!test)
>                 return -ENOMEM;
>
> @@ -3099,6 +3099,7 @@ static ssize_t mtf_test_write(struct file *file, co=
nst char __user *buf,
>         mmc_test_free_result(card);
>
>         test->card =3D card;
> +       test->scratch =3D test->buffer + BUFFER_SIZE;
>
>  #ifdef CONFIG_HIGHMEM
>         test->highmem =3D alloc_pages(GFP_KERNEL | __GFP_HIGHMEM, BUFFER_=
ORDER);
