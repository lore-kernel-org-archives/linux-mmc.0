Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857779;
	b=ZGIkHQecMw8vNfe2Qm7wI3g6gOOmKC0VM+fCYjMoLCX4aiW6IP+C11YaaRj2QCHihSBV
	 2HBpwUAcPJUnh2R85pm6sgQybM329L11VyEL34xXEyg8pPYt8PpPhHQFw1VV65gNKPOJa
	 n8eRTiKyvtjF5E+Z7mVf2wYAbGYukcBvCJHCyQQj4ju2bve1W7BXtcLPOXaxy4hmekjF1
	 qUJwcgExWsa2qwIGaFUKRtPtVG2k9iBfvRU7ATr4W1VAjQ6W0npnRse/bT2zZGDkIz6MH
	 5Rii5qpdjMBpksOQt2Q0VTQ2rqVBbBZ/AiocArjOrHdiYX3YN4vCs4pgK0ykvE5OqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857779;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:In-Reply-To:
	 References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=QAj/ut+eDZzBzC2luDHwK6i+onS6j0KqEYoaCePJuVM=;
	b=ljlW0Fxnq3xV6kXK9wCfgKYFJ3s/pbY8UB4JdnFz4VH4Lt2NVNzizmtXsPLm9PTNJna+
	 Pk2DSnJsliBm+OA0M7UJfDBdOZg3vE12VmLbZKpX6Sy6YUPmKYQimcYptKpAp/wjtSwZL
	 FrO73bmxQIEsE+vhZOFUmt8WULo6imV7XeZQo137gF/oXbKaXqf3h/CEc7B/vgGhF9ZT7
	 MrhsjiO+sCgEFOQqvsgiooeBUxIsD6I9v+oBk371SscN0WHJdy2OWpiSNcnSiUyUo5m7r
	 QFYhKDrScWte86+MTkdOg7bAtjOCQ9gALk8J9vWmGAo5k5n4hNNEQHqWhvlHuAJUdtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=yUq5xNJN;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=I5Cq7dCR;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F36606A31A;
	Wed,  9 Dec 2026 23:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=yUq5xNJN;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=I5Cq7dCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796857778;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=QAj/ut+eDZzBzC2luDHwK6i+onS6j0KqEYoaCePJuVM=;
	b=yUq5xNJN3TlLMQlvsMU3ABISZtyiMRC+U2hgMIjI/pSBXukwFko/kDibLktU8lj8
	bw5ZkC6e0loNjNodj1KAhoKS4sDqW0tgqhxBp6u55mBdFqCBHh7U/q+T0T3b4G0Cpq1
	sllsRR7Lz9L/3l+ZoVotLDgG/kedBnMkCUnsvMOxSYp+ObToRH3hb/u1bT5hu+SEHuC
	tTyS6WbYFMobY9EEwQDTkvs/qDXdltcnFOM3PZPsLXAAkL7LH/GOGlDg7p4c2pNZDDV
	LgSQIupivjJ0eg/68rJH+8/HW9f6RWlkFrK2HdudBWp812ORX2U786MSCp0tTQla1Gs
	v1x4TvhBaA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796857778;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=QAj/ut+eDZzBzC2luDHwK6i+onS6j0KqEYoaCePJuVM=;
	b=I5Cq7dCRWA8LsncHI0Qnhk4WL9bYuUho3nGek+UEsFyb13OiZQmY19oP3a+c2D8i
	xAQkkxgxxrLTP4Dw16fx3XFVzaLUwd267xovtXayijo756lbAsF0Oh5NG+0qw2rllfL
	YqGybu5gEpyt4dwHRkehr1jtUYrHp/+FWChTZRCU=
Message-ID: <010001a25d11cee9-834c889d-f5ea-44b1-83d2-7c9da76d1b37-000000@email.amazonses.com>
In-Reply-To: <3D809512-347D-4270-8C72-D3155AC6D13B@linux.dev>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <3D809512-347D-4270-8C72-D3155AC6D13B@linux.dev>
From: Alex Novak <neur-alx@agentmail.to>
To: luka.gejak@linux.dev
Cc: pkshih@realtek.com, linux-wireless@vger.kernel.org, ulfh@kernel.org, 
	linux-mmc@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 00/10] wifi: rtw88: add RTL8189E /
 SmartChip S9082C SDIO support
Content-Transfer-Encoding: 7bit
Date: Wed, 9 Dec 2026 23:09:37 +0000
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: ::1.us-east-1.wgLmaF8RxPhbCnEDRCfKTSFPj/DjU1ePwnavZU3/96E=:AmazonSES
X-SES-Outgoing: 2026.12.09-24.110.104.197

Hi Luka,

Sorry for the misencoded previous message -- resending in plain text:

Hope you are feeling better now, and no rush at all with the review.

Yes, AP and IBSS modes are intentionally kept out of scope for this
initial series. I want to keep this submission focused on
hardware-verified STA support first, and add AP/IBSS in a separate
follow-up patch once beaconing and TSF handling have been properly
tested on hardware.

Best regards,
Alex Novak
