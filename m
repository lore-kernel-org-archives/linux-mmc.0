Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300573;
	b=4jvexNr9c76L16x1GglOZfquG3W2EXtHtkRwlsMls4O+Q34cDVqIlax130NOkYbge3zN
	 x7Ha5VuJajq3K3rT9IjfKRsyd0LLQXgbK87O91lwD65A6DpOEq1ho0slPl9noU9QWOq43
	 aYqGA3tdrZ0tlyh1RXYW9bFsmiuGhPMBfwsk6mVsDsPYs0uhCpqXBpjxnzgs0ejqrll8a
	 V4bnG/3zPG6V+cucO6zDtMaY90tdWdL09eckabCgseI3WZmAOpNlQDRaUXRWyA3RMUb6J
	 tUzOO155nCaVXPGR8S7m6godrq/Lc/iyHLERStI40n8IUxNTTkHfjUVD8y7xHBhguSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
	b=FYddUpL5NSxBhUbgQu5fFeghRsBDb9Y34A9o7tarYkOrjcjD2FV+dtBic20FVyXBJm3K
	 Q1yZD4iwjjZUvrNL+SKRu4OYPJBpQYPsD1LgmQD202uBQuzd3MrnpCWbbqhhRZllru7RX
	 5/FRf6LjTRphGn6buj1syrzo1Yhl2SyEYgviP9JP1v6e9KmzzCTQPNtbQzbvySl2x3M+B
	 XG+9GVfZ6hOU91XGVKjTV5ZJ4EaIRy54VhjAJPQtZUcynqlPoP3Mh8hhLjsPuelPZzcQv
	 RSUPYpYrf8zqSNUMt08lALIIKcGTHkBT33JkFGdCREMZwu7/OQofk3DE1WwAmfF7+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658AE606A333
	for <linux-mmc@vger.kernel.org>; Thu,  3 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658AE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGipr3073763
	for <linux-mmc@vger.kernel.org>; Thu, 3 Dec 2026 12:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=; b=Q54bgsZ7davPWWkD
	d2xLswtMKik3ACmJX0tNJQC5Jr93WsK3sN/dmRuOyAaIji68/QMF9FEKYwiOfeeg
	RkXv0cBea++Cr3S4YKNPMjPTRPPasO2eSmvW12sUoCw2AezWLZbie5gkBd2Cdj57
	MqwcrmJIybA91C4iWJMhu49oKMipkl05Vs2UtXpt+zwFHqlntrKXz1RRxMCL7UlW
	uzmT/QfBurBFdwgXxkgWiLRgiovImobJ0TvBtJlLNF8ZxmiFbs5UqL98tSOMDO+b
	89i/3u2Srx72rNsEkmhlc1znCvaltIbDP8ZKLTAXDFHdmhHXuASUJYniun3F3GG9
	ow8Wig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41e28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 12:22:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso12909456a91.3
        for <linux-mmc@vger.kernel.org>; Thu, 03 Dec 2026 04:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300571; x=1796905371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=jWjmFng1c4coSE5vK2WUfXWrTFKSZpmfUHLBG6Teb7jG6jriXHIXC3y3TXFAAXV/v3
         Zjd3EwNkapjr55a5TRyCT3Yx+jsT7aprqUINwIZPCO1jZkvmNpnyoHVBqzRY346Pov6i
         Tg5fWePpQjDTY4gvsP5Km04wCN8ulDUto7We19T6hDJh/FG4OIEQOfBRT9XBM7jF2W0p
         ZG2MszYRWQtXsTD0Awi4KGQRyx1DAmpLaY9S4v+NbQ0cPzmQ4pVfRYnM+JHd5Y3V0Z/d
         vpvTyI6xqgGZ0BhGu7GrZXm2Hl8uhbURjukEUbmmXiRvjKbl7LTXoR6rar7muQD6CW/r
         X3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300571; x=1796905371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=vLIncBffYypFhkibMCmifA4mdj6rwgSzckiBnNQxWb8htB7KvMY6+ZNblm95sskszS
         wKCE+YKXQ9deu34ohjrluxlHN6pjReWOJZLIU1Qz32f6xr7U7hXujOfJFYaaHvsq+vBb
         5BvVZP2R940QON4Pf/0NJl3kfMQzKanPAYddJQcY/RwBRDoPo3wb90ch4v4TWHliqX/d
         7qWTLdQ/dGnxaqlSCOghBsV6hByPV3K984fENYowN7SD7ooIapmSXwB1Y/jTVQNhsDQ8
         /SwM8p8gG035HEWy2a8koObEHB0LiK4HpDh7WYvddxF62A9lQf94RfJusXQT1b0Hx3lF
         rLcQ==
X-Forwarded-Encrypted: i=1; AL+hErFTWeoBAEqShTgdDMQAipzcsIWHAyyoe7MA2HvaFRAaWvv+DxJiJJnVzqn0XfLsEe1RnUMXwNl22eA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1Wmg+2uvS+lx1JEGzr6EmmsMDABET1bY7lsMdn0YrOF+rQ4l0
	wNJCjyhWA4+j+ChxMMYokcedF+C907MFaPuA9qxrVnaxl49mB5GF8CcyzEGc4KDYpmhQxTqqBX8
	dySz+ssfmsQPhjKD0Y67U7Dz1wpYs0B2vfgl1DYTpWDOfL4RW4qUv1v6utyFzwAVOEar9Xb4=
X-Gm-Gg: AZFdTZfOc82AxbAp8teJ9jZ4yXJbqKheGLhqwViAq0OjvSVom4X06ayw05P6AbGCEzR
	lDrRoe09eYC3gv0aJSNk7OOMtcQQjIEn/RxK8bmuNgVa7RLo7HG160tVgimfKuW95klMe07PTiM
	q53yuDYj0uwvKK2tu3Xzn9x+lDbb76Iv020DKz1FcY8LnNWdx8Z7ezRcjfDGD0jMMBPfQOv5k1C
	wynN32JFyI3Il2MmahkpJMxESqXoy4SuaArcneqKlOn2Gg26OY5wyygUUkoadmFQVaMdtXIAf+I
	SvrAhyEfufkCObggwi8V12h6bTzj4AjEVVWmrLloKkRqTZIk5OR0dHv8gWJQnAfjSStaxKPO3h7
	puhQ4szOFsiSwuUCTiOU5bJOHqWlxWwSz0GDWtrDy2WJgIGq7+Tn933aE5Phb0F+9BV8xrKl64P
	AGkhiW2A==
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560110a91.5.1796300571029;
        Thu, 03 Dec 2026 04:22:51 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560090a91.5.1796300570546;
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:22 +0530
Subject: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b115f1b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5P8v5bPbR183
 X+dWqKSzGmyPQMWQpoqPhfMu/vCzSZdhxnx8vl8hBLqtPCIQBUj/by/ln4BLlKijGWC2v0kqRW2
 AFD5nHBQ8n5uggpFTm3q/tAZMyopYV1daUk9I9W6W9CA4ZZF3MRwRYwkcIL10Gj8hvEbUVqyEY5
 p0+wADGcPUMooU9B1gyEvay1YA777Tls0smIHBlItv7my4ue+YUZQQ7eYkiYLYqz2W06uQWXokY
 fd5Pr6prGR5CO7Y81/FPS0DO4Th3ToHN0IMgQqOMwmPV9x97Vfxm7vDw7uVND9XX6JlVVlIf9Z7
 933eoTvgy/XcVbBBIyXn/GwUUwpTMot3dvCIvz8tnXoNOcWnMflyJIBpY0P9uyNoRKf9O7TnFVR
 AZkGcm9KrKyX5S3EeBmcYwEsMmGryzHVkdu2m1FL/zANnygBQ7q2qz3z97o4OlROTo/B1fTWTyy
 G/0aWU2YBa3tlCteNOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxf5a9sS+3Pqg
 1mo0R5cQ9euwpOgGtgPcvxTLLlWuNRF2dX6xYgSdXF0T2GcYMeGHVrGoX2otKONmcA8PtdCIzm2
 7zu54YacskyhS0nkraFy1QdyQxbjB8Y=
X-Proofpoint-GUID: LKYxB4EMCGP3C5r_ljWYKlclpsce_mQ0
X-Proofpoint-ORIG-GUID: LKYxB4EMCGP3C5r_ljWYKlclpsce_mQ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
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

