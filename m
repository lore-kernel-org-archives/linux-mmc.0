Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845959;
	b=vGU5S7fGPxZ4uJvxvS2aXwGmoCsEjc4xZAN+7P0NKCypwTkj83k3NFgj778Sh7TatJHA
	 R7VTx0PBi3QEXjUPY+QQ3KQnaO5fxk0VPL/NvIDr2RZuO/k/FgRcPkt7J97NYsr76lWaT
	 YpDwDxCXoxQq4O979f7UEN2YUYwLAobEiG5Z5Wt1lnqOJy2T24BPxAE1idr4iPir0bBGQ
	 f/WeaaWq8yL7TJlv7LTryLhytSkwN2HB2LXYEkbV+NPRJO9xe2sMJP5SGSLKB5KhiYTfI
	 hQxrtK4LILxWdu4tHz5/UHljDnIOkzGeinFZE3LY+kp7WMBLH0ExWts6SZHxeaBZwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ir/M60eV9d+lD56IKpYagIYDR9QZqCN5P8st4G5ooWQ=;
	b=WtGJ+Jjthk75ZbsB8jjUpgVDgUSTKBmJTawiPMhP34faIgMrkIJ5aFz6FCstFTDtNAIk
	 cENUJ1DTCcAGRgDaTfL1QAL0g4a2BnMeb5Tu5/nSpkTVuux83erV6i9HgTbU3evuIkLgq
	 5G0Gg5k7AEo+e9kuKFc+PwANBwB9FI1FFsNJIaTKB/f+Nf6C6JRXGNXD4Au7RzAs6mWD9
	 ud5Iaiyl6r3xz1IxeTZ/dvceFR5qF/xTtEiRK6zrW+uJhfNviqAUgs7VEo0aza0skLhXO
	 nvLK2V5s2lxS0bgwS/jzHF5ttfuY5YdO0MSSLhem/OujhDG8bBW37lv3YJvSNvYYzgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W2j5utRd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5638606A334
	for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 09:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5638606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W2j5utRd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so31159355e9.0
        for <linux-mmc@vger.kernel.org>; Mon, 21 Dec 2026 01:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1797845956; x=1798450756; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ir/M60eV9d+lD56IKpYagIYDR9QZqCN5P8st4G5ooWQ=;
        b=W2j5utRdq+Jllz3qGknkzCyb0son6y69h3br/sDpQbLytt1S+PEMyRa0E1ptsvvlLK
         XpDtqy0yIKn9VHaZiLVFAFXuobR+cy6/my20glAPXiTZP5x8piCmw1qFhmFFUZUEpaAJ
         m+mRH7rz7O/y9nSkLC1B5Lgrd+/U7TspxZiem+gecHWKUaG1BTcm+1MjFlfps3O1WdRB
         1bJRVQ+X5JkgiP1CuonaXmM2QKxRiFYJi634Z7lTf9YzqYWChCXtJPEUvR2RUULgbrox
         PhOBvVaDPt7+VJxj+AGgGDgtOpnxOYlP+p0pqXqhpbkzf1IU9fCfCxHxIWLk8lY4LaWv
         HfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845956; x=1798450756;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ir/M60eV9d+lD56IKpYagIYDR9QZqCN5P8st4G5ooWQ=;
        b=12A9eBg3Uak1RuAWVH2jirWVplwUZz8KBmryBuNB35Rq613yMR4svI586nibecWxEI
         NOJ9sBJO6nxY1FgBX0CcGc+VbAh5tpBtGMTVmzgyn3YN3DqOA8nZNihU3wIJVfkT7/TT
         j7JkTj3fXlpNgELzHsTdF3QMoSH440husUoaMT4OUUw9hGSBW09o5LuiHzer+21yxJru
         xJ/WYkRJGr9IvDdi4QL3CLc3/7/QinMBmnni11Erl1K+1RtQPDi3NX0dsOuNEFbiFfgd
         gIiDcNMv6CtZ72wyLNUhgCBL+XMgWOv9XyX5FKG9K+kIFyJBlUvndfpdea0L0AR4G8y8
         A9aw==
X-Gm-Message-State: AB4q+uHVK8mkj9YBOcjZ9b3Gz60kqQhyHRh1BH1u6kHKLrwQgTc6DIso
	ArI6qiar3uEdpnssvvshG/h5ZUrHsaotQlNuukVaiy16e7IfYLo+DSeiWIfQlfjdMRY=
X-Gm-Gg: AZFdTZdSL3xhNdOcgDOLBk67lPvqaCcDZuePAvWhPgj35KsgN3wOR1XTRS8VZSND/RK
	ym27c2Ve1oAlRmXq/B7FpRJBdiIwCPjnl2/jXpOuXyzjI3awtgCfyjNOIPr9os+EM/NRWP+lrNO
	Do+l/pzBEZXfA2xpUD4QZsthVy67FzZsmQ8VdILPJfJUuaIQn13ks3b+sgdDADLrlH21/COEoXo
	Cd+HbMeSE9ZliDmV138xmQ3KnPJRVYBzu7F88NvTcQjXP374MJo391uPVV5WtbQeX2ZRGdKl9Vq
	/3Vg4mvz6psbqSPhmuODjPerKnalYTuLAOITlcHgsC/LcfVjdZeLgGRxG62F+Evks8MaQ0WnWQe
	7QbipnLUR/GzKFCvWbeTL4SaOMM5CFXz52tHWLjcbXpvppympUgCgMeiemgbtASC2IdMqfaT1hh
	BTwYCKO0tSOQ4oef9HLzxRzHJJx8y/hBPABhsa1bWIhLEQl4MM/mSlOI2R0cfWAtHJdbJqgmi2m
	7LfB/kuGKrQ3941Bn7lLEY/P/0q4rEAViF2p+3sAI97OGrAIo7lKlPrmjNQUd3MnTuWOBltJOI+
	CKMvDlPQOQyyXSZP+TR8+LRMYcoGoiFHrfzovKgYCDAlPS7ZbOgatPAT+Ih0GVa4ftrVjgx5QDD
	tov/9QVq+uG2ohObSkzFlHSl1m5w=
X-Received: by 2002:a05:600c:c16d:b0:4bd:bae4:b9b7 with SMTP id 5b1f17b1804b1-4bdbae4ba3amr61002345e9.3.1797845956140;
        Mon, 21 Dec 2026 01:39:16 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:45ff:bb84:9c40:be15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm208348085e9.0.2026.12.21.01.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:39:15 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 21 Dec 2026 09:39:12 +0000
Subject: [PATCH v2] mmc: sdhci: Use named initializers for acpi_device_id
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
Message-Id: <20261221-acpi-mmc-v2-1-79076526cf2c@thegoodpenguin.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0WNwQ6CMBAFf4Xs2ZK2kiKe+A/DgbYrrIaWtEA0h
 H+3YIzHSebNWyFiIIxwzVYIuFAk7xLIUwamb12HjGxikFwqIbhkrRmJDYNhpda6UoUqrb1A0se
 Ad3odqVvz5TjrB5pp3+9GT3Hy4X18LWL3fln1zy6CCcZ5dS50q62qsJ567Ly3I7puJpcbn89Pa
 LZt+wCuPeq6vQAAAA==
X-Change-ID: 20261102-acpi-mmc-7bbb96467dd8
To: Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>, 
 Hu Ziji <huziji@marvell.com>
Cc: linux-mmc@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797845954; l=3951;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=8epVbGhkVJqBJv9PHmuOZe5V6fz3PGJVLWctSrbDKWg=;
 b=ePoXL9iVTavylIW0zF5iNB/OBDPsE/hwM6Wp+sNb81d8upYvTSLcnxZfXzknb/aMUOsSvZG3K
 bGNCXroHx18Cts3eHO0jX3Of3mBqOnLn9SgGX5zUHTfYzxvNGsKJB5a
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=

The plan is to convert *_device_id::driver_data to have an anonymous
union, like it is currently introduced for PCI and I2C device ID tables
and already converted in ieee1394 and zorro tables. The goal is to
increase type-safety (most of the existing casts are gone),
to improve readability and to make use intent a bit more clear:

```
union {
        kernel_ulong_t driver_data;
        const void *driver_data_ptr;
}
```

But for that to work all lists containing the structs need to use named
initializers first to avoid triggering -Wmissing-braces. So this patch
makes use of the designated initializer for the acpi_device_id fields which
also makes the code more readable and consistent with how lists are
initialized in the rest of the kernel code base. It also drops a trailing
comma from one of the list terminators.

Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
---
Changes in v2:
- Removed cover letter and added the context explicitly in the git message 
itself
- Removed unifying the list terminator across the tables and kept only the 
one that removes a trailing comma as requested
- Link to v1: https://patch.msgid.link/20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk

To: Adrian Hunter <adrian.hunter@intel.com>
To: Ulf Hansson <ulfh@kernel.org>
To: Hu Ziji <huziji@marvell.com>
Cc: linux-mmc@vger.kernel.org
---
 drivers/mmc/host/sdhci-acpi.c    | 30 +++++++++++++++---------------
 drivers/mmc/host/sdhci-xenon.c   |  6 +++---
 drivers/mmc/host/sdhci_f_sdh30.c |  2 +-
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/mmc/host/sdhci-acpi.c b/drivers/mmc/host/sdhci-acpi.c
index 84c7054607fc..e97c33614fd1 100644
--- a/drivers/mmc/host/sdhci-acpi.c
+++ b/drivers/mmc/host/sdhci-acpi.c
@@ -704,21 +704,21 @@ static const struct sdhci_acpi_uid_slot sdhci_acpi_uids[] = {
 };
 
 static const struct acpi_device_id sdhci_acpi_ids[] = {
-	{ "80865ACA" },
-	{ "80865ACC" },
-	{ "80865AD0" },
-	{ "80860F14" },
-	{ "80860F16" },
-	{ "INT33BB"  },
-	{ "INT33C6"  },
-	{ "INT3436"  },
-	{ "INT344D"  },
-	{ "PNP0D40"  },
-	{ "QCOM8051" },
-	{ "QCOM8052" },
-	{ "AMDI0040" },
-	{ "AMDI0041" },
-	{ },
+	{ .id = "80865ACA" },
+	{ .id = "80865ACC" },
+	{ .id = "80865AD0" },
+	{ .id = "80860F14" },
+	{ .id = "80860F16" },
+	{ .id = "INT33BB" },
+	{ .id = "INT33C6" },
+	{ .id = "INT3436" },
+	{ .id = "INT344D" },
+	{ .id = "PNP0D40" },
+	{ .id = "QCOM8051" },
+	{ .id = "QCOM8052" },
+	{ .id = "AMDI0040" },
+	{ .id = "AMDI0041" },
+	{ }
 };
 MODULE_DEVICE_TABLE(acpi, sdhci_acpi_ids);
 
diff --git a/drivers/mmc/host/sdhci-xenon.c b/drivers/mmc/host/sdhci-xenon.c
index 046e8100dd08..c7405d9450e1 100644
--- a/drivers/mmc/host/sdhci-xenon.c
+++ b/drivers/mmc/host/sdhci-xenon.c
@@ -700,9 +700,9 @@ MODULE_DEVICE_TABLE(of, sdhci_xenon_dt_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id sdhci_xenon_acpi_ids[] = {
-	{ .id = "MRVL0002", XENON_AP806},
-	{ .id = "MRVL0003", XENON_AP807},
-	{ .id = "MRVL0004", XENON_CP110},
+	{ .id = "MRVL0002", .driver_data = XENON_AP806 },
+	{ .id = "MRVL0003", .driver_data = XENON_AP807 },
+	{ .id = "MRVL0004", .driver_data = XENON_CP110 },
 	{}
 };
 MODULE_DEVICE_TABLE(acpi, sdhci_xenon_acpi_ids);
diff --git a/drivers/mmc/host/sdhci_f_sdh30.c b/drivers/mmc/host/sdhci_f_sdh30.c
index e9b934e159ad..58d6879b1838 100644
--- a/drivers/mmc/host/sdhci_f_sdh30.c
+++ b/drivers/mmc/host/sdhci_f_sdh30.c
@@ -227,7 +227,7 @@ MODULE_DEVICE_TABLE(of, f_sdh30_dt_ids);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id f_sdh30_acpi_ids[] = {
-	{ "SCX0002" },
+	{ .id = "SCX0002" },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(acpi, f_sdh30_acpi_ids);

---
base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
change-id: 20261102-acpi-mmc-7bbb96467dd8

Best regards,
--  
Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>

