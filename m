Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=LsnTFcVqkb1aTZKMo5z811fDmRtUTnFaH5z7wunLLVnqqBQMf7ly2Gcn8pBCox0VN15M
	 2j+szKHVNUw0z5Kin/XGpIgsVz1c61gTlc1J+4blEeSh9VK6f6SHvJ+zbzTHiBLFAg8JL
	 V6epeM3hzlNYnw2bELwTJdG6r8oPnZAoEKlcNRA9MVIoXm6mTWavgySjEww+DvcEPwB5h
	 TyQOOfBV67UFQUuJDMlVZLoMVfPfAyUWhkpkPr9eoC7xkniOKvI9zVT233D3v/rVgVKil
	 zaQlgxOtwQS1kBMWGyaAAfdpfwfTrKMJNJkXfv5AuJ9SrQQ4csrWP4jB5blM6di0Phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=fGZlLPtE+TZYXnKT4GpvbXHqNaCGhRskmnKo9M8Qu4Iw10Fw+asjY0buMcjxqwTfivLX
	 IFZE7UBSvriPq7cCsu0j35RcqtB9FqlfkW7XhPF5NuBQis/tcjc8N8mbfuEvuJw7LCUn9
	 DBAPyqkEZHbslgQGDR7Kip6eQYNrWBb3hsTFDVHRqKsparAkBsxl/5fsdnguhjghDF841
	 w0tm3lETy9AVpjQJcbKr0EmI57AUjuilE2W4fGbm8pXcZp1SpHG3+pKxEfgWzMmiN6s34
	 Wfuc5ba5K85f1M23XVj0naOXiSKXDyUC+dw9W611eQoYWOfEXL9AZWPyD0oEjLWksQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07589606A321
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07589606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF91R1M3215594
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gucbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02305c383so173306e0c.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=j7y07ETFRLrltClq7+XIQ4JV1yP9BMn6CruHLSVhyxdrPYHAb2FcaaNwESDyBiDnwi
         6XU96uv8vEDwISGJB+Hk8EVTkijsPFpqpTlYtBrJnoRUHeQTYiwuQZhZW6sSN1RXUrbG
         3KiJlsj9DiX8HGFqlUypYLzxTwXfAVeqPFZYloHtjEGaCD07pmW66XoLoDveOL2iE+JH
         xRw1BB23ugbA0YaDf+18HkQOwxNF+AbzDev/boLXpUKXlaqX/Aj1NC5solMMr4QOXyKT
         rhBCOLlee08SGqy8qrMoUngzpb00kN0plv+VtaKD9kg18eQDez6mTg2X41CkynCGmz33
         L6RQ==
X-Forwarded-Encrypted: i=1; AL+hErH19oFeWRIegZxaZgtgrMobSsNS0o6bxX8+x+hsbS+ATzwS7kJcwbHhWt4c4hiaq1yzVpsi1Vhxv+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLTk+2I/9QUydRgCpBxD8k7aYn2v3Ipd4s5uB4w7ekyq1BpaEC
	MVaYrk34v3iyvx7/JPn99ZKTI9ZLNqfdFVvIAEl2fTU/rwn9aZcJ+JvtvYGEwTzRs5LvimGbsoW
	h8mAhKXiGYgQG9NFF83DxZdkhvQ52BpeoJ9QJdgV5sAmbFqMMwCeYjMBaI+UPS64=
X-Gm-Gg: AZFdTZehAVmh31TTtQQK1mAOPydc2yjJqkxUoidGztiLhVaGZwk8+lTWm6AOzwk03r5
	qHyM8auEmH+Qh4OP5m5nZL8NhybOfkHiiGGeXx4F79MujhNBCE7hRmliSI7MJwlSbZCsd2+IvGs
	XQoA7mwgr4LLQG+DgVRS6bgxyIoR4dQ72ZeLfS7IqBRNMas4NsKplD7yFMrES3xnWKD5gtljswE
	fW/N91R6ep4gB2oNN0Y5ug6seMYFV4QaTHFFzzNmWxDnarcpjXKtBLnOukssxlXSeNkQ0tI/YV9
	6xOGiAL5ONlBg2YnG+h/1bLjW4MQY9p5iyRmfB6z5wnB7bYWhC9U1s8zxypKX8n8PQQHIz2ws3R
	XVjCrIWYF0y0g97v+v9jGsUUl3C0T38bRRR3XPAFM+1QC10bd0iqhdJZC6krEmFO1dfibp8Xy+A
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152234e0c.1.1797337944033;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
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
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX42y7ysGtHf5e
 ofYG2gEojvwbU8e3HsmCuw76xulAZdUjCVnWhiwoftx7QumQd6XmOE6bNbXJjEc/wAsenUHtWvX
 iDIZG1m3/PtPJjMeV8hNpQheevUC9Xs=
X-Proofpoint-ORIG-GUID: EXRgIFpIdbdd1iDVWu2tvqMBYHd18h3g
X-Proofpoint-GUID: EXRgIFpIdbdd1iDVWu2tvqMBYHd18h3g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX2l/7AhgLA/Tg
 sn+qcDMjHvOX+CN0ka/01SgXBn0xZyYLaSVh1+76yQUJS3gPCYU10D4IokfuFQIjYmUl/2g05CC
 sixlUVEi+WJ74ni7x55oREt0lvCMtq8FtPu2ufS3Jn6RzUffG79ONGEouzZzRbT0rMXDkGqlJjx
 Ob/OoO1c3yt1GPHCiZMR5YjAcoCjmI6PD9YVbfwU5C2k2HuTS9+YTQAhYHNeYgXZW0nTr/QIVEU
 mbZ3Iv71flDWbV3SduV25r4d0SxAJty2yLQLoWARpJi/Kxgi9BLmyPDLxbMlAojo6UijyGQQBFh
 sWfIR0+9L9ZpSWSjzaOrOITZS0BmGMDngQzMJgPIaHSnvCEte2JcFfJnvSfpfjPQgrDq+bhYqbD
 2XcW//kRlAu8oLR+DF8mNJsU+caoVHEg6Y5k61mhqjILJNVY+fmmhp+ErmBmBpz65/1ackSY0UI
 EXmxze/KfCGyCjpEWEA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
