Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441407;
	b=AqTsrsZGI8/F8i9Tv6gRCENVPziaq29a5Mhu/5GlzVAy0NhXjf8XxABdvBW4SUOUcI3J
	 5G1tfvMLRlaZa1e0lMXYq0GSl3Bj8eyDWwaCYB3C9lj7otl1b+uKtVCFb7+S5llktt0xO
	 MIJF5eoxVS86JBCZZ5SiL4VuTzSTJZFt1jIuZgzXsUmiFzDXJcyo9dpxeCxjhflGbuU4w
	 t+d2Ry20LuHQY5w0nT+8FcqOLA/B+/wYjFFbdiUafP4IHQ/Jf+LvP3no6eqcmoVKx1rIh
	 w+9Ft5BNMOPuh8NMVXCJ+Z69A1+T7ze0tubKo2MCkyBWiF1zYfjECjvwWDx7mlYML3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
	b=RZPJsX9hgfHCk+bIfRn6bzcRirMfFJv5dh6zc4mWGa2ARMv4swxjyK7Ar0EB6NJG17Rd
	 LOtYsVNheQ3aPxnvL78DgePfrrCp6BVWt1LRDBLrV4nG393BF6kkbgJTz9i+2x822448D
	 kSNAs65wgwFDoJQlN7/roO9FA/mTH2L/o82UvTC92PvJGsS3/21bqmpZmTawwSRIc42YR
	 mHEzBkqdVNTE8iB9rTU31lHcWHgaGHXAzlQKjrUMX4BnRYX3v1mRMamoyuyupqRXI5IFs
	 YZruEQK6GTpMqVMFyxO+OkcvN00QVi92BqyS49BOVTd+gY2Zi7xQ2no8fVgdMKyd0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D83D606A324
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D83D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH5upu053638
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=; b=oUjmLQOKWg37+d1y
	8PMkMtlAAks/OoSpvjaQcntR8hD8rH9Q6mwKLS0hwVcq1vPl+V+jtUTlF2QXvyqV
	mVcSKPcVp9hgAG3krdDxq/p65e7s0G9mPvLKPS++RXrFXvDTcu+WY44X+ZkSsZTA
	VT4mwKZxY547ku597TlEiIbbBbWK7y7mpvnd0afDHdb8iAbsBPLJ7bfLXiLvQSOX
	XoOsHogTo6B6t50sEYfa+CjSopTPPpHAyRZpuub+pawZFAULiDqlx70cp33BLNgO
	m9UJ1GW2okYI7Xe7IqndWqeLOElhpt7YkoHPh/vkCxeN/r637QC9264rxG2n7s/3
	Pag0ew==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbg1pr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso36859a91.3
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441405; x=1798046205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=I4YvdfDHSECjqpLWejH4B/Nb7QIIIK6zZZLucUTgbMzX9Yd02/iYTxn+zC3z/KNs41
         DDkrDRFGr04aELZmEcQQbnn3dTOoem2h75MbjLebZbqwjERGN0ULpwjT/n9X4CLcw73w
         +SWrV+g3jiP21cqageqWqB2DqE5zFGJTktxdS1cRWitkt6OOhKe5fK+vhqIhXxxfnrOU
         w854HNjRiyaFf2jMWMnyI4mR8sPtzKXmEc3IMdLoxGBWQQ2Aadce48oKpMUCApdigneN
         Wc1DaPO8+UhQbBpnNmMwOKszXepu/zBFp/whURIPCRVGP1dNfCwuLzyOFYgyW4fEqf+i
         Nagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441405; x=1798046205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=XNLBT8gIaNWM/RQB2+B2EZFT+CCpnXrkYSUrbcuUKa8/M/DYNp9Ajfz2zlZLoZtaYc
         a9NK0qDBV5UJ0wS9JFNJdrIMVQF3wn7y0XtEmlp6/DSMch4ssJ0blC+GjjTBLGzkfSaS
         +ltDqT7OaZaIowGNsCVJ6yV+SVhiRbsSu2mrY1WX1SE2K176vGeG8F5ecwk/6ryJHI2t
         OGdNg2olXq7g6tWXGjQZoDk53CNWR4D50nrYHXVT1pcJ1vD1MB43NoyjwHyZ+G/scXLh
         2mkFK9LEvlltAALatC8NoQ5X18MJ6/t72tXB3rvMEQtseYBOzpkzRL9hT4b/BYzusX7S
         sETg==
X-Forwarded-Encrypted: i=1; AL+hErGgCBQCLo/ehImLb3Tu5z+jtd1RYwsvn7yjYldpODzFGRudoFM+RgERw+7xpgr1irFuxWiLHJpHag4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQFg8GfFwvbB1EnEKBEf/+eiHPtBw82T29qymZC2CcKp23/8nA
	tWi70rmVteFd3H/XWbmwjopwadpC0BWzBt51KNYs7olIF0noc5R9BN1a6b4AYgA3Tr0fMcpFfRu
	SH/9KirH6+NzsVr0lySnZZ27tUkV+Taaw0z9SQNWlh7elmmi7ctzQmflFuNapfKd1IRde2ww=
X-Gm-Gg: AZFdTZfwlvBvk+2nCdVfsNEGzuu6OdSTwi/Gj5ANOwd8RaulgPGpMRSyT7CUN57r4bX
	tLbnxceQZhiPnmvi9UmJ2eS+bFUfzf7btpqj5UH4kfdS9pk+7h7BcwUx+iukZ4vKcyP+jo0dcUP
	JV1mYO+EAlYNJGuH92rV1rLCR50FVVR3RWFGGT13fjLWR+HY1MincP9Oy6TO75ICJLq2dG7BIbN
	SFjn5reBVHC/Wm3T9adL5ryjJXo4y/R3Poe+kWl9chD8gSebe/eWsPZGvVRoBdW2nrRPgGKQWAw
	WMRAcjz8rE3YJliQdxuDMrm+y62pp9Eu5bv82CdY4VjdALepVA3VFqOQixfiWc7S9lYmuoSMmpc
	0W0y1+WieSUsEcnuLxEfc4EylGuyX0h4ckLjT5wiCiiAURD39Su+vOoLywcblF4ZNgqFLEOI2zT
	p3nA7deLuXyU7Tumu7+w==
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609769a91.35.1797441405095;
        Wed, 16 Dec 2026 09:16:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609737a91.35.1797441404522;
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:09 +0530
Subject: [PATCH v4 1/7] soc: qcom: ice: Fix clock unwind behaviour
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-qcom_ice_pm_enable-v4-1-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: V9hii0EFKghYulVFK_thiHnNuXBgxQ3E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX7ao4y2capMYq
 3jjAz5rrCUbwotBBD9om1C/TwQzLJfTxBiGw8MLxso5UiOqHKYeZLhybfUV0ZHEEZEW+BDy2Ir9
 fPy/mvFjza0kjDL+cJEiP1jHeZRzPuQ=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b22c77e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: V9hii0EFKghYulVFK_thiHnNuXBgxQ3E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX4+u7weT5QRTR
 +aXtRsZDiTXDtqkknb99KpHyWWFrfJz0KNZMT2s79kS9nimJpjJpxTpRtg3MPB4704kzIL91PY3
 7EJswAe+kW8byIVrxpZUTkkZyfAQXpJFme6ymhh2sn/6YYaedb7JqjdZpPF1pChBl77ZPvorM+9
 gSY6KXU0qiJnwqDjQnWZdDQpXSYBY8+Gpd9+F9KCZsdbOw3yLfI6PytgY9mcr34JYrsDjtN+/B6
 6vgyasaPDHGn58oh04MR3+5o4xly2DVh9Qb9rnRLnkQiVGFyTTP8d9G0d2loCIRf3RK5uIM4MTO
 S36DBfyCzPtOaftwcTqCFc/ZIbeEMPlF340/0IzbNU7rpbWWEG5vO9ubTaZQrvmr2Ui0QLnFmNR
 I1gFz7t/tTZXnckVjFUPe9jp+7MPsxTqdJhS+hgDJ5qB3Y20MWdGPB/x8CeIcNngygvZegliDoM
 E3ok/j1HoCIQglK7xsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160067

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

