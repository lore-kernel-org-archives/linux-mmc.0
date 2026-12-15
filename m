Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374445;
	b=kK+6eqkpGcxVMJUvep4/0d9OS/uhiQ/v6WsRxDcc/qZeDxvv1xOtK7ZtIdplk+UGuJeM
	 KtGVwW+hW99jr3xXj53z5/7pN4SPbwaMjzY9+bQ3BsaCFcATHgOhIv2YIGBK/Ev09LxpH
	 M4Xm46eEOLyRpgFCa3ZkhiYb7tBH62+RTHWqi1m8IRff9hgqjngFmjbbyMudh5zDI0k8A
	 R9ii6DLbwytddWOJGAzNjylloeW7GCUl+iRsVBvwJRs8aDMDWrodft0pocrs7mOc5d7iK
	 BpvEGWfWPUBWCdf8YYrfNM10OSlEg0frNS0+lJTJt+ywGP6zt/0Jnb/Kheok/jJAdgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
	b=s5b8wLKrlAS1NfKbbYLUPo34jA/uf2/sxMWqFGArPmJ2Lr/8Pf58Tk7yhoZyX7oNbRa1
	 EiIq/CxUkoGK8H50H6zdxknWJQqsncs1xOFXz8Q82oxNabWRDq0OeCUu7Z9w7NCS6eif+
	 FUpc7uRLuCy08QMan2pI8XQ0A2PFoOIXYiepAdf8G1ipPgSJEGpOH7TIDpSFWEwSfdwKB
	 NMklbhxhezu+f5Z++fiv2jaZ4NHekpou2iFGWwTKdQe3prctBxjgQt6EGnp/zCHVM1d9Q
	 FFKRvCv49I+1Y4EZ6M7UggQ4LvzvI8wOZDjhY6WQLW7/NfzmI5YwFIZKyOC14xL1rVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC85606A33B
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC85606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so960751f8f.3
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374444; x=1797979244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
        b=Ty77rVYmL5gRFWZIOFd4pIBdQtX/FKhN005yXofN8MIwHuEUVfEj3xF+gqjfDOaoDf
         znjHnZtaSu7M4wvM+QDBHVRuWD1+NQuKW5SUIdLbEzqqIQJ10bM1hGaOQpDLDmH9Sygy
         Z1EE3PxSk2Ki5GIB/yjIxLsBC/ldz60Yr3GsiIS/IaoRlClOP25q0+kpBqI6ZNtUqJcD
         yAHOxowiQFUyJJAssaN26zYkB9Grx2ekO0t6OrjadrZufETb87uh6DYlIxnAri+uCTOO
         WrnsEcsrpsWKWopbl/qIJCBhVmd9tT3EGkdUQ4Sgw1IgIsqiosmGufdOGkslAt5bqzyw
         lP1A==
X-Forwarded-Encrypted: i=1; AL+hErG29qXXfjAq5Z+q64ig9aeNXIbP/we3ktdbRvJ0ycRb9un9lkqgPi+FaCKlXoPQNQiFNjKBJUApAKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgQAcN20IYhHwxCRQg9sbQM6EdE8R+zDiUu1Yjt7lssU799K6f
	opCSKOZ8af0LNmUhCTVvgdLuWdAbG1TYAHl4Z+eiwZ09vCFmTNx7LN+O
X-Gm-Gg: AZFdTZdnP1dGCH3M9yJ338r4TCyQhCSfCnkgEAyCs4jSXQK9FMmflx3YyyxdUZJaQqi
	iwkEKsrs18hOHXLU428iBPRvSj5AhLUGSwUCuJol1HArBA0rXVsn3Y+P8EDHeZ3P2VdkXqBEqFl
	w3dmQGuG4TtlaNEHXx/9UGQg0LP0zjykbaILTzZwQBva/KSDNW9H1zY5sgOeEe9TItkhvWjqYgX
	9/cleos2pX6bT8d3UafQjScsjB+7n8M63oYzlTEDUDcdRzOUlHo6WG3pghIsYqiDfNr4VSzqNVX
	b9cRzIAI2p2gIlmHKzyLaOkBD+2AnZKNSmB415FP4E/v3uqcrhwsiVHLRSN1jGjdOsYfl8JgRri
	D/ZRMzuG+KMmiGBIbqwMdADLFZXpjzVavrpQe8cksh3IB4GvYio436UEVqy/mjHd4I90dC6b0uV
	WqUB7QFqKGklpzz0ctyY5YDnugWr20wY4OKLXNCQJU9xPPPFs67MnsbV5T2BoQjzNNxWzpq59u1
	1gG2hyzG+7yxT058uvyFsLeVhmBpDvPLrfqrNBKv53kpZUmckwPrYuB04dfABacl30JDi7VuWAs
	3w840k5J+884JadzXB42O6kwN29oG31J1h1Bio3E+0xiS3SeJOsrhH81NQZdf0IQWBJHRJZqIdI
	Q1G2Zz3GfFDbXEwJ/1aRwOEoA
X-Received: by 2002:a5d:5947:0:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4ea58d33295mr1010919f8f.2.1797374443694;
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 5/5] arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
Date: Tue, 15 Dec 2026 22:40:31 +0000
Message-ID: <20261215224031.292008-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The eMMC is an HS400 part with its data strobe wired to the SoC, but
the node only allows HS200.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 124692c6914c..27cb34cf1262 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -462,6 +462,7 @@ &sd_emmc_c {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	max-frequency = <200000000>;
 	disable-wp;
 	non-removable;
-- 
2.56.1

