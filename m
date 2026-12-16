Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441446;
	b=JDrXI5nbMiS/sopkQZCt4UK/ubI6FyQjzXXvGtvTDs2JC9TG3bbSRjgDYwu6NSxKV7jy
	 LDJMbpsYL+5CApb2sBHEkCIfQH6kX8swiQmpREdlfLRIFmQQi6unVraJmYp4yOVqXHtxm
	 fGhzDyzPSi9kIJCcfQNLrlGH6DDfvX44CfuP+sMLyTtKWHyUrp8cHqvidhH3T3hrWg7Da
	 AhGxeBkluD7b1OnWJoy7Tg6BHnKZAO41aMjvq9qSixmOracLWVkxPDZO0yZcVu8OKqcRm
	 jQGZjyZ91gh02hF4RO/LcNAmbyQ6ENvsqlHJ/A0p84GFgd1Vc9VXXxKQUnp/NNoOOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
	b=a3Rsc78h3eZM0Np96vCmemv8teiZ5KkyNgU1+68V7gPuzvfjFkXWreuOw6bKBbRLgavu
	 yiNPecz24uMof0TC8ApDNEzgpRA/th/HZ7RSTYpE2otgZJcVmvV0kewbGT45/TCkbxWt9
	 xb8oCT+0FMzhjPAKxGCQuaNOHcop02oE/qh1/FEpqzGVu63U3i8eFcndWwxTx+4TcfySN
	 XZiwKHoNH6lRoKupQdz27fNYAi9xffgvlFbZ1mjZmFaaCU0qKBeu5Ipb8xtqQ1frq4+/j
	 6gZvUq8Oe8n8bvKIh6fJQvJfJa1FwFs6B3bzzaiu3RSANdBBy3qnHw3yIZ/yX638ulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7052606A32E
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7052606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH66Qj053936
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=; b=SJtdgQGz79Gg4uKD
	wgi0X3IgnvRG+N568IeXiZpieiDSc3+fGyUBH4txOAZ/L6cr68Ke9tE9dsFXAOfn
	CyC8Qo0aaSwugztYYxAzgNHuMoUoJb8JvdV0mPtvF3cQ+uqfVX3jZ8giIVvDUiWt
	JtXAIVk4Cr2pdFo3C6wWMEPCIvOlx8Mm6d4sMYvLPVoQHmNPLSb+gFWz1URFilmG
	fGzi8F38P8IJG6mk1GCByLcozD0Dy5Hg7R7iflWzDWsmUSqI8CFycVhBTAQkb/fL
	cjxlQQTmUQXF/1uSkrv9g++C/GKwG7fNiv7O93/CaMNr09DK8TOCtLoecVe2NIlC
	dARROg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbg1t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 17:17:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2847260a91.2
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441444; x=1798046244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=KYZY1OIqjs66njPHXaxNMLF9CJOfTd51IavtyU0fz5PSJD4cnpSKtLjdVB4P4G7CxV
         5wpT+GQKtdBS2nQnTSAy/iFgqlmwFu5EOiGcih795/pq7nRj+sq68oH9CW1SINdku81y
         htT5SzAxArnNO8G7An7y5Idqxu1uS/L0BYzD7bj/Reje/KGuWoTzQ6PcogEM7KR9pNwr
         xGno72Gc3AM1GLXZ6cfWF1qdzMWj47p9yRikzT3M33zkK29IcBGtDuLHqJ9eKbd6cK53
         7vf5lADLhulseRnaH1nJx5t+4aMrbpwMEy4RBAfU2TAj8wAWUCTTUbIh7gyzEa/Q1s5B
         dRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441444; x=1798046244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=iQ4ZAqlafC/QzcJ+scW6VxC8ON3jarauSd6ilmniGYwfFoBLSK1SxJxDnT4l5gM30R
         //tR1v/u22v6+T7yDcnBEOmGAW0kuOdkqEVAswQRxlB6omU8XG65NZ2lHaeWll4Y6Ho6
         j3Lpn+PdqD91mGad+Tm2+f+vduXWKwA+EpkxfV+aj/gIg+ietKrhTZRnEtjUjd9TYEoQ
         NeX1qhCG7al6m+lLCAhHo3pY/yG82sFZmyv39iL0lKZgdq+hgat31C/PFnjzhkEcb5YZ
         whdS2yBg5/vyOom06noRkIEPLqZ0La8BUlW3ajHOJgBLkVDk+RqSM2JCd6uzbEArs/ne
         Ayfw==
X-Forwarded-Encrypted: i=1; AL+hErFv7Q9wtxsE0HcWMeaXIFzVazWWtstOHYhIWnetbDPWXYVBIe35D68RArftHDm+M1FN1wu/vXMLtpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDcMVg2saw0epg0ezt6DovEZ4I4l7dTlUmba/N/oNIFYh99oDj
	G1t42SmQiSbEzfV+KqtaJeM3qMeVn394SUPWCWm4LeaKXfTG20/GapQiQTEL7KDkqMtD3668xB8
	NAfYnWk67BSitALBO0CpViGd7rLxC6YvDxk07Yhy6uZ4nri/IndcbDNxZ5ZHNNql0xfnEZJA=
X-Gm-Gg: AZFdTZchhzDGei37dkjogT/pahg7BO1AlgBHZf2btlvggSAzV69YEJzwpPrWWwzjWBB
	M1BZ9qGgiW6qVrvE4iPRl7spYAaXwsh0nRIJpXgA+9ADaomdITCTyR9RTKGm42CSpAe4V5fb5sQ
	rAc7+ySI3YiAwRtyVtgoqWpNvn5JKCEzrbQnxcwfyg2WIapt8kJF7weQLvwYE1aN4XioKHK89tz
	MdyoiESoq0rqM4QBiDCoLawzgPmN/mUb73J2N68guPCs0s8VGujXD4cnbo8P7FmgEb3TrX8fPG3
	pAH54aXyZEEoY1VnaeXluMeaXd0DyvA7OCuRmGBLq+BUQ5+OSHbHv5ZzglUvgr6MVvUSlv0FEkg
	N423ek5HTE7qsOC0jwkiRpakytpm8JY+23DgAZV1epwTbbri2uHTknOiAQ1H0fdphe9UhVjEVXI
	/DRBgermtFVXQhtueNWQ==
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2725013a91.66.1797441443682;
        Wed, 16 Dec 2026 09:17:23 -0800 (PST)
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2724577a91.66.1797441432818;
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:13 +0530
Subject: [PATCH v4 5/7] scsi: ufs: qcom: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-GUID: d0u9K0L-Q0nM5ZWdCfeDsCafegmcPvFB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX03WZVpxzwKWd
 HkuBzkUi0DVsa2aHNtcGxu/HFecoYLz6sSPxgso8NcN6YWknP3TMKEKOXayaBgg6LmtHVVO3xgJ
 OaHnYEtp65iy0QTQJfQ9GhJRh85OiG8=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b22c7a4 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W8bsb4p8sh9gl6uokuYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: d0u9K0L-Q0nM5ZWdCfeDsCafegmcPvFB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX8DQQ24w5cAd5
 jskSkHwA7vVCU5iUB7Doj/NfpCO6eEQMKL8oc0YJo3OfIcvn5zGnsIH9Fi58z6XcEp+zCKX26UR
 jYV1WESitzBNsjPJTSVUoF9PoMwLznRjgCfqL7u6Q7xXIE6mS2Gs3Ly60u3Uj6KXrBI2J+GMB44
 ZMrp9NaXpKZAp9HeSXvSESv6YFWRYwdjCfTFfSLJBg7/pfoT9zXGRWruFN6eCsiMD9zZsOHyzme
 NHK22sOiowFpyK3H+KVSjRyW+L88/kJ2cBJcY7Gm8ntU2HxR+e8ZF5OKNhWFd9eGKpZRF4/8QoN
 LSQTYjHH3+BejvQCqN7/ViVKPKxSqqVQIFC0DomYIclPH9QRQ4JliXqY+2z0KTLcdF82y1uCNFq
 /Vg9Llm0Ti6wvIZyFMDRO4fVfYF6pcp+iD85TzPIf9IeVk1r89jTOowqij2GpAl5Ldq8v4CfkE9
 9Wan1Z80asI726yrBrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160067

ufs-qcom resume path enables lane clocks before resuming ICE, while the
firmware-managed path acquires a runtime PM reference. Both return an
ICE resume error without releasing the resource acquired beforehand.

Make necessary changes like disabling lane clocks and releasing runtime
PM reference on a firmware-managed failure.

Fixes: df4ec2fa7a4d ("scsi: ufs-qcom: Add Inline Crypto Engine support")
Fixes: ad44cf1b2845 ("scsi: ufs: ufs-qcom: Add support for firmware-managed resource abstraction")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..67de6c06f135 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -859,7 +859,11 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		ufs_qcom_disable_lane_clks(host);
+
+	return err;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
@@ -886,7 +890,11 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		pm_runtime_put_sync(hba->dev);
+
+	return err;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

