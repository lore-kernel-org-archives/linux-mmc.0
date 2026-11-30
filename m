Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045292;
	b=wR+fBwVW0Q69SB2wkgmOjpOU5LgTMH78ucjw/pGp49nnczdQf38sg/dWfOTYbZl1ip0A
	 gGxU9tpFV+NvZrLdn2CbBlAwpOc3fZPwAhvs0pJNKmelW6Dl10Bc60Pt23JseVp2nxu5S
	 Ahm9Yrs4ELO2gBHZG7SQGNaJiu+RxqTDEGpWVuR7Ez1LpiNdDDLiS+M7wSF/0kJCqcxys
	 mLVkZzYVHJrFlbjGv/tUJfdnzdUYu1IBJYjjOYa1s7bfra4TjY9cr/Q8FpxP7nMwVTHY4
	 W0o9iHZPa7TTyS+2B6OPtw1pmXYOd9kRhtLkKKNYOUdeWOJwceMZBMDwByBJo6WDV3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=Rl/7jqma4OjgcP194g2LUo/t68R3TKwrdB/kHd9EF8+fUzIVm2dXkMpq23q4Nk2q6jvf
	 dYU2XKR697wlfUuM4abSs2pbTY0yEE+JfW3WpMK1CuwfxqHRYH7HLM4HL9LUtr65WHGTl
	 lbF0sGJTZu+e6N524NwxyPN3PBAaxzmmAJQDW/6OchBDNOKkKJEkwgrLnpXB2U21sn3pF
	 8ztzqxudvSxYfJEA9PYQiBaQ8pt9X88JcKdllQQOCY3LsGFnA1w/UqgPotYnQebEPmoNc
	 czMf1GJ7xwE9n9QYn4/fc6jNQwQXNrLTqIgR6LfhmO2KeuW3T/KlB1u412usOERAJ4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AB8606A329
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AB8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Hd6849075
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1tag2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so55119845ad.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045290; cv=none;
        d=google.com; s=arc-20260327;
        b=Fb79Cc0bLccPYROX4uOC63ZqGD5A8T4kjO2kIwailSlHTo2tqmSj3MhqY+enyptJHh
         STL7VKtktQS/QO6JZF7JYXpaplhun3kfPz839d27V0vv/zs4KiqAwiGa/0HyNnoTPWDE
         Tc31W89J2a/Fo4HyBTy2iu1lIHyimYGquusEy5uNkNHegWZbgL7L/J5Zt/T2uM05UY63
         0GqQHsxgo1XpMSPEx82PFr28Cwh9SGNmis2H7qv4pRSI9OgVdqatsF8NPW/rN8SL/LJs
         0JOLqMJ6ns9VAY9+KV1tPgpCPzO4RJ1DwwTbZGFWHNgyHDTJdXAkms9XgzRefjQgTF30
         obJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=9UjCCIhTQ7mflhOO/Hcg53XzFLW0QDVi5UntbcBH/pA=;
        b=nghwBX1b2TTYcNC/ORB6k/Qv/jXxSs+P0Vu3YIdqrGCi3WdneT4EF69QBG1AF2BHeo
         r160WR9SMbRd5yj2pnJuq3luYdbFkzbHZxT/BuRUwD8O6sp3GCYTMS3e1ko22W2nrZwe
         xyjlPGo8VzrbpsNB5CRf8jmdtigbCUvewn1M4lCzKUNj7yF5rT7XXxLSn4hzfOxwTakN
         dPJCIva0eR8hs4O+rjIQBlKImoJts03p1b42TCVtqeGp+CAkeUMGyOZl/QqpxA29++91
         hMzkn7PUD1J1tBaXgcD53fWDARlR6HuFpje1w3I30IDb3xVGK1/feftWILH9p7WZ5BVj
         lbWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045290; x=1796650090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=YVKY+WmEi0PK7dO9DhODizQup+agETCKLaxmv1BfbGqNADu1reC9nKH6jPpqSmEXZV
         /kXih27M0nG322mbnL1acPuLxKVp9E+S83Iq5/Aj/SEAAC3Y/iyeZ6b+VnTEu0s1DPL6
         IPNbMRnPphNV7W3NGGuFTuIE9MDD0hfPu3QCkdWboshjyUzy11sEkZT3MSxt/84sa3Z7
         VShwFzzIR9Vc6HI9TPqze9sr67AZaKFZEV01DFUuROdHG67Y8LB0ZNU+9btiLKN6Ln3t
         MgGEAbLhbNlpCurrg/1k7vvE989Awwe/HqXWcnD7edDeiG6+pJ1C9q6cz2RsJZUSmqed
         qFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045290; x=1796650090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=0PvcjP/Iits6jmvLfRc0hVuQ30C40ZE6LgTYAUFhEDLD3SQrKUM+xGJyeZdl1bsm3K
         uMSzUMAx+YMrBFSBAvoe0tCcJLxute/blJaFOAWsYZzi5EveTMPP4+FSJxoV29GP8+8J
         aKmyU17vUViqsb5dQfVOGLJhLfYZfE2sPaim1GDEOHM9O0wNn7kPClofDlGnhQyk6j/+
         N78uczgBoU0p0v9s8h0DYzZhxa5+5e/rNIBnlJKwb3fPO8lC3F0gnFI2J7hW01t0zhxu
         EcOaSCoiwZw9xQW6FgxUkwT4j0OxJOuQDWg/qlI58LnnuTVZMYXSDOp6IQQS9PFfMokj
         eeqA==
X-Forwarded-Encrypted: i=1; AL+hErGM/c9GYYG81Jm8OHiKNlfK2YLm55dKsjgWustLlGTPJAVVaIYuXUcAPpar5cG6X/6yH0fX91jHe2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JU3ajmGaqDcrnwF+EFW/cHnfOze7ueTtuCQY/OZBzvzKOuMWH
	oenjLRr7V1Xr+XUdgjQnO/KEiTkQNC+fw1Uz75KegekKOYaX1lJOAcparcDRKpzDXRldpQ75DKw
	BWZ/0I5NO4oYBuiHgBYLNMFSt5RNOw7XYrOQjX9kp+nOxPVkZfnUOsLQtksdfYCIhW+rt32oW6H
	rWdIghbvhcFxiZiRkAZsiqQ/nvnGxhQcpi60xXmQ==
X-Gm-Gg: AZFdTZc/btATbEbe4ziq6tt2NMpzGGoTLG4JqdANwH8htok+9zqc9Nfd7P87rnk1YZM
	rlN4hyP8pCRpVNxYQtTC84Z9wzWEAHLWbzxBdPQ+pIJSEkS/uk3szrpyHMF//xw4BWssLUPkdxu
	gQan+/HMOWjOz4FyL+FHZBG8d9bw5RzfFr6Qd8y5dXQeO34XrMCVMjuP5Trw==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322615ad.19.1796045289461;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: Hpg4I1fsw9n7lpUIYsmDAduz0XDpY7CZ
X-Proofpoint-GUID: Hpg4I1fsw9n7lpUIYsmDAduz0XDpY7CZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX/aYb96eqO1oE
 YmjcYQ/DOlN5rRLxU8kVIibWqsbFpxTBo5Cv402IisjF3pKdJWXUi4dsM4TO8urCeSiFgRjpAyV
 EI/tmkVvS5831zGV5DYU7bojG4NKZxcWEGWYZjoiBsq9TleD9IkTzSDqMg+MG30V7i55pTvnlcl
 oh1QsRXIEfQu9W/kIp1VK6aunyY1/J3PEkOidHjkI00lBuh+OjpsNEQJU+VfBHdlEQ2dKIQQTyo
 91b5O3wmeW515NI9ulVG7iA+R+kAD3yr8E9azU8FCzg6WZsDffD7XsVLJkfkzXkRyC82rqimIFR
 yiY1ex9uHtijR/hHIFwT1PVhhQSfIh1CSFslzVUIg5thCJAUI+kdy5UnmoHTNLhR7WyTzVP+/vN
 AD34D4OSW6H0Ia1CkJNTeYS4bs/TU0PN7WFVK33F3d9NBrVAs+YPGCXPrWoGnPdh35Vg/lCd0eH
 J28fzJO6ygG5Bsx0gFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX7DAmMbjdP1jv
 hc1d8hsF0mbtkwdfZBjJbnQ1xXUfKwc8q9GZuba5D/9jFdwgcyrbFed/QLdhGM9Hq7p93eRk1Yj
 YE5WMHSoRfC+k45x3MLDl/QFMIigRkk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
