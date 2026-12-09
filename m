Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834566;
	b=0bsR9CZmtpm4VSCIejLVWVEu6xSxMzZ2fSJfbwLnhcvZtQrJMSRyuKfrgxiHEoAzhY9g
	 FM4Am7Wdhk1SzyA5d3KlJLT2vulh71RQxFeq2IRNZ2JfzMz723WTQUuKQvWSYVwj2cEhq
	 C60FY0UcjIsSHxsl1extqKSNCfd14Fde6fr1vr+2g3pBEeoonsFIlTqpnXcgrmcMlf7Xn
	 qcUu1/Wq0SZGiIjfGgIXU+w4Px8M+gtLllb/xUMg+OmueVJD9dbYVP9jDu6RpnKnPPKhj
	 2oH15JeL0kAYlp5wBImyYjj1lBQgZz3iVOzFHJcYw+rVOqjx6IQ3EhkkTP87sCHlMLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834566;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
	b=Tc6otLlMpI5lDC29hlo2KTuCPiU7S77u17FtWIuaBZu36Gjsb/2jefUkx4vyEGejI3Ud
	 cD4oKiilnEMZnyJ3pU5Mzr8LY8NrmIdg8mYvsrr9f5l673vf2geMbFkzweiQ2wNsmbAud
	 aPDBSW48IGEhOpZZZbCLsomiYLU3RRs/YWXO61EjOYOH5B0jfTZwDxFgG4F7dbQB5sCd4
	 eTKW4QaSgqsOaqhZuslpWf8L65akm2GC+Ri6EiJm78YP14npbilvaWEoPFIdM3PDzpJy0
	 U3DQgI8VbKDowh7qNiiTuq0gtFWBuOwPagP6gG/2H/3plQkJT4nSuwGnfxyR+JRwdzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Mlesios5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.59
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013059.outbound.protection.outlook.com [52.101.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F2C606A339;
	Wed,  9 Dec 2026 16:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F2C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Mlesios5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G7iOvqM/9w6UBAifSre+UVDV6iLeqTvUcl6553aTRa/NJwOTZAhwU7v0B7hb6WWt3YbYP1dCGgewCAPN1im9qnirxtX8ecLx2GOMEZNx7XFXu/5tWyBF0hMkGuTEwTMFTg83ZjVialKvYGeGdKLkTu4gnkwmsAIzHlk5Sqk1sZG9KBSw+qpAZaQ1IGsHOsL0UfmH05gnVPgfOoy4ADwGuXoUeDsfcGlEe2B3aAB8dzGiF0u+VRqplFtxVWJNjOYrcqOOEkF8PerutD6FhsKDWAJRAuhTzqbo5sCDQwmd8SEVqx2XS0ZOkubfQarXp5N+Sbpr9Lr6mP3iOvgOfRTPnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
 b=V2+BLHBMfdCECekWsugVQ0l4RHzUDfL6XPCeYGjB5OLc0SciB91+RhdxfzpD3yksMDiJErFj3vrJc9SuBgtiR12xC7zws9sWd6AlryHEeV3UFJtA+A5tsLUJ1Kj47iQp8WHT6vdL97zc9rdjobRjfUdTXxiedH9IpTZ4fQm+RER+AmrWiHdA3fZ36ICKVsveeHV+/uiJJ9KYpN6yeRVBtv5pIhxMqOnAtKxjUm1ZbFi4+YjbIM9t1cd0kJjKsxwcSO8OqpkF0jxFqbF66aBUj6xvovmSma8JMgzkrAfYo2bxq3gIzuJTVWTAwRn20lhnr03V1TYaSByYqOPmkJRNZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMZCOxyu3Zh/jZZAUzceam4hjSGt2XCwU+Fj61vhyx8=;
 b=Mlesios5dYXCrifkTA4C+JTNRQfvYVuw8GAK77livNFMvuXOyBPixhAybtlzQWwJen5Lgt1tFCEGwoDILdFFgWyaiik6gh3Sf33R83vXKKSQhJSJIUxadla5QMUQ+NL9u8WQANnyDzRBtxqu48obOaLkQnOculXGRqUxKVRlfSr5r+dovHIi2Bj+3puqbyjZSw++eKrA6u5rmDkavVMZq9r7cxiFaiROKJrhMflbNsMJxxnpbYgTABYL1f4nuGzg+HBAG88D1XhNOchSRDfoiMwQUvboueqDgqRtfwdn0T9McUYMR+7Ct5+OpVYnwRTJcswEYiq5IPPI92EFkzkhtQ==
Received: from MI2PEPF000016A3.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::4f4)
 by PA6PR10MB891399.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4ec::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:42:36 +0000
Received: from MI3PEPF0000848C.eurprd02.prod.outlook.com (2603:10a6:298:1::4b)
 by MI2PEPF000016A3.outlook.office365.com (2603:10a6:298:1::4f4) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.10 via Frontend Transport; Wed, 9 Dec 2026 16:42:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000848C.mail.protection.outlook.com (10.167.240.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 16:42:35 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:43:45 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 17:42:34 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Wed, 9 Dec 2026 17:36:30 +0100
Subject: [PATCH v2 4/6] mmc: mmci: allow variant init to return an error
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
Message-ID: <20261209-stm32mp21-sdmmc-remap-v2-4-590a8679074c@foss.st.com>
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-a1972
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848C:EE_|PA6PR10MB891399:EE_
X-MS-Office365-Filtering-Correlation-Id: 84799934-08f9-41dd-b4af-08df56136db5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|82310400026|23010399003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jNcek7nzYHmBdPuMhHBh2uau+BoaLFGlKWW/Xo99kaXIwpJjG1P/uzT5ir/Zo4NnEtyGSfsnGRvlYml1G7ML3egt2vHipf1f/Iei0bWUbl9Q/XCi4et13Qyra1FOvMq3zZjPw781ww2Dj9JpgrCmTzK5VCr3jHexRX+XHswbF4rHxfBRivMIkYWxSfEClPCzhXsCr/iMGLje8rhQjNoKKMAe3ZOux8DP8oWEJ5DAFxVtQYSaKnngYgZBRgjTLdA2mxYKE56pK7HQvmmih8cIuKFb576OeibciEYzivkXtTS84mMZpSFzsC3TneSIfhScTSJA+XKBhDTsxLXqPU6hifmHxcvv+V7Sbb/aQwuwQaX0nniex3fOj/7vzYg4tuQsCRhR7Nne9fsEGNn7ZGedz+M+GIaT4sZpF1HZldpn4I/Bg5x8f6mK4mUD38kcAAkskOkTGkM5MAiajzGIp1b2Kl+Rcm0qYaNJMHPrWD13y6+3U2gU18WPbslrNJGXnNpnktMNYsdRh0YVwfPy+uWzVTC3/KUQ85nTOGqi1F6xc7p6addeHR2AqxsWfaEq8voP9xmoI//P0OUfIKYcMxoZgG3aiCibenQbEREYyJzGLFTlpTNYiHhCzkhm48CGJh1iMwarzIwpLYerkw1kly9VhLtwojXgvaf/VJP36j8djjaoQSLfOnwcFWnHBb0szOw5tayf9FpXOOHBjKGGtF8gFQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(82310400026)(23010399003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Vb96akII1oseTfZi27IgNjOAiZ45ZI9H/rhZfyGfnFxZ7z8LiOdjyO3cvsrwhdlL7rR8cyXlyqgg+sEk7oTeSbILMbDF8Ql9+g9PV+zapYOQpcLgIRoBavqemN8Od9N0EPQyk8GKLtwVW/n1JmDaNTkhDd3VVNDS5B53GOWPoI+WkQI+PyWNXrJpfEMjOuf28J5YChWG492/zqBbWwBsebt/Hh06IFCvtuglyHcK6macCFRJo9Ku+/IS6scw6aHH08mm5LyzR8CoEx8/SySMgnIab10zeCfe1f2Hb/gilmjGrDCe745c0b5v9LoHMSN8Kq70jCyd7d3yOAY5BQv5cUvgxRj8vAyYDx/21kBumNnA89QqkS849NgGEPs6KsZcf9CeDQmrc2I8lXlHLqSgBxGJPCPY40Wlqx4yQ2I2o1Cr6MWPC/z4L3Uc6HAqUpeW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:42:35.4571
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 84799934-08f9-41dd-b4af-08df56136db5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR10MB891399

The variant init callback can't report any error, so a variant has no way
to abort the probe when a resource it can't work without is missing.

Make it return an error code, and abort the probe when it fails. All the
variant init functions return 0 for now, so no functional change.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 drivers/mmc/host/mmci.c             | 25 +++++++++++++++++--------
 drivers/mmc/host/mmci.h             | 10 +++++-----
 drivers/mmc/host/mmci_qcom_dml.c    |  4 +++-
 drivers/mmc/host/mmci_stm32_sdmmc.c |  8 +++++---
 4 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/mmci.c b/drivers/mmc/host/mmci.c
index 7fa38024c3c8..35b2568eff2f 100644
--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -46,9 +46,9 @@
 
 #define DRIVER_NAME "mmci-pl18x"
 
-static void mmci_variant_init(struct mmci_host *host);
-static void ux500_variant_init(struct mmci_host *host);
-static void ux500v2_variant_init(struct mmci_host *host);
+static int mmci_variant_init(struct mmci_host *host);
+static int ux500_variant_init(struct mmci_host *host);
+static int ux500v2_variant_init(struct mmci_host *host);
 
 static unsigned int fmax = 515633;
 
@@ -1190,22 +1190,28 @@ static struct mmci_host_ops mmci_variant_ops = {
 };
 #endif
 
-static void mmci_variant_init(struct mmci_host *host)
+static int mmci_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
+
+	return 0;
 }
 
-static void ux500_variant_init(struct mmci_host *host)
+static int ux500_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
 	host->ops->busy_complete = ux500_busy_complete;
+
+	return 0;
 }
 
-static void ux500v2_variant_init(struct mmci_host *host)
+static int ux500v2_variant_init(struct mmci_host *host)
 {
 	host->ops = &mmci_variant_ops;
 	host->ops->busy_complete = ux500_busy_complete;
 	host->ops->get_datactrl_cfg = ux500v2_get_dctrl_cfg;
+
+	return 0;
 }
 
 static void mmci_pre_request(struct mmc_host *mmc, struct mmc_request *mrq)
@@ -2298,8 +2304,11 @@ static int mmci_probe(struct amba_device *dev,
 		goto clk_disable;
 	}
 
-	if (variant->init)
-		variant->init(host);
+	if (variant->init) {
+		ret = variant->init(host);
+		if (ret)
+			goto clk_disable;
+	}
 
 	/*
 	 * The ARM and ST versions of the block have slightly different
diff --git a/drivers/mmc/host/mmci.h b/drivers/mmc/host/mmci.h
index 3a053e40d113..35fe0616eb7e 100644
--- a/drivers/mmc/host/mmci.h
+++ b/drivers/mmc/host/mmci.h
@@ -386,7 +386,7 @@ struct variant_data {
 	u32			stm32_idmabsize_align;
 	bool			dma_flow_controller;
 	bool			reset_on_resume;
-	void (*init)(struct mmci_host *host);
+	int (*init)(struct mmci_host *host);
 };
 
 /* mmci variant callbacks */
@@ -490,13 +490,13 @@ void mmci_dmae_error(struct mmci_host *host);
 #endif
 
 #ifdef CONFIG_MMC_QCOM_DML
-void qcom_variant_init(struct mmci_host *host);
+int qcom_variant_init(struct mmci_host *host);
 #else
-static inline void qcom_variant_init(struct mmci_host *host) {}
+static inline int qcom_variant_init(struct mmci_host *host) { return 0; }
 #endif
 
 #ifdef CONFIG_MMC_STM32_SDMMC
-void sdmmc_variant_init(struct mmci_host *host);
+int sdmmc_variant_init(struct mmci_host *host);
 #else
-static inline void sdmmc_variant_init(struct mmci_host *host) {}
+static inline int sdmmc_variant_init(struct mmci_host *host) { return 0; }
 #endif
diff --git a/drivers/mmc/host/mmci_qcom_dml.c b/drivers/mmc/host/mmci_qcom_dml.c
index 67371389cc33..7c45170f9025 100644
--- a/drivers/mmc/host/mmci_qcom_dml.c
+++ b/drivers/mmc/host/mmci_qcom_dml.c
@@ -197,7 +197,9 @@ static struct mmci_host_ops qcom_variant_ops = {
 	.dma_error = mmci_dmae_error,
 };
 
-void qcom_variant_init(struct mmci_host *host)
+int qcom_variant_init(struct mmci_host *host)
 {
 	host->ops = &qcom_variant_ops;
+
+	return 0;
 }
diff --git a/drivers/mmc/host/mmci_stm32_sdmmc.c b/drivers/mmc/host/mmci_stm32_sdmmc.c
index 2e5135fcd326..9c4098ce9b73 100644
--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -745,7 +745,7 @@ static struct sdmmc_tuning_ops dlyb_tuning_mp25_ops = {
 	.set_cfg = sdmmc_dlyb_mp25_set_cfg,
 };
 
-void sdmmc_variant_init(struct mmci_host *host)
+int sdmmc_variant_init(struct mmci_host *host)
 {
 	struct device_node *np = host->mmc->parent->of_node;
 	struct sdmmc_priv *priv;
@@ -757,11 +757,11 @@ void sdmmc_variant_init(struct mmci_host *host)
 
 	base = devm_of_iomap(mmc_dev(host->mmc), np, 1, NULL);
 	if (IS_ERR(base))
-		return;
+		return 0;
 
 	priv = devm_kzalloc(mmc_dev(host->mmc), sizeof(*priv), GFP_KERNEL);
 	if (!priv)
-		return;
+		return 0;
 
 	dlyb = &priv->dlyb;
 	dlyb->base = base;
@@ -775,4 +775,6 @@ void sdmmc_variant_init(struct mmci_host *host)
 
 	host->variant_priv = priv;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;
+
+	return 0;
 }

-- 
2.43.0

