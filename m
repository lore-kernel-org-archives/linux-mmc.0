Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340498;
	b=ybd96nr64jx/8lGKvSR2aDBn520mk1cl9o3z723F4iOZkG9indugQ6Efs7k88iYrEPBG
	 G3vuL0c7cL/iQrRtZmU6px+LGtRx5IKweB33Z4ElpXz52ZdQ5BaeUhQbs38jYFx6vRRKf
	 YD5/+4ojY2K8vPhZJQHz1zCL83oRuy05axEzJQvypua23SaMG3dmWiLz3ZCPuAJ/SahMS
	 pj/VFIs11lP/RFiRzF/MJJ2EcUfYMOG4Zg7TkM+SGBMtyEp+tEfkOjQwydycK5IcR/xfT
	 af+mRaPQVe2E4yir56qHdVJOThwujY5e1dF2E8k7YK/pC6/Cwl7htK6qPHv4nbJmx/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LZnQkQIQIc/919147ZFIYmNEQkeMBIWHWBgu2VQa9AU=;
	b=iL1/7tDfeo8pv10N5Fkb4hhP4z7SMaIS0pZrFrhYJxG1hLn4ibxAo/59jGFWoJM9WChs
	 stVg0O4Pgx/b3YmhfIGBTdHbLWExtp2Ow4g5sSSUcHCzKlPl5+faJx8AwQHHc90VTi7rk
	 Xh3USzfCzp7W9wHB7Iq1LGpD/gRvDUD6gM5b3dwj3QLIRqlSh6D+IlBcuFLBuum7ILLBf
	 Z9HKiMGREdPVkeBhCsyhjntnlgCh8SutG0eL/yh+ZxKBtdNXeX8OpVaODli3EVVhqMS9B
	 uX5LyMkGjmHaQWSC1ger0PAiy1qq2aAMz6uZUfnIypbvw5phsjwvmp5vS9mFImbmsyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWAQhOD8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWzAIpK1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9076606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9076606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VWAQhOD8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWzAIpK1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WtX351429
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LZnQkQIQIc/919147ZFIYmNEQkeMBIWHWBgu2VQa9AU=; b=VWAQhOD87Sem5WP9
	oNOu1tBB02DHFbA41eCAlPlU18On1ep+DM92MIl75nttp82hdzDgshTxLU4XVGdo
	SSwlZ4OO585kG0SseWLjBCEeeva76JG50JVV8REeXgXvMR0MGVrBJuUhI+FalAvm
	9AHheEsqbgEXJLln6ERFnUPH4mTYu+Q0AZreebbke1UU/x56wHSRZzqwlPJHuokL
	wPfvJYql9MYknydbiwJvPAddk1U6fDL/LJX48Ljqw1H2LDBpPGKIhJnDFUbENGic
	iZwyQ5fxlUlcEFjENrel83el/LMRohxsCMRYXke8AIXr+Pt9ysyGCBTeTQSWMGmg
	FdtVMA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guh67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 13:14:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so924381a12.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 05:14:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340496; cv=none;
        d=google.com; s=arc-20260327;
        b=PJnyY4WXfZ4jMu7ke700mmflZC0ud6kKpnHUxE6AXANnQBFhmn2IiI0+XeUphBwe7/
         0MF5URk+fLFW85mweJdWNpNygoo81J+B/uvjJwYFBd5piIlWHEeLJQtmTVKJQq2pfIzp
         CaD82t4KrxSbopO3djr6q+LnRf2Ei3PopUVeMCqUos4YQQn/c8Sz/wGJaLZcOqidtoro
         hLFlxnjAp/JYUVfFMqeCKD6v1O/ol7FM3Rzue7Dm+eeS/mNH65N4NosU+ihOLNmEfoMS
         O/KbDsIsNvMQXBz731+nU8SYLrV4qYIFUdI6m8rkqKMMFJWtaYwcrLIHt9r8Zl4/Zw/9
         9GCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LZnQkQIQIc/919147ZFIYmNEQkeMBIWHWBgu2VQa9AU=;
        fh=9c+BWBQsgf35ozzI19UXZxAOVG2KQfL9GlOaSDQfvMo=;
        b=IpkB8AFUafSkRjfwN4r6ivNks1MY1tvGAhPThPiGVvEdtgrMhPY5tJ+CC+WHECma/E
         LgU8WKkFSyXf+X5G+nckEfNxuaqbZDmD+B9K103Euz130GyHhwltVyw8RwhOYD8yTyq1
         +syrxahVfvj08L4TJSNa7YMZy87e+EWxfFRm18UlbZEhss5ebh8a/h9zNatWd3RHOT+r
         IwpmnmbO5WW9G6HYTcQxCC/996r493BYrz5s19PKgYapd3hAPr1tsXVP5sDlKxzwY6hP
         31A1rI9Hc0ZmN3k8+ibCVuz38Lj30m8N0INGfcqBQDEUHAkCknhoBFWC/NW01wxHlqHX
         57sQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797340496; x=1797945296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LZnQkQIQIc/919147ZFIYmNEQkeMBIWHWBgu2VQa9AU=;
        b=eWzAIpK1E0OTQ2jHzzVnkwcwqd6PwgjQJycxInBp9xap3aJ/jdNfOxnadX8GDL0c5e
         gKebpVr9D66LZ83dm359727iyabVOoRmVDmzkorhG95y4codZ13bCyUn4UlS6/f0+w7J
         H9zn4abQBD6Bbzwc4Nh2TczV/0s8uVG/DB2xFYBeFrId6r2k8xlY98RzxeVqjGbG2fI8
         Ec3/AYAAf4rcco+z+Mzcd+S9J/4TPsyM1HQq+DtxaaI+2Cs9X2omBmwgDzsZDwuRhakw
         vdctTp8pjuYqPxOguN574vTADnmlkA1lXNTBzqDhVpPrD0EWWtbJ4HrgBNLXn3wJ9c17
         2F8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340496; x=1797945296;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZnQkQIQIc/919147ZFIYmNEQkeMBIWHWBgu2VQa9AU=;
        b=CgoTc8Gypj9UUD+iV37gKSh3UPKkVtINm0snFat4ibAAHPlUAH75ecxyrTQGpa4Ojb
         1PdBBXm5poMMkALKOvN2+1wJflp8MsBm242rO8xdZD18+V9IHeFf5FWMWJalAzhW1dnd
         7yYgcPk5sY5e13X4BKqkii6Oika9SMJrqRhanQm8Yo6dTpBQHcPxTdZxY3phgw+X9O7G
         iZqGhHstm8oxio4sfd80OdYevj2CwwtyQb7+7gE4S4cdoUvs7wSTKvPdSSjJQfq2IGgk
         tv1GHkvuW36QiYCOj4TX+MUZPKQ6tDmFbm32Lhvf/7SFBepog6gzoM/XyRZ9/sGoqQ1u
         VW7A==
X-Forwarded-Encrypted: i=1; AL+hErF3CGcu7lb2TBDYewT8dTcHUWVp1d4TCkFnlrmH2FseSlDSXSr/BjWgZ5cY/tQQ6ih092WAccCj6bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVh0vFuxw7F/Tj8g2lSCwblKE/JaTKVOjgoLwfkmMl7Af62BnW
	WHc9JyrGmaU5tS+b6ifjzyO37sLD7CwcBTVS8W74YUbgbrSqjGaUzERo/mV2XWCjhCrdbrWT0O3
	OGseiUX0w7vqEkBQZdC0bs4mynMKi6Iqz3jiC8kazYvP3ErFPMzKSaawtdIwrzt73xg2/RVN5CW
	/kGDM4l4W3/vbN9i7SRjnv17BvTG0tLdAkFd3tew==
X-Gm-Gg: AZFdTZeK/uZfl/3m36HFUZsSn7AZ0dDEOjAKMlAcNVzDaLdeRCEQ5DBDbJgIfNA/bla
	xocHANQWLR4hXgfs3KtJoihWUuntjGZmHfLywEGVF5yPWJMgZ/6BPJDtz9v1ev25AVqHoorx/nn
	s5vurw/2qQrtYdTPEcJBXpCQi0igGHS/ad+urDF7hl7AZDjz54QPKWxfcUmwSIaw64PFg9
X-Received: by 2002:a17:90a:608f:b0:3b9:31c9:2505 with SMTP id 98e67ed59e1d1-3b931c92620mr1525300a91.0.1797340496384;
        Tue, 15 Dec 2026 05:14:56 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3b9:31c9:2505 with SMTP id
 98e67ed59e1d1-3b931c92620mr1525276a91.0.1797340495919; Tue, 15 Dec 2026
 05:14:55 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-7-wusamuel@google.com>
 <c0b9fcc4-7cd1-4c09-a0bc-226805b891aa@rock-chips.com>
In-Reply-To: <c0b9fcc4-7cd1-4c09-a0bc-226805b891aa@rock-chips.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:14:44 +0100
X-Gm-Features: Aa3M54pfjsgQZDU5tzJQXvcvWs5biPfkkd4tE2FXaR2J8STxf1Lvjkjh29mrH4U
Message-ID: <CAPx+jO-YeMt0DAUM0Pn9Wk-fmVy5RG927ioZpHt7nOELDNx3=A@mail.gmail.com>
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Samuel Wu <wusamuel@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Ben Dooks <ben-linux@fluff.org>,
        Adrian Hunter <adrian.hunter@intel.com>, kernel-team@android.com,
        linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX8eF3DDLcjULi
 rtBYjMaCuftUSeBiSEbihUIEajNp+9csH1MFluvGbeMVtUA4XMAB7mcJJz+ncx9VaIvIJuLWPCm
 eV4YSW3rdvCYxAVpVe6o2i+2UeftXM4=
X-Proofpoint-ORIG-GUID: UkyKdUbK8fmZ819FoqU9eFtiQwqIirvF
X-Proofpoint-GUID: UkyKdUbK8fmZ819FoqU9eFtiQwqIirvF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MiBTYWx0ZWRfX0hEED/eaKWwS
 eLNk4N8Ldd8HHf34kMIBHCsZYPdyH3TCVCZROoxAkRCLxaG4ETaAEXsCuHPNVOvXGQ62sfBC7pl
 x/JWv/eiQzFLFvl7Bv3TpKwgZ23NoT47yPGifod7i2zPWit1friXKXZ92PqMWUxlbgV+Y3JKT82
 MKknGIF682HWkYXToOygof6ng7CR7sMxbCueomuXSJLomx1ziLf4l14lA/FgHVKQqLki2wJjhGR
 ic7tLCSZpEeEmGWPRtGC2bvvkfTfjUnNov0oc9bzEiWsthechjub+yVAyOQNeM8h38cRY+GAC3a
 Xnor2ngESgp8OJgOkYDwU0+3iQw5ebB1QqgZO4ksZxO5rxZ/9VtpGUuKtnSeNFIinlMgx2xIEmr
 J/u+954yojsYeMSfq1wVFCFDgwjGhW6aSdRQEeEQlYeCEwzev14VSWaYKbkVERYx1QNUqW7qnOx
 Qcz8ueAQNP2kzJzIXPA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b213d51 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=s8YR1HE3AAAA:8 a=6Jpb4_gAR6-JKsD2HAoA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150052

On Tue, Dec 15, 2026 at 4:30=E2=80=AFAM Shawn Lin <shawn.lin@rock-chips.com=
> wrote:
>
> Hi
>
> =E5=9C=A8 2026/11/25 =E6=98=9F=E6=9C=9F=E4=B8=89 2:29, Samuel Wu =E5=86=
=99=E9=81=93:
> > dw_mci_runtime_resume() resets the controller, so the I/O settings must
>
> Yes, it resets the controller but dw_mci_ctrl_reset() doesn't clear
> the io settings, instead, it only resets FIFO, DMA and controller status
> machine. But if runtime suspend works together with genpd off, so all
> the registers are cleared. This's a problem for !MMC_CAP_AGGRESSIVE_PM.
>
> So, the change itself looks correct to me.

Thanks, I consider that as an ack.

Though, I am still puzzled about whether this should get a fixes tag
or not. Either we haven't hit this problem mostly because of luck, or
because the corresponding platform specific PM domain drivers don't
support full power off.

[...]

Kind regards
Uffe
