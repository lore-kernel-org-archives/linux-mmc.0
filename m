Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300598;
	b=ekJLi+xDrNmWJW1Xq51D7SDRk/eSJ8p42N6yQ+fRve5E4nu0dtLtyDivsL2paNDMfZz9
	 OSwyDkV/280AkA9j6ClAHilRGrwYx/cMDg5EUY8Oi/bANqw+0Bj44sEgmbmSgov8gs3/T
	 QD3gbAXWzl46cxKdRNwZj/u8Dgg5xjgCjpB/Ti60DR56aEeZNGBJUHoYP7xqPPWmWaUJe
	 YngZM5bmojEu1nrx1rrylrWNytoLXyXHp2tjO2tWiOYbPgWzCi83bwc0nbrx2s2Ve5+j2
	 xpoJ+hcULy9iIbDqpRwTNajXubEEnKXGNk7DGpA8uWKvnogmjrnVkqMpC+EFPWiz1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300598;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
	b=KjfTPcL5dI+7s35mOomT7VPTUq8Z5i7UNngUwnp8uRsOWQ9vTkmvp+eqdCAG7SykES1r
	 hiBeWtOaWmW4bNFqDqB6xX+IxEXNz+/9f9dGvlUhsV0VnybnX++BxK+0ys/CI6f2SKYoc
	 JpCfLfl371iRLLAnT0TsefQWAgIRq5MWQJpR6mHnfh9brL33rS+Sj+TRSDiOEdc6XSlZ0
	 ANzwxtZXwDW2qH7asUomCX+WHpNRQeg+xc7T65ETEQP/EcbPD9+jLlNQl/1aKhaLyCXN6
	 rnndQzDIU8cg1Vag6/QYN95xnklg6+iB4cu/CIw5mAKhEj+nePyABZ8TMORUVv5ZMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzCQG5qD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cq6nRPlU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE14F606A333
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE14F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzCQG5qD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cq6nRPlU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Br30g3390472
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=; b=TzCQG5qDXpAZTXxk
	nxxYMjAIZ+n3XGoGzweDwbrLGSGZD4bvLadhRj90vF4qtiAutuD8iUETtQM++7Ld
	WUYJt10e6hzuIj+PxjJRGjEt8eZFgl0yHdn5wSIdALhNYCbWmBPbdjSSnKqZiQzt
	SzVbGJLZ3p5bzPEe+JBPEQ+cMyLDg5bIJbIcj5f8J/fLZ2zgZQirwVWEZGeZpJcp
	2/tyhovozyO7A/2vTG+jV/HZUS7lU4A0SDFGToqYrqjOSV04a0N3s+krecQ3LSbK
	2t4d92mANWNSZ5eelreSYG1lmMazNhKi9KWslMokDjZtA82yVoLP4cvCBLTsQ0jn
	Jj6CRQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq03j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:23:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so19242809a91.2
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300595; x=1796905395; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
        b=cq6nRPlU5JbdjjcK+FhbLQh3UbRfSDdR68L3nt1TbWrWTNI3GdfPmUDGRRPA7x+B/w
         oxsJH6q6NVWeaOOdXwfF3tuSg0lEhq1cEx3o5tZPk2q599OeE0MBZ20it7xu6Q1J45ES
         CDvjGlgkOJvjgm3wTGN/YYuh7ITCUeVeWYqjQp9RPVkCUjXNGyLNeQirqu5wP51Vtjzl
         8mbzweA25VuqnI+n6FapAvGg8Y60f6mBet1qPm7OWGO/tjPeC04kcNMec2wBjVQiNymh
         RJBkODDlXiGUt4I/uzNCTA+2EqjveR4YTc+jVM+i7tFtrtK+uAb0b0lsLai1GeAiygOZ
         56Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300595; x=1796905395;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzqdJSdbWzWTWncBHwxzfrzSxQbBWD+1RSfsxlbfNVM=;
        b=N9XCvGLQE+Zr79/nnKNNx65ekdToWcd6SRfu+70SZBGlxZAFHkKNCAcoJmJIqds41w
         bnbsZuDynXW+USXbw4Vk8NvBUjbMH65bQOSrxrte01kkjNbTYxk9L32qhJhrnS/57O+i
         Y1YWBys/cBHqznvAoTi+K6IyiYVYb9YZ67dALbTYGKoCe5j1GAlTpxaiiqxk1R5zvK4H
         f2lTClPpiQKGNpH6ILKTBL3F2yWmC/oX7BCQ1vQN1tUMDlnidiu6zDWL4DaLLNuShD8M
         nwhp2a9EW9/vW9ZnoWoEWhmo4I+PYqEbmRiMYPtJdeQs5GGtoyeO+y1su6D1J79aMTOd
         3EWg==
X-Forwarded-Encrypted: i=1; AL+hErHLgDLjxY5KI/S6o41FiB4C4igMLpZONuk6giVIIdxnIFd0Zyg/pf8l/dk9r+GJlCGq12GkakIOpSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MMMzD5rrmu+MqaiNA3ZVdcd7diLXowUxcLP+yuA0HKoi17+b1
	kR67ea+IdR68pCL+ra8vB9RfrsbR4w65gn3vYS4XdxbRClVkDDzwwWg8jA3mNfetTFa3OXWU9Gx
	Ho6usLAlOv6P0ByDW7QjfGfEsy+asEIOoFh0MSbvMWFgvbepL0L1B7A5r4U2Klh7Z1Nm1dvA=
X-Gm-Gg: AZFdTZfXDCzY/2eOR2V5Il9QxRB3i0f77XY7ay9INXX2r9ty3Pjv1fy3GkOyKmrKH4E
	yMczYHnKfiLN5r9Kg5HZ6cqfn/nk5ytN7wBNMiz+LLHH93s1RyAIApFXGuPq0ylccl0ApHKuVas
	kAeiSfYEjJWf99MD/M+5I5WQTcBcxtD+T9UglSixG6le0UAGpMMwFvCHnP70gH+DzF8H7aywDSi
	QZBgJm2Ceetr5rJTWg0JziWfISBW9/kVrnn3aapd3pDv1V57PlRbw86Go4alDGdH5B7idyUKXp5
	TZY6zdVqSMfBa0tQHQ84a5EFzrMMFi8zryqY4GtkKBgjiQ5w8MqP3mF0SUt5wkO+bFccG+nIhYd
	U95RvxQFhMWD0aXOKi18PPfzmasQAVVY88aUaPUfr7IKr7N0atimXDvEvHyBw2DLjMLa8g1uicl
	V7ygbdZw==
X-Received: by 2002:a17:90b:4d89:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5b5f356ffmr3833950a91.17.1796300595414;
        Thu, 03 Dec 2026 04:23:15 -0800 (PST)
X-Received: by 2002:a17:90b:4d89:b0:3b5:b5f3:5300 with SMTP id 98e67ed59e1d1-3b5b5f356ffmr3833927a91.17.1796300594910;
        Thu, 03 Dec 2026 04:23:14 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:23:14 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:26 +0530
Subject: [PATCH v3 5/6] ice: Link storage consumers for runtime PM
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-5-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxCVovwbHy0bS
 YjwY0X1Poe9VApVRGPfHeDrfNrakPbUXTLjCw2qf9sKKfDl1NnCZYAYqhx04wUCsYqtyrs7KZGT
 Gs81zyYeJMa9DBatZrh0kqFmoGtBkyY=
X-Proofpoint-ORIG-GUID: eGEoa90jBw18ATJoK4GfYk8OAEQEkXom
X-Proofpoint-GUID: eGEoa90jBw18ATJoK4GfYk8OAEQEkXom
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b115f34 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FwM6uJs7xylH7oVSeEQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX1i4xImGki3Q8
 7rLmY/Ys9hQa19c4bZHWzI5eNjjt2F/M1cpj2HquxDeIdSws9nf7f1uFvBG5f6S2sP33l/s3J7x
 GUP5JSgGPkIasr5vq1T6JCE0R0nY7yvOA+sQa9sqXikrwdLNUA7wOn6lqtYis4g8Gtif8WlLL7c
 8HlCSwg85flZgSNZTmfhnd2bi3wLdWHjRVqCJc6hUwWZaiS/1hqjnsERU5U8dHZYIzcsNgM4XjY
 8nfOPRKp7Aso1BAGKr4YaTiZ8j2kaHgZJHZ9JfUv1oqKSd0dGzZcKP2Il8f9dXNCgYoAF9h6UeX
 lTJX//gBoIzRc2AbfoDYSJD2nHipk/vKBSe0HaxSUZuGrqtKw5EXwUk2sHIH9+Zc9SvLt+0cXWu
 dK3pFOFREUyovuqk6uXSBu/6CYo7wmhUY98yPFoKj9RDUHPcutHbKjUnVZku+PKWlqGwhKWBkeV
 /fKKvygluL8EY6VDoGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

Create a runtime PM device link from storage consumers to ICE supplier.
This lets the PM core control ice runtime-resume/suspend too as per
storage consumer.

After defining the link, qcom_ice_resume/suspend calls are not needed in
MMC and UFS driver as PM core itself will take care and hence, drop API
usages.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 36 ++----------------------------------
 drivers/soc/qcom/ice.c       |  4 +++-
 drivers/ufs/host/ufs-qcom.c  | 37 ++++---------------------------------
 3 files changed, 9 insertions(+), 68 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 32b1bcba47d6..73b2851c51c5 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -1969,22 +1969,6 @@ static void sdhci_msm_ice_enable(struct sdhci_msm_host *msm_host)
 		qcom_ice_enable(msm_host->ice);
 }
 
-static int sdhci_msm_ice_resume(struct sdhci_msm_host *msm_host)
-{
-	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)
-		return qcom_ice_resume(msm_host->ice);
-
-	return 0;
-}
-
-static int sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
-{
-	if (msm_host->mmc->caps2 & MMC_CAP2_CRYPTO)
-		return qcom_ice_suspend(msm_host->ice);
-
-	return 0;
-}
-
 static inline struct sdhci_msm_host *
 sdhci_msm_host_from_crypto_profile(struct blk_crypto_profile *profile)
 {
@@ -2145,18 +2129,6 @@ static inline void sdhci_msm_ice_enable(struct sdhci_msm_host *msm_host)
 {
 }
 
-static inline int
-sdhci_msm_ice_resume(struct sdhci_msm_host *msm_host)
-{
-	return 0;
-}
-
-static inline int
-sdhci_msm_ice_suspend(struct sdhci_msm_host *msm_host)
-{
-	return 0;
-}
-
 static inline void sdhci_msm_ice_restore(struct sdhci_host *host)
 {
 }
@@ -2956,7 +2928,7 @@ static int sdhci_msm_runtime_suspend(struct device *dev)
 	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
 				   msm_host->bulk_clks);
 
-	return sdhci_msm_ice_suspend(msm_host);
+	return 0;
 }
 
 static int sdhci_msm_runtime_resume(struct device *dev)
@@ -2983,15 +2955,11 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
-	ret = sdhci_msm_ice_resume(msm_host);
-	if (ret)
-		return ret;
-
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
-	return ret;
+	return 0;
 }
 
 static int sdhci_msm_restore(struct device *dev)
diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index ea4a79c98b23..1fe1f1bb21c9 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -725,7 +725,9 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ice;
 	}
 
-	link = device_link_add(dev, &pdev->dev, DL_FLAG_AUTOREMOVE_SUPPLIER);
+	link = device_link_add(dev, &pdev->dev, DL_FLAG_PM_RUNTIME |
+			       DL_FLAG_RPM_ACTIVE |
+			       DL_FLAG_AUTOREMOVE_SUPPLIER);
 	if (!link) {
 		dev_err(&pdev->dev,
 			"Failed to create device link to consumer %s\n",
diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..2e65b55f1405 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -223,22 +223,6 @@ static int ufs_qcom_ice_init(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static inline int ufs_qcom_ice_resume(struct ufs_qcom_host *host)
-{
-	if (host->hba->caps & UFSHCD_CAP_CRYPTO)
-		return qcom_ice_resume(host->ice);
-
-	return 0;
-}
-
-static inline int ufs_qcom_ice_suspend(struct ufs_qcom_host *host)
-{
-	if (host->hba->caps & UFSHCD_CAP_CRYPTO)
-		return qcom_ice_suspend(host->ice);
-
-	return 0;
-}
-
 static int ufs_qcom_ice_keyslot_program(struct blk_crypto_profile *profile,
 					const struct blk_crypto_key *key,
 					unsigned int slot)
@@ -327,16 +311,6 @@ static int ufs_qcom_ice_init(struct ufs_qcom_host *host)
 	return 0;
 }
 
-static inline int ufs_qcom_ice_resume(struct ufs_qcom_host *host)
-{
-	return 0;
-}
-
-static inline int ufs_qcom_ice_suspend(struct ufs_qcom_host *host)
-{
-	return 0;
-}
-
 static void ufs_qcom_config_ice_allocator(struct ufs_qcom_host *host)
 {
 }
@@ -829,7 +803,7 @@ static int ufs_qcom_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 		usleep_range(10000, 11000);
 	}
 
-	return ufs_qcom_ice_suspend(host);
+	return 0;
 }
 
 static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
@@ -859,25 +833,22 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	return 0;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
 				       enum ufs_notify_change_status status)
 {
-	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
-
 	if (status == PRE_CHANGE)
 		return 0;
 
 	pm_runtime_put_sync(hba->dev);
 
-	return ufs_qcom_ice_suspend(host);
+	return 0;
 }
 
 static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
-	struct ufs_qcom_host *host = ufshcd_get_variant(hba);
 	int err;
 
 	err = pm_runtime_resume_and_get(hba->dev);
@@ -886,7 +857,7 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	return 0;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

