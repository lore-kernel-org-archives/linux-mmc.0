Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511649;
	b=Jxr3w8jSKxhqf1jnCovWRVsFaux2KxMBI68lK+U+3g1Jg0jO0j5CslUZhyS12XvZwl4B
	 FeURfsqAGnkIHpOTSIB4tb3NXAw2092N8a2IamHcABEN4PRULD3K532NjLdXgODDnXu2r
	 URsP/Fj8EFZgNt2+cx3WptkBF0QWNJcS397SSs+T2aJJIwTO+iWxYeqdZi5K/KK8AfEOl
	 KHm7wvAuBTtjqsCCKyYyvKLv/2fs55+A7HYBL4xFmDasSvAtUhNPY3zhYdzcLYMEm93B3
	 EkaNX3arUS1M5hyqMVvBz76pNNizxShiut/FIK3QjPVGwNiTRhBG3xYh9VQYqzEJROA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511649;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
	b=d3iHjCo3DvgyJpfVHptZJZ2Rd0v8IUP1OI3uidR0YUN7YxN8tpPCqjRkOYkY19ULBpZc
	 MS7FgPd/s9lM8pmCBWQ7401ADpdFNv7dEV95XT9Tp9tW0sgQy1HSsJ1tdkLfM7r42R/es
	 z4+0lH03SnspgnsY78KybK8mjPuHlNVk7nMK0fCaoPUS464r2m0n+mnfMQKtc8/y+hpyj
	 ppTfqWyZIuW7cIk656Y526KFUY22XJsG4Filv6cVzAFOUCnFW5H8AulrpODQqDzyjWqIA
	 tV95x6/qEKevB5jqP7q/HBwKnG7BzJUG4Ifh8XEgqALdQa3J0VJ4dzaxA1RZnTPGuyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghsLm76L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ns2y/51k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44D9606A31D
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 12:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ghsLm76L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2y/51k
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQLAQ1322267
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 12:47:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=; b=ghsLm76LLPYkdf28
	BbYRd5pTZYXMFmYoYqt7Ew2uJdQo+JloeKu8726kk1Q4wlHxYwMyTmUCh+kcGKUY
	9GTSDnhBAQFGfx1ZM1vWejTfIfWvdSxkRyq40bVZmFYWb8xNsKJCp37tR6XkgERu
	gf+RdJvPHHYrNyiBHZacLx+rE5pk0st+eF2FdUpQybRkd2wq6u1OAJDCpPM9l2gq
	1BW5AE7guXlUiXozC9s8dcfBf0euCQ3QIVbB0nni/kqQ+DN38uu7niMG/oV+XpQV
	jp2P+o3gY2EPeg/aB6+iwc61f2Q+SCjP5n6vdveXHI/XoOtfeYzAYwfZDtW2m2nK
	I5hLFg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegr1j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 12:47:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so554081a12.3
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 04:47:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797511647; cv=none;
        d=google.com; s=arc-20260327;
        b=HyHaN+gc0A7zinRDySRcKdYq/ulOlheK0Kiku9/6iBino8omAFzvz//Ho6SptDhWvQ
         oaszwl3KuMbqnhnv6CE/haHxZtV1J1cNMMwAFx7GDU1HGweBGWvMHqCiEZyh32tkU8iI
         /T0mOzWvONO4LJkC9mnadSS9Vk9OtdvhMqk0FkwbNaYVk7mdP/xESdS6TnmlN/4ssvDb
         gYng1/D2UFwGk1RW2lii25SH0df0DOdwSp92foIbfJxe7MgoZm/BvM4d8nb4kB7jfIbm
         hHMndJTnZT+y6Sa8MkEJRtUangpQLcs57xCHsZKumAVYXZbPbKlSdW4Wdn9yPcs3ijHh
         ZFFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        fh=mCwLo4NT2dfP6ntTSqvSh0OKX9+R4nuPc1h9HqKu60Y=;
        b=dufBdhyiyH1kMzfSZlYZ/TAfkF5FqK7TzjebEdkxB14+tgRz7lRdLUuG8dKd6O9wYo
         n/1bUeZ92IrWbTv1WHJGszSNQPUP9KedEL98S9M3PSfbVYG9mzAbwT/rilhUvUmC+08T
         Hh9sXdnqRQQgyu9usdkCZS4JyaG/dU785P7f/EdeSvjHncEY8+LGKrwQ/YOM/6Vt+MIu
         /uoR1ZvI444dO/mEfbd2ZtFBIMtjtDBdtAWnJiiYMA6d8JRv6inV8AOBK7Je1NWk50Yv
         SGxJ+05MMrZL7J9gvS9m8FnC/NXH1au6fSW3u8flkS6rNEDfN8IZeP/gLbGeUr3pFMzy
         n54Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511647; x=1798116447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        b=Ns2y/51kSFfZPKhM9AciJbYYYLnZxi80SHH8OqhZ3yKmtah2VDdoHG54rP69lYfv/x
         IUkkiB2Uqk4xy9VILCAwJRSAFzChRPwVCRdb7PJfZgCvwzX59EI0L2yJlIMw/i+dre4s
         oDTPgkiJLlKuMTqfy5LY5bmBI9pH52QKHQNNEpaKeAsjKwU0H03xJrAvt2Tq3Shkd+Cx
         9lxzTDXe8/PVKbyPZKXntKJsL6CukB6JbtshYYaTfUb6ifsHK6ykBBvtvhJdSPViNCLe
         FyMIBhFtRpVPvIR0lMgEFEm4AhcxfNtSzUOtzizeXLMq3MSFtFFkjJxpYF4v8i8we4zo
         D23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511647; x=1798116447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIwhJDMz69NNJu//H76c+SMOG/TeoDqJF6peqEFSHxc=;
        b=YYIxxUrUAfiuUSMiiDXW3GokEQ4SFJy+FlxuWd83p2TvM/znwmoY5de5OF/imSisKx
         KYFYWl6xt8DSQq1ZkKOCJ6LEizdot2Y37l+Fy8HxvWSMtUMyQdU9sutf2QSxzh0b9Els
         7D7Jsh1/0xIUvgUErgUhOp4QmykQs2WhCAW4f8rDgDfCnjr3Ey2G0saRJ/ykbyPW0Neg
         4Jr5BCjL0cCo/FMo39ZV/WYAK0c/+KEuCxJ8hUrYbEOBBfiYh26+n1mq3RSuRXbdoyK8
         RutLHTnlg8YsxK6qogKSLvWsOoiB4NfWDsMUJH/sS08tZXTa99c1E4d/on4MfEBw/bfc
         Ze4Q==
X-Forwarded-Encrypted: i=1; AL+hErF4IpWwIVRkYMnA7X/TN+DI3X9s9xG6p36nj6cyeFP5x4jqzgLLr4rMrKos4Lsa7gqMOtMOU+EWRKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7hcz4ksihwfxZY0fDpXsCGECMDAHnTh13bNOilUOyjibF4Htq
	ycZyV+LuZ3xyJ8fD4bxZTz8QLIkzsWJ3V7utEKoucgVPJ9OTUMNbsDRoKf93aQT6q7eCc7kspo8
	Wy5gBFlKqVQ6q2D6WHNN5sVOVhKB/iL1d+6gSb/XzLhJaKwpF1Qd/ORhxJgjA1h48YBSDnfT8CL
	ScoblFo/REI4HpCKOf3+ChiG1E/urc4pk2VNplvw==
X-Gm-Gg: AZFdTZdMQ3cBQ9N4k/vxP1C8El0nOPBKJiFtNFzHs5Iww2Fxiuj9b1nBkk60khT3D4X
	QivvmrN1Zzoyojrlxd/KJ3TDnq95B5+dQ7YBOVzQuykXs9FXfS+iAUkbIH4PibRY0M2cgUGylId
	bK2YyyxWtj9R+5XyxpHN4Vgh0gSq7KayEDMtGjgW10tHMHqh2vUmuwFw0nsjfx8Tp5vON4
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b970238f93mr1182036a91.31.1797511646970;
        Thu, 17 Dec 2026 04:47:26 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b3:ab75:c94f with SMTP id
 98e67ed59e1d1-3b970238f93mr1182007a91.31.1797511646387; Thu, 17 Dec 2026
 04:47:26 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010001a27b7b3efd-ec8d8a59-2e97-421f-818d-91cb225ccf26-000000@email.amazonses.com>
 <010001a27b7b9e84-57b2465e-6356-435e-8075-c5ce65944fb7-000000@email.amazonses.com>
In-Reply-To: <010001a27b7b9e84-57b2465e-6356-435e-8075-c5ce65944fb7-000000@email.amazonses.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:47:14 +0100
X-Gm-Features: Aa3M54o5lvokekLHwUSWeGwe9buc_mmsf6gtLc075FZ_AO4nWmI3-6tGBzYlaL8
Message-ID: <CAPx+jO9VCAmdRuVkfUq2j5bMEh4+rWNcgARaNYzOwwuhNLr4dw@mail.gmail.com>
Subject: Re: [PATCH rtw-next v4 04/11] mmc: sdio_ids: add SmartChip S9082C
 SDIO vendor and device IDs
To: Alex Novak <neur-alx@agentmail.to>
Cc: ulfh@kernel.org, pkshih@realtek.com, linux-mmc@vger.kernel.org,
        linux-wireless@vger.kernel.org, rtl8821cerfe2@gmail.com,
        luka.gejak@linux.dev, christianshewitt@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX5Ly0PfjiXKO5
 oKBOdgct371K3bZ7Bo+dp19Jh+u57xtacGk49hb6QlT7Mzyinm8Y7L+rzP5s4k8P10rBLni37Ci
 b+aKi0w6F1kn63PYBlEDYzc7XnhQWzo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfXzXJpfqpEwk7o
 sw+Bz8vVRQiA89kkaSbfGzM8GVpJu/vqEw8PH58vM0u3irGmMdZrf0Z4cyodBgHjCFMPDtEnFew
 /0NrCBpsVG4q1fwch7c4UdYHWascHgrK/rVFYcbPa3IwK86Pt3v7W5Z3jm6rM87NXQg/D8IO7uc
 4NL86Lh0UVXIiGkrG/hcA6/XjFB6HtZfjLL4f8TC/I+ao7nWhdaCe3zHjSwageEXQIC6bq4JxHZ
 PHpXlyC6Xah4DEXc2pavqg5oZ6SE51St6CHdFKhbfA6kVX6Y9E5TbCBq2ViY7iV4FErdX8pJXaH
 IeO/iJPVy0LYRtRo01NEtQrXumGIM8pcPQlxCUOk5syGEeu1GaZ+myoowyyGFRRdfhaqEUOAnx9
 hjwrvMhZCV95GeFhdMUyaFNQ+XtAjYJrDLg/crzjVaFCpvT0cfpi/VwZKmriESrxvXYBsyKGHKJ
 eFu9l5UhT9ibdXfQ1OA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23d9df cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=xEmmu7_tKy1ro6ecDgIA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: Ljkos7kko02EJAofgZt7eWiVF5RbM3xc
X-Proofpoint-ORIG-GUID: Ljkos7kko02EJAofgZt7eWiVF5RbM3xc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050

On Tue, Dec 15, 2026 at 9:53=E2=80=AFPM Alex Novak <neur-alx@agentmail.to> =
wrote:
>
> Add SDIO_VENDOR_ID_SMARTCHIP (0x02e7) and SDIO_DEVICE_ID_SMARTCHIP_S9082C
> (0x9082) for the SmartChip S9082C SDIO Wi-Fi chipset, used by the
> rtw88_8189es driver.
>
> Signed-off-by: Alex Novak <neur-alx@agentmail.to>

Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  include/linux/mmc/sdio_ids.h | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..3a824dc934a2 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -154,6 +154,9 @@
>  #define SDIO_DEVICE_ID_RSI_9113                        0x9330
>  #define SDIO_DEVICE_ID_RSI_9116                        0x9116
>
> +#define SDIO_VENDOR_ID_SMARTCHIP               0x02e7
> +#define SDIO_DEVICE_ID_SMARTCHIP_S9082C                0x9082
> +
>  #define SDIO_VENDOR_ID_TI_WL1251               0x104c
>  #define SDIO_DEVICE_ID_TI_WL1251               0x9066
>
> --
> 2.56.1
>
