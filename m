Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559108;
	b=Te4Qy8OoUWPKrKsHclQiWsNg8Z6QwfDZIJVk8cyOkdY1TyrDYSWB/FpA52TXygE21z+N
	 fvsXNGM8bJhuQ3bV24w4z0buxTECmPbueg7LU/KViLhmbFzm1I1CbNkDXVtZ8QHtOtlfR
	 zS0eBReQnaV18fUW2B2kRG4AVYtbcZLn3ZzyyS42l2AbATM9nhWK1nTlPS9FiRhvxjzaa
	 E0xiQ3U0lfonmDwYcoBEbqGtFEZ3RegMGA3NefhLIvMjStpOn5YCG6yfxOKCsoaSh+c23
	 TkKRLVYDxI4vtshf96bMrFzv0bBq22qWG7hzxsdqchsCf0KleYg61osf27XsypoVLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
	b=ChMpEjuvmuwAOATKj/X3jXNqtla0ONw2hxWU0Kq4UUd364AEJone3MTh+SZQIcXBNAau
	 iWBb8/QzSgkQY19HrNNEuZD5cMnE5cacTSfQbSGff+QQk/EDfRC97HFDnKNr4XlYzMZ3m
	 C4Y9HgN+DUQ4opHjT1qwpuG5p+SP+2m+Lxr6pgbgakKJ/g1ngnbGRkL1h+3kLkyE3ZEJ/
	 qMgfqJN934fgnNSR0Hm8UniyoXLM8omEfTCcxoBvIUMogbEijmDJHYQeP5lHutHBAXWmB
	 6tgvqO2rW8QkVtYQz3N6tvd7+51AXv9CE6jxeH90OrxvQhXFYnk4Y4bMRzcxuEam8Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyvjaC8c;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA53A606A6BF
	for <linux-mmc@vger.kernel.org>; Fri, 18 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA53A606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyvjaC8c
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b067cc4bdso189999585a.0
        for <linux-mmc@vger.kernel.org>; Thu, 17 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559106; x=1798163906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=cyvjaC8cIp41tsKLgKLs2kJun94uihpYVo2/U/XMmDRXog9tTa6tX0DUb6Hp8+Z2BC
         Oi/2JIJzPQT1Iiebh5Y0i4UZoBiTVkXCv8AUH5I/Y5VBK1zRtThk6X3qQkYuyifWgbuu
         qQM6x8fD4eN/oL63fgblnBxZQSQOnN28n91mA52K6jdhN4xYgQ5dIkXxkXa9iZ6iw37Z
         3zPPY4D2q3DscfbqKnEsGksoU3dR9QRSJP1xTOyp9MPsgc1hfDgv2aWe05+TYgWC1GoZ
         8GJaxiOlYsmWg+5bNIijyM4VEzv1HcAbG9bwVWnzLVqmGYCiTDWJi0YnLeA3SOj31RAg
         osPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559106; x=1798163906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=s0Xkq7/DZwK+kWISm8ZaD5/GOKqIChe365CiAwDVmcPTa5nc/D8d9zf4rc78ecb2mr
         znbw2HT1LWKm4VyZrjuHHwxPdJHRus6dvRriEECMY6MG97LR/pi/HDqqpTx4oor4BLqd
         mp4NNqoytW6nWVj82DjuGmzep50xVzq3aMAj02Y3p+6pnHKlgpzpPqMFShL/ELA4KcDU
         kWhwZMHQqPl2Bb17+QAqiG6jbxTSJh01+Atjq7RBNXJ7WvfHx5Dmwwk/QdwJOqEh44GE
         6QfWzPxPfDFaaz/qHb1+77bgStoS4OIUqcOy906FlmA9G0qrYJBrb7vhPhxUcJKzv3DP
         NuzA==
X-Forwarded-Encrypted: i=1; AL+hErEGIftWr3FxxPYll3KoQtOjlfWtMCms1bsKWyzlqIwpfIS5x9SiLjToGmu9Ke36g9AQHp69OYca6lg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBUU3lslLTX/DPIPzwp93u7UZ6kKgTT25Gdl95yKnld/prDns+
	h6C3UYBNBO9KZuovdUJWXUvG0NPwdIyE0SxIhZDR7WBF8z0qHMyw8duc
X-Gm-Gg: AZFdTZcxFP3dZZPI44Sth2SPIbuz8LLiL08+KcSSTTvSED2rP65sAJAPwwghOBHhrAN
	2BsW6SU/acTHs0wl2kFvHkKhh0yfLuk9lUhhrUWUcGhzElcEuE7H/2aFo9o9h+9HWpT2WqvSEbu
	1uGbyE8eBb6IXgAPVAZOT0nwFoUd9P1vZCxzGL/QnavHV3ryKXLx9kBkGmIhJgdGuhtMtjiTTbA
	7/Rto2ppkWzFJsPHIkqsFznnSMiEgum3qfbEG03vuRXiYbAu/04H4u8t8X/iuhxki8tYIY0y5dF
	85fbmJoGFMDQMB1nvYr7HzJClrYPvQfat7jbyNrlu2glDvxbOuXASAIqk2pew6W0KuW8GvnpOcp
	PadTn4ktQVdSo2v4UIITsivBwvjFj/zIbctP/OvAMBjXnspg8GlWY7m4lzlG0Dw98zW21ZPEmB5
	sYxPGdKRgK2lME3/QltGFMrKklIA288arx8jN4mTjQpdXZ8grW0qd2rkRTDEJ+lDRK24qFBDm9f
	DE8OLogDzYO4YQtfrAUbPPnJ+4rl0CPuu5rlabXo2sjvqoswKHaKkC6wz6cz6ZXcAxkhSxlFu/g
	chrbL/dDDoH4zQqHOB1KAZEjX82hOAmJ3bEs6D5IfUBDtn+TE1/nfX4ld8cq
X-Received: by 2002:a05:620a:28ce:b0:93c:7040:bf7b with SMTP id af79cd13be357-94f0f3280f8mr729531985a.9.1797559105571;
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm555271985a.23.2026.12.17.17.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	jbrunet@baylibre.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Fri, 18 Dec 2026 09:58:17 +0800
Message-ID: <20261218015817.473074-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com> <20261213123222.218791-1-shanshanzhang711@gmail.com> <20261216095906.F5Gj0r-y@linutronix.de>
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

Hi Sebastian,

> Would you mind merging the two irq handler as previously?

Yes, I've merged them locally and dropped both raw lock changes.

While doing that, I noticed a possible race in the existing driver.
The IRQ thread saves host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request while the IRQ thread waits. The thread then goes on to use
the saved cmd pointer.

I changed both paths to take and clear host->cmd under irq_lock.
Only the one that gets the command handles it. I also arm the timer
before releasing irq_lock so a fast completion can't cancel the
timer before it's armed.

I'm planning to send the timeout fix first and the IRQ handler
merge as a second patch. Does that split make sense to you?

Thanks,
ShanShanZhang
