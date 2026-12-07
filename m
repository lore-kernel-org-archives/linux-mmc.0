Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.188
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626058;
	b=GG4ngqdnin4OMGPkvu7YnUDelOTpmhTFKVigga6H+XslHzkfkukd+6S25Mo71RFSsQ/7
	 /JBa9oY/n9GPs+ODt/hQek1w55jWojz8+tg7CIsKSa5q3Y9lZZS5ugRddnQsq0FkMtVbF
	 BDp9dj2JX4pEWEjv+9lJSSh+0qST/8ulkX0cpoJ7SBPsiS9JVuUVPAqMAtMq57Pava959
	 tFSHC0Q8R/UHz6mlR9Q2WWQaSijSaKhiX+W4Wxl6umq5CCBcSwa6zI59k6CrdJpc2KH3K
	 jkQ7XafYxW8uNulDZF4IwjZnpDKQX+VzCXHefkRuDkzpBOBphtAqJCq8iAuKLsjgG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626058;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=2QYowF0rgD1aB1IpmSaBB0cihhgN5Hp+N0IfsB65l3A=;
	b=IFIQVdnke44HzUO6l6inJEHtTZPmASV9clEadke5F7scXyACH+kMYLtNsWKiS/vRMJpL
	 ovdYbjLswAOVdx9DVmRqwe/fha2oQofdDmcqI5Z2f7iVSj5ev8mAbipcg48A8t40O7lRn
	 1/p5/M4/86MmxJ2So+OftRvTA4H3G4TFtVjWCl4ikwAa6akN5S3g5Eji8JwGc4xV83pLN
	 xrEcK0LAHRkj/SpnzpwJsADlgDy1TSJ4+CrLSCesqAd2xY7SLLuhSVlwIjpn856gfGySS
	 TeTiBc6L8Uhe241jU9Z9dqgYZY3kQACN3PRVJO45+TKDsM5JR//AshxBa0oAbaL3qDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=i+svgHk+;
	arc=none smtp.remote-ip=154.81.10.188
Received: from mail-m10188.netease.com (mail-m10188.netease.com [154.81.10.188])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD07F606A324
	for <linux-mmc@vger.kernel.org>; Mon,  7 Dec 2026 06:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD07F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=i+svgHk+
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6ff5beb4d;
	Mon, 7 Dec 2026 14:47:25 +0800 (GMT+08:00)
Message-ID: <c64e2443-476b-49a2-b63d-629df66fd6a9@rock-chips.com>
Date: Mon, 7 Dec 2026 14:47:24 +0800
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
Cc: shawn.lin@rock-chips.com, linux-mmc@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>, Jaehoon Chung <jh80.chung@samsung.com>
Subject: Re: Subject: [BUG] mmc: dw_mmc: UPD_CLK stays pending after SD write
 error
To: dwc duck <dunweichao@gmail.com>
References: <CAMXO0CWzxbw55CrRf81=WpV0GgD6NvB6fipyfH7ODVHEqMagtg@mail.gmail.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <CAMXO0CWzxbw55CrRf81=WpV0GgD6NvB6fipyfH7ODVHEqMagtg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa24f41dadb03a4kunm70015ecd335eb9
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQkhCQlZNGExDTE1NHk
	NKGUtWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSU9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=i+svgHk+2A/huNS1qy7Kh/G0oRxh7XNoeZjjHObJohlSA4Xg9UiFssiMbRV4LjjL2mlOlvNqPp5wLjCOALTpkjLU0EY776DAs1mfXotrkhB4GYE0d1MTobwehx2PtpFCof+UudhiNj0C0el78tLbkaQVr2gIRYaMj8kq3iSpMM0=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=2QYowF0rgD1aB1IpmSaBB0cihhgN5Hp+N0IfsB65l3A=;
	h=date:mime-version:subject:message-id:from;


在 2026/12/07 星期一 11:35, dwc duck 写道:
> |Hi, On an MC3308 board running a vendor kernel based on Linux 5.10.144, 
> I can reproduce an SD controller hang by inducing a write error during a 
> sampling-phase sweep on a disposable test card. During error recovery, 
> the controller still reports DATA_BUSY when the driver resets the CIU. 
> The subsequent clock update times out, with CMD stuck at 0x80200000 
> (START | UPD_CLK). Further recovery attempts also time out. I checked 
> the generic dw_mmc code in v7.4-rc6. The reset path still requests 
> CTRL_RESET without checking DATA_BUSY first. I have not reproduced the 
> issue on an unmodified mainline kernel. Could you confirm whether 
> CTRL_RESET is intended to be safe while DATA_BUSY is set? One possible 
> explanation is that the reset stops the card clock while the card still 
> needs clock edges to release DAT0. I do not yet have a simultaneous 
> SD_CLK/DAT0 capture to confirm that mechanism. Would it make sense to 
> preserve the CIU while DATA_BUSY is set and still perform the FIFO/DMA 
> cleanup?|
> 

No,a full reset including the CIU is recommended.

The update-clock command failing because of data busy is predictable
behaviour. When data busy is asserted, the card is holding DAT0 low, and
the host has no way to force it to release the line. Note that the
recovery code has already issued CMD12 (SEND_STOP) to the card.

If DAT0 stays low forever, the only remaining option is to power-cycle 
the card and re-enumerate it.
