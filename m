Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337980;
	b=pk4ptlsV5iKh9Ka+1xNr75Eobxf1P8SAGysN/rTgcIWSOlsJoRSE6UHft0VPrb9IedXf
	 gs9yNSHdtbSvIoofMRIQvxsXAZQYNLCfJ+sMbfMrUIDCDKaQtqESxtDD8Kj4NARWyncRB
	 nDwKomodOFjFWH+Z7fsNHJ7+0g3L7RxRyJvfn2FtKKp01k2/objeH+h+yV98W19QC1qWP
	 0KGEGluZJP9QjAX80D/0QP25/GIrj0vFQSY2ZYDkHcAjg6v25sBQk1ZkE1hEMtJOuEjoi
	 hTQHCbLixKOjSQfvkxdVSShXq7S7f+4D764sNB3+bOiJyrXJ4LoQzp2ZxDqc2iU+yyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
	b=0aC1jwsfoVj+UwIbrn0YZ+Oe9TDVZj1pVBwO8qAHdZUmbYGFvr7VIbCMXpfj2zyIaLi8
	 k2jlppszoiCs+SOUilU92JKXmzrSV7XNXtgdI3Mgmmblqa7E5D9s5j6WkSbGdVn3EtcvS
	 CRubJZw33Yp7+ukYQ6yaQtxlDCaBxz+KHmIcHECrWHJm4pGk9PaRoh0yBgjhuE+KLJ6/f
	 gUaLDdEjId335OSv68bY1843G8CZh2/sdNNG03ezLQZECtFM875gECyOu5LxMiLcz2CeP
	 /MM/FuuI4PfB2wKIj/M+N9Q3P9+O94n6eCJZhKvv8h0tlthWupNBrE/ZA2IhCLocU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H23YTIR/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AD0606A324
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AD0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H23YTIR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQT3Q0Tq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8ocFu3215756
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+O8fHpVASKETdW7FIUqRngjL
	gFYD6K/LjrtATzwU24g=; b=H23YTIR/AzLel2hHTrmIpVEs9HGo+FPlnJv5cWip
	mg5Xia53RBFGIR23sdYDzhGnATdZT/XB9ThQ/6w+tOTwX81ALtSjzrA0tWls7s7n
	gDArSF6JwlrguP8jY3bWzeI6WuYz8L0oNI/aT/IezKDcpe1LA11DatR0ZElOMk5D
	2q4WkWKejUfTz0nPIExw7CBglQsmAbW8zuJ89lzZaey0QhDxNQGEGUXueCv+eWlC
	CDB17qAzSsNTkXiMkS3GBF8axsbhau7ycapFcGKnXdlkCdow/FrBHwQwSsrODp14
	ImguY1q1XtbDPjE7uamZqVmHebvrkRv6CgKLSIU3Ewnspg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucdq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc36b97a77so95432137.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 04:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337978; x=1797942778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=MQT3Q0TqGqypxYEdXjUWXyzHTjNp6mCveDgkMEpjI7vMWzY7xrO2yss+nX/yshviMe
         RrnMRc8oTtAlKfOFm2vAd2lM4Q6D2Czcz/4tSFsvhYi7NLSaM8GWKjluOo16JJIWCZVN
         /flif5UvGw7lrb8YPLq7Wrj8kPLoC7s5TEpnzTryyrp6LkQyKbYBEzYng2omW77uK7sF
         kJul2+tyHTpZN3Mr9n+pFHN4VJSs5Fg+nP2+ZAYqTFfW/J7XiKmOmtjm65ODrpW3IU1r
         Qs/CkB8IQS1jSDmn+gq2KSixNvxrW6J9+UuUG3mtr5QnCRsO9oLZ590m+ozSiyUpQ3w2
         8PHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337978; x=1797942778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+O8fHpVASKETdW7FIUqRngjLgFYD6K/LjrtATzwU24g=;
        b=hPpVXoIa4P5CFFwjeEGyLtQwQ9vnccBiA/vQGY+4ZroEl+46rnrdjMl0YdVMTAf+eY
         McwjESzU9cJbWeHqOvHq8w0HzKK7VUwaOVFBL/oaCd1bzjr9odFLzhUUGqODjn9QOLtI
         kg2BVtD5s2ZfNt7rMjXIiyDiWRej3NrBJbzcR4zvfzHA9wzzpsSXy5Snh126WrNkBKRg
         ENFuUluR6Fcry+PCiHIcSze+4gHunD7fJHm4UskCkUH1a4qFgn2PXMpZN+ErvaeLh0Qy
         J73K0tC0uI4/eyBc9vIRtvxDHcdhfQCDOyCOhgflX/a8DY2IjDBFZIcn4/njt8wReQLX
         vS5w==
X-Forwarded-Encrypted: i=1; AL+hErE6iUFl0zENNvtMkAsaSbGJYxvSRlw4PC1EGJTvwE5Pomm75G2NZ0P1FD4RkpgzjcSslifccI8fb9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDBhOEcyXVY61ixd+LR51qeu5vxCkx6bdZT+WEIoHeYJyA+Uq5
	heALG5xaudt7zraPYbTzpuA141+lClavTSZXqPB+nd2TT+LhZgH63B1YUeIex1/B0OKPhus6t+F
	iMbe8fabimqUv06dqjOX6Rwoffe9Sjz5ZJubSPc7LnjdT5EPLaNzQfLAWFTMCHjc=
X-Gm-Gg: AZFdTZcTSV1AAcFv7RqlliExMLESCKbev4epRM/kIkDaZAHI18QhqoQIVKrl65q445B
	3BqIswXYgj2r2v77SsET85XZjRekQuwOTowkH1E2790hKdIJAdMGD0k2BKLJerfH45vusrY7hnB
	Nboy0MfNVKUdRLeNj07R6XfrhaumK+BUtA3gvKl3T4AxbLG3btZcHuXb70Y6xNr5huyGtfZOf24
	kKUMvX/fDOTU8Yq+p/ee4VR6HwONOLtUTqlT/b6K7SrKYEL+vTCwU2WmteLy6VNEIjZG8trfHM2
	eI23BAR101weNWmaeAwFebcAeeVsgBvdgYbJ+4BH652zSqO6lceb7DTQi0xKufest/TDtxRRIDO
	pqz0ba8y8l2l+EoyzSPm/2LFWFITg1Zv+mc8UxGP3v1OO5ktS1OeOL+0rWpBxmn2z2TXF8Mjfyg
	==
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454372137.34.1797337977809;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
X-Received: by 2002:a05:6102:578c:b0:7cc:95ed:3147 with SMTP id ada2fe7eead31-7db8e181b37mr4454323137.34.1797337977181;
        Tue, 15 Dec 2026 04:32:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm3299426f8f.24.2026.12.15.04.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:56 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 01/22] soc: qcom: socinfo: Add SoC ID for SM7550
Message-ID: <gknv6okhmi5cxkaghinwfzbqhhp3q4zob6vxjskm23c2qgutpl@3d3zn5uksqau>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-1-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX8IgzVLicqrLa
 l4V7TqUg3Bp+xIALnR62o44/hHV/24WFVjxLgVUvdTSvfsk/S3hsBh4kkKZhVXHP0eAyz8FKwNG
 mWreKD81uqmiToL8mu/YG60hLUZceQ0=
X-Proofpoint-ORIG-GUID: XVd16Chl_MYOft-4dEFRLZJS8hfkfXEB
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b21337a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: XVd16Chl_MYOft-4dEFRLZJS8hfkfXEB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0j9RO/wHSP1i
 v/jhs6h6C80wLRwsdsr+qDrZ/xKjyMCvGuUgnlS2DzKmI5zp7MaMdNiUvU8op8JGBx3Vw5i+FVr
 WnTY0e1A1Ac+VxE7dpowzuMO48V00/PRlewS1WKTsuRUk7ljW7tT748Od3pkhMmq9liDg6LVo1z
 JrG2/c9UXKRWdDOPFs+CSwEgU9TKFCGc6xCzsXNcN7K8muszqMnDueGcbukZPImTJtJe2M8Vvwx
 KboISc4dKZBqsjXB5OOAimdF/Jvac8IOqNGLGziESdorgvOZxofXaPbM5mZqHbDn/mJ1dIccVg8
 i5X0653GdBNEf6BcqGuNc0lJQhLn8wRP8Ob3nd7IVd9VOsHtvYDpWnebExhgltbi4/5x72kv2xV
 mVv0UNCCdKD4YriNAeOLmxVqwgkx/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:19, Aditya Choudhury wrote:
> Add SoC ID for Qualcomm SM7550 which represents the Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
