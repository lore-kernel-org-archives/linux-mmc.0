Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055363;
	b=Z6dh8wnG+XNA8p/Tz1fVvAQ599EAMjh1b5eUgkjDNIQiVVFsJ7ZBsX2/yd+goAvX3qKN
	 kJycK2xs+9oZMobmoRtqUCVQVxU/bm+2WJN7HP0eHdDRyMlZs0Eu4LtRCiM6hkM7SgG94
	 CXVW/myxcoguhd/x7QG8l+PGtwtqBUt20bPyV3ahm5oeejyN1R1rYBFR1QGyvWOqd/cGt
	 1UUNaNMHdxaimrr1lAXbwe8lhw0YYjaG98ScnkGQboQY/087WYA2jz0XT5VqYpboYi75d
	 nkOCgTb/2U1vv47ieU5xHjCH2Wapz7MR1JN9xKjnCbnCnPLdt7rINvWIN8lYxxpV3Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
	b=g8wkIuJhjGh+DsF+P2h9xYJuyxq1NPTBvmkoEfF5Ly85nJnIGqawaa1lnzQ2bqK4Kh8y
	 u55OjfQ/k2FFjwyVIE6R32UIIENVjKd9bGVv8cXi6OKwRfuNykY3Wl0jW6SaaJc2uT5BN
	 S1N39/wK2wWMzf6l6a9Ok4kMzg93ed/9NK1mLs/4PC2Ap8BOyiICNGIMEhX4Edje5qXbd
	 2NEGtH3N7iBpBlPxSZtw0NR5S8zl1LTrSyxcqfGrowsXYPBHUVgmhSQl2LMoqq0Zb5bVO
	 5zBv/LoWWzmmZRPJAs6rRVwOeCyzciyd7OZPHDrZqSk5YYqozEZy6uqI5XjWq7ogYnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8df7OlG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A633606A329
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A633606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8df7OlG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG8EJm1251087
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=; b=STVOtOSkGag8j8VY
	q1kebNGsuMzlN/1j7uL16fHmr/gwMVa5SufmYmRRwxyKB1/SZPqealHIVnAkDwmH
	MD+uKe28pqZ0AlrjxvjLu1dFNJeF7vFLsuL65G8VdB7q6kcKgqelP0HDiUjehZ+b
	0hMQWzEC8dnnYyWJgPLHDKWC8qDy0JnTHGC1mQV0vFRSnSyh57khmOp3YwQffSXd
	LZ7bJBSehwJ63Ljo+YCX23ASpnqHjNgl03rz4JfQ6+KgCTA1zXJKz/wqfeA4lntr
	Jc2OhKEmeEUw5x6X7wXT/P3hoZJ+HdlXdbOMaUF/Flkk++HEmA64GSXC15wp48gV
	ItEBog==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3g15q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 16:16:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so91259825ad.2
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 08:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055361; cv=none;
        d=google.com; s=arc-20260327;
        b=SflRd73IDgfphPOgubyCoFjymcxMFvLMhlCPTmY5JV9LrY8xQGyEGEbPVFfmlmu6Mj
         Ji87dIBB2oPRFsUKaKqOBTdOSQcCBti1xvg0/ES2xr49OS4bzIWzz47c71C6H8Kl6L2g
         uINw+6HFwnv160xZlKu2pKSjZnuc5CRpb7D72lN/UtEOv2FI47/20yTRJam5qE5Q2CzM
         xm+W24pyrJ35QRd2+Q8dAhmk/u6+znzlySy+0ZQlkd8Cz8yd+69r2AUFXEIXgqycWJUU
         3DJ3A9iBkhqXWog27dumfP7abAoUxHYWnSNBgHglMQCN7i3CxCwccePaViIXGA/JaKO8
         HzwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        fh=DA2TcF8n9qvtQRoC8F+3uOidb2bVeLJ4KyRk0w660M8=;
        b=jh+cfc6LuUB1SreEx+l3o8FgdNWZ+7prR6Ium+DvMqaVquLYC0ZvFnpDAMHoVFhLN3
         9bEslHaTOKKsQeFm5UmuyrTwZv5Vcc0YdXL37Nocx1Jb4oTyhuz2hSlrXdbQvGk8NupK
         hA6OXYGp09uAV9gr/PT2r4pt8gkTRRjVBN7C3CKRZUZZyCjGXfRViA1LJQS4RVDjHlv7
         eCGF+9UMo73oJdbgMeRZu/DsN1oZqdPXK6i2mFUTeAQ9EDoASzJt4FNFSF4A0a1e7Lam
         RCUBR4oa1neXa6z6i07GOfXeiIZ3znTwmqw6KLBb/Pv5soSXtBGIrRbkMdmYm/sLpB68
         BBRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055361; x=1796660161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=T8df7OlGDQUUqcVYkJj19A/lvU5YuTg/XaPQrqCMlQICPSB3G/mV7FWRPKpskKLjQG
         znE1kB5tzrY3B32H/v/G6/mpVVjNGBwEcgtTidnOI0bmNyQ5vo9gW9B/WVG95wxsou7E
         KG36rKM8Tw7o2t17gG3txV7NfNOaPy+ETZEd5cIrR0uMFGGnqjkY1jaHoTR1up7XyOj0
         u/cCiRBQvW8X73/5bWnEorhLvArQ1i7jDd5PVmrR+LiJMXPodlAsjNsCAoUIouskfU25
         +NAhbILa03NAn5m7p3gErf/uqHcize24WyQwtv43QCUZhjjkMjJncmtD4W91NYbefOD7
         0tLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055361; x=1796660161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=KWuyFQrwas0NJCRN1hgsKpAjxHgNCzAsJfWG+1x+4Agj9M0vSaarWHQ5skCzJ39sOK
         iKFOG0/XW0EDhfnqlJ8JDdmD/Sjw8C7cS6HU7LDuOEAovbUogoCVZxh279XOqcofjVHA
         ODqewfQyNwGURE4L66CkUYqEjBci/S8xiq14gDml7FjoQpXn31G7qMYiijSUYxdlQw51
         rsjrlcXhEAvVNEnYb+ZRZkp9cBu1Wdt4+CQYuC/YYIdEHpkp8CeeFlwdjqplD/Mfz3se
         R+hwWUyPI/EENOu9KCMCL7TjwjqgBYe9BjGCt+4vv0C40eS8RKDwKrc5txTbrm65u9JB
         sucA==
X-Forwarded-Encrypted: i=1; AL+hErFTS5qoK4D2+9bdMSTLphA8LvvjZU5lnr5E3FoDuaJR+7th/TfmtZmWRNegsdV1FMKXZdd8byJJisM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eX7b5YN9sIXghIOAGbwcPOfa92Xos9TCG5brScoykXD1dZI7m
	Eqln2JyPf5dyVApqInHr14SgeA291mF5/zKfTGBRMllq+3ko7OSvkT/rdlMheNvdfHj32jMneWp
	XzYJ6De2QBSP71bun2kyqwSmaibcAbNTJuCn1MvbxD3oAhXkwP4lAIp6i5Sv2AizL65ibYYUlpD
	Sw5mEAai3jQHvfHwBd+yl5RUOgYiWiCXFmmDgnnQ==
X-Gm-Gg: AZFdTZekGKyJfeawn++1f2+NSIDcNQWsPAXXhMbOvQMTJfRCnNQfHxW5EOjbOX7YfDm
	R1ZyqT7fGOe96NK9v35KGKH6pFpYPxEC6mND4MsJMGrmim97GtYp8dQCE6JDZGwAGd+zzeUcvhH
	dt89BE55Rgsm3QqBFpCNt+XOLdVbIqSA8a600JWGFvb5kpTGMHrthXtpNGUQ==
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id d9443c01a7336-2f03edd6e5amr359436995ad.0.1796055360843;
        Mon, 30 Nov 2026 08:16:00 -0800 (PST)
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr359436335ad.0.1796055360047; Mon, 30 Nov 2026
 08:16:00 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120155211.2535908-1-sean@starlabs.systems>
In-Reply-To: <20261120155211.2535908-1-sean@starlabs.systems>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:47 +0100
X-Gm-Features: Aa3M54qYh9tnBEhFclrO_Sl6fuKF1weyhLeTQSBUSoVfUiud4Gknqzkj-_A79GY
Message-ID: <CAPx+jO-Ocpq7K-W45adznCXJG-8K1Vh6xJxfjGcyV7uWpg86Bg@mail.gmail.com>
Subject: Re: [PATCH] mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout
To: Sean Rhodes <sean@starlabs.systems>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Philipp Jonas <pjjonas@web.de>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        regressions@lists.linux.dev,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: X2JuqncLRG8J8ATRxik0ZcD4dxIeiblo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX/+csBTcXDE9c
 cJdq8geiLihF7EwXVcOKHDcfOZBzMvtpw3iHH+poW24+/BokQGbiO+vccqE27Jq37fgzuVURdH5
 ewvHORMTqTnbk17RGyzWIRjb+dTw7CKJPZcZgYgrwCEAMfCaTGd0rxOZ1UjYaPUAfjnJ5NAkHiQ
 G1WgS5s1tqLJNOO2i8J7L8tyd6wLMU6JtKLY6T6i+j0bE0y3THVKy0MM0sXq7txmIaPK9rAwBgk
 I8Ub12jyxBn5o7RAthdo82Zs6VxL1lmc4cwSC+p0M2AhnUl0rKvIEbASPryLWmT8ImBL5CoJWgk
 BMaO/9DPceoiuJP6ljai+TNcnDX3zcMFd+yqCqvOuX5JngDsvfVvziuFieTXHTZZqMjA448w9tZ
 sNAShoCOKwY6hwIjvSRphl2c5ZUdfcJ+HsCDkd+ytNkq0j72Vs/M3G/V/E+EY9sNY5q+fjvSkE3
 LMobiLOlUXJbd/fy+wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX56iXGcPRkJ5T
 9j+pvtNawBFA3rXe+7V+p9zbTf9L4J/+VM8VJ4mfx3aPcc76KRWLmwL4rOXtdaVs94nJZaVMXOI
 so5wdxVN5fHWoAwKSmBU961Hqwz8sGk=
X-Proofpoint-GUID: X2JuqncLRG8J8ATRxik0ZcD4dxIeiblo
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0da142 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=-DhXo_vjHdASzozNos0A:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Fri, Nov 20, 2026 at 4:52=E2=80=AFPM Sean Rhodes <sean@starlabs.systems>=
 wrote:
>
> According to the rts5139 staging driver, SD 1.x cards do not respond
> to SD_SEND_IF_COND. On an RTS5129, a preinserted 2 GB SD card times
> out on that command and the driver then rejects CMD55 and subsequent
> initialization requests with -ENOMEDIUM. This prevents MMC core from
> trying the legacy SD path.
>
> Do not suppress card detection on a timeout from a no-data CMD8.
> MMC SEND_EXT_CSD uses the same opcode with a data transfer, so retain
> the existing timeout handling for that command. Keep refreshing the
> physical card state and retain suppression on other discovery timeouts
> to stop repeated probes of an empty tray.
>
> Fixes: 7185b6d33b17 ("mmc: rtsx_usb_sdmmc: suppress false CD after init t=
imeout")
> Reported-by: Philipp Jonas <pjjonas@web.de>
> Closes: https://lore.kernel.org/r/523eb7d1cc0811df4a5e4c534538f3dd@web.de
> Tested-by: Philipp Jonas <pjjonas@web.de>
> Signed-off-by: Sean Rhodes <sean@starlabs.systems>

Applied fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/rtsx_usb_sdmmc.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_us=
b_sdmmc.c
> index bf37fab233cf..55fb83f29328 100644
> --- a/drivers/mmc/host/rtsx_usb_sdmmc.c
> +++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
> @@ -879,10 +879,12 @@ static void sdmmc_request(struct mmc_host *mmc, str=
uct mmc_request *mrq)
>  finish_detect_card:
>         if (cmd->error) {
>                 /*
> -                * detect card when fail to update card existence state a=
nd
> -                * speed up card removal when retry
> +                * SD 1.x cards can time out on SEND_IF_COND. Leave card
> +                * detection enabled for the legacy initialization sequen=
ce.
> +                * MMC SEND_EXT_CSD shares the opcode but carries data.
>                  */
> -               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT)
> +               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT &&
> +                   (cmd->opcode !=3D SD_SEND_IF_COND || data))
>                         WRITE_ONCE(host->suppress_cd, true);
>                 sdmmc_get_cd(mmc);
>                 dev_dbg(sdmmc_dev(host), "cmd->error =3D %d\n", cmd->erro=
r);
> --
> 2.53.0
>
