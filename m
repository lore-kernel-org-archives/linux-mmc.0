Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798852592;
	b=SRYbettfRFDLMEZO0X2c3XiNp4gYHB8IK+fGQTGGnqalQvPoDTngR8TgzwS8iGkVQ5Yv
	 mOJa7vEjZIxlvyouTLZ7W1BMjF8OX4ud5ut+lZ6i81msO5V3KsbVTEAKDmzeBhd9vdYI2
	 gLPAn6cWMiFln5e+gxwdk+w6p/VxwnIlNgRBI8UbYt35XEzSFXac80oEZpbYRaoPfWlyp
	 I6Vtvb1g95BQMMbsZ2EvpnyDmHmxA8t7S1blEvDyp8cV2DdHCH52ZHrbAR57U2oCxUbXn
	 u/I+mI1ALMpR/Jdrztg2ihxJ95jnn+t0AcTXZ6sbzuNC/oOlZeMTwPGlp5eXOzK4ogg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798852592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vuBjaxUdjON1fFqf2Wb2CiftFEi3MjCzSrnr2OEq454=;
	b=i+Youo7HEClkZVgseYqz2+ZejthLyfc9+SRFZJ2ddrYG61nIv1cGPhPl3D8qeu4euNWG
	 GxHjGfkve+f6umG/YEJC0XsxRUll4o+IwujWI3wRxdUVUsTYRS3psW+/ujEbskfyl5HGF
	 +xpLqJqN1G2Muo1axz4iUewUYq2BP8Q/o7bj7OU3HShOeEF+jRNYihK1lpPBxIkdjs8nB
	 drS+IB9GGWoFedripO8ZuDdoQqn/ecJ9A6RjaFY0U0olbwRAoyyeAP8/oD/bykc6/YqF0
	 FKr/A0xXlTrNL1Cybqoro42Z/Ymqvl7DHU719vTsuu/sTreFi4egHG+Px1TIlS+Z1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=dbCu22Z8;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB29C606A31F
	for <linux-mmc@vger.kernel.org>; Sat,  2 Jan 2027 01:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB29C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=dbCu22Z8
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4k1N6v71rDzlfpMn;
	Sat,  2 Jan 2027 01:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798852582; x=1801444583; bh=vuBjaxUdjON1fFqf2Wb2Cift
	FEi3MjCzSrnr2OEq454=; b=dbCu22Z8FhA6bzMu5vQRHr2skRON4HM43J7oce8/
	Pa1NQHWcPnZJBZVdpzk8UejlofP/nvr6W6J0MxUydHLCQnrG58wBhL9RmIHPSvkq
	n6QSxTGsAFb4MdvcGxKHMFySm1Ditm3g94kPvTvAJBUjSuLFnCC5PvySDGbcXl40
	ZKG7hCIKxCW7t9XvcNXjxT6HE7eoyFmPL96eGUBAbMkPjF+iB5ymPe4hr77fR2qv
	4tzH4VSI9udorDu1QZGZqy7m4UjVYee6C/iAD90ueIihLQ7LJx+yo2hFz/pTUy+r
	h4RktpLcV4mEp/4/Le49oOLZXpXXmaHH5Tuic/SkIqnGxA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fzmaLVyoONsD; Sat,  2 Jan 2027 01:16:22 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4k1N6t48nXzlfvpt;
	Sat,  2 Jan 2027 01:16:22 +0000 (UTC)
Message-ID: <a42752e7-8a5c-4d4c-8f0d-62fd30849418@acm.org>
Date: Fri, 1 Jan 2027 17:16:20 -0800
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
Subject: Re: [PATCH] mmc: dw_mmc: Annotate dw_mci_wd_arm() with __must_hold()
To: Shawn Lin <shawn.lin@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-mmc <linux-mmc@vger.kernel.org>,
 Jaehoon Chung <jh80.chung@samsung.com>
References: <20270102005316.776511-1-shawn.lin@rock-chips.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20270102005316.776511-1-shawn.lin@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 1/1/27 4:53 PM, Shawn Lin wrote:
> Add the annotation so sparse can verify that all callers hold the lock.

Sparse no longer checks lock context annotations. The compiler headers
have been modified such that only very recent versions of Clang check
lock context annotations. Additionally, Clang only checks these
annotations if the CONTEXT_ANALYSIS variable has been set in the
appropriate Makefile. See also
https://docs.kernel.org/dev-tools/context-analysis.html.

Thanks,

Bart.
