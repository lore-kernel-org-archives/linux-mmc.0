Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265061;
	b=VAPmj32k9Okb4UpGCS+XkDsHVYyYm0iW7eAO07o3zcnFJhdC6LDmbbhZdcXMyp2Y5hRN
	 i7WpJZCbMHvHnwajZwNIZ9zpTFprI9UIfdUuWU9HKsjy6Y1fmu9LYzVGMctx4ku/tHDur
	 ZdywMJhfe/poyqJCl4r5er1SmabXCRkH//nw25sYcMFxJsHqgBQsnqskBRYU67jbgFzwx
	 wc7JQy2gxoNOey3dtLoFjzxcSfbU/N5MKz1Zl0mmw6H5cXdzIxY4Ld6Ud543f46dk2XQy
	 s1EitPwUK/2gbNZt8aacimd28v6YyfMU+2JZA61qjWZIxY1pydZ1EU4CEPY/KXXzJ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265061;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Lh/JX0c5w4cAwcgjEJfL5FpE5MSE+FwCq3H3mp9Asyw=;
	b=r8PvBDfpVsFuZW83xxx2K6ppoYGNfZxfnr163HBRuf8Vl16nmHQAQVqTKBBFOh9U57iM
	 hS6uZiW9dv7jgH13MYnmwMc0hYan0yQC9e2IlYOEWwpxAn5S8ngYltWrz78PEIZjobH+1
	 j6K9GWweFyldgzIQL3hZGx2H7jvRtMdo5fsxCezVkqEHYl46L8CkV5AmdDX2oKB1N1u3+
	 vgnR+2vVBXnX+8oRPLdMXo+f+1e+onnK+2/dn+5QX6Z9LD0L2RoSdlOSyh4rm0YfByRVL
	 d91UGMKpMweSybKgK54BFGIszO0ZYJCCuVaIIIR9RdhmeoQhNL8fz+5qYrRQltschRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzBGd1de;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+hSVj4B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7864B606A31D
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7864B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DzBGd1de;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+hSVj4B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAoJ42657737
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Lh/JX0c5w4cAwcgjEJfL5FpE5MSE+FwCq3H3mp9Asyw=; b=DzBGd1deVDiShoaB
	pqRHSLx1eZkSxdLNJMMK3kyJtjEJl0A1uJijVEhBQJepP1yoLmMSfcbvwyoXce8i
	NBoYE8pWSF9Frn4NsoFTXxBCA/R+ZFZedC4nixRJtacV0q9LedEE7RmbmzhUrbDl
	GUyxp/wEff1ubA6QLkuF2fxRIkOhhTBlI8MtimXK2BPRtI3eoO+hvXf3LLLCau2N
	2tYhUkua2FCb1GQyjN6oGfu+d4WPn/uZRC9JoKkzJz7uzFymT0QbSB6IDyN6bW8G
	OlZ4HUPKUqPzWfWSzRMHHboBs2FcPsf1biVxcuUIL4ouJ+P9qY45LKt+OQxeHYjj
	q6fFHA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1y11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:17:40 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso2463903a91.2
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:17:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265060; cv=none;
        d=google.com; s=arc-20260327;
        b=F5ZPEIzozK2Vo1hCUy+bfYFQkmGZwqWebXv7nvCsIEqHfRDCBzOA+tf9U9i+VE3MQm
         1w3QHwrDn6iEs3HMCR/Fh6FYmqszVr1eFjpqmFW6MhRVY/BoM4XpvPHVRXlzJohvZZaJ
         NB+/j3qbKOPgFil4vWXsVHUKpQx6d7Zhum6tnIIc8JL0dqEMK02Z6989RAu5NfrV/CU7
         L28snL3USNv2gQ0mYHRZvpcibOblB+qHlL7Tj4ohIHJrGaVMyT/LDg/4jBij3hxbNavz
         tVPprQKx77YFI9t9I8nT5HXtPKLMDNdq+L8SXKjBx2dk+fqnktJ/jfHAC3m6eRhb21dy
         u1mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lh/JX0c5w4cAwcgjEJfL5FpE5MSE+FwCq3H3mp9Asyw=;
        fh=Y3IKkyq8ueRIPFRzZ7/kND6wVf4G+h8a8Ddq1FWzMhM=;
        b=shncvdWVp/f9+I9qkq8xszEqaxcVEoppqG7gOzkaiFqKvL5m7wkMHX4f3gu8akcBdr
         Sa/S/5rBXva9MljCJzKzH6OC+doW923KcHEA/3L4TmtStnnpU+aWSpXWPUBz4nPXNCh9
         EwJbJ17vbZuwae6UQf35xpUQ7j3Cvx7snCLkkX+6uUnTfWxnsm4nUt34ZJ9HxIFEfUGO
         pK8qGjp66kNghfkzxJ/JygLE4sVbyYPahL9WdgUyo17U7jGL+15Tv9wB6ha2IMl0u1mp
         STMFMK4++iZdPFhvatZvJdhrIeUem6IVWrL5F0EPuSNVSGbNxw+E/XNU0MFqJ3kKAPob
         LuTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265060; x=1797869860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lh/JX0c5w4cAwcgjEJfL5FpE5MSE+FwCq3H3mp9Asyw=;
        b=E+hSVj4BVunAvupgj+b8VYZN+2sIRK8TcqPThl09bLujWGCgM/OX+YbTiYFsSfyA38
         gl/cPgkj8G3vDZeTeHno6xsKjf9Ci5y+wVC7RvRWbPKkD5RbQ08OwKBB7AbMdjZe/OHL
         YTKZOq6wq/Psx5IRq9wCwFD6/552D06gi9HUjH+uTFovM3d0H5OVYE5X8d5ZGpghVOO5
         15lmKevAId32z7z51YRNuTlpscEZcYVJzcly0JD3LqJ+IPvqSxSiI0Oh6X1UM7bmuTxW
         Jf9qle6C8BxgYccmKxpg+dfUhJohAv45na2F+aI+tjeFTUW2r8RbOwHstpexEL2H5AeZ
         EpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265060; x=1797869860;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lh/JX0c5w4cAwcgjEJfL5FpE5MSE+FwCq3H3mp9Asyw=;
        b=hCi7vUanWaRrohuNRFkFQFkBT6yt9CCtavEU66mAaML/Zriv1jr86Wen5dhz0J+rfA
         vS2SJL9vDb206MOLaIEDsPfvDQyEh3H3Kcjk7F9szou+RgdBbIyeDWB4OH1tIM3niP6l
         x4EHhAaWH63ng8c3KIfGT4YjyDEDhOGFnZb+24JyUR+FGtoAYESCa/w/71pCvISL9HDs
         l7O4ISXcvESWv/gPIExEMNrG1mpgJuxHFDdPPVLqdvvgliccDMm46ROaeCzHM+S9ut80
         OX71eNWwB8XUk6FcztR+ny6H2NE/r/9lddAbm+uYQQcDMR0WhsElXVMUFMjzaOfcmNBR
         24+Q==
X-Forwarded-Encrypted: i=1; AL+hErE7yANnn3g2C5XcnXnQGxzhrylBQX7p7k4A+u5DZLepTPToCrX7bCFimkbkBlLREpc5sBkYbS2gBpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzULfRpiu9WT5AEj1DhaJav2dKVqZuAeuS4QwB5IJsNJ4cuoF6
	E827vAUycsAgQDWiaTcIbWg8pwZh92U6EccZkF7xGm4uRAkcGVkAB8FOiArO8/u2wsgIcMCEJR9
	P4CCGEhouSbWyB7pOdxEE0UWi7Ap/+7syNoavkq6UceXs1EANChE6zo/1o6b7HJM350EIu0ktyl
	pnsPzWr9dm1f+mHyrwM7X7nWL63SO5oLyArQ7JDA==
X-Gm-Gg: AZFdTZdOLJAiu4ehEVaWxu0PJLFPWussRlQOOHx9g314TWP0COmlsjj3RFyYmPrSUb8
	GVM96RqlJtOgDhe7TsMZG+8jjPwkRBiwkIyojFHDzZa7GuQgGZb+6J/wWURvN4bHRUBX8h0Y5BY
	1d1uBkAPP6ZFoaS2YXVq9xkK5CwOno8nsgClQLGtAKRiDrd8dE9mPNFqnWYGm5S5MUXWrP
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b8e0696f46mr6078156a91.26.1797265059957;
        Mon, 14 Dec 2026 08:17:39 -0800 (PST)
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id
 98e67ed59e1d1-3b8e0696f46mr6078127a91.26.1797265059382; Mon, 14 Dec 2026
 08:17:39 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124182911.3886897-5-wusamuel@google.com> <20261124182911.3886897-6-wusamuel@google.com>
 <4d527a75-0809-4d41-a26b-086a6343a3e7@intel.com> <CAG2Kcto8Bj6yy964xy+FUdjhdRa72HFQo2+x9XD5OBnrF-EeUQ@mail.gmail.com>
In-Reply-To: <CAG2Kcto8Bj6yy964xy+FUdjhdRa72HFQo2+x9XD5OBnrF-EeUQ@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:27 +0100
X-Gm-Features: Aa3M54oKj-FZfJgqWznx_XK0rJmLyoSapBcAfGIn5JjyKw8CusujvKp03uGiN9I
Message-ID: <CAPx+jO8ZgDyRGKRM6kEL=6ttBG=oCAzwt8m97Xuce=jkHyaK9g@mail.gmail.com>
Subject: Re: [PATCH 1/3] mmc: sdhci-s3c: runtime-resume host before system suspend
To: Samuel Wu <wusamuel@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Jaehoon Chung <jh80.chung@samsung.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, Ben Dooks <ben-linux@fluff.org>,
        kernel-team@android.com, linux-mmc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Ty9C7xzOmNsSDx-rGY_NDsQCmiAencIE
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b2016a4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=1XWaLZrsAAAA:8 a=QyXUC8HyAAAA:8
 a=EG2SJiPMJDXZdAza6ygA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: Ty9C7xzOmNsSDx-rGY_NDsQCmiAencIE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXyG1M7ywwqNPQ
 Me7noSIk8bjvVCMEUU4Vw8O7hxzkTqyxoly85VpjY8fv6Go1d7U+gWt6ag0Z5fd5eelUKzc5PAs
 MbA6wFC/r3jY+03wpztMO9BkrsQHKAXl6EqXFKJXej4BKFPsJyAigZe40LQ51MWRshoh7pRomxh
 r1oOqnF6kNQ9asn3f5dofKlx1Plrd9GimKJdrjkunwP0XTr2Iuq2X552mhcLWVYxeIBHhmfWMcZ
 DjnKD3FvWPYAjvyzl/Nwltt4GWRKBipQs9sUGh/9mIXoDGXrXEcPZBd1H9O/EulHhg6uh/DrBzh
 3LRQ1uqtFPvvLEd/ybvhNjEM9YNhYufXUPagXYO1rw1UJ0jfZlkfbH2J3AG9Sg1gQMaQyDuHCD0
 sG6aHJ0249Y+yIK4Aa9Nniii+GEbJzVqGUYHphIDnvHLPbYdlq6yr4U9VmLcOOxQZVc3ays+429
 ES/zktql/K+z2NlWFAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX8T1NgrDddAHC
 HqPaHtd19zClkW5awCMAJtb/liE5/vIFYB8NqjphtePq0FO0GQDVUveWycIVOKv0Og55nq7OQHo
 MvPvCbhlHEpKyxo9I8YOjKK0fCwa7Co=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Wed, Dec 2, 2026 at 7:59=E2=80=AFPM Samuel Wu <wusamuel@google.com> wrot=
e:
>
> On Wed, Dec 2, 2026 at 4:40=E2=80=AFAM Adrian Hunter <adrian.hunter@intel=
.com> wrote:
> >
> > On 24/11/2026 20:29, Samuel Wu wrote:
> > > sdhci_s3c_suspend() calls sdhci_suspend_host() directly without ensur=
ing
> > > the controller is runtime-resumed. If the host is already
> > > runtime-suspended, SDHCI registers are accessed with clocks off.
> > >
> > > Call pm_runtime_resume() prior to accessing host registers.
> > >
> > > Signed-off-by: Samuel Wu <wusamuel@google.com>
> >
> > Should really have a fixes tag.  Otherwise:
> >
> > Acked-by: Adrian Hunter <adrian.hunter@intel.com>
>
> Thanks Adrian. I'll add the fixes tag in v2 (or Ulf, feel free to add
> it if patchseries doesn't need a v2):
>
> Fixes: 2abeb5c5ded2 ("mmc: sdhci-s3c: Add clk_(enable/disable) in
> runtime suspend/resume")

Applied for next and by adding a stable tag, thanks!

Kind regards
Uffe
