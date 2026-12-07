Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646049;
	b=PN15RNtZv0hh/UJRWYe5gE8R9ZFslG5ZGaIQGlfNjDFxQpwTtBkejLH/twdqCsvCDP6N
	 HAujnEEYHBXSogHLMz/3SRfK4P3Rr2DfyJv+bFC2qNMHy6id2M4wiot7o8/CYPd4MsNtm
	 BB71U1NhLg7ZRCzot0Gd/wmbqZTwzAbgmbpBnujJgF0OnTtUbccA9WewkM5dB00pz3D/F
	 4prifNcwO41gX9zA8WGd5PHjqoAAc7AcmDGLsXPaQ9riS8YwVMlJZdJOi535S+mzbZuJb
	 7ij9HFNu1vzfZ7xFxh01n+xHFobAV+VWoKfQx/HsWTQ8IFLnwt9rB89jeUGz4L0gGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
	b=4aU/NbKQy1QkkGoiLeJR8rxZJs7fx7peZzXva/Xyp5NsZb+uLokxuYSdbIhGzZELP7Gu
	 4tYtDoXVQCO62DaQuEN2ggPeBrI9/HesEMw8xCuE1kftvJeVa8EixsD0SUGe3vx23vSEC
	 ao9xcuBBP50LnfhOaDG35x8AAxp1Nkrd9xVmh1FMsSBPsuWbTRe06KMdoMiGj2YwdPevc
	 pjVlnFasPQQAUOexwNVdS4hOHNyPxGKPNqeLsMcLphjIdyBg5drHHxzJU+7so2ZW5Q/XX
	 RJqa6ATQ7cl1GWpez0BLRlRZlL6OG6iocC1b+YTEuJP3z1bZ2q+nIhBkBniK8Unl/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B786606A31D
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 12:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iZvLvLNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jxr1v3zz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7L7840457
	for <linux-mmc@vger.kernel.org>; Mon, 7 Dec 2026 12:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=; b=iZvLvLNqweKKGMAc
	fEsTMt+Ru8uj/3Mn3WlbApKUWpDp1wu/kjfW2HhsIS1+gH5TyI8ETCM4gn0v9zh5
	V23iwd1rP06btRv3fvGy/OW1m3Gw3zmLemjpR28DOuRLwuMEorkwzyVsd5BBNbDQ
	mlYC3AuZJx2bLVvlLvPZuJvvyJhOrY0rU+yBIsOTtRrl1/ZVNyZ4GY9pt3YSJwpp
	Ig2pLxH3cCG40b4XAJpCRIESZE4nIvtrPR+Kq9ptW8XJm15I+1zXeEMPAtkwP6eQ
	mltBpS4NReze0GJyuobBmHaAH8nUKMfrYU65lYdOHaeE0LvcGibyLZnSg5pGcGlX
	Bm9bRQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9heph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 12:20:48 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5278561cf.0
        for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 04:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796646047; x=1797250847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=Jxr1v3zzmWbTxiL2wogs16etzMw0N1Ns2vVe7z0JEMW2qxdqeSs9bApnwguF9RfD5L
         cSo9z1BwoUn8ObtuMpYS4hnOH1ccfrXhYHyn9co3gOCYmMGKyKyvvXho879QzKLLe8EY
         oGCflDS8X9TOb6pAOLG0oU6SqeHEr01gMKesxHbWjFkDiMLYDya2G2hrF29ahGAOpPR2
         Op0e6UIHEALYSYCJuLq34TFk+7nEAy5fnKIV7rrSBl3qJrlPZnZ7dOzhIg7mQTH5dXy2
         ww4ypXdrQGkq4WNwY6v3M9icGQUnCPNWQrFro5tNjj7Ny1oeHQRK+d5QLMB4JGH7bFHY
         f1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646047; x=1797250847;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vWG1JGguXTVS+CalkZsiJS7A6KbxTLgzcpDU4rNQw5o=;
        b=MqiK4Dx05ZXf8khAUxBZto0DeJXcjRIUjHUxtxn6q6/cBYAv4TjyN30h0QyL4DfYCL
         SOtcqIXM4bpqZGlCqk2fwqE0S2RJr8jsSH3GJkkn7svTRpbhnZlyuwtv8nZfzw/14dfI
         eugkJm+4kF0zNJe0NZGqtxbz9+wHAwQ0cO25RCG3rAIOfE0ux/ApOyeqZQ5qhI8tG2+Z
         oORIQ8R2jGigsquFndJeMe/NMIT2I6luTdTXwdSR8bfuMnAfIGaJMY6BYjwvJdYwQML0
         AUO9fHGSOICJWdoHGAnzwTDpPYa1nQYLzS2f1I/i4764eoZdy9DN7mqM57MteNaqZFoi
         VMng==
X-Forwarded-Encrypted: i=1; AL+hErEgEHWhcmWOS3q71jkJr+1+THMH+B4vQcsoXuXWey1pXSPicdPlUjigJV+XcnL5dzvf7DXd2dV+KrI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gLsg34bnQhEoOjK5awrKIZ9sl/yHlKhCeSUvEBxKjwmafyNVf
	Uu+6Ne/xkdc4Rv4gvzOmDDkKNMDOkQGRKaiFW9hVb+RpLCNQHdTvv2R+RUhq7XDd3iMCTZHyxpK
	qE81O1/7emvGbsXIq1DceSOVdoNGFNExxoTi6+DdjLcX51EtVyaEtTGRWIiMakMQ=
X-Gm-Gg: AZFdTZfnzpKT03RaIyFTPZM73IG1TiK3FMvKfOaCE+cHoFC7GPHTd6lOeHCb0II0IYn
	5dKzAqCCVtccbD0YFyrcLBR9PrrTn3uHtxRILzUjK22L0J1prrXVPImmeMTwUJIemAlhtjmGjas
	Amwao8wUlo5TEdRHWGKgB+Ru4/aZtXTUMOOPmaYoH/mxISLAJCQGOKAPNAK4GqWBFa+u0oL6/p2
	ppQLKacoKqlDC2LBHhRDzX7fD7nQxGJ+XldLsbEcD0p1QT5XXpZD0vfbZvgA1c2HztUYYN5YMv6
	PL3dr1BfyJrEtPQBJa3UcHwvM0sL06v1CCv95JmIAvh6bduC3SMEbx0fK4IzrjZlvCfUA1bzzbQ
	j3F8ekGAnOBajNfXs/aH7K9+4g38seZXvFsiYgcWwpwnNiuYxBKzswsn05kPGgE3cwSyRyQ==
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130775431cf.5.1796646047279;
        Mon, 07 Dec 2026 04:20:47 -0800 (PST)
X-Received: by 2002:ac8:491a:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e464c46a9mr130774681cf.5.1796646046416;
        Mon, 07 Dec 2026 04:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm416040566b.47.2026.12.07.04.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:20:45 -0800 (PST)
Message-ID: <265f0bcc-a19f-49f9-b60a-3b6f024122ae@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:20:42 +0100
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
Subject: Re: [PATCH v3 2/6] soc: qcom: ice: Wait for HWKM BIST to complete
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-2-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX6r8kEkMpfJe1
 TpuI7uYyKMMR+CbgJQyquE0g6cruICyGrlzlOmyL2WltnIYkhttdbKq1gJgkDIMnkkBkSWXltUV
 KSND7sY4ZRRNVWZ4wfk1O+9oVY055zEyfxg830KD1aJhDYZAOkDlRBal5JruZ2/FA+IyjV0l1vL
 WX6D+jNBZ4wJ91cOzGRWdOwMkV5fa5LF2GxVXQ6x6jidBNnFVg5TCVpwdl2aZ0e/2WJdH06ZIRu
 a7KrA9OZbjG2chS/v5hCWH66yZCzwkDScvjKrlXg0ZFKqRBVTCGNxIgzsYyoFsxDuUY+KvEo9lP
 edHzwFbxUugVFaG2qXkRdg/HNNK/0NC8ryB1vGTjbfeNC85CkGdMSzQeJXgRgFD6MJuPsQ1p2ye
 dMYPBTgk0HdX03klxBE8EP7EyR5lvfNwE+oYBwF1fA0lVNnVqcY4gL3dqX3ei2+slF4bdJS+VDe
 4Y9+JJTs2xbxy65oWsg==
X-Proofpoint-ORIG-GUID: nG62ByQO9g781ir2h_FwLZCXJm0vLnYP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX5Q7Cjpm0V3wq
 igdMMmz7wr+V9B0B+h6wI1ny57Z+sqNcEqHvsdaQ2puAlxlfYXZcAXqOyMCnfR3ZnHlGu4ZAwqU
 O0QY4mblflXOqPlxzwqsjSeRT+nIox4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a4a0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Vcw7zEPMarRU63MKoFAA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: nG62ByQO9g781ir2h_FwLZCXJm0vLnYP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070039

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
> checks the HWKM BIST status only once. The HWKM BIST may still be in
> progress at that point, causing a spurious "HWKM self-test error"
> message.
> 
> Use readl_poll_timeout() to wait for the expected HWKM completion status
> before reporting a self-test error.
> 
> Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
