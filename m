Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113303;
	b=Dc4nZ8oK4GIa8FcEnz9OvReW5dkCcV26Fkw499WL5aeti53+EEkRqKJEwOkfhoNvjLdw
	 EeJgFdnZ4F4okfPUy64vCDJutGqL7K6xoY6Kf5ohwNm2y9OUP63heNnjXfTcryNx6ozdi
	 utaYQINp9YSFmyMvfYFo3Te8Wp/6HzMigV01+vtmADMOkKztCoNsm5CWFD4ddQwFbIi8f
	 kFLNF57TxzXpOm6AAqSHN7vxTBUZ6KVl3EQiGKXQNMF/eJIFDFiJMbDELC6cG9SWTXE35
	 AX9VuC85/Mnx5f0AERmzQJDege1LthEUhASmWHQ8LTWBIhoM9ides8d7Kp8ie9jyyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113303;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PlPuKajU4MqPMf+Doj6U8MBtmLkp2vFSAuyFbqIH7zc=;
	b=vhiuMo61FMWikZjLr2Bj0l6IpZ/8GILmvfZWbezAfJtZLIqQtsXi6k0eiX2bZJoyf7PY
	 3fSwAvtHlVU+261Tvvfk4EsY9xgU4JyNl5jb5neC7ukxZMqyVIfEJNFyhxCf5J56DDJQw
	 isKYvg0eQgeQySCtxKLoDmeGLFlXjtwXqCcZv1XZadHCSr7eR7FX2lkYJzGfZAaWfHrF+
	 Ve8YnqrpeSMOwNfsqjbQEf0WOsxTXJCf5M1iXrxjGAJNMW0fLTLcC/VRt94ApCCkQB7bg
	 jmtPQMyrM44Ne0cDtEKjFW0XLT/NPXUVsgjUI6IOmwM2HFr/7CCoyKPcnq4b7db0Ecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNRVOFDa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160CE606A31A;
	Tue,  1 Dec 2026 08:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNRVOFDa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5741F000C1;
	Tue,  1 Dec 2026 08:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113302;
	bh=PlPuKajU4MqPMf+Doj6U8MBtmLkp2vFSAuyFbqIH7zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dNRVOFDaFB3aJcvYuPcBQNeHq7ZZFSbyvC1hRUnnxGp1YIKFvpWAKMh0v37iz/VWV
	 xxhV6ARdMYkZi7DUr4YN55WtnrWaDMXijyOI1Y4JC76VefcYH5jFLAxgwz1r5VT7Ei
	 /PGwfjarkeMD4WSuBOFiENzTs3sASx+rqg5vG1dkAIY0b1P05FC+lYIlKjA6On+XH1
	 QTJLazVbwMojWnhx+ZUYcdclDLCRJNM7i5+u8Xyc1l0NEDL50cFi8SuurVrOXdyIev
	 yKdHmKm8DwvphJ8dYl7NXSyqHO0eK/PwxzrKa6a1X4HXTRJu7Aisp6pOhlnKtaP/OX
	 gD4qrCGY5N11g==
From: Yixun Lan <dlan@kernel.org>
Date: Tue, 01 Dec 2026 08:20:53 +0000
Subject: [PATCH v2 1/8] mmc: sdhci-of-k1: No pinctrl state switching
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
Message-Id: <20261201-07-k3-sdhci-fix-v2-1-539d59063418@kernel.org>
References: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-539d59063418@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Long Wan <long.wan@linux.spacemit.com>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>, Vincent Legoll <legoll@online.fr>, 
 linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1064; i=dlan@kernel.org;
 h=from:subject:message-id; bh=SfLdG1skhRrWqyk8k04A5ifjFocCEDYwdsPQX1IWgGU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrDoN0vTr80CCzla/qDRbgRTvESwyS0SKJKuwf1
 hS7Ij50uBKJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaw6DdBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+23Aw//ezrwS7sUX2osO5QNps8VcxHNf9RK+jHvNtJWg5ItiS6Qgx6R5+psx
 RULByM76hPU5NBKY8QWafMcPFil4YLfWk3CgBK8GfBrK2ZsgVvhhc90MZHZSze32PEYA3MBlW0w
 5I500Me2BqvbJO5QW4EJA1cGRc2Ry6OwASKvazuQQOZTOZUDxTktyj6y3v9WpEgoektYoSMiEFR
 IiG5DkFxIt0hoW0Oh6NTTQZPZt1qcg77BNuA/MjPy7VWGCwt4YMWRJEgN3lgcX5K+La906AnurP
 hM3SR8SBpJTC9bHOv9E+9ThSTcwcHrJhiyJffcZua9NWIeUzbAC8ad/G2AXzMGvJydOJCi2VJs2
 GG8z80aP5ibvcf+gCj3pAOaRnMzoVRxEK4yBmDqDJxp3g5U9MczZZoEs9u2icRo/F46DOtztZPT
 FjbEXDJquHhRC+k/Tb5ipf2k33PwvQAZN3YgzhIu6n1FiUPBLrli7T4UoMNjjnpt/qaxPIMSAR9
 7Wf845OBYk9B+5dCplh7umtRcjvv8bPIrh8T50dd8+cGglhRj9wVySihQsM8/8BfKWfBARpu9YN
 9qFOcWi1lDwCHpmELShlqNYxsBPtMsok0C6zknYlLGPGFbwmF5UVQ+gzoGBDw1t+/V4g7T6qcXT
 Janzmtrl4qKAD3+e+6LjtdMrCD/i6A=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

From: Long Wan <long.wan@linux.spacemit.com>

No need to switch pinctrl state if the SDHCI controller only support 1.8v
IO voltage which DT will only provide a "default" pinctrl state, otherwise
function pinctrl_select_state() will trigger a NULL pointer error.

Fixes: 00a97fc57c09 ("mmc: sdhci-of-k1: add regulator and pinctrl voltage switching support")
Signed-off-by: Long Wan <long.wan@linux.spacemit.com>
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 drivers/mmc/host/sdhci-of-k1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/host/sdhci-of-k1.c b/drivers/mmc/host/sdhci-of-k1.c
index ee613e1417fa..010a871c7f25 100644
--- a/drivers/mmc/host/sdhci-of-k1.c
+++ b/drivers/mmc/host/sdhci-of-k1.c
@@ -411,8 +411,12 @@ static int spacemit_sdhci_start_signal_voltage_switch(struct mmc_host *mmc,
 	if (ret)
 		return ret;
 
+	/* No pinctrl */
 	if (!sdhst->pinctrl)
 		return 0;
+	/* No "uhs" state */
+	if (!sdhst->pinctrl_uhs)
+		return 0;
 
 	/* Select appropriate pinctrl state based on signal voltage */
 	switch (ios->signal_voltage) {

-- 
2.56.0

