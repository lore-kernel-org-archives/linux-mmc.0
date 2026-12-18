Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628308;
	b=YWgqBVxHl8wCMN0gc26g8OjEMG+xc4AgAvgKYxIAfU2W/EFgig0A0qeVjHj61XLNCXvq
	 xFiHn48yIN6YG3RCUngxAAiIJ/mpxVd0z0ZQ1yo8K0EQL9dldLHlfv56Yx02N+/8U2u86
	 lGOPuHC6QWMQXY/kITb63yhWlJHiumIPWyVr3kp/80i59wVCmjfvEjj7jbV6p9gIkGsX7
	 moZOwQKa5byD5aShautRm+B/mSd2gCPd1jy/AjFJOQCFs9a36r7+8O9HmOrfjnijN1cBF
	 ct99si05wUE+4KofOLw+A274nmDmsKTi+05cphtebBSjEdTwayaSvSFetuPhMaiWsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5B9I8RkI0cfJHmXoRnmBxOJbYB+emdFZAdXLqIlNeKU=;
	b=xokp1tNybifDQzl111nAdYle0mXFoSeHqgwWipPKXRk5sByjgb8fsvicMlY99B2sZlGQ
	 FFYD7hFvVI6iPxOvDjDB4LF5QeDIukRTbSMelpvaf/zINxbcoGyh1RZUHl8ws2iE6x2Eg
	 QZOkp7cRM0OaojHE7ly0qK6Q3cchqhpMtCpmozxY9IzocFX6bhd35ATxPdFa/1y1VZdHi
	 Uy7gNMJ7bva2fEQX4NDvR2PTvHmwY7Gf6+rE42pnz6Y78h9Kki9yLf0Ue7+u3RElKfXwq
	 ppQPkOF+lUozFQ1xR17yLUbaNB8aJFJWsd61GxpJjhJsGafha1rxVs0XwLZIbu/LwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tCcq6Cwc;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D66606A683;
	Fri, 18 Dec 2026 21:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D66606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tCcq6Cwc
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jrgM74fpcz1XLwXT;
	Fri, 18 Dec 2026 21:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797628305; x=1800220306; bh=5B9I8RkI0cfJHmXoRnmBxOJb
	YB+emdFZAdXLqIlNeKU=; b=tCcq6Cwckm0t4ysvanUAGYdZKnuApkCImP0CZ8y0
	bppLmbRJmlhxbAWkdRgfHZRclXY+rSlcMW7kYOjR2Aa+Qq1JzW7lvAO92vf6vq0Z
	PsMYMKHH2Ub7oTA4sjhb4l6bQN6AfZfvpr/dkUUgtCWg9zWwnMPm5rXlH1dII+fV
	sON+qm4GBTqEuRzU22SY2VQmBRCeRJhCvqVtP66ZcHHNHlMdjbrazFO4mtOmWLGw
	iZ1m2a0lDoEuRwAAkUUcO411K+JZhSyWub5xxsomcbEyyWhThjNT/nRx6/Qv5Bjc
	acPv3jAwBSabALXnXZBHj89LxYBGPqQlwTQQBNyvUfebCA==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 02V-OBwGaq0O; Fri, 18 Dec 2026 21:11:45 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jrgM52Wjsz1XM30n;
	Fri, 18 Dec 2026 21:11:45 +0000 (UTC)
Message-ID: <d2ae4e77-edc4-4232-bb23-098443e5f6e1@acm.org>
Date: Fri, 18 Dec 2026 13:11:44 -0800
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
Subject: Re: [PATCH v2] mmc: core: Reject 1-bit bus-width fallback in
 mmc_select_hs200()
To: Mo Elbadry <elbadrym@google.com>, Ulf Hansson <ulfh@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Ivan Semenov <ivan@semenov.dev>,
 Alex Hu <alexyh@google.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <1797533676.series_3_mmc_hs200.00.elbadrym@google.com>
 <1797627069.series_3_mmc_hs200.v2.elbadrym@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <1797627069.series_3_mmc_hs200.v2.elbadrym@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 12:51 PM, Mo Elbadry wrote:
> diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
> index a02b04938..f7d432059 100644
> --- a/drivers/mmc/core/mmc.c
> +++ b/drivers/mmc/core/mmc.c
> @@ -1538,6 +1538,13 @@ static int mmc_select_hs200(struct mmc_card *card)
>   			mmc_set_clock(host, old_clock);
>   			mmc_set_timing(host, old_timing);
>   		}
> +	} else if (err == MMC_BUS_WIDTH_1) {
> +		/*
> +		 * HS200 requires a 4- or 8-bit bus. Reuse -EBADMSG so
> +		 * mmc_select_timing() clears EXT_CSD_CARD_TYPE_HS200 and
> +		 * falls back to High Speed / legacy mode.
> +		 */
> +		err = -EBADMSG;
>   	}
>   err:
>   	if (err) {

Thanks!

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
