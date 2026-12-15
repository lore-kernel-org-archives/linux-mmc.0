Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347850;
	b=pp70NXf6CPzwF4ThVqXw8D/FyhUh0r3PwcMOcWHWyjVy39ZpUbjT5fe3dQVABAl50r2V
	 JV9om29rwOjYdhnhezFO4G5yp1+3LpRU/XGoy6yzBghmi0TUVkuHRTMTvdq06D51DqHXq
	 YobX1FiYf5i272evYcTz0Kh6mTJ1HDYRuCUUxOrNPN2/GtLxXmSOR6L35H5Ariw911pg8
	 RtZZflArNGUpJK5y9kZM2EVo1CDSsOSfgIqBnEnwTdDG5UEEv9Hd5kSWtLsxDdFJeeiFL
	 lf2ds6933FuPHkcAORLAGwU9/FjOzeHexe5xZVYLkDLGeAOIPx+COHQsYqgyCtbMr2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
	b=yp/LgwmDl1aLlowJD02u7rIGkA5dG8fQsuHG3VUE274bP6ZwvINjF+0KqdiXU8dJG/ON
	 LdNBRdNXYWJ7nT6dcRPZ1P2cfKNUAG5L6DTxemp9cChQvm2WwCI8+3nHGG26lfmmWigx0
	 5DOfjfsekR5fCFiLMLDXIvdkUzl6KpvvqAwseUZfb4QQ87jXRk3LVHrfYVcKx3lMUnu6J
	 QTgfqvtQUuqtlOb3wiu828eoEnzxwsxsKeSfgmLHv9TQmOgiPprITN16X67C+MJDL1Pui
	 EkhF5kafTZVakZjPPDSh7+kzN9MzfnZNMxSYDwFUYWzpHKKp5AGARyfqf7HMoRN7PFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaOEDX59;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjreIEmw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF7A606A339
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF7A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaOEDX59;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjreIEmw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1YXw1263462
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=; b=AaOEDX594E7SNDs+
	/x3d3HRhjMVPszYOnykwiWzhNfVsoBNY5cPaBNFOY5LZ0mmPAeUoerlyEATvCg+Y
	PTNr4hpouW/3CkFu3Ti/+yCHqehMpKPq2AfZSLVKFF3CWi3Z7zpYsqZVSWKY3RMd
	2SyrqhFpK67mIuYDNabzgnWkFC8imZgevIO/v3aMky1Zn/RKiIOClQJ18Cb5gQg+
	+Tt7Fz4JKYJXBq9mLaTf1qh9o38C/kjpks6kGvyXrnNHWDufZxMYSzenrZBftBEa
	EaAQIOlnzIDYDTsfDkGOMoL2BBuLbBuXpOJfR4N7o8vlUwmkUK8j1yappFrnLqOF
	839PGQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3fxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:29 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so13273775ad.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347849; cv=none;
        d=google.com; s=arc-20260327;
        b=Mi0+piOzcagENW0jJAakup6LW1UPOGudyytLLYnVl75lsiX2F2kv/Os8Z2nG49n9D/
         OrBO7XoSkNtVy1+1MvLOnYOG6BxasQZChK5tG3lBSTkaLxQS5HNMHbQ5b91escDvH4kZ
         KTFKuHL8H3nuygVQwSCLadgyDoSllz/UVYLEtDoG/RvxkNXPQXfh4BU414grdNO9/8Zd
         47SQxihRYbAy95XlLczbR4mSUfsw9S6L1MJYrLtY3pIOjQsV2FaE2cSav5vAVY6TWIfh
         B3NYnk+5SLgFVeqFsCVoHaqQ4uFDS5aCoQez4gewK5SBulzJ3XHEFmK0IeBTnJ/WBV/N
         ym+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        fh=osXSYNl1FuDc04nFA1UKLfqNxCn8ZhXGKkZlWvAMQ+k=;
        b=jrwpVs9xX/xotwxff9TNRXCP674Slojtv6IT74SNdoCM3h4jy4RfoGmTloAbtA557i
         VpU7EsWjaQr/7SPz5KbD1iOs1Bf7PlOa2UUeRecwaiBtALJi44KS86SHdaBRCdvZ3pFk
         PjGidGNFt9kBYOsv3xgFRk+2EoORl6w58JEVUMdsfX7KUxbeQX7nAOgYzzDl2yWrOTFY
         VaYSGPnLPFu2GUdqlYQ4yyL6XOzWK9R9rg3k005CfU0FYWZDfztAsKJQC1SEPHSVf0rG
         z1YXbHd07HTZxiI8DinJRpbfniCwPnSkwcnC0/0v/g/+AEJwMxRfazS9x4TKANtarB3A
         O6hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347849; x=1797952649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        b=jjreIEmwFjewfcCvMP0OnoP0pOtjiXGvJJ1I+m7w9eqZ0Pm6rgU2mNTgZpGtWsSDsj
         bzP7cUnOeuxtw6E5cGwYy937shSm7XnNj9tiXzTzEd89slS0hIpCj8WpDeBzlaaOlxXI
         C3KKeZA/fFfSLg+FBEu0PlXy1NuZ4WAIFXQKA0CCH2eH3nhLGCqHC5TJ8OOTcoDLi4SM
         4awB2C73sa00VDjNUzBLcpW9kjINAAmaq7GRsUqMF4PP9DE2AepY13Pe8f1+g3J7801T
         EAISW403m/6IEPMgjse2v0ya+hsiHz/PJjqycXfArPdmZLiaMbdocvEv/o0p/xsvH3yo
         lAcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347849; x=1797952649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        b=Mm+06z6KXywQhK7YCRp27lIyaOAmOFoWwCc4s1SOGR/6C7T7kieWIZJDZnOt4Q1iGZ
         lBe4fl8JaWXjqHBVd8m7jnl0WgHJyGDg4Q7fRcmDiEfgTARlYxVbujTj5wDtTljtfVCI
         /oZHzTNQEoZXLvWLDOA4fU7x7BmFWRkazhYPyrfiU+k8wbnpfel2VPaqltQsE6Pk47cP
         Nnbp3p8arXkxZfVlQxXJB3FBSVzhWA5B2mNGnpLQAyQuZ7vK91X7v+yUa4Wss82nwi2F
         IpKFR0lG5rdGf5KjdI4b3sJ/XC8aVoZGpSTEr7qRcesGay3i94iP9azAIwVpiKYFVpqp
         bmsg==
X-Forwarded-Encrypted: i=1; AL+hErHvhLrUCO8SnI3P8DWAv4BOw6MFiMC5V3OgRNiJW5ZWxMVFBgv8HT+y36jK+sbRoOwbChhx5zwfj2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPNrCdFG0wjZGFcqxbGE6rrzspZpd5MfVdVPSjMMcJW76mXwPy
	zrcl7J1HjPf637m+LhP4xbuxswqwQX63rVQcwSNpQZBL/jq9LCuBnorNzZj+97/HyBzt5R1Cq2S
	cLb13V+kqyWuVLQSvjKZTS7U/IbDvNr5J8c5/1Dy6EqtLWyWOB5nKjSMdHEsd1CBqgD7nCF0KcS
	CDrE/7deJu5kCqI+NLey05bz3QohNefk6wNNcb4A==
X-Gm-Gg: AZFdTZexES6twVTDbk9M8L86LoFaoomiYHBMk2smweb3xr1pbRX0iD3Xmen7RStztbm
	e5qUkPqPju2rM9xl1+uXQi1BOIICkUO1V7dC5x4BRMEm37YUMmUOR4biGNVAsU9cjg+VkR8XApZ
	iVU1N6SCX8NPclhhfbeKnU8Cdw7a8uMg3XdzkACqr5CESmENCPbXAABymBM18/jpeLAadj
X-Received: by 2002:a17:903:2b07:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f4a93e2c93mr86506215ad.48.1797347848888;
        Tue, 15 Dec 2026 07:17:28 -0800 (PST)
X-Received: by 2002:a17:903:2b07:b0:2ef:f312:b848 with SMTP id
 d9443c01a7336-2f4a93e2c93mr86505835ad.48.1797347848394; Tue, 15 Dec 2026
 07:17:28 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <55847919-D1CB-4154-B484-85DF557A8553@stu.pku.edu.cn>
In-Reply-To: <55847919-D1CB-4154-B484-85DF557A8553@stu.pku.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:16 +0100
X-Gm-Features: Aa3M54rDDwbVv-RxUVj7REWWn71suL5tfP5v2XN7V9e5wxrxb9A1544TXk_OSWo
Message-ID: <CAPx+jO-qexXSNuScMhUxrzfvQu9EdpxPYX=sm+w82L77EtMifA@mail.gmail.com>
Subject: Re: [PATCH] mmc: alcor: init cmd_mutex and timeout_work before
 requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Ulf Hansson <ulfh@kernel.org>, Pan Chuang <panchuang@vivo.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b215a09 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=9eJeqlpGXSEyV1m0EF8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: Csbe80RfXIkAPXT8ErxLQLe48WTPZbsh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyGf0h6xFYHsF
 upOoPP6XCpPGW/IVkAPJH0HKf6RRIhc2V4Ta/KF8AruHhBj5UWVvGTIrHmz4oWDaxMgzbE4i2rr
 k4FOalKqzze+xvqICmZO3Xrv/vDIPdgIB1Z2I10npGS13RlExg97Y3DxLHFa4c0fOCXRc5b7Kzy
 0ufP4L2dfjW2Poi+54vBEzjTpHzk3SUp+92CI9FtkwHk5ihg00nMeMU5iETGd3uEi9fTQhvdGHA
 HM0cjGwxuYwlfzDxcuEgPkoNSA3VwMKA2f4XedncEbDJhLypmXUDVpKc3w/sP/x7+8YvmrBaKYU
 yQf68oJ23tf3PDGOIkXLe2de030DHfiIajDbNPQjrbgU9NeneBB3+pjtn1AFxZfS3EC/YER4wXh
 QZfda6xaxLadUXjnTSzQWru76dV2c4PyVmfibMlqAZauTIDljV0Yr+3swbBs9M42BQizLlhVduL
 vIUKso7TVQdAkxkgimQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3xPYxv9cFh5K
 onLAhhuAb9h2DaIFHe/8CW6foMqDbHrZBGORBSMQGAA0AnigvgA59k3yRZDf7skzRjPanwOuhq5
 o9Z7Plu5hY1OJlNufmW/GI32pXUvtBk=
X-Proofpoint-ORIG-GUID: Csbe80RfXIkAPXT8ErxLQLe48WTPZbsh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Mon, Dec 7, 2026 at 7:59=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.cn=
> wrote:
>
> alcor_pci_sdmmc_drv_probe() requests the threaded IRQ before it
> initialises the mutex the irq thread takes and the work initialised next
> to it: devm_request_threaded_irq() comes first (alcor.c:1102),
> mutex_init(&host->cmd_mutex) and INIT_DELAYED_WORK(&host->timeout_work,
> alcor_timeout_timer) only afterwards (alcor.c:1108-1109). host is the
> private area of the mmc_host allocated by devm_mmc_alloc_host()
> (alcor.c:1087), which is zero-filled, so cmd_mutex has never been
> initialised in between.
>
> The IRQ is shared (IRQF_SHARED) and the action is linked before
> devm_request_threaded_irq() returns. If an interrupt is delivered in this
> window and alcor_irq() returns IRQ_WAKE_THREAD, alcor_irq_thread() runs,
> and its first statement is mutex_lock(&host->cmd_mutex) (alcor.c:576) on
> that zeroed mutex. With CONFIG_DEBUG_MUTEXES=3Dy this is reported during
> probe():
>
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1=
: irq/26-alcor_sd/80
>   CPU: 1 UID: 0 PID: 80 Comm: irq/26-alcor_sd Tainted: G           O     =
   7.3.0 #1 PREEMPT(lazy)
>   RIP: 0010:__mutex_lock+0xa49/0x1500
>   Call Trace:
>    <TASK>
>    alcor_irq_thread+0x28/0x640 [alcor]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x275/0x470
>    kthread+0x1dc/0x220
>    ret_from_fork+0x3ca/0x530
>    ret_from_fork_asm+0x1a/0x30
>    </TASK>
>
> after which lock debugging is disabled for the rest of the boot
> (debug_locks_off()). With CONFIG_DEBUG_MUTEXES=3Dn and
> CONFIG_DEBUG_LOCK_ALLOC=3Dn the fast path in __mutex_trylock_fast() only
> tests lock->owner; an all-zero mutex reads as unlocked and the lock/unloc=
k
> pair completes without a diagnostic.
>
> Initialise both before the interrupt is requested. timeout_work is not
> reached from alcor_irq_thread(); it is initialised next to cmd_mutex and
> moves with it. If devm_request_threaded_irq() fails there is nothing to
> undo, as before.
>
> Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
>
> Tested on v7.3 (x86_64, CONFIG_DEBUG_MUTEXES=3Dy, CONFIG_PROVE_LOCKING=3D=
y)
> with alcor built as a module and no AU6601 hardware: a stub registers the
> alcor_sdmmc platform device with a fake register block and raises the
> interrupt while probe() is between devm_request_threaded_irq() and
> mutex_init() (window widened to 1 s with a kretprobe). Before: the
> WARNING above in 9/9 boots. After: the WARNING in 0/6 boots. An
> interrupt with a zero INT_STATUS (alcor_irq() returns IRQ_NONE) gives no
> warning either way. No new build warnings. Not compiled on master.
> A reproducer is available privately on request. The unmodified driver sti=
ll
> reproduces on v7.4-rc6 (master 292ac9b693fa): 3/3 boots show the same
> DEBUG_LOCKS_WARN_ON with the stack at alcor_irq_thread+0x28/0x640 [alcor]=
.
> ---
>  drivers/mmc/host/alcor.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
> index 45528909a758..892a62a19593 100644
> --- a/drivers/mmc/host/alcor.c
> +++ b/drivers/mmc/host/alcor.c
> @@ -1099,15 +1099,15 @@ static int alcor_pci_sdmmc_drv_probe(struct platf=
orm_device *pdev)
>         alcor_write32(priv, 0, AU6601_REG_INT_ENABLE);
>         alcor_write32(priv, 0, AU6601_MS_INT_ENABLE);
>
> +       mutex_init(&host->cmd_mutex);
> +       INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
> +
>         ret =3D devm_request_threaded_irq(&pdev->dev, priv->irq,
>                         alcor_irq, alcor_irq_thread, IRQF_SHARED,
>                         DRV_NAME_ALCOR_PCI_SDMMC, host);
>         if (ret)
>                 return ret;
>
> -       mutex_init(&host->cmd_mutex);
> -       INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
> -
>         alcor_init_mmc(host);
>         alcor_hw_init(host);
>
> --
> 2.43.0
>
