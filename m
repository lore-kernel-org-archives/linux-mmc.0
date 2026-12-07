Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654819;
	b=xGcI9DlCQUlLfuTcNFZnkK5s/WI0D364YZ+4GXvX83WwtTPb9Yd2i6d7jIT6kSknWaln
	 Rikf7i65WR2HgZ7b/kbdOY6OXGPyiZLw9+iP4dRhnvsKKuSb5Ww416lZK+iGDgIefjI0U
	 5fmmDglfgDaDsAmDlf2aycooFjWV8wYgCdfOWIsmDqi4KGhbtswUQ4XRmIsUC3bVlI/3I
	 1T2sbfQ7duaqhm9Z4aDDcht61IMk/222fTCWog1V5HfkGHEb/6rOUyYFbvh40ttNoqoRJ
	 cb3NSkSKmQQnR8y564NoXcrO3bHpW4dWDnSpxu/+ZpwphCvR3qMQ33DTi1zPTZjl8sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=2lTZ3/POnBfDlxant0A/DxeTGe7YDKpsBdQEN1TT8tI=;
	b=dKHDIzJJfGJuMDmgNS4fdzfbAvorl9HGZAlxcpuLQR2vh18930RJMWFuAOPSPVkReYVN
	 gHjas5UCQUCNewNPF6ZF7IiGNfX3swaVRAaI+Qe2aJs+XE4evupSTfda9RnGsVL962Rnt
	 PDO1/ERQjgmgdluLX/kWPP/herxmiYBzcwSasmm2Zxq5dpNqQouzffMixFk65sSXA7PHq
	 o9Y/lberfLsKZadDNed0nmyYCFhZ3mBCanj+W/eRZL2RrTdct2FpIQ+DXSXPKC0sLHGLb
	 RvI9MxX30DwmyZZyCbDsmhMP3Z3FU/RwjQUs2Dy9ifEXiyTRmAdph76cVSJFbPRJ9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TEXCYqdE;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB26E606A332
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB26E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TEXCYqdE
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so2806666f8f.1
        for <linux-mmc@vger.kernel.org>; Mon, 07 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796654817; x=1797259617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2lTZ3/POnBfDlxant0A/DxeTGe7YDKpsBdQEN1TT8tI=;
        b=TEXCYqdEK7CiFzi6uVp0ERUj1+O1aWo5bEm3m7Jf3BERm2xfnG3SpXQnmoRRxPlxRI
         9TcWmJ1P9UtibN+XU7zRwV/CDQrRjVyD67bOi86tE/9Ung4k/9U+gv/VNkjLDmJ18keg
         vuBLOgWYsl4LAVm2wvvloadqVtZaSuKpZ8nsHLDRRtBqkeXwk+2EyrDfoRwYkitsH9q2
         dMaGw2tHeDr7tBmYtnRaWt8GoF6nco5f1rMCgTUsD/71wDOBQ/SSNJwZZwpJKcXLabWd
         q4OOOdcfXgCZpW7tFWsQ4CGON9dKCEc5kjXrvelAOnAVr6hFudSKjZ41W2W1eoyKBM97
         UaBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654817; x=1797259617;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2lTZ3/POnBfDlxant0A/DxeTGe7YDKpsBdQEN1TT8tI=;
        b=ALgqRWdPxe7plGI9mlf27SvyRRnU30BbicU8GnudNt5lIrbG6993nxZ2NKPBTcZLzR
         /ue7tOh2Oo+HkPbYZYFbsIv3rWDufwbeX8gCb8L61i4bxhbIhERBrsu7KMKDWSNyfGxs
         MHuhfFQGPQnrMDSlDKgB0LSJHfiPwzhTYmnEXAsyz2ooCGW6a9Bzq82XFmh/bM7RC4uK
         vcgpC4hqBR9SYagMhWllIgydwp3lY+qAo59XDYyjvcY5D10c1jI9UaIMXSkDDjCbxVgv
         ryEFcHXj4lavW1ZS0va+vHIJUCZZmvfjBP1wkk9uTrtHnisaGeB3LfBigBLZrr5zZj0V
         cL5A==
X-Gm-Message-State: AB4q+uFdsuVL/PA+MtExRL4Jo01golD1retCgy2Tw/le0EwkLedqAg1N
	x+UctESCtZOCsXTOklIDCjFHYPblmc/fEADzQbmW9765tC3DRAZn6+cBIhtlw5CjLMw=
X-Gm-Gg: AZFdTZc8deI1GWSkLlhgzbm0OWjGsU3TQNOR02rzjo5WD6LUezPVVkTL/WnoNhRC2DE
	Q7RYpk8/OxbPD3f97qVT3/7pSITPlGg6qqPrv9ceJ8MdLjP8abC66HYi3JRYLWZZdIPtVQQl8HU
	BVqINHBj3YjIXxbDubBX9h39CDWddrVcyGxgYGvYlhBfVI5XYzRJ7ckz88rqM9FXIIMCBxlsJgx
	Uc6Ov6gcJgFfNNP9uNv/Gpr1hZy7UqHhNdzcpbHKbDIBt3nNAqerOkqUXBTPYRHhe0CjJoHpmJZ
	YAC26R6k/d3Gn3F6ykfJdbM5y1/LdhoHfv7fcva4Hyhyh9LuiyRHdRfaMMM17vUQ1T9I7LICARa
	dHlvK756WqeQTLYbqP0dvUpFYhehR7a+4Xdq8JyBn81XuAEZj9U3XW9zza/1NRtVPWk6Z0vTLHZ
	93DLE4cSzRtfgxNpG2nxf7eIDnrqbOwqndIZ5we8H++I4Y0Ozi5ZNcQsh3rgxP692AN66XzLrqh
	D/vgolMesa7j7dT9NkcGedcCIF/z1l63O9j/rTbT56E2m4kiE3ZkKWn+OHYtRZT/K3erZTbU6eR
	NBj7hPSfpbYeMCgLb8hI1caFOIrGCSIExS0qFBHU+prYw/ZAEqkvuDO5aqVXIVJOwPQRosfP8kQ
	X9dvdgSBY5NKoYcCBwry64w==
X-Received: by 2002:a5d:584c:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4d1e974e5b4mr21056319f8f.26.1796654816929;
        Mon, 07 Dec 2026 06:46:56 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17426825csm23244805f8f.46.2026.12.07.06.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:46:56 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc@vger.kernel.org
Subject: [PATCH] mmc: Don't include <linux/mod_devicetable.h> in <linux/mmc/card.h>
Date: Mon,  7 Dec 2026 15:46:50 +0100
Message-ID: <20261207144650.711569-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2436; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=3+oZc9t4yEhMLgefvc8frO5dRN5jqoKNSqfsmCGBBsY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFsbb+/yPW8g30Xry8y8SeqXZBB4kVqF68Ijph NQk2c4FkGaJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbG2wAKCRCPgPtYfRL+ Too7B/9EEnzygi3YM1bhtTzWLfhgb+WaqcVK1kbQqHkvUeBqrc3P93umWMT550JxrnBSboaGaG4 KIDPfYZn7HMLI8wqbpZDd+7NXvToiNKxjvAJVNqNi1mIF0dUGo3OJHuGgfMlWofWb0caJyT5sNl 9Z6ZTBzUhWE+qPDRrgTzxnLexZMi7tzdXbquOB9BsKkjvF3R/FhWWDxV6ZG/zf9dJEwXHUQd5CU MWWRlUTFMmU5PlMEtih1nAZkJOGImwDeNUeu0VsIv8OwK5agI4cuXY0ufbX50gCmq3JF9hRO6oU fkqWEOx7aw5RpUxJ80vbhMys1f0tIuh/goAbqve3GwGgV0tX
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable

The consumers of <linux/mmc/card.h> don't need all the structures
provided by <linux/mod_devicetable.h> but only a handful:

$ git grep -Eho "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" include/linux/mmc/card.h $(git grep -l m=
mc/card.h) $(git grep -l mmc/host.h) | sort | uniq -c
      3 acpi_device_id
      2 amba_id
      2 cpu_feature
      4 dmi_system_id
     75 of_device_id
     10 pci_device_id
      1 pcmcia_device_id
      6 platform_device_id
      2 pnp_device_id
     43 sdio_device_id
      1 spi_device_id
      2 usb_device_id

acpi_device_id and of_devcie_id are already provided by
<linux/device.h>, to continue providing sdio_device_id
<linux/device-id/sdio.h is included. The remaining users get the
respective definitions via other includes such that
<linux/mod_devicetable.h> can be dropped.

The change passed a build test for aarm64, loongarch, m68k, mips,
parisc, riscv, s390, sparc and x86_64 using allmodconfig.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
 include/linux/mmc/card.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mmc/card.h b/include/linux/mmc/card.h
index 9dc4750296af..aa69a99bf0f8 100644
--- a/include/linux/mmc/card.h
+++ b/include/linux/mmc/card.h
@@ -8,7 +8,7 @@
 #define LINUX_MMC_CARD_H
=20
 #include <linux/device.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/sdio.h>
=20
 struct mmc_cid {
 	unsigned int		manfid;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
--=20
2.56.0.rc1

