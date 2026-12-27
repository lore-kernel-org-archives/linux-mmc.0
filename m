Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406557;
	b=OVN00lOrMsBPYmE/TrlT20M6ZCE4GQFNrLvX/rykc7q0PU3LrBVu3bzEzci+b8fu1Vha
	 X7s1uArW754FngBuaYcII2WuHPstJ08Qzo492C1tzJ0D/Td3wOc7+P/ukS7Gu4Z203o+7
	 +4fcAwFoMAPCAqoDJwyEcvx5N1bjBXHrhfpELHsG0DfxPJXywjsqQTFxCZHVFimYpU/Qh
	 WhrF5pLEQLkVzaQ4duZzLDPgd3OXFCFZqWnmIyv6wiRLBmwrNgjb31MK99jjRMF/uArVL
	 PmomXUx6r5Vat1zit22X2M0f8I/0ju/xNvmR2Ux5whYkK/5mgoqZAfVleizsA/qb5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1rPtuI0erkD/zB2YowbA+lMX+tNDCU1UQ/Ip7MtSDE=;
	b=uf5p6cql5YdmZxd6+5hwRh1+3lsiQOLW/xCBSyoc+V7uesEoXL6/TsIDbx5TKg7baE+i
	 D6ee0dcwjbzq2RXcNBHXr9EsbUW1Os28zdB+2z9xPvyNXrk2amLpJrJNQsuXSPKVcs0oJ
	 /bXL/UWuJnKbPV0+AWfxNRjZBpjPIb0ff+meYeSi2EPfQA8wRwCqoH1o+8o5SwTK8ilTU
	 G7Opko0dWFgTA/YDo3xdtGz5ra36oFFaG7FoXZtdmkIYh/IT2pPLpEX18D6DqpD1Xrbk8
	 E1jkb6D+trUmT0l3p1SdLQoXmTiGPItHg6e04miHgOCNQafmDdhfmI6YvedN0sZhOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Qxv05BRR;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2E0606A31F
	for <linux-mmc@vger.kernel.org>; Sun, 27 Dec 2026 21:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Qxv05BRR
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jyC9S2dBdz1XM6Hv;
	Sun, 27 Dec 2026 21:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798406553; x=1800998554; bh=r1rPtuI0erkD/zB2YowbA+lM
	X+tNDCU1UQ/Ip7MtSDE=; b=Qxv05BRRfDYxM8FvC/Z9ZCxBcC9vIGmfscWGIlyM
	ZEV0aBTAVciz9koS11fKgkxg4H9J+KQLMPo5PJCAmygElEayJ4qi1nzCqPhfrO3c
	l85uVLkcOguFB83DnI1hfue2j/4QAoKsKjpavBdMIbLXz4o/lbXttHEWUczsx9Ip
	j6h29McifjwbwgGywqMDxoqV2qkWl7Jl1HZHCWZtS5xGlf9MemmtO0IoPrQYlotj
	UfWX51yw8wEcfZNIKiwQMVnY/Qucxwk/P7MKGYsocMRDjBXWPdhSqh0aNMMfaOTZ
	QzKWUhJVN7/KKG2+VGfVA7FGMg+K/yKp7amPsPopErvI1A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id bn9rNx7YUxuO; Sun, 27 Dec 2026 21:22:33 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jyC9P3KTZz1XM30r;
	Sun, 27 Dec 2026 21:22:33 +0000 (UTC)
Message-ID: <04773e5e-9610-42ad-b06b-67f42f1b0536@acm.org>
Date: Sun, 27 Dec 2026 13:22:32 -0800
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] mmc: core: Don't shut down a card that is being
 removed
To: =?UTF-8?Q?Paris_S=C3=B6zbilir?= <paris.oss@icloud.com>, ulfh@kernel.org
Cc: linux-mmc@vger.kernel.org, adrian.hunter@intel.com,
 michael@allwinnertech.com
References: <20261227210328.774104-1-paris.oss@icloud.com>
 <20261227210328.774104-3-paris.oss@icloud.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261227210328.774104-3-paris.oss@icloud.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 00:03:28 +0300, Paris S=C3=B6zbilir wrote:
 > @@ -417,6 +421,11 @@ void mmc_remove_card(struct mmc_card *card)
 >  			pr_info("%s: card %04x removed\n",
 >  				mmc_hostname(card->host), card->rca);
 >  		}
 > +
 > +		/* Keep mmc_bus_shutdown() away from a card that is going away */
 > +		device_lock(&card->dev);
 > +		mmc_card_clr_present(card);
 > +		device_unlock(&card->dev);
 >  		device_del(&card->dev);
 >  	}
 >  	of_node_put(card->dev.of_node);

Clearing MMC_STATE_PRESENT in card->state under device_lock(&card->dev)
races with other non-atomic read-modify-write updates to card->state
that do not hold device_lock(&card->dev):

- Before device_del() reaches mmc_blk_remove() -> del_gendisk(), an
   in-flight block request can error out (e.g. due to host unplug) and
   call mmc_detect_card_removed() -> _mmc_detect_card_removed() ->
   mmc_card_set_removed(card) under mmc_claim_host().
- mmc_handle_undervoltage() -> _mmc_handle_undervoltage() sets
   MMC_STATE_SUSPENDED and MMC_CARD_REMOVED on card->state without
   holding device_lock(&card->dev).

Because these paths update card->state non-atomically under different
locks, mmc_card_set_removed() can overwrite mmc_card_clr_present() and
restore MMC_STATE_PRESENT, or mmc_card_clr_present() can drop
MMC_CARD_REMOVED.

Also, in mmc_add_card(), mmc_card_set_present() is called after
device_add(&card->dev). In the fallback case where mmc_rescan() was not
stopped prior to device_shutdown(), mmc_bus_shutdown() could see
!mmc_card_present(card) for a card that was just added.

Using a dedicated bool in struct mmc_card (e.g. removing =3D true)
read and written only under device_lock(&card->dev) would avoid both
issues.

Thanks,

Bart
