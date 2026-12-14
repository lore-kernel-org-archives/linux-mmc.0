Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265100;
	b=GKkvLGaAGHhNQPjdACxc0PQLI5QcCZQOQnRC8RcZcS1Jmk4E7Tgh0HBSj4nTnk0CoWaQ
	 A84OlQ6X0jdLk6fy1qjZVZyEFWQ8R7/Ry8mbNj5fySU6tdSTzUE4AH6le+Btd63WrMz8b
	 Xt/tlpkxLj9BeTb5woQX3GP1vKbT3942InFfU17B5AzA5c0cHFA0GOU8ZBAIX0hXGWf+O
	 wu53AwoQxKWCx40blHiThkdjAJAp1NT17QU+k5QAz5UWVvuDzJVJPp9K/Z1lzHnZwf4kt
	 XdeNoTlHHZSFsVjEMILFUBYLGe0Ljnzgk1MrzbOinqx4ZkfLllW+DaoADuBTlyrkY4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KADaBeKqHhDc58hSnYxctkzcf6o9QXWrA4Dg36WDF8I=;
	b=Mn4HV45VI/+EV1A8mkwcbpGLrlUplhCeWsbbNIXDE5Gulk03wzfaRI/mKSbWMkZeNIn+
	 +uy8BTf/TPji3kuBqBAgJEnRAf2v8/xgvCauBPHtql1FkpyQyIVeFAWWDHyxwTGY1aJ2H
	 uSc9qpudwz4Qprd2w/VWgebLO/ON4FDqxh3Nx3XqktKLubg3CAi0zKFeZD3u6N2eu292z
	 F9Knmv8Bcrt4EN0HSh0F3d/Ype6BrJHebvuq+5mlw+98GbSUeab9StKtmYDMeVgG+3maD
	 AMfkIptxRaywtAJkowMg9LK2gqER4iFDUzjs57NFsFCLJ0+YM0ydMhP/4+i4sSQvUAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrYXWPYD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rgf5Rarj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D0E606A329
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D0E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrYXWPYD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rgf5Rarj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAsW3701555
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KADaBeKqHhDc58hSnYxctkzcf6o9QXWrA4Dg36WDF8I=; b=mrYXWPYDy37H8Cn7
	XiORJcrVcgt3XD0JW5tPytmXXc7bTyKkQCcb0nSFiXvbdDE3Fly0fIUx3yzv69wO
	iRLoetnGNn2QEBXQ5W0yym1JHiGfoqo99+2Gb8LnqNuVMEeoaRqldvln0b4VVjQ+
	wvZ022xVK8LWeeTwOR0A0I1o2oyakUKG9RraZoslYBETIIAPCuOAFyv3c2iABPl3
	2sRxV4pqwkex0KqSeR+/b691zqQM7K2zMCpqTxhvSoWyp+qf1+5g0CwIf+uMD8KU
	TvCRZE5wQKjP2gr1KBG7EcdUBp/PCFdIOOTMl+Ovjc7gOTUSUbC7tmaIRoEORSZz
	enUgYg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hsgh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so4347832a91.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:18:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265098; cv=none;
        d=google.com; s=arc-20260327;
        b=fMZACZ5rwuLIX6sdkCL4zn4ewRjMa+fokSfhjEjrtLJ3OuiewZ86IxIuJsP4DA5c4p
         uas/gDaXb+LtNWEkjGr3wVmhUBQBKrGm7RTccFJVEVjdV2eBuxhydSpbBtLsC2qmKkew
         UCefljicC2VPfE3crhYg7H8AA6mOBkR0p+qbaIJLY690AQqR7ppV6peUB05UyUqNl4XR
         yBtRsFLxH6fFBxPilO7IXAQht/wHkUg1VavNGJsFmfo6JGmXk3TnC+vGz9zTQ3r6PgLX
         XpVKy0kOHvRyPwpxrYv1Oo6JZqqU7cncCqodc7CkGazFPU8eSU0dWuTVGAw7CLQEcxZD
         BADg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KADaBeKqHhDc58hSnYxctkzcf6o9QXWrA4Dg36WDF8I=;
        fh=WWT+vsFLGY+EV5nyvsiT9m42oaMzzazZERgiEHCrJLw=;
        b=PB1lMExYqEvXz13oDF+KUaxYX220Zcu+N9gI8IaPztdc92sAN3f+eW/ALD/SG5Icvt
         mpucJUaoSHbkZRw0y0TBADwuqqKBp0QaQI8yOnu+NIBjojIQ+XGuD65+yt71EstYu/cx
         26sSPF1MzaezFbOuqYfbh+pGuuNXmeofjE0RvCi8xv+n2rS0UWAHXNFg63pDkKzfc8l7
         Flmdswq1VwAm6wFUKhLmelwSBVQJy9Fns2OsLfHnWdIJU8YZksze/vlROEz+UBff/AWe
         +DfkxrLP5VS1Bb/X32gjIJPjHTXq4Wf1mGoQ0fRf2e4HsKbfUHvCpRFBlv7CXTywKR9y
         unCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265098; x=1797869898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KADaBeKqHhDc58hSnYxctkzcf6o9QXWrA4Dg36WDF8I=;
        b=Rgf5RarjN3oX7mnHRzwWMrLD8O5grxa6ssX4YDlOaxxb9kcMjfrztcr0zt87TdglI3
         U13mOA+v28LIbsqg6fFEprK0zu+rho6j4f1V8LvCMF881uPMou5Xfltah7Sxnsl6EZYV
         +/wrBDuSbRKUpwi1c5OK6uXXuJDO7KlduIyWdCA3JyF+ga1ibm0MP5leLqX6wW4olYTa
         o0GO1sInhdsKAaHxnZaB1bWk5vnaeUqKVTzk3H0smQEyHoF2UXRrOERQS4o9ti6xJmAH
         bkrBFPPcVsuDbWXRj14v5cizOeaS1XPS3d9bUuFCVHZeUaTrRZQrxvkocozlPWQ1cj4f
         8ChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265098; x=1797869898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KADaBeKqHhDc58hSnYxctkzcf6o9QXWrA4Dg36WDF8I=;
        b=E1FWMZEjEtjSmKqLmPh0uWo2hoDAsgd5vT/LJe6F0xZOwtcod4B23LoGTbQdSjKawK
         HlEiR2wtSCPZn6oEwvqm8gKdm5ics4PfkTlJ1fxAP/t5ajRMoLZ2koKacrT1lhmj7yKp
         xh849llQ/AJ5dyE20xMxOh0CWrltOHbg2f/fpSPd5XBhe8+PgrWcGDMtUe6EWeBTqyRp
         kHKYomiUg9qstS5Dyjg2iNikS7YVxnlChu/EkmGjFWdPNAbD1oQi5UJqGz4yrLLPx5BY
         8Fr9+Auqo5SQr3l9vjv1HVOtGhRKW3xFy1aAG5sXB4BVAa5jxRcorHwWV5J8m2cs4d3Y
         Xo1g==
X-Forwarded-Encrypted: i=1; AL+hErGYPUfNNdqx7Lr45iCermpULMYqDWhB4bXXAqYnefRDNrpLo2YB8S1Yhp6CBVuTVgUstgDyosTKAu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr3oYcObz2yqVEWDrxjZcpGSOzOpGBIzK0PAMouhdOqE+moNj4
	5kO5wS/iu0iYd/KXivSSofiWaqkroHrQiQbGM+DWoC66x+kuTLwfil481kjy8rUPntSOhxvYzhj
	vc8kQm8W6tjIlIr7t9JvK49BZxaKH32vjStkK4RaCMP3L+Ep6OAYhLzn3TQ6q8oKNGDj0L35Uxf
	AhL2UiJnCUvRwWbYFIDn+L+dJ9S9QFHAgn2LhIuA==
X-Gm-Gg: AZFdTZfVr494dm7S7k46nnOPZHCzpZ9m+IvjrQsPkCfCoa+SCmxomOt0L8hvHfAXJ9r
	j6FfJL7CJS3tWDSWhsOp0CcrBNbKr7JJEvtfN6RFuuO/8io/6ZeGqA0wUHlM4RT4RNxtb57TPSD
	goHt0yBQZ+rDMJKgbwjr/Vc3ojpFXI01dtLtByr57b441kTpxRwTVfwFo4qfa4FwZlpcdy
X-Received: by 2002:a17:90a:ec8d:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b8e9d2bfcamr4854274a91.2.1797265098258;
        Mon, 14 Dec 2026 08:18:18 -0800 (PST)
X-Received: by 2002:a17:90a:ec8d:b0:3b5:728d:2d18 with SMTP id
 98e67ed59e1d1-3b8e9d2bfcamr4854240a91.2.1797265097554; Mon, 14 Dec 2026
 08:18:17 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201160619.3367015-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261201160619.3367015-1-shawn.lin@rock-chips.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:18:05 +0100
X-Gm-Features: Aa3M54qO8uSCSsc8tghvVLRuTn8tN_amVOfN0trvE27sGu5RmT1cYeREo9A01Q8
Message-ID: <CAPx+jO8XifDwQ=_xr6FT+08_kPSJc8VXDfokQGK4L1vH28bZQg@mail.gmail.com>
Subject: Re: [PATCH] docs: mmc: add introduction to writing SDIO function drivers
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc <linux-mmc@vger.kernel.org>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        linux-doc@vger.kernel.org, Shawn Lin <shawn.lin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b2016cb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=s8YR1HE3AAAA:8 a=VwQbUJbxAAAA:8
 a=azLWROfBVf_6RmYD4CwA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-ORIG-GUID: CK1hSMYVphmauhd8JFLan6HUFxt5P3VA
X-Proofpoint-GUID: CK1hSMYVphmauhd8JFLan6HUFxt5P3VA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXzV5PfEcrR3lc
 660zzmgxi3Yu7RN6k/WBK5yaYn5VCBzF1nTm+j7UA67ZelKSEGVbrju4EF0RFo3aFpLQXFiuqCA
 aHuzVa6ZSmo/r/SI9/06rYRMzwkqU+Lz7W//mt9hviKLVq4rLXcrpNyVxb3YwJQMhVbmB3l8DID
 ogrfnq90Bqmm57MDVsZSuk4EbLTq00iBLCDtnF75C2yNVDojZlt3yEmVUbyuycmiK3pbX72TyeG
 uPr2+lcIm+zLFK0kcT3AwjYNzmuWOUgsQgAC5q+k1Fd9wn4pK1xxd3wJ6JCos3zE6blWN889aCm
 u7cUlJynitljmjhODi/weNccTbR1gqDkwwpmUrsszwk/6ZrT/8frSQrpyhCbTCXZzBc62k0Gi3t
 88XJQq7gQCsMfUEYFX6JZSa76x2qJBwB41xYTqMi2rPVeMRjiuIFlqNMmAwKeMMGs4bjnZ/vXpA
 Ouh1eANRAwTNbp3FPag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX0zuku8zG9o9W
 9zmnRKkCCE//yvko3pxw3MazwCOSm2tAeSRjUitxWMYK+eEmFWYLUVj9TlL0FRLTlvYpDxUj2I1
 gFRjTjCP+qd5/3VpxTzrYWjCUO/7SA0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Tue, Dec 1, 2026 at 5:06=E2=80=AFPM Shawn Lin <shawn.lin@rock-chips.com>=
 wrote:
>
> From: Shawn Lin <shawn.lin@linux.dev>
>
> Add Documentation/driver-api/mmc/sdio-function-drivers.rst to describe
> the bus model, host claiming, the probe/remove sequence, register and
> data access with their buffer requirements, the interrupt model and
> power management, along with references to existing drivers for further
> reading.
>
> Signed-off-by: Shawn Lin <shawn.lin@linux.dev>

Thanks for doing this! I decided to apply this as is, for next, thank you!

Although, there are a couple of improvements that I think we should
add on top, see below.

> ---
>
>  Documentation/driver-api/mmc/index.rst        |   1 +
>  .../driver-api/mmc/sdio-function-drivers.rst  | 212 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  3 files changed, 214 insertions(+)
>  create mode 100644 Documentation/driver-api/mmc/sdio-function-drivers.rs=
t
>
> diff --git a/Documentation/driver-api/mmc/index.rst b/Documentation/drive=
r-api/mmc/index.rst
> index 8188863e5959..d7ef4179d8a8 100644
> --- a/Documentation/driver-api/mmc/index.rst
> +++ b/Documentation/driver-api/mmc/index.rst
> @@ -12,3 +12,4 @@ MMC/SD/SDIO card support
>     mmc-async-req
>     mmc-test
>     mmc-tools
> +   sdio-function-drivers
> diff --git a/Documentation/driver-api/mmc/sdio-function-drivers.rst b/Doc=
umentation/driver-api/mmc/sdio-function-drivers.rst
> new file mode 100644
> index 000000000000..0482ecc556bc
> --- /dev/null
> +++ b/Documentation/driver-api/mmc/sdio-function-drivers.rst
> @@ -0,0 +1,212 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +SDIO function driver introduction
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +This document describes how to write a driver for an SDIO function
> +(sometimes referred to as an SDIO client driver). It covers the driver
> +skeleton, the bus access rules and the interrupt model that the MMC core
> +expects drivers to follow.
> +
> +Bus model
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +An SDIO card carries one or more functions. Function 0 is the card
> +itself and is managed by the MMC core; the remaining functions (1-7) are
> +the actual devices. For every present function the core registers a
> +``struct sdio_func`` device on the SDIO bus, which is described by
> +``include/linux/mmc/sdio_func.h``.
> +
> +Function drivers bind to these devices with ``sdio_register_driver()``
> +using a ``struct sdio_driver``. Matching is done through the vendor and
> +device id, or through the standard interface class::
> +
> +       static const struct sdio_device_id my_ids[] =3D {
> +               { SDIO_DEVICE(0x1234, 0x5678) },
> +               { SDIO_DEVICE_CLASS(SDIO_CLASS_WLAN) },
> +               { }
> +       };
> +       MODULE_DEVICE_TABLE(sdio, my_ids);
> +
> +Use the ``SDIO_DEVICE()`` macro for specific devices and
> +``SDIO_DEVICE_CLASS()`` for standard function classes. Device and
> +vendor ids are defined in ``include/linux/mmc/sdio_ids.h`` and new ids
> +should be added there. The ``class``, ``vendor``, ``device``,
> +``max_blksize`` and ``cur_blksize`` fields of ``struct sdio_func``
> +describe the bound function.
> +
> +Bus claiming
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +All register access on an SDIO function requires exclusive access to
> +the bus. This is done with ``sdio_claim_host()`` and
> +``sdio_release_host()``, which wrap ``mmc_claim_host()`` and may sleep.
> +Every call to ``sdio_readb()``, ``sdio_writesb()``, ``sdio_enable_func()=
``,
> +``sdio_claim_irq()`` and friends **must** happen while the host is
> +claimed. Failure to do so triggers a ``WARN_ON(!host->claimed)`` from
> +the core at best, and corrupted transfers at worst.
> +
> +.. note::
> +
> +   Never hold the claim for long periods of time, since this prevents
> +   the core from servicing other functions on the same bus.
> +
> +Probing and removing
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +A typical ``->probe()`` claims the bus, enables the function, publishes
> +the driver data and registers the interrupt handler. The core has alread=
y
> +programmed a sensible default block size before ``->probe()`` runs.
> +``->remove()`` must undo this in reverse order, and this includes
> +releasing the interrupt (see `Interrupts`_). The following example shows
> +the expected sequence::
> +
> +       static int my_probe(struct sdio_func *func,
> +                           const struct sdio_device_id *id)
> +       {
> +               struct my_dev *dev;
> +               int ret;
> +
> +               dev =3D devm_kzalloc(&func->dev, sizeof(*dev), GFP_KERNEL=
);
> +               if (!dev)
> +                       return -ENOMEM;
> +
> +               dev->func =3D func;
> +
> +               sdio_claim_host(func);
> +
> +               ret =3D sdio_enable_func(func);
> +               if (ret)
> +                       goto err_release;
> +
> +               sdio_set_drvdata(func, dev);
> +
> +               ret =3D sdio_claim_irq(func, my_irq_handler);
> +               if (ret)
> +                       goto err_disable;
> +
> +               sdio_release_host(func);
> +               return 0;
> +
> +       err_disable:
> +               sdio_disable_func(func);
> +       err_release:
> +               sdio_release_host(func);
> +               return ret;
> +       }
> +
> +       static void my_remove(struct sdio_func *func)
> +       {
> +               sdio_claim_host(func);
> +               sdio_release_irq(func);
> +               sdio_disable_func(func);
> +               sdio_release_host(func);
> +       }
> +
> +``sdio_enable_func()`` polls the function ready status for up to
> +``func->enable_timeout`` milliseconds, so it must not be called from an
> +atomic context. Likewise, ``sdio_claim_host()`` can block, so the IRQ
> +handler must not be used to claim the bus on its behalf (see below).
> +
> +A block size is only needed for multi-block transfers. Calling
> +``sdio_set_block_size()`` with 0 selects the default, the largest size
> +supported by both the card and the host, capped at 512 bytes; the core
> +does this before ``->probe()``. A driver overriding it is responsible
> +for using a value the card actually supports, as only the host limit is
> +checked.
> +
> +Register and data access
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Two classes of access exist, and the buffer requirements differ.
> +
> +Single byte access (CMD52)
> +--------------------------
> +
> +``sdio_readb()``, ``sdio_writeb()`` and ``sdio_writeb_readb()``
> +transfer the data inside the command itself. No data phase is involved
> +and no data buffer is needed, so the value can be passed or returned
> +directly.
> +
> +The ``sdio_f0_readb()`` and ``sdio_f0_writeb()`` variants address the
> +common area (CCCR and FBR registers) instead of the function's own
> +address space. Note that ``sdio_f0_writeb()`` only accepts addresses
> +0xF0-0xFF unless the card advertises the lenient function 0 quirk.
> +
> +Word access (CMD53)
> +-------------------
> +
> +Word access is provided by ``sdio_readw()``, ``sdio_readl()``,
> +``sdio_writew()`` and ``sdio_writel()``. These are implemented as small
> +CMD53 transfers on a DMA-able scratch buffer owned by the core, so
> +drivers can use them without allocating anything.
> +
> +Bulk access (CMD53)
> +-------------------
> +
> +``sdio_memcpy_fromio()``, ``sdio_memcpy_toio()``, ``sdio_readsb()``,
> +``sdio_writesb()`` transfer a data phase. The MMC core builds a
> +scatterlist directly from the buffer supplied by the driver and the host
> +controller driver maps it for DMA. The buffer must therefore be:
> +
> +- A single, contiguous, physically mappable allocation. Use
> +  ``kmalloc()`` (or similar DMA-able memory, such as the linear part of
> +  an ``skb``).
> +- Not memory obtained from ``vmalloc()`` and, when
> +  ``CONFIG_VMAP_STACK`` is enabled, not memory on the stack either.
> +  Such buffers are not part of the kernel linear map, so
> +  ``virt_to_page()`` on them yields invalid pages. With
> +  ``CONFIG_DEBUG_SG`` enabled the kernel will BUG(); without it, DMA
> +  silently corrupts memory. With ``CONFIG_VMAP_STACK=3Dn`` the stack is
> +  direct-mapped and the ``virt_addr_valid()`` check passes, but DMA on
> +  stack data is still not supported.
> +
> +Buffer sizes should be aligned with ``sdio_align_size()`` for optimal
> +performance. The core splits larger transfers internally, but only
> +within the one linear buffer supplied by the driver.
> +
> +Interrupts
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +An SDIO function signals interrupts with a dedicated DAT1 line. Function
> +drivers register a handler with ``sdio_claim_irq()`` and release it with
> +``sdio_release_irq()``. Both calls must be made while the bus is
> +claimed.
> +
> +The handler is always called by the core with the bus already claimed,
> +and it must not sleep. Consequently it must not call
> +``sdio_claim_host()``, ``sdio_release_host()`` or any function that
> +sleeps. If more work is needed, hand it over to a workqueue and signal
> +it from the handler.
> +
> +``->remove()`` should release the interrupt with ``sdio_release_irq()``.
> +If a driver leaves its handler registered, ``sdio_bus_remove()`` warns
> +("did not remove its interrupt handler") and force-releases it.

I think it should be worth mentioning that we also have SDIO functions
that manage these interrupts as out-band irqs, thus independently of
the DAT1 irqs. This works perfectly fine, assuming the SDIO function
driver takes the full responsibility for these and plays along with
the expectations from the MMC core.

> +
> +Power management
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The core suspends and resumes the SDIO card as a whole. Function
> +drivers may implement ``struct dev_pm_ops`` and assign it to the
> +``drv.pm`` member of ``struct sdio_driver``. Both ``->suspend`` and
> +``->resume`` must be provided: otherwise ``mmc_sdio_pre_suspend()``
> +tears the whole card down on removable hosts so it can be re-detected,
> +and only warns on non-removable ones.

I would rather re-phrase this to say that the SDIO functions driver
should really implement the struct dev_pm_ops. The
mmc_sdio_pre_suspend() is mostly there to support legacy behaviour.

> +
> +To support wakeup from a suspended host controller, check
> +``sdio_get_host_pm_caps()`` and call ``sdio_set_host_pm_flags()`` with
> +``MMC_PM_KEEP_POWER`` or ``MMC_PM_WAKE_SDIO_IRQ`` as appropriate.
> +

Besides the above, I think we should elaborate a bit more on what is
typically required to be implemented by the SDIO function driver to
properly support system wakeup irqs.

> +Reference drivers
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +These existing drivers are good reading material:
> +
> + - ``drivers/net/wireless/marvell/libertas/if_sdio.c`` - shows
> +   probe/remove, CMD53 transfers from DMA-able buffers, and interrupt
> +   handling.
> + - ``drivers/net/wireless/ti/wl1251/sdio.c`` - shows power management.
> + - ``drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c`` - a
> +   full featured driver with block mode transfers; the retuning helpers
> +   are used in ``.../brcmfmac/sdio.c``.
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e7652ab2061a..4faaaca812f1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19320,6 +19320,7 @@ L:      linux-mmc@vger.kernel.org
>  S:     Maintained
>  T:     git git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/mmc.git
>  F:     Documentation/devicetree/bindings/mmc/
> +F:     Documentation/driver-api/mmc/
>  F:     drivers/mmc/
>  F:     include/linux/mmc/
>  F:     include/uapi/linux/mmc/
> --
> 2.25.1
>

Great work, thanks again!

Kind regards
Uffe
