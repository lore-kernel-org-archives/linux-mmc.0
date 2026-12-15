Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374440;
	b=0CwAxfemuN2lG8/VhT7WlWCuiPGF53EaN+mSjgoY8QAhZSpR+yflYWSKvJkTFL2ZVifM
	 D/zbkV9vddM7T+R/ZhYnWHbqiiOcXagy59mIpZENsb9EgCvdJQr61Jidu5EKjMASlzluz
	 MONRZDHy5W/G0KzrIirzMJq9wF4fGWXv0xOUMBpEUnFjZQ2S+WUfK1mW2jWHLkvkMKwiw
	 kwy5U9M4Y32VTs4bIRRHp23F7aLfL4QeFYP/H4ZRWgbW58GauFKtZZSdSIWKeIpsFeOAp
	 7Yb7ICysgOy77ciPfP0IVwnlKNn9bLFMLF/nDlEyrYKJnzeRFAvUN2pM7cQVNflSdSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374440;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
	b=hdmTDtDiXlGsTFd4PiMazNp0uW3E/ErXmUBiKxrcUSWQ3NGGlfBIFKzV+5RpNNxgTuUq
	 l51FY0RpFFfhVZe6XpQ+kVGvEvJWUvRtJvBTKHHnni8NpZkyTHFQY8V63Nsze9BuMFOCt
	 IiTxzCGoIJfMZ0ArhIAiFLZNoj8sfuqc4SyH9DcMisPM59cudDBOM2E9BU01gAtxTG2Pc
	 9aRKjo2Dh3yg85Z3gMelea3ji8gj2fpJj/Qc8QRsAMTZ3WGUP+FePpjtwmc8cvvJLkKfD
	 4LKhLsh4msQN2TMx3zXqldj/n635yvPyuZ1CdAJRuQNxSz8u/ZUwe5tpA7piMyLp+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EE5606A321
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 22:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EE5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so864253f8f.2
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 14:40:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
        b=QiXqbeS5WIRFPxhi2eJkLMpRn+XpJ+9I4TnRDwfIT3zYHWAzKGtNNs0//opEfkf6z9
         N6XhmZMLCDSOVbupJg0DtmuCwiQPGR3GQNWLwhLNnmkYE4nCKPUW3m3b7J2CnQ/slo1M
         077p8iF917XcQBCzprI1CWJ+ioCyhvqFBDmks59IyrxLYkANRerh7MJrwG/h2W4LcACj
         SLoMogvXA35SB1+HSTyZ9N8iaFQE+Q50Jn1CCFwb4jVoMNtZs2kXDAsnfGXw2WZV6WdU
         0Pj30joso7b945gJ4NoZo+ElCrBbxdkgMoyC8wUK/YUKlTaKBL+MTXgxBlnpq6VzPOJk
         xh0g==
X-Forwarded-Encrypted: i=1; AL+hErGZB3/ng2NtvZCB7+M61+ZjnNsOBcEjnou7m5CUPVTY7LOKbY8ePSpO/qGx77lw0Se4mHRmSPjG/1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRuxx0MnJ2yBqWWusHyVAfqPU6/pvmE7XqFmmhCeAAkv2Jr9qx
	K4getLpaFv9gh2K33s1eZRyz6+Dv4u273tP0DDizczdJGTTBy3iXzgwf
X-Gm-Gg: AZFdTZdacYVR6whXSLZv/y9FMYez45uHoU8mU6t3rHed8kFiV37JRjAsdC04I8UoGDk
	ych7gMmZouMKkx16MxPCB73RDWq6o4r19I9BnBjOzxdbwdSiKiSSQo6kDmlXPzYytsDCcTmNM3b
	famQ1UiClZzxZ+xCgIWVEFzX43kyhvqMqSu2r8DYDEZuoRFN7ZK0q+LBdpQ9MGPUE+xAmB5JIYb
	MWpTd8hkIY6HiQfayPXSDr0JiwaK2mfzAKslxTMZAl9DIwofSoDLeONE2pd2Iem+T4hPA9Cxyaw
	EQBsMQu8c5jJsRoTmcBKO5cE2KHAz6i1cfM2xukulfR+FC2xL5fZ6RtnzoNpWawSUzOX4QNfDYL
	8wO1UEm1PTWJgl3LglF1SQhrmqEeGL1ndOek0h2mf4mjGoum2XE2S3GHop97DNEcA0IFFzP8M+4
	HbXgXwSexhGw4hqX9nrvDz96K+KmiX611RvMWS+AuEBL318vBk9jedjbY593HB+K05tU7ZtPF5n
	qJDZK5TjXKGP0AAsAq5FIB1/L7u4vALHLq05NnWbqTOk4nf3/nYoo3+oBf4kWiB4g6eTNE6+2uC
	snfLC6xfV0svJBLpQJkuelqRYERPhu+Ndzrx+i99CgX8squD+rLoYB2QnStYBhWgxMr1dv7GW+b
	Y/7+48KY3u2Aj1/hE0/e9L26a
X-Received: by 2002:a05:6000:41d3:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4ea801f2845mr566282f8f.57.1797374437927;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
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
Subject: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
Date: Tue, 15 Dec 2026 22:40:27 +0000
Message-ID: <20261215224031.292008-2-tanure@linux.com>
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

The eMMC reset pin is wired to GPIOB_9 through a 0 ohm resistor, but
the device tree does not mention it, so Linux never resets the chip. It
takes the card in whatever state the bootloader or the previous kernel
left it in, which is what a warm reboot or a crashed kernel hands over.

Every other Amlogic board with an eMMC describes this line through
mmc-pwrseq-emmc, which pulses it before the card is initialised. Do the
same here.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..124692c6914c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -53,6 +53,11 @@ dc_in: regulator-dc-in {
 		regulator-always-on;
 	};
 
+	emmc_pwrseq: emmc-pwrseq {
+		compatible = "mmc-pwrseq-emmc";
+		reset-gpios = <&gpio GPIOB_9 GPIO_ACTIVE_LOW>;
+	};
+
 	pwm-leds {
 		compatible = "pwm-leds";
 
@@ -463,6 +468,7 @@ &sd_emmc_c {
 	no-sdio;
 	no-sd;
 
+	mmc-pwrseq = <&emmc_pwrseq>;
 	power-domains = <&pwrc PWRC_T7_EMMC_ID>;
 
 	vmmc-supply = <&vddio_3v3>;
-- 
2.56.1

