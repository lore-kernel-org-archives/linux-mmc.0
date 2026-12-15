Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347848;
	b=WKxPIls6oaR6w9YCQoLzUh1V1NpApUpOEa/Wg727tYnFvZQtJxZvQVGDiBhuHukHLLmh
	 dQnPZdPEDwGWGyrXqd589YZywPx0K+WmhFkc506iXys8MygoU6H3fR+73fQEXhJ7ejBwt
	 C/nWVNgyxcO/3oCV7Z0Z7NOexyseXwtbMKF0V+vfdn65qrCrM+YxdMnsUUzNkezmqF0qC
	 5pdatMmnzihhekp9jWad6BWhNvivZlUm8hk28lTN8U9H5hcFHp5D89ZHWTekQORKRfq2g
	 ZFJJAXVH6KpfEla1i4BUfIqirLn60f11lvgMeVw0hh59fegawhTj14XqON8adLYMLcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
	b=DoksBXwuSfJjLiAMMwEMmHNVzcVJzeSpyE6epA1XoAkb9w2bDOwipylDE4oam60bpy3q
	 HRSJL8BPy86nlV710eFvlavE5UbQS4XcB/QLNl50YHlfI4DRZCLnhmKPFn5o8Mdokdn0V
	 ibE3mf0VwEOoOAL0+UEmpWCyldYtKjoH6UCZL3HA5EuZ8E3h61W9m7Cu2A5QCIWsMMg49
	 Q1F3EBQyxbhL1svE2Uph0Uhc9JjFQJPB04NKVJMBmSNyX++8QswKepZc+yQY+j0LGDdr8
	 6vbhqzQHDh5Xw8sn33aGaJwOx16ijGW4DDK0HJmjv6z0AXto3MzLsnvzCHiLjkqUWKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8RvZMCr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aw0BBZb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD7D606A32E
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8RvZMCr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aw0BBZb0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3npg2188018
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=; b=S8RvZMCrWmOqakAV
	5tKNoToStwbUeL4WP6Ey6JKyZ41QLLioxC7HN2MAcMevD3TMOcqmSyFOg+2Ll5mx
	wDEftya6tPvz2CS7xV/4gIdhlcnulVWsAoYeZ4Al6JanXaZw2/8k72qVNAH+XB7n
	68M45aaVjvQTS53TpB0IFMleHbcPGBbDUy5wTSPtPOzUtxzFScNCvHa8vUn5p0dy
	xUbMckkrjcB9eRkr/oTyA9f7tlatEcdYXXtSWIiwUJZq5toucKcYjyNHsuxviH1C
	3+w1WvbITLb8dPbBuIeci6Ll9wwY6K7PWEH7uai+EploAERXxhlAs7HPuYuo3w1r
	8w3Z3A==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8at3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so600866a12.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347846; cv=none;
        d=google.com; s=arc-20260327;
        b=HlJk8+xggu09mSpZRoF5Ib7/PPtSCUa+SIBj+97ZDHELewjibODzxgdWnTJUj0/gSs
         IEgI0Maj7hx71m92Y3+OAZ5LytcjaIW6Rv1tSjzylJ6CcmuCfutSCbn5Sr/vOarSRLW/
         AiwjxURsyUAFIh1lkA1sK/jA4b6LD6Cxo7FYb5r74zdPv4Ld+php6mynAP3y1ISsgg92
         f/VvomfNQvfEjGefGt1lxjnz5FK/RTwIcUqoSFX5hLuGdu7N9PF7tEycmyndiCPjPzo9
         VLIrU9Wn5lCcRRNEUh7OJz6U7M+qOJcqcufGxckHfLKtseX4mi4aRyVN1GzIhjx/E3IQ
         nDoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        fh=w63hhcQqyC+qCKVOJ5lO4ae6XH9g2A+DsicXj7fjDu4=;
        b=UlNtnmyG9NC1jXyCBwZR2RKhZPe74RxaS/lwxTowlNpkoWbnf4Izh8JGLToKWPfrj2
         J18ROnDBfuRiobhEUHPu+yL6zI0qkFGCYflhGah6NZQd9aFVukx2fjIB5QiizducufFX
         IiruBhNDzIhyBd/z9ZBAG2p/DIFSMlKu3bCWSIKhFiEBc1YjQgbSd7E0dmsi2YucuoFS
         P6Vxhag6RiQt8mwqBxMfMARWrHBedxHV6pyvQ82H/GCOU8qYPbBpbugkyzsJ4dnxoMWT
         Jk7Q+wzCdmxtag5u8+Gcs6kKOwjgALEA3fwXh47dGg9h/IRm8dO0KVsDigISg8BY2jEp
         y/kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347846; x=1797952646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        b=aw0BBZb0vLBz+1ET8TwHUzyZvLlydmFbzHdal+sq2NBOHMhwVb7OAGdxJF3Sw/FpUA
         nig/u8a+lIuB2aN65EVKhbh4AYffzINB8OHyAr4y2AeUIIWw/5kXStW4VQJrATnmlqS0
         tDkNnEzJ/jeZUqkhVSnhaauHBoABIJv49kRZPEd3NhjC28IRApEHZyBRtPc/5DTxWXPY
         FeIXU3qHpXFUISHhBorb5cMk72wCwOEZasqqwPvG9CAti+DAXifkOedluv8WXn6g+HlB
         MhqbuQNJ9WVLedF7w1JpxpAWhQkDD5i4t8w4iSTaMZhiliII0TdL2PTtzhPmtHlwUupE
         CbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        b=CdqTgOqeHBc0FLfd1qibMMBwjISp6bYFKyo0TlQYtDJjmbrx81+hi9aMS6B5nu7LEU
         G6B9xj3gyUC+uHHpoExoKUISaOcoOvaXF3DSwMnSgBegklZfeXt2y6mwSdiwWQ7hTFfD
         dJyidaPtI4cwWw8cmx4H8378eHKT5BGJAh/yhUNPIr6YOuz6gSIp3fLnEBGTEkQUCB5V
         w14mtzAzzq2hlrP0bPW5TKXbI37WBMBkwz6S3w4efMrs7Vk1749aRPPBNvjLolfEzp1X
         qTGuAf8e40D3U3puuy9u+Ct60ZxUhIipQ0epuTuhItM6RjdDIxEHBr0yzSx/VH3q9gZU
         giPw==
X-Forwarded-Encrypted: i=1; AL+hErHhSGUW7TKCskFBv6NT9iQ0OtC9wz0eNzrwQUuriim74k/D1KDpHOKdj4tcBe+iky8uGzb0gMQLAVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyVY5S6J6SRMsYi4kcHDWhscacRLHI2sL/l3n/m97sdikvFKG9
	e1M9nSASpk+O9L+NW1sx9Lf6Yc9Ev8nPnQyzVw0uPrjFHhoMDOLbnkC5hOr0DQMotYNYSvXMNcs
	MV+i2Z4G/+UQp1uk4YQ15H2oFD8JFYZHYLECSoBHwrKPmG6NqvARSrH5v1sCcXOwxkw26ApkT1l
	WUPOcbIb00e7ZmdhUMTid5hHJoSmZxKVWw9gwuXA==
X-Gm-Gg: AZFdTZfplQbzPxRy166XW1ARWXd5AH2Gam4uaJu/iQKJ47xoNXMeoSqBBzMmPIx6vP4
	9zVt74cJ8oWhGEsG1+en7fRGIlhs07UJi8z51rgSbg2z3fP47RpQN6gvhr7Ttaz/PoNQSr9ug4M
	/c2+AC6aU1AnFcUMh4/xNzyaFjQekFwQqsQ/rm2IrM25cBTcaH10+nEf9FKRxIUqoTIM+m
X-Received: by 2002:a05:6372:4582:b0:423:25e:2fe3 with SMTP id adf61e73a8af0-42706d015b9mr2374229637.14.1797347846083;
        Tue, 15 Dec 2026 07:17:26 -0800 (PST)
X-Received: by 2002:a05:6372:4582:b0:423:25e:2fe3 with SMTP id
 adf61e73a8af0-42706d015b9mr2374196637.14.1797347845475; Tue, 15 Dec 2026
 07:17:25 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <719DC5A6-41EA-4493-80AF-9BF372F7C8C5@stu.pku.edu.cn>
In-Reply-To: <719DC5A6-41EA-4493-80AF-9BF372F7C8C5@stu.pku.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:13 +0100
X-Gm-Features: Aa3M54quTt3c5PgunQeliiNi9yzg2tzIxWvwuTnbDjCDeLZHAEy8SInQOc991SQ
Message-ID: <CAPx+jO9FiVz18uMLZ+T8bGPvmmZjHQ=YRkRc86THiU-_-Bck2w@mail.gmail.com>
Subject: Re: [PATCH] mmc: rtsx_usb_sdmmc: init led_work before LED registration
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Ulf Hansson <ulfh@kernel.org>, Sean Rhodes <sean@starlabs.systems>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b215a07 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=eUKueoiIel0c7yhJA3EA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: skK3rZYRq6cgGaHyXX6YSiN3VCFGdr-L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX4jqgXQIFodma
 +KbLfK2ECSep+NcF1fCwMy61tx85RxtbVzv6IJ3lXxrP073MHpk781x25/SuxJ/J9NQbL3hI/ko
 Rw8WGcrzGumtDQmpmS1ReLnQLybJqEsklGA+RO5M+jYOylGX0WZXfwfumxDtE+5x73xOCGT8U/+
 bK5iwE46TJsp5nEu2ruJNASqY7YqJv29/b1ZUcsmVqZlISc+EY5ME0yKkEsA+OHX6v7rx6XwYYn
 n33UeAP+87Hx51mlkEcTr8ABWRCfBHjiXAoitssYZkZ0ckHCgUXBM7YIr0EufceJxxSQUjYLry6
 iMqbrJTNpL4RL++ia7bEJ/rJBZJRAgpp+J2s/3dpDDs/AgA/muXisvWPJy+AHL04hoipNbdyLIW
 LsF29n6arAiuQpIKmsIZ5rYnpS7ss90q60YXJsdnXJrlzAPGUYjcsO8Whvzh42zMFKUdIj9YjkD
 IhJnDQuzxznvmH+GC7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3yiihYzkxvMo
 y0slb2AblvuLvuqrHIFCrJhZk21WtUeZcuFQCiKObtDBKvrN1yZtoqfo3ZS3COwCZSIsQT5yGc2
 JkmCTMoVbsRsfdOfVjeTrkAD7xuxQPM=
X-Proofpoint-GUID: skK3rZYRq6cgGaHyXX6YSiN3VCFGdr-L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 7, 2026 at 7:57=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.cn=
> wrote:
>
> rtsx_usb_sdmmc_drv_probe() registers the LED class device before it
> initializes the work item that serves it:
>
>   err =3D led_classdev_register(mmc_dev(mmc), &host->led);
>   ...
>   INIT_WORK(&host->led_work, rtsx_usb_update_led);
>
> Once the class device exists, a write to its brightness attribute
> (mode 0644, owned by root) calls rtsx_usb_led_control(), which does
> schedule_work(&host->led_work).  If that happens before INIT_WORK(),
> host->led_work is still all zeros and __queue_work() rejects it:
>
>   ------------[ cut here ]------------
>   WARNING: kernel/workqueue.c:2432 at __queue_work+0x83f/0x970, CPU#0: sh=
/94
>   Modules linked in: rtsx_usb_sdmmc kprobe_widen(O) rtsx_stub(O) rtsx_usb=
 mfd_core
>   CPU: 0 UID: 0 PID: 94 Comm: sh Tainted: G           O        7.3.0 #1 P=
REEMPT(lazy)
>   RIP: 0010:__queue_work+0x83f/0x970
>   Call Trace:
>    <TASK>
>    queue_work_on+0x7c/0x80
>    brightness_store+0xc8/0x130
>    kernfs_fop_write_iter+0x1d7/0x280
>    vfs_write+0x602/0x7d0
>    ksys_write+0xc9/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
>   ---[ end trace 0000000000000000 ]---
>
> The work is not queued.
> rtsx_usb_led_control() is missing from the trace because it tail-calls
> schedule_work().
>
> Between led_classdev_register() returning and INIT_WORK() there is only
> the error check, so the window is short: the write has to land there.
>
> Call INIT_WORK() first.  The work item depends on nothing but host and
> on rtsx_usb_update_led(), both available at that point.
>
> Fixes: c7f6558d84af ("mmc: Add realtek USB sdmmc host driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Tested on v7.3 (KASAN and lockdep), driver built as a module.  probe(),
> run on a stub platform device, was stalled for 1 s right after
> led_classdev_register() with a kretprobe and 255 was written to
> /sys/class/leds/mmc0::/brightness from the other CPU: the WARNING above
> in 3/3 runs without this change, in 0/2 runs with it.  On master
> (d14d00a5fea1) the patch was applied with git am and checked with
> checkpatch --strict only; it is not built there.  On v7.4-rc6
> (292ac9b693fa) the unmodified in-tree driver still reproduces: 3/3
> runs hit the same WARNING, at kernel/workqueue.c:2527.  The reproducer is
> available on request.
> ---
>  drivers/mmc/host/rtsx_usb_sdmmc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_us=
b_sdmmc.c
> index b77c1ee8618a..c72b91895d5b 100644
> --- a/drivers/mmc/host/rtsx_usb_sdmmc.c
> +++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
> @@ -1417,11 +1417,12 @@ static int rtsx_usb_sdmmc_drv_probe(struct platfo=
rm_device *pdev)
>         host->led.default_trigger =3D mmc_hostname(mmc);
>         host->led.brightness_set =3D rtsx_usb_led_control;
>
> +       INIT_WORK(&host->led_work, rtsx_usb_update_led);
> +
>         err =3D led_classdev_register(mmc_dev(mmc), &host->led);
>         if (err)
>                 dev_err(&(pdev->dev),
>                                 "Failed to register LED device: %d\n", er=
r);
> -       INIT_WORK(&host->led_work, rtsx_usb_update_led);
>
>  #endif
>         ret =3D mmc_add_host(mmc);
>
