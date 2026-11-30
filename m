Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058765;
	b=QNUdu0VPiS8R98EtwDtou7eknnLU35pZsypq3yHkLXdUJjk31xNnwA91Pd4akVrXIr7o
	 FWvN6GScW0khYXvreburTNxXOgG1aACTEuhaVSqaSwbN2k+Ij0EZZLKr00Hfx6nCY7e0C
	 t1pOODih7IjK0XbcNTTEFz0+t9TdS4YrFZo38iftXLRF1+K+k59Ec98O7X7hoo+HNhB4S
	 +nXeJC51k4UWdgqAK/1aHKPbQYE2xlG09GCxeW9GlHfOMKqlCruv9C00nkVEn0o0YGqyr
	 0mj0S0MJklJ/Yud/3l0lPDecT4bJvDKwqfScKOR3aPUbLRx+OwEpEuCZFEEHmJIVvCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
	b=ao/3b1DrR9w3uzDfE4sGGjFYOcORnXcj+OrQlaQnn+2z7IvB83JxqEiLRk9lhbReOZvN
	 Fhj5ojcE2Bv4NdU/FQTTEcfg8oSPSem6F5T/QJMJ/bHwgzwomu4oV1MaEUh23BDfghRF7
	 AT3hwscGpRqMmT00MD2UmjAUOu14+jFiBlU74m55Yxjn9NaeIm1YLpZYqi4wGsAa6Bl49
	 vmVtyVXuXW2Ry2UfLArYnctbClJgZxqSMBPT8eGqKCkKVgOW+RyUwfMAl5XviBQxS57Pw
	 jb7s4pr8JHSew03Gz0J62aQnPWbXAXy2EdThCp5HYgc35s8Zogb6mbGNopEtBmwItAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbtWjcUm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BU9QxX/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9AF4606A325
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9AF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbtWjcUm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU9QxX/g
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjuOr4051724
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 17:12:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=; b=jbtWjcUmn877RBK/
	AwTlpsC8QqdICU6gGsf8+36ZjeJxNsdKn1gL5Ee7np6YV1fnu+e/jtZzwRVXy03k
	uBBu4A8l118qFWOBsQhhnbv9AOiSkFkuC9dtqEJJEeKGWvGP6awLgNbQeKnTMIA9
	kOoSgUY23OYvI/OHAA4TN8f4hO+sbuUTWHZuJYWDvW1XQ9ub3hQCdLrSBHDHofNl
	6uMQao2hruhAgcTYDN0dEYlafqeNEYVPYGJBZBIvnfIGZ17Wi1arbMYPkTn6eb6u
	DbmvyChnkJrQyXwmuzUwV3QlljzDOitTBz6E4fkxp8yL0lg4WVYkMP8S31CBMGfP
	zMO1Zw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyhfv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 17:12:43 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d32175c486so1575362137.1
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 09:12:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058762; cv=none;
        d=google.com; s=arc-20260327;
        b=s3HU2xn+VrOZIVNpG099XM8+UufmmnwltKJKGQRAhOOyzBOfGpwRTWiwQPIZkwD1E3
         GCkbAey+VWxucaRkoFtbZeRv41ZAPMs2RfWVjxOAEz8DX0tOmYbQE9dWuM0O19Af9kgx
         Q2e32dEbF5g0DRu97dazTNnhhTLKTZFvAqJisDepRNKMlWBYIe9h4c4A4N1X75wsnGoD
         4IzKugWxnGl4NKjasumx7tSXUfruFVTMPqmn1dEn0WTDaEc6A/QnrbMSECgBc+DGeViW
         ZROEU53SF1H3fmMseUZlFkBZ4677imVv/7B7MlH1VTiv+yZVhYjylfTq/TbzsJ7G28mU
         mxkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        fh=DnKQIWO6nTzWm/4Os5HXdzmd1Se9kyu9FyEFpTwf2fU=;
        b=geDW5q4m+NSTF2NLLclYAR9vAENf1MmwGQmcTapfS/QZj8sPOTb40kOMlSxWzcyczC
         Ik/JKsfj5ja9n1gvHcdVQvTFgHxKhmT3kYAtXqp3pnodFkodENjgD3YA6eNCIVFDsCBh
         nWHJj1aBu+9HsdJH1xOHVMnOBn3LY2x0lWhDDd/e3Dkl0oXRAha9t6/HpRFVIn9fMLfL
         kDhYbjwTCOO16wOm5dLAF/HkLtjKeRrRtQLmoFX1P043byzk6XEQ6ntW/Be8gAqHwqWp
         9LvVOiwTxJUf+RFtFa/4TYy5N43AipDjNA5qVlXZbkNkKRJpaxs8HG7IjLefiG8uZS/Q
         dUkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058762; x=1796663562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        b=BU9QxX/gSp33xhIiQvMhYmsVaFFsbmWGvzcRhBvMWt58YWZ6dbxPKS3DNA+srqDWoJ
         EAyIi0KH2Bs//Vm1UffT/x/ZOLOILgmjMDgTP3U6nfOBsq5nLfpf3SRQNYcTh7O8nxLZ
         A7HngqN6y9u2XG0v+X+ckmDJI/Tafh1IMIithEKvd1ZrIftxu2BqwDAc8kE0HtDOjhT0
         HgV8U0YcrYztyNi+emKlAJNBWuLJnGT8P1+7ZU6RZnpHtcNWhx7m/mJtcZ8epZd7AhIF
         iMEwYPcYPFw5RuqlUskTokcs0SZox4bn7a2qDdp2+b5VLJ+AdWgqvU5qzLmUaFU/MpKS
         LV6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058762; x=1796663562;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu2VM0wnrODS5ulvZFlP77+slVIOtkqjOC15u1AUJdM=;
        b=MDbKFr7zypIEGPL9rC6x6ym0AiPYF04tm5/BOLe+WWwqj902e4dCxBFw3F11k+CVhb
         BH0HWXiaP5FHW24PPFV6gSBIdm+On7WuZ6O1PnVwiEcmOYXocP2oeRYUcOKz23R+ZXE3
         yQ7bhvmgc7V3K+OcuE10sfUPWMJ8wsGtIeqnnGiDZZuyQNjzUSf7ywIjdpRBO6NwIC1Q
         J5dJyNWFdY2X82PQQVWGTmzKZXD5IBrmAoyGGfA2nzJ9oe8Rz0EWlS3MpyQfSErx05El
         W7DsFQ/1xD4i7tMyn5ro2XmbtriHOmpOa5QT5MG+/oNU8S44HF0D7fsdJwZcX4fhrx3w
         FzfA==
X-Forwarded-Encrypted: i=1; AL+hErHTO7XEN238ulb/NtFP+T77LPrumKWEMaV4nVF7+glrhkrTYOQoVcxm+SkcJzSGdSvKDU40rwS90Nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z830FIHntq4TDilJs+iL0M9jrjg7L2vrQjccCMKCUAZRd9xaAs3
	tnmpQXhrnvaHOuL/fo3wVze1MNcgky5ndr94XP9aPiLMD0ocMDpWhFBipz8kx53VCiLO7Y29tOQ
	7xqnLT1jLrjVtJQAMImvtCAftYIop0TbNcOde66o0/kvL+rfAuRuUCDPD4rUDOkvTEqJqfz0t5r
	Tf+yOa9pDLnoot1e4JpANyz2zS2x3PBWFwMTGgdA==
X-Gm-Gg: AZFdTZfQYi7umoiRbPZDHG2ZC+PRxxMG6DvL+TrR3abpQ1oxE9kzjPBEGvd6yQFb3rT
	SL95CDS1YPJAkdLbO0VEbCpUMtMuueccqWCwP0pNp0Ml50HMSs3/uNFKXMvKratNg/VCuH8EAuH
	066niOjgXbOaBdfVUFPB244MqnMPI/TeUCjbjeZ+79hNiSBhaghIjcpVEUpQ==
X-Received: by 2002:a05:6102:604c:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7d739703879mr17336380137.37.1796058761849;
        Mon, 30 Nov 2026 09:12:41 -0800 (PST)
X-Received: by 2002:a05:6102:604c:b0:7c1:5862:a97c with SMTP id
 ada2fe7eead31-7d739703879mr17336314137.37.1796058761318; Mon, 30 Nov 2026
 09:12:41 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com> <20261109153832.7377-4-hjf3108@gmail.com>
 <CAPx+jO__nDQsK8wQecJ1A0q9aBUifptVQb4r0pRdT-vL9KG-Jg@mail.gmail.com> <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
In-Reply-To: <CABOQOSWk=zN=s7XbocKCV7=_Am=Qbh3Mh5OSKeC025ZRZ6M-=A@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:12:29 +0100
X-Gm-Features: Aa3M54oE7-MCHc-83Pi7WMVNlqiA5pUPXKkYRqz15TXVm0O_9rC9kyIPR0xzWUA
Message-ID: <CAPx+jO_WrOqwxNx42FsR1pMOgTQFZunjgR0i+G0dthoLW3DqxQ@mail.gmail.com>
Subject: Re: [PATCH 4/5] memstick: ms_block: keep the power off during a full msb_reset()
To: Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Hemanth Selam <hemanth.selam@gmail.com>,
        Yifei Gao <gyf161023@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX1Ae4qWC55xxd
 5utiyvLlYt6XQardWrPJQUCzbnsL9HaeBJ2Ycw9WyVvr3RLHbYqQJirwV5rCcze9breQ7U3GGCB
 g8d2reoAN2AiWefK1OWxd5fegCVBm4fJAnLO/wTuEk8a/YizMy+WwQKBX/bqOI/VrF0yEOMQj7S
 bNjXHDfTfekIJJmNtJh686h9XB9qwniGAqfXB4/DJtaPG6tmQgETvP3dRWUBk/XJaNbjesFfwYO
 2jsK7YJb0wnd1LJq6GmX2fkfGRrl857w8MHUd8UJjxN7vEncy5ROk1hOMOT0LPcZGw1COaVaZ1X
 4kzfcuJysN0RE5E3hOkc6s4cjyLmLjaEtviN4LOje57e4ji1fQl6gsQSiHfj8dKpfNks0VDgpRb
 QOHgNpTvC+1Mkjw4tFi/ZZJGexG+RIdQltpn3vksX0lFDusotYlzaICC5ghg1xtPVHFm3D/BjQb
 +zDzqomez/aENOwIIhw==
X-Proofpoint-ORIG-GUID: 2B1E7uAbN910S4yA27o8wtgoCZiRQrqK
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dae8c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dfHkaX_EcPEH1Bns:21 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=P-IC7800AAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nrcx6x4xxuXeDNrXjJAA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX5MSReXoGsQdi
 8jManadJaarfMwMOKwPZwq1ABFvpJjtJG8oI7MpBKInUmP/WNnLV+Wjk6SWYlp63+vop2IrO9ff
 qoEKnFv+V9es69O2X2snJ6Sp7MoU+M0=
X-Proofpoint-GUID: 2B1E7uAbN910S4yA27o8wtgoCZiRQrqK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068

On Mon, Nov 30, 2026 at 5:58=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrote:
>
> On Mon, 30 Nov 2026 at 18:49, Ulf Hansson <ulf.hansson@oss.qualcomm.com> =
wrote:
> >
> > On Mon, Nov 9, 2026 at 4:39=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> =
wrote:
> > >
> > > Keep the power off for long enough so that the card properly
> > > power cycles.
> > >
> > > Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
> > > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > > ---
> > >  drivers/memstick/core/ms_block.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core=
/ms_block.c
> > > index e373eaf92530f..66672235a4584 100644
> > > --- a/drivers/memstick/core/ms_block.c
> > > +++ b/drivers/memstick/core/ms_block.c
> > > @@ -740,6 +740,9 @@ static int msb_reset(struct msb_data *msb, bool f=
ull)
> > >
> > >                 msb_invalidate_reg_window(msb);
> > >
> > > +               /* Allow enough time for the card to fully power off =
*/
> > > +               msleep(20);
> > > +
> >
> > Why 20ms?
> It is just a random number I picked. I can change it to mspro_block.c 10m=
s:
> https://elixir.bootlin.com/linux/v7.4-rc2/source/drivers/memstick/core/ms=
pro_block.c#L867

Okay, in that case let's at least make it a define, so it can be used
at both places.

>
> > >                 error =3D host->set_param(host,
> > >                                         MEMSTICK_POWER, MEMSTICK_POWE=
R_ON);
> > >                 if (error)
> > > --
> > > 2.56.0
> > >

Kind regards
Uffe
