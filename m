Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547180;
	b=mFHG+mDrQw2Li005+9AndL4mVkVze/5N5oSujP/8JGT6LnyYQXz/l/se/CPlBdnf9096
	 SDX9VWcJO/ZuplRresMSPgUtYw+p42RtmYwksnMbrK71Fv+YJff2Ux3/7jZIWc2R1YY+P
	 oiYmKSNuNhehT+rAKsC0mm2WwoVVYdTPYu9hBNTKksm/YBlW+g2DthqpaIfESeCaEcEa8
	 RCEDWxYwObhC69v1ZToHbgUnzmeFwGf7edy9WASwqKUfV8SV+qHRy5M/zSFJ0dSXBkiqv
	 BL7nhsYn0JDmzvkKRKM2OyfZe/1YCtlMSJ/USVhDmNJoocf47yv7t1vVTVzHmV2hQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
	b=SA4sRYXG/YMBwBsW69+rborXWlTXWb7r4yZ6qfK2JJbl7GbVSAVB/bruiBeD8yTVTZ11
	 zJlsqoL/2MANsl4Pepo2Mwg2Hk9OHWixWqv/aTgdE7S9k2FDKQqq3dJMpXUKeoYCoe13D
	 LGPaEmMOr5cSVgeR0PkkUaqFAzfMrAPrSfipXojGr6F7A6RkEDpcYSumjDfBMg5szsCGv
	 ana5I2aZ3VoBM3JQ8MxozArmglet9MOj/OMTkRj512gv/48geT5YqHfQMPiW0XpEJoI7g
	 Q4kvhq1a00fwBEDJhyMColKKNFy5uPvvZpHOnza+5wajmQ3tKCv9BYlfyT69wEz0Rvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okl68c+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWhhr3sE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE5C606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okl68c+1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dWhhr3sE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkW5i011889
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=; b=okl68c+1+KVGvMWR
	Froy9S1N449ZU0dd8rpladoSqtuaN/EmY7HwUb2ZNplyUWfmFk5sfyHB+TjFAOvb
	tvcbzIc4fwE84jatqcKS2ueZxqx4l68OCRaynwv19ai70MUIbbk1/FH8G72V7ptB
	19ibm0IA+xhmagJFGPeaNfn0saKTbxQ67l5I9MkOaRJ3gM4exTayFBEkgf1vuVDE
	V1Izbn7SrJGlBPUIoLPqpEi3+WYJn9l40KpaDIF7mhsZot8sbj2uPRF9BE5O6HgW
	mtVqdrDJxaEm/DYN0Bw2cv9ZAzaqglpO+GfQ1rfsT2tb9i1pj4rrGIOX2o76h57e
	wF7cCA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqb4hw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 12:26:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so4897700b3a.2
        for <linux-mmc@vger.kernel.org>; Tue, 29 Dec 2026 04:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798547178; x=1799151978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
        b=dWhhr3sEZwZC7jd3+92FuQbEOnb7E+5+75Bv2I0YUJNHl3qKWQQCTAOFziUfYI49Qu
         vAr0Y+BjfsPklpXV1usF1M+KgdzbCjaqdTQTFfryq4QSSXp7jDCSH5h42Y9cKiXubHCO
         +KMhPcszErFCM570VifUQUeMiHcNvh9/aGrAB3O4sDek4XIHhEObGJ6jUB6fuBXuBTrJ
         AefCF6HKij6NCwLTg9hTZrT23dmtaKaFx9R4ge1Vfwgfq8dg+oEmguXdUJb1Hy+/2tVd
         Vjd0UWr+LqjDAYFb8/j8YHJ94EBgEX6FUUkjN/aCqzfmcjdrMNFAA7vmrmU4k5i0kYpl
         XdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798547178; x=1799151978;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIkndRYKrHqyXeFCqOsZVGy3bal5SaTDjUhzoV4ca/U=;
        b=GULULl1yJ2HL2pYBq1nYpSXRnaHkRSJOBAs+O33VF5zG+V9UVGQkw53vlRL7i/2BI1
         d/kfRRy4I2j+eHYs9k7zURDGxhRdwkkM20wU6yqR5GP9DeCGBZClG/FLLzEeQ9Oqt/BX
         v8cEEc2EVxClyW3cBBVjqvFhzGKY1Qhh8rhL2uWgOZ3LItTB/vxDKTmkuEayQwSDF8pu
         664rxUZqM1nCumJg1cfljzWVi+K4sRZyPd36Ydt7W02oyoVXf/0m9589f4axh3w6f+cg
         MzwH6Xqpx0Ya8F5BYkwDGJEnJ7zULBMmv5jh5bIfOlXc9nmIwtIdOH1sTAltap/0DovH
         g/wA==
X-Forwarded-Encrypted: i=1; AL+hErEMCS/eELQr7Y8/heVe/Q7NIey3LEBBgC25Qy2xcj5MXd4dvD939TqV8mF9KamxUy3RXHrl0+NRiCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm6Iv9ARhMKLEchuUyTyt9mo5+HnDbclZRotaHxdcRjOYIPmtW
	T7oQcTkr2QVgkfqh3AFisrBU2Ceo9KXwHQYW+WjJjPPrCwUbUxKuyxUHasqtueFCTeBVh8Fih8b
	yxA+H9ShbbaRxHEbEM6g1xUOqnNIX1usrevOFQjQ8d7OZqk+bSt6xHR8uw4mrdbY=
X-Gm-Gg: AZFdTZenr/iqZBOKSNU0sJ8Eot6z7v3iCvOi4YrJbSKTsLJETI7aaJVD3jrtWk4L+vR
	8Occ504Hc7EMpErpgt43YQVNA1W8rFI4yAgDe7kIGlmnkxGn7xSXkIa4pcxvedV6r8tSGpHDsER
	LxTWtR/UC65wpw1tU0dPk1vgl6hHFf1UqxCqmkJtlWyqF1DkHTwZRAnbor4nw4QJptTOiqJnyr8
	6YAkSf72JDTDcMAeFiyBEpQk8pQneJn26Y62uQ8W+KHfyYYZ7OLmVaTwETeZuPfZHTuXZE+IChe
	Q6WF3FioLnv+pggmMhK68OWwVEQoj/0faz6GzpWoMtIUbTOV7NWxfmiuYFUFKHAO+3+336t9gpT
	I7lq6pVU6MGPOaD5VA0HnI+O6fxI/rTX8R5lik0VOvLhgXyW0+W6Gv5Vyj9yYsgK8NV5QdxKhAw
	KIpcqZgV5tGQD8i9cp
X-Received: by 2002:a17:902:e80a:b0:2f7:2a74:5f72 with SMTP id d9443c01a7336-2f77211097bmr176127775ad.2.1798547177989;
        Tue, 29 Dec 2026 04:26:17 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:2a74:5f72 with SMTP id d9443c01a7336-2f77211097bmr176127625ad.2.1798547177472;
        Tue, 29 Dec 2026 04:26:17 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm158929785ad.31.2026.12.29.04.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 04:26:17 -0800 (PST)
Message-ID: <f93bfbbc-da0a-40da-bce5-eab48eabaab6@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 17:56:11 +0530
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 1/5] dt-bindings: mmc: Add dll-presets values for HS400
 and HS200 modes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-1-d1dce62f3ddd@oss.qualcomm.com>
 <20261228-resourceful-caracara-of-current-be0ca6@quoll>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <20261228-resourceful-caracara-of-current-be0ca6@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX+T00gAyCBvDm
 /BaQHiCqmU24glBkV/d/daBP50GhumWUlNXXu0240cmGWKSNxIjnUrBh3zByyBPemI6f8lOYnzv
 aJaklMWAvF+i3rSnA+MwgEsF9n22FMYZUHUtVa6sPYEAE30Nz0EWuLKW7yr35Swxblfc75Crt9v
 mZpYodlzJPx2K+NYmOAYeqxfdVdoFnvKL5RGG1w28yJ7lAtQFuxegctfljryAxN9LCC4dry6CEh
 PtojFK/k0QJd0qhyFMvI7sXVIk3fTivuT4ceTzgcQDxOFSG1XkqxH4lH6AJzeSe9bd77Y/7uBv7
 X3Ex3qukVAeYRbHOaXgz/1ggpERF9jCD/JPSGjcteTo7liUbUErEfpDP7uc05x/dxBJ5/fBSpc3
 M+9Ea/1BJ9acTv6lf4FKF4bl4Q7TqwPlQNXEP6kLlDsPYZ/qsi7PcUV6XghQSph0MDPQO67tCMQ
 Rag/OjI+kSbsuZIFUuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX/pYwcBerN1GM
 LWehCKCaZ+3r08/BtOoiluzJkI/TkCR+X75OFT302NxTYCqodyLYrpWyacHMSs4KtCmO1tPV+X7
 K27yZc39uCvyBc7noMK1KyaTylZ5P2k=
X-Proofpoint-ORIG-GUID: R3Qa8HvvauNo6EvnaZ99C9bmCbm38dPL
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33a6ea cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=YoJoZlNv2T86fz1jj7AA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: R3Qa8HvvauNo6EvnaZ99C9bmCbm38dPL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290049



On 28-12-2026 11:35, Krzysztof Kozlowski wrote:
> On Sun, Dec 27, 2026 at 01:08:49AM +0530, Monish Chunara wrote:
>> Document the 'dll-presets' property for MMC device tree bindings.
>> The 'dll-presets' property defines the DLL configurations for HS400
>> and HS200 modes.
>>
>> QC SoCs can have 0 to 4 SDHCI instances, and each one may need
>> different tuning.
>>
>> Co-developed-by: Sachin Gupta <quic_sachgupt@quicinc.com>
>> Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
>> Co-developed-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
>> Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
>> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
>> ---
>>  .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    | 22 ++++++++++++++++++++++
>>  1 file changed, 22 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> index cc43a3ea1d41..798c2ea4582c 100644
>> --- a/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> +++ b/Documentation/devicetree/bindings/mmc/qcom,sdhci-msm.yaml
>> @@ -153,6 +153,28 @@ properties:
>>      description:
>>        phandle to the Inline Crypto Engine (ICE) hardware block for this controller.
>>  
>> +  qcom,dll-presets:
> 
> So after long waiting, I see you provided DTS and as I suspected, that
> DTS confirms this is SoC specific, not board specific.
> 
Right, the property is SoC specific and not board specific, similar to the earlier
properties - "qcom,dll-config and qcom,ddr-config", but now with additional parameters.

Thanks,
Monish
