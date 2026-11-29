Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950956;
	b=oaTFkjBna1w5b29XttAh5r03Y+60YhJNtwuwlnqwacjwbKltYevRVIfJwPoHPlTeqLkp
	 1e0CUx9HJ5fSgktGR7okVnB5n7XIySF1MfqIMathLS9pF9y3WMQKa4k+sm2OYAIaSrbJf
	 nemkrOvnPqQjbl1WgRlaMip599s+WQEFKDAGkrbSyHRkfba83sV0UxQ+rRTeQF/pb9vRV
	 ZodDg3HyB8pngGxQnlyHfkyhfoZNQBnwUlPmIzdeQazI0gT8KWBK8qwWdnpw3fHVrfFZc
	 jH7BXdJroeco1Aqm5mdMuE2gUwM4kGMmIt8zwMGKLcNwMOwpQeNHnFA7DFaXWxXGobw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=bc0gQ/CJ4EwMgFg+fzuNx4MWFBEUnFT3YKfo8R31DjA=;
	b=Y0iLPhFX3yBkPeqEc/hD8ClK9oMwjggRikQJbtn69bFPSru1WnabGkBGO5qze4RYmDoA
	 kG5KO5UHRTCatJiNlZgKxlS01RGq6AZIXtAFNpo30JHvM4sJifBNLuokP2OOo+/H1letl
	 T2lENPhqWGrX23P4oqG8HJRVQ3eYXqpVTmYIUyabqJNykyx3KcXKTv2pScFPE62uzezNg
	 bfE1gI0SX7GH+2qe5Wilydt5VFurwBetQLKhFFQbiYQGBH7gdsrzTJawqpE0PM44e1eOp
	 BE9VARX/CIRMGERZYuWyTMxUcFC4q1Q9wBs0Muir0IUcuRDrLm76BolXtaJmh3KGNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=M6BVKoYW;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11EE606A31C;
	Sun, 29 Nov 2026 11:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=M6BVKoYW
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jcl2C6lW6z8XrrJ;
	Sun, 29 Nov 2026 19:15:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1795950947;
	bh=bc0gQ/CJ4EwMgFg+fzuNx4MWFBEUnFT3YKfo8R31DjA=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=M6BVKoYW1zZ73kr/0Px1vTR1fMJ0EW7t1vCifVKd0Bd77pXTFqSK5O4cfT6QxlcrQ
	 zeTIlqm4tq7mKyO0Dfzw1vV0svns0p2t6TlxY15aSZRO278Do2j3Nc+s/LC51XuKfa
	 CEZmwMy/euBy46b2oK0jgc0TYkJGhX8QRk3l4621IufbFT0/BupL6gZ/mJb8Bx+Wfz
	 UB/ZquUbt3fRw232uI5VnOLhrjkqWABtMtaM3ITox4kooRnygFkc6OSaO5N50NVE7G
	 ryKvp7tdlbb7SP3dzDAROGO1vL1Qo0muSHHGcefcgyrdbk6kGh0NxHh+/zMw9k6l4b
	 hBoIMXG8QDJGg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6ATBFgoL090997;
	Sun, 29 Nov 2026 19:15:42 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Sun, 29 Nov 2026 19:15:43 +0800 (CST)
X-Zmail-TransId: 2afb6b0c095f287-eddca
X-Mailer: Zmail v1.0
Message-ID: <20261129191543050yV5IoG-U8XHFg9TxelCzY@zte.com.cn>
In-Reply-To: <CAPx+jO8n=0mY7ASqA1Be-sVgsCw8ZaTf2F-Jne9hMHwmJCrvsA@mail.gmail.com>
References: 20261103185344752TLpWp9rb9fhJW6zaJT5TX@zte.com.cn,CAPx+jO8n=0mY7ASqA1Be-sVgsCw8ZaTf2F-Jne9hMHwmJCrvsA@mail.gmail.com
Date: Sun, 29 Nov 2026 19:15:43 +0800 (CST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ulf.hansson@oss.qualcomm.com>
Cc: <ulfh@kernel.org>, <linux-mmc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbW1jOiBibG9jazogY2hlY2sgbW1jX2Jsa19nZXQoKSBpbiB0aGUgc3lzZnMgY2FsbGJhY2tz?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6ATBFgoL090997
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sun, 29 Nov 2026 19:15:48 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B0C0963.000/4jcl2C6lW6z8XrrJ

Hi Ulf,

> How did you reproduce this? Did you verify this on HW?

The report was based on code inspection. I couldn't reproduce the
failure, and I didn't test on physical hardware. In arm64 QEMU with
sdhci-pci and an emulated SD card, reads and writes on already-open
force_ro descriptors returned -ENODEV after removal on both the
baseline and patched kernels. The QEMU test covered force_ro on SD.

I missed the ordering in mmc_blk_remove_req(). It calls del_gendisk()
before dropping the driver's reference to mmc_blk_data. During
del_gendisk(), device_del() removes the attribute group. Kernfs
prevents new callbacks and waits for those already in progress.
The same teardown applies to the eMMC boot disks.

I'm withdrawing the patch.

Thanks,
Shao
