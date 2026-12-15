Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347842;
	b=0gt7bxyJW14ZKSjTCZxM8x29GmlMxxTlHjQTCOvdHKJcwOWP9RMIVKMWtESbxhW4Hy5I
	 uhum/ChDME31LI8AQ376QQ44MSr0r4DGCYpu4H0BSUPj9HgTclNO5kZgKdmf7Gv/NJeA/
	 qwmhfoQzVLgEHknmdaTR5I6Nc56ZpDICbL97uMWQklZ97OUMRvpXd58JMqW+m4EZ77+AY
	 4pteSm4yX8Em13iNmvDvz8skfLi14A51sfa5LxwwYj6Ro6eXCg4P64dwOH7TEIdqwjHjG
	 ENqow1AOgyClwiMkbsBo5dK8aXs61QXcMnMpzBFADNuz22oolqLsODRvcSXyyHbTkvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
	b=Q77I1l8O0TH0pLHOqClErGbwJhC8tEZjqzwoqnroSTAkvJ0QbduilyauQUgfH0l4PSfe
	 9jOX03m+g/RExitDsdef+YMvL2yzUQZcsYiZRNW4DpL8tPzZ80q3aUnrc80y2iqpEEPOb
	 35GlgyC9AfTm8TtWdUph8090ii4IeUexYwV5iv2AUST59wLC/T7nLvSD24LN26MDoBrGs
	 pnvPtWEzRWXR38Xk/2de/NzOlgZbrwLtwyPP8k+Vk4FAss4GcW/ytGV14c7JH1OgKaVhJ
	 qZQ2FDyV0P3cyJ8Sa5lnEh2fgozTDgVBn6HC3ebq3BJv06ouyBR+E2xaixKdeeVHQuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlPoSSJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UF3TQkMJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83060606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83060606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlPoSSJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UF3TQkMJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18IX1238283
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=; b=LlPoSSJgP93OG1ye
	97Y56K+HFAW3rw9wl9C1MzOK5lRwxvJ+RJNlIok6sTFX63JIdMcCyb8z/aVWieqS
	1pxHRQd4harU6spQqcfCztI+k5mrgHLwXs/IsVWP/UgJMMQk6i6Y/75zu4c6Cn+A
	LxOilC9rMVXv6vanN3amygdrpoInTlA9jkXbL+cRG+DtV80GFknivMGcY7FXm6Ol
	M2Bvt6NGaGlPssd/yTm9qes+WUpYiyXD0jNHs8Gigqmuvu6nCwAqXafMczjy5Zkg
	h0fN086s3Qn2UanclMx8DevW1fMuxtOCtBbnD2jD2io6MR2AX2zQfH3jzqkazowo
	Xmshow==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjkam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:20 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso936987a12.3
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347839; cv=none;
        d=google.com; s=arc-20260327;
        b=juoM6PMjwjA3cPLAxcjPQFXPMscSl965pDUgnYL+t4PKzvlV0GoueHeV63pwdc00KX
         +fJuT+1VKn1tscjFuuh+o4GxYtWJFpOHqCJ0uw1FY3Mag3FRdFQzi3G1HmB+n3tFy/W7
         wRMz/KLCzzMAYqHWB89ty+K4gHk70JWdc+VIP/WqapTvJ+o4PGCWC8+Ynz08OOIzPKCP
         dOZTaWZJGZVCUTVqBgAFGNV2g6aRNTbbiueTQeA7Pk2Bb+BsaBLeVEOo8giKNLSjGALo
         nPsIxLORuAEDxRn+O0ipOWdFZLklDugD2+9uHD7CAih+82JQZSdFbDSARUseyonhMUeh
         czMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        fh=eMwYzK1KSD2myQX66kLKUCfdvxoRMRiVelIcqb2pEXs=;
        b=errCOx58gwnuSr77gZF9O2/SCdUUFnYeCEJCuWDNu402yhMEMw+vEmlv5XDXvxai3x
         iv4sA3/1J2juKCdkS/dJaZyWGTgI1QxGbfED/+KXdlPbphm2XwACA4o5+gNIGmeSMbZ7
         fjG0xWNiQJllOsdS2l6sXysiK/UF404N4ymvGLglVHmWM5BMSoeabJ9mEFYn7hSssMjj
         0mxVxQ/KJUv+TMj1XHUrCdycG+hDMxJ0lnLupbV4iUwa11t3q2bnKZ3seFoCMICxARHL
         lKCc3jIXsQVEfGhBWH5BpvWtIv2Ylaa8rcg8kec+eiYV0oVfl583BvyQp4/i9wULyEK8
         Z/Wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347839; x=1797952639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        b=UF3TQkMJjD27KvocWWBYmvamA5wOlLBx4IMLI9Gz0Vr0zeZ9rB/p6XYQU9eXLqlLGw
         arDzdzCyTFsiyQNDnn+JaVUSteziuT/e7AGqgEStkIbm5TMfcMCEDVNc4vw9ZsizQsUP
         GUn2uS6zKUK5aPR72vGAsOOtYkQkxA/97226v/3EQT6n5JFZZm6BNtPRBhdy993AAEcd
         0PKp07XMuNZJ68okW5OIaT1DS1LrJOAw4EWR/7c48MR6tMnevMQ1njdgZsRNS3IpLxdh
         abmPkcrRROy1JK6CwZX9F+BobIsP7tWvGHoX51KhAZEh3RZmv3B4RZOwpJiDfsTuDnLT
         CVPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347839; x=1797952639;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAW/VXe6KsGnCtwpw3jz5/PhxKtObSFSCKjOJmCd3xc=;
        b=PH5drjT0jjrWUZ0W6Gg9dgIWLD8ICNBFfV6K1BHxqI1YFOi91kzYPrxVHcWHHZb4Pc
         2+FZGPrqSyx2+knflqzkBiypU8/kDdRflsffQEl0+VSkIRgy6cQNb+s8n8pLjV7IF8IH
         K4Icy1VLJljlIl0JUDArluZFq2d+N/TsExuPXAKGNVyGswerJ/VrDK+QwZuVCxJ2SP5M
         hG6bPtboKvNDytZfoxU9834TDJC36lfhh7w7CdB8JhZxbIpzO2RzZb24LYsIXM5XjDmj
         6YDLbcXQrn25p2wQbA6gOOK4ShkSfphIyD95Co57zar/ce0QLAHd87IxLlKoQY++4EuW
         HwgA==
X-Forwarded-Encrypted: i=1; AL+hErFW2uJLHsYX4sWlsZRg2J6fjRKKYWpKh2IcWuHU4ZAHNNb/IuLK9zQIFAOn17INEzJ28QPa7IJZUSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE02KgUnvCO3q3J91ZVyTMLaIG2ukly/M3J+4MJHBuZvLGk7kbO
	aVN7gQ7BjFTH/3+OmE63woPZwr1igk1wU3MKlddLBywmlqALNRKwIXy/cqfxiOm03+Q0xfJDnCZ
	bXdPSqcW8VGwbjxnLXluJ1l6ayTQuXfN6VWDvQvF7wF82HrkspfKLbp4c0aICCHWnXj7oPJ7gb8
	SQylqZzmy9Ez91OAE0YAGEEPSsyO/wrxRgqLV2xA==
X-Gm-Gg: AZFdTZcoW9Zpm3MrrnBJ2pGX51055C7xdwt0Bc2VAYj05sdPgqGkL8ZXeTHJY3hu5+8
	CN0f6ezCjzGNxbBSDapr/SfJCUVV/hjNj5Q/k+aktKEgWAcj/gQqbaUgw/InYn5M1nuUvwmxItG
	uurxTM25N9L5OlvdqoBR1x5JHyzJW2bQvvPm9D5LusUsxemqAq/ijyEo4zz2laAY3TV7nX
X-Received: by 2002:a05:6a21:ed13:b0:41a:adc5:a2a6 with SMTP id adf61e73a8af0-423426f260bmr9338918637.30.1797347839423;
        Tue, 15 Dec 2026 07:17:19 -0800 (PST)
X-Received: by 2002:a05:6a21:ed13:b0:41a:adc5:a2a6 with SMTP id
 adf61e73a8af0-423426f260bmr9338874637.30.1797347838957; Tue, 15 Dec 2026
 07:17:18 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204062230.10387-1-pavone.lawyer@gmail.com>
In-Reply-To: <20261204062230.10387-1-pavone.lawyer@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:06 +0100
X-Gm-Features: Aa3M54rXgehJLUK-dw-jp3I9fHWwh-0MyzlkEtF7KC8h_XiBa28You6NrphnB4k
Message-ID: <CAPx+jO_ovBSxnJmPxqdq__9p6gTtcUAG+LXhjbywREQ7jRs3yw@mail.gmail.com>
Subject: Re: [PATCH] mmc: dw_mmc: Demote the data timeout message to dev_dbg
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-mmc@vger.kernel.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: xTOLH-P1czceUxsGWoVZG4Qv2Ci1yp4a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5fbk6CvcVtgC
 rVftwO6fQ18LcrDKQ7wHWTlNMKuG66NtxaPHLAuQz74uxa0prUElafUefA0nf4r9D73XbRyzPIu
 +Q3ODPGkskQyfqypCIx6+y2RooS2dTsoQ60vWVE5XaI7Q8TJuwOqi5K7Tp/ip8hL+rzengHa49s
 r1S0YqSZ422LmbSKdYwZ9pJwX78PDIoYwLZCalhd76wq+U+eKTQmc4NaoO8uS4YoyU3OIu8rpEB
 LX0JgBNNMxz13rtpf261wTPnuLh09jw6I8SqfxdTxWbw+3/a6T+K4vfNaLm5IZgHpmNPOE9m7Ly
 fNRQf3kHMegryi/OTawWJpor/Q7W6kI1AEHn6Yo4oIExhvmzE0VGXSd/ha5Jo4yM9XQQ/l5J9UK
 7OB4/GrzKuz09LagTNsqQvVm3i2nUH/tjeomWefXz5An5EjGzW8OUhOp4mL5hye/r45vDgIlaBT
 fdyWDoTGvWK1hmdMiNA==
X-Proofpoint-ORIG-GUID: xTOLH-P1czceUxsGWoVZG4Qv2Ci1yp4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX6hmyPgOqicV/
 8zo3wvh4gOsGRTn3zwK9M9HGKKiZuGk6swpcUqzY/aSNl3+1Vwb8y+Zj6QbuOZSLHEni9ube7Wb
 kWwDwPy+5xErA1tFuCKhIW30tcJjokA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215a00 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=s8YR1HE3AAAA:8 a=pGLkceISAAAA:8
 a=jAOIXn2G5wU-MoNB-z8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Fri, Dec 4, 2026 at 7:22=E2=80=AFAM Francesco Saverio Pavone
<pavone.lawyer@gmail.com> wrote:
>
> Since commit ec0db371236e ("mmc: dw_mmc: convert DTO onto the central
> watchdog") the driver prints a warning when the data timeout watchdog
> fires:
>
>   dwmmc_rockchip fe2c0000.mmc: Data timeout, state 3
>
> On a ROCK 5B+ (RK3588) this shows up once per boot, while the SD card
> is being tuned. A tuning command whose data never arrives ends in this
> timeout, the request fails with -ETIMEDOUT and the tuning goes on to
> the next phase. In 17 boots of v7.4-rc5 the warning was there once in
> each, right before "Successfully tuned phase".
>
> State 3 is STATE_DATA_BUSY. The old dw_mci_dto_timer() handled a
> timeout in that state without printing anything, and the data errors
> reported by the controller itself are already dev_dbg(). Use dev_dbg()
> here too.
>
> Fixes: ec0db371236e ("mmc: dw_mmc: convert DTO onto the central watchdog"=
)
> Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
> Link: https://lore.kernel.org/all/613ac7d8-4bce-4764-9234-7686351200fb@ro=
ck-chips.com/
> Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> The "Command timeout" message next to it stays a warning: I have not
> seen it in these boots and the old code was silent there only in some
> states.
>
> One boot of v7.4-rc5 with this patch on the ROCK 5B+: the line is gone
> and the card is tuned as before (phase 70). I did not turn the debug
> message on to see it.
>
> Claude (Anthropic) wrote the patch and ran the boots on my board. I
> checked the logs.
>
>  drivers/mmc/host/dw_mmc.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/dw_mmc.c b/drivers/mmc/host/dw_mmc.c
> index ff0b25d287a94..897936252ea08 100644
> --- a/drivers/mmc/host/dw_mmc.c
> +++ b/drivers/mmc/host/dw_mmc.c
> @@ -150,8 +150,7 @@ static enum hrtimer_restart dw_mci_watchdog_fn(struct=
 hrtimer *t)
>         }
>
>         if (host->wd_events =3D=3D DW_MCI_WD_DATA_EVENTS) {
> -               dev_warn(host->dev,
> -                        "Data timeout, state %d\n", host->state);
> +               dev_dbg(host->dev, "Data timeout, state %d\n", host->stat=
e);
>                 host->data_status =3D SDMMC_INT_DRTO;
>                 set_bit(EVENT_DATA_ERROR, &host->pending_events);
>                 set_bit(EVENT_DATA_COMPLETE, &host->pending_events);
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> --
> 2.54.0
>
