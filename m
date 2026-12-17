Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507431;
	b=APj9671aAm0ANKFeyYdHp5ti/LT+8Z9HWWznmZctZW+y3rvCP5w0BUN4NnnqDcDGEx7s
	 hMaKBogDtAirDNnkYBBsJxE6YBHJdKg6vDU6o1JLHD19oXNTmbUd7UO475qCqU0/ohosC
	 b8PZkKe5zootYgJPo99sdeSSNvN+ZjmZmAMPyBjFz5sWhieCdemLLVK/e1lrm2dXBSRky
	 Q2K43XbaT/dfJlotq7GOwjIAE40TvAyWANaWCWuOR9jFa1Ex4T2YafE2uU0XPUyvIbhGB
	 NtCHGTdwGDHrYunpQ6AvlQFYx3AMgfvncsKOD0tT9usiUJ5BGQPdwHZFe0PbZDl7mZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wQkuXzyQSJDg5ZLx04a6gRcSjhpKN+9pUXEOlnx83ug=;
	b=UF7PK4lct+/86SGihu1oaENSYeZTmysa7Bazwm0W3QKsFDLoiL/dy7dOaUmKVpQxmETN
	 goXS304/KuZESmc/siLbJUOJjdtRKRu0/eiTr/CkXHV45mlAgoAwogq2Dtypgs1pAHWjy
	 aHDrKjm6UIb1E3O1NQ298GUvcrzRQ4BJxvLvalRxHTNbTFveePBcT5y56HdJs3pGoWdXd
	 wb3Djk1tMNPCokiqpA3lubAsD+3ViQAAt+0Sv2jq0dCJPI49wgUlo5sZXqSyFhaUnXEbC
	 hZ23qFWFzLhXnzjT8RW00nLPcR+lHOqd2mJjrsggHyyjEqWMuvllpg24f4jIWrjPyIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jE4Q+ECq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amxzmIK2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BA1606A31D
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 11:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jE4Q+ECq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=amxzmIK2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqOS4090877
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 11:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wQkuXzyQSJDg5ZLx04a6gRcSjhpKN+9pUXEOlnx83ug=; b=jE4Q+ECq4CoZWbgY
	lO4mhY9HlCS9fi49+7Ia6dcRtzWqE+dmOjtTV7PcL909vscUF04y/ah1gDv75qTt
	GXl7vtarx/Zdez7O1qFmy54iFuStvR+9RdqgT8QyFmtt0IfVoqp/BYSpdGhD7x72
	SKm9x8IWDZg1kMbg5Q9FexQw1c3w/G3Stin24jV6xwMpOXU3DZeH0heGUTwyhQkC
	cuf5uY04W5DbAcucOHEjD7x9OdOesCcmF3JyJQea+f3QqPQFqd1pA1GH580OIPP7
	DmYDqfHHgUh/8clSeKoEHZK5rlkFKA4Bo8E1sGePUa7pHKbkEjqQ/XldmPqFJKhv
	zBNhGQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8dvh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 11:37:09 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1ba3fb3d7so416580a12.0
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 03:37:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507429; cv=none;
        d=google.com; s=arc-20260327;
        b=HNxVnmQtnLG1WcjpcgBevHGU/LQhVx6J74HVBlEyAjFFKOH8cpqRNST2F+XUKXsUJ2
         Z3rholmK+8EXgSb+/wEpECqIOguDgsIkycqKpfBmEpzAHoef27eFzEhNFBuRGh9Eouzf
         VGR98pDk3FRM10NwJbj5pHOHWaJ2pm6DZYJw7GE3HhXgwAsdzVJSc8pTiYqDM/Gdo/BR
         nRaOYrOa6PRz08RjqxUWT2593tj3pp17Hl7S1wPH+UxymBHBI7VtJh+DWED8dmRH9ISC
         T5U42pjJ/d1TvdYglEm9ZWum5UAQ0ayQMVD1Zkl9iIpUF4E/d/HTppuC3qKSnUOZK5Nz
         SnEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQkuXzyQSJDg5ZLx04a6gRcSjhpKN+9pUXEOlnx83ug=;
        fh=o6KGhsEXwFN2zWPo4ii6HOlDU9KdPvwi9PRDx1faelQ=;
        b=ciIwB6LjaQcjKxdPzUP11IL/BhNPdcA9cZY57NhQSc0cSqB5RmLpMp+bPY42zTLZP1
         8Q/UQ8uzUjjU4IOOcOxYfYPuRf+oLIGb/Yjbe1KXTtX1Jcjs8SWbysBrmzv9xkTDOlia
         MxDF2wGryBMe9W5GE0NrAJeslZiDtTI3I3ZOv1VWnBHAf/9IYqZK/lVCCu/LFS515so9
         hmdBj60ZJFYHnEULajA2MsAyMMO1CoaUrFyflesHKS86vh2aj2/mPQxsMhnMbVeK9uJP
         5RAa0pGZCglXB6xYJW84ojwPhOTdir9b0MruHdFCPKsBs4/BcOy+2o8iRO30nlEFNHeU
         6Fkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507428; x=1798112228; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQkuXzyQSJDg5ZLx04a6gRcSjhpKN+9pUXEOlnx83ug=;
        b=amxzmIK2xinkstifka+CJAxIN+9lV0sluvOyF5imeVZP50bfvTSRB/Ls2Nq7jkXoMK
         WcOldQoGbWmVpd9gh74k7O++A1Aib6WI2JgSV6zqurIFx0UTLAmjSQECRxfKz4TUZz4C
         zzd9fQ/V+yPvk73bv/EDdO7WPUg7HMlWBGDHZ9DLrQUFZfo0puqohsbIfPHhY33yF+lc
         8oO2vFm9oKx0Yh3sPBLxV9w5jtFuYVj+GoeOfJQulD7p1U2PUp1Y02CcRpKVXHLBmfa+
         Z7aB0+/oZ0/eOil9afFomBAgzxB5UoQ4eMMV2GjokhGT3OI7/rDjMcg86wPi+c1DkEas
         ewMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507429; x=1798112229;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQkuXzyQSJDg5ZLx04a6gRcSjhpKN+9pUXEOlnx83ug=;
        b=ItGnH4RJ389ZvZunjROwSpQr16iG8Yn+wD8keKkaCC0salH2YbLaRlL3cJZwExqNrF
         YugE0mNZRJB8fCXQPbRXuDwFp/ws/LAI5awmypg0dqnStynJmY/hX38rPo5XgbpCR09v
         UmK3uU0oxt2IuTs15YMcxcaSj2FFl06w02OHCkvnmu1KCwLQ/rAJJwMA163ZdOTBVRPO
         lE8m0SJ3d8YFw8JZfC3PynwS41RBKdJYysFY8cRdI6ld/98MQNeHWMsCjDez0wbOhuKA
         XZ5UIRDA6IxUKMhLgsphZiUSeuSUqlQiqQ+ZNvsvkQvEk4DM3gYhEa7r4mHgfkfohWdO
         huEQ==
X-Forwarded-Encrypted: i=1; AL+hErEB0XmDATTfkgjyxADLVpX/kZ9WNlkuCEFx020asS/ws2J4Q5VOyuMulbwVpGlDft6pTvB63IlogiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuubgFf3yXR6FVm2jXGW8F1QjKZ9RD+PY4gBNIEV2avmCYUEKg
	Xmx4bFF0YfYoSsKD0GJD5q1f9PPq9GriKGGSMCMs5m1kFCRQeyAlIg1eLkiK9FCv4prlYDUqxRk
	c5BiUR06r0QQ2CIvcjViyoUpA0ceNxplomiNnTY5hM8JbBMCoJCNGGt9unOFCnFG/k0+vi0FHo2
	h4uekIBhBI84MnAz/RugrQ7/T7Wr9f3yXKYNJXXA==
X-Gm-Gg: AZFdTZeSv80JsIdEjFZq36wk8u7/rQsTMmk0qLWCUI95T3gNbAJ4xz4+h714RdULwdc
	WE3648uar85E88VjfnaX59UnsPF/rTS3FTJE6OFNujgPDdJYCOrnRdLgvzgfTIMYPdVmEQPnEKy
	j8B8NEWjPt48LzS//dxaMSziVtMvaHj2nW48Vg61EOo53SrVSDB3Kq16ADPMIsQue9IN9d
X-Received: by 2002:a05:6a21:e10f:b0:3fa:c74c:756d with SMTP id adf61e73a8af0-429ea887bc0mr1744163637.73.1797507428416;
        Thu, 17 Dec 2026 03:37:08 -0800 (PST)
X-Received: by 2002:a05:6a21:e10f:b0:3fa:c74c:756d with SMTP id
 adf61e73a8af0-429ea887bc0mr1744137637.73.1797507427923; Thu, 17 Dec 2026
 03:37:07 -0800 (PST)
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
 <c0b9fcc4-7cd1-4c09-a0bc-226805b891aa@rock-chips.com> <CAPx+jO-YeMt0DAUM0Pn9Wk-fmVy5RG927ioZpHt7nOELDNx3=A@mail.gmail.com>
 <CAG2KctrM6zA8x__7u9TOovfYJOfE112naKipHK4YzYV9Kfeupw@mail.gmail.com>
In-Reply-To: <CAG2KctrM6zA8x__7u9TOovfYJOfE112naKipHK4YzYV9Kfeupw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:36:56 +0100
X-Gm-Features: Aa3M54rTRnLiyB1iwBB09hfDSbrfka-tNxppU7tbu4_2utsEDE_H3qiK9R2Sli0
Message-ID: <CAPx+jO_43i8MQcK5-rrvZ_eFSjx9q49xmf8HYHQdtsrU4pm2Pw@mail.gmail.com>
Subject: Re: [PATCH 2/3] mmc: dw_mmc: restore IOS on runtime resume whenever
 card power is on
To: Samuel Wu <wusamuel@google.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Ben Dooks <ben-linux@fluff.org>,
        Adrian Hunter <adrian.hunter@intel.com>, kernel-team@android.com,
        linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23c965 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=s8YR1HE3AAAA:8
 a=p6amPBJUsbPLxjvF1wEA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=jGH_LyMDp9YhSvY-UuyI:22
X-Proofpoint-ORIG-GUID: ckOUZv7HBGdah-HPp8_GLrMFpZbIMNRt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX/vb3/l12s/Ze
 AcNHiVxI7ahIGVCg4guS6IDV1AvecgXOvDlYwXsWgrrA9QL0F3HXmv3AZpOrLkI3ejRTfJ5Zg+t
 GIphKZhfMqenOo1OjQ2RX20xRQXb0Y8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX2tAKuJcxukS+
 I4YbKE/BtkJ2FAX3RPOIQexlU/p0iDpoaW1Fq8rSb9DIuYfABBTgGEtt7bfixukoc7FDQMg1eOb
 uVKGnCCaxztdFabiY1YLvJIMXLPFhSX5GLwM8J//HozpxbJZD9lu9ikwQAJ8ANoR7t+fwRgwM8m
 8koigMhJc+5WDx9rwvcp3J/z3rtCZh69hmiYaQoien0bRMoadaJBJU9ZR4yINHFqG7KQd80M7PJ
 /KefCmuM43PfXy1DQePKc/9T4dY+ZjrKTSw/fZEuK3JoMW0yygwo8wKF6R+5C1tYo6zgXOdv0e4
 DpOgvDcyza6hBYQfNVb0sZrlxA6ITeMxCVJ3BzsXE4KLoOMYgeECIat6jRPxRQTFWBt7k0izaXO
 SmcanzQx74AlRvTQbUUo1kySHny8zuFRmqs9p9EnjW4WYPhzsNsJL2vDeDOrlwgTF/zmsq1esjc
 SoJhkxR4FYv99RJZ/SQ==
X-Proofpoint-GUID: ckOUZv7HBGdah-HPp8_GLrMFpZbIMNRt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Tue, Dec 15, 2026 at 7:20=E2=80=AFPM Samuel Wu <wusamuel@google.com> wro=
te:
>
> On Tue, Dec 15, 2026 at 5:14=E2=80=AFAM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 4:30=E2=80=AFAM Shawn Lin <shawn.lin@rock-chips=
.com> wrote:
> > >
> > > Hi
> > >
> > > =E5=9C=A8 2026/11/25 =E6=98=9F=E6=9C=9F=E4=B8=89 2:29, Samuel Wu =E5=
=86=99=E9=81=93:
> > > > dw_mci_runtime_resume() resets the controller, so the I/O settings =
must
> > >
> > > Yes, it resets the controller but dw_mci_ctrl_reset() doesn't clear
> > > the io settings, instead, it only resets FIFO, DMA and controller sta=
tus
> > > machine. But if runtime suspend works together with genpd off, so all
> > > the registers are cleared. This's a problem for !MMC_CAP_AGGRESSIVE_P=
M.
> > >
> > > So, the change itself looks correct to me.
> >
> > Thanks, I consider that as an ack.
> >
> > Though, I am still puzzled about whether this should get a fixes tag
> > or not. Either we haven't hit this problem mostly because of luck, or
> > because the corresponding platform specific PM domain drivers don't
> > support full power off.
>
> Shawn, please correct me if I'm wrong, but from code inspection it
> looks like a narrow case that only occurs if dw_mmc host uses runtime
> PM, has switchable power domain, and runs in DDR mode.
>
> dw_mci_set_ios() gets skipped in runtime resume, but with hardware
> reset UHS_REG reg is 0, and that is already the proper setting for
> non-DDR cards. For DDR cards, bit 16 needs to be set.
>
> So adding the fixes tag seems appropriate:
> Fixes: e9ed8835e990 ("mmc: dw_mmc: add runtime PM callback")
>
> Ulf, I can send a v2 of patch 2 now with Shawn's Acked-by and the
> Fixes tag, or wait and send it with patch 3 after 7.5-rc1, whichever
> you prefer.

No need to resend, I have queued it for next and by adding a fixes tag
along with Shawn's ack.

Deferring patch3 until the next cycle.

Kind regards
Uffe
