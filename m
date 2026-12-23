Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996211;
	b=rw4PcA0qRkcZNcMKk1K3JJebpx/w0HzPLZk4I1kGq+iCQSsW1j4CEgVZzl6wtcGchcgl
	 N2Hx9tkvFbHwT82sEr2bbpLquWPpb2R3qYuEMhkgHgEyFWuJ94e4x3nJlaXfLjG0KtLUa
	 9+78Sh9vgxlqauEdtCq8E0+9InBTvDuxCYA3Xvk/nh9o/I8x6d4v9Xo2y/nU1XBo/9muh
	 ojFxclXU7h38cclwCXaTCUY3LYAumUBxWhDlGLA71HpQmHOTeMLO/+PuRcXMTZzgSEiqa
	 8yZ+jNPMRUbmkHV3HvUKE+V31GyOp5SLGvgROfI/5dYVhTPDWnRT/g1KdAsF7cYe5Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
	b=zLXZfJqPsAUrpC7EEbYZp4E5ql8T5f71Nnp03Ghgxg6DhZf+FlztG2vm5NhRay48GeO8
	 mpYm8joxROajgMmzEwVoZ5gywHzzHpNkzl5mAWYcyQJWQqNNL7YPLn3z1oZ0wChneXs/H
	 zv0HSw2eUQsrcVh88Se8IUIiZTF6vYIIUWzDEMoK2ALChDK7q4nO3AerdoX1LjD8PF6DR
	 F7BQyNnzYodsu3PjVLT+p5x1KwawAQ/S+OGOKTR8SJ5ZR8wTsXwSaOeHiLvL7NBcbuKSr
	 0Ts/IPkM7yveDTxcV167+tUi3wTWXd4Mw7ap2hyWELkOiWhsocVCuy1KoeXvHD2aAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba6y31kU;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A6B606A31A
	for <linux-mmc@vger.kernel.org>; Wed, 23 Dec 2026 03:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ba6y31kU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so8274115e9.2
        for <linux-mmc@vger.kernel.org>; Tue, 22 Dec 2026 19:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996210; x=1798601010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=ba6y31kUtkr952Som09dundGSUXLYQp9CG5x7f7UD3FdtbHp0siWQRnDIxMfNH71uE
         /z8d3Jo6tFhCoWp8G8CS6m38Hx5+4uDtK6Me2vj3J4F3C+Q3a4tX4oV4b1m/YRa7DSB/
         JGkwjOeHzmtS7E2Q0l2rGY1jFCW0cuMmZlxcPEdtVux+FpEXS01SS2nMy12jCKalbejb
         UFHct0o84Kqj6ouRCxfWl363Xr5Da+WzLKiotHgVQ0CxXi7W7B1ApsB922SzWqQYBA4C
         6hjO//b/3JdTIWVTW8fGcEYk+/2tIG9WSyk4WX3onBxU7EtZ+PJZ3CSPTc6kq7HDAEXx
         FrkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996210; x=1798601010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=J3Iap1zf+6uW0hYCkoPLr7wlnQ9C7ZJwz/cF0FM4O9y1ntM5KqU6KJUz6jdcd3xMCt
         ddyyUieDuBrK6kpJcmHHB5QXyHnUTpSQYOE6V44ZRKiAEHdSFvjdHAiOI4sWvd7v/wHP
         qLLX82WoVs0j/MLUHYM48TqG0T52Y331Mj0np7zAZ5t1P4Amr5I7w1g3uHDEnP1loKfE
         KP/Ah6ciuCYcE6ATJ0rCya8tI0fnKGtaAGQt0RCY/cKv77/RZOZJPVKO/gYXuOjrrWEg
         S2ED/5NfO3/mpLbB7koHWFdQxtaIl+zKQ6GOMw12syqMtttbQwk58ZEuwFtyE0mGKRe2
         TGQQ==
X-Forwarded-Encrypted: i=1; AL+hErGaVF6mPlh7osFKnE+sfc4PL9xn+gjm4R8N8Bp/SdWmtNHpFqJ0D4dsN4UKcvOeQ1Id651EU1dJcgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXDXTfR5kzG9GwMI0ANKPrGQptKQI2o3hJIthZ7uF8omXgYqvF
	26Sh8IJTy04IEXlKmqleZSCe/II3+p23bP2+22diyIVsm0O23Bgayq6P
X-Gm-Gg: AZFdTZdmxUis1prL+WMMpTd9f8RsNMYvl3+8HyFsoteHMZZpCPHgY0jHoDJed/rq+Wy
	LfG/oK6FJpjFZw5HzvBfpW7QLl462ArxNwR+Yky9o/zVB5sRLuox9foOOBAAS9t/qWzKhXsOQfR
	kjSH2EvypqKXIh6SuJJyEm2NCrxk+AG4JZPwva5BiEgEK3A+AHF7X9YX7DsLQSzvtQ31RShQj8u
	V6oG+WW1CgzgoizpVLTzSyhG6k58oIujZIR1vdu6TX/FpbYIfaGmLSr88cALIYP+hXszrt/Bql/
	MUdI6BW4OI2NC1gbVEcyleNEBaokyLhyDhgGOc5GNmhsla5AcQi0yM6UeArffQ74NrtmdbByrb4
	6iAOCIf/0GPXj4hwvrzjo9ZbgoIgmUrT/1EzBRGUZd7bI1jd/JI+nCa6/+bkXXGVYB7oew3tDkn
	HFp745kFPPnfYr9y4SluBbgNPeLR/m0EFpK0jtpl4Zctly7iJiSM43yV+wnRrTF+HbIx0VMtRag
	eWqwcTULArzYOMXqi2YaPC4HYheV4Aaa0euu+E8Tk3z6sw696oXQBDWzZwN7knGCwSggET+NkHR
	DcVrX61CeG3bjfh0w0PZVxqNMHH5zdseIRQFojlhTURhX/LwQuQ9MClZ9mnz
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr44733165e9.11.1797996209610;
        Tue, 22 Dec 2026 19:23:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:28 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 0/2] mmc: meson-mx-sdio: Fix timeout races and thread IRQs
Date: Wed, 23 Dec 2026 11:23:05 +0800
Message-ID: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The first patch fixes races between command completion and the
timeout callback. It gives one path ownership of the command and
arms the timer before the IRQ path can take the command.

The second patch moves command IRQ handling into the IRQ thread.
This lets the driver keep its existing locks on PREEMPT_RT.

Both commits were built for ARM Meson with W=1, with PREEMPT_RT
enabled and disabled. A userspace harness with mocked register and
timer operations checked IRQ-first and timeout-first completion,
response reads, and command chaining. There was no hardware testing.

Changes in v3:
- Split the timeout fix and the IRQ handler change as suggested by
  Sebastian.
- Run the primary handler's work in the IRQ thread and drop the raw
  locking changes from v2.

Changes in v2:
- Explain why v1 kept two handlers. No code changes.

v2: https://lore.kernel.org/all/20261213123222.218791-1-shanshanzhang711@gmail.com/
Discussion: https://lore.kernel.org/all/20261218072923.kODyqLs7@linutronix.de/

ShanShanZhang (2):
  mmc: meson-mx-sdio: Serialize IRQ and timeout completion
  mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread

 drivers/mmc/host/meson-mx-sdio.c | 95 ++++++++++++++------------------
 1 file changed, 40 insertions(+), 55 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0

