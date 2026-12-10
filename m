Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897769;
	b=hGbtn98ygrUW9MNfWj7xr8qHC5IhS4DkGbvdiRZWe5VhkIN7NvkSmgedQCMlFhv+JvEu
	 DOQzKzXHcoW59E0NYu2dGFCVtLT51ZiU33std1IncvgKmlsC9gcHz8svDHCpnGUoLj9CM
	 reNx9xDdlxz3vYu+QB2VHj7wXy8iM7UF8KEEOVFBWZGLlzTk1hUjDFAJwpjvkpuhBYcNw
	 SHI345KinqubhRom3LRChaO4IeViuJl3Eub7q0e7l7xPWwqKCLscYN4bM2xY+y3rIaDZW
	 m+bGpnv2ngm7Y4cnCbPqideS7ZKqQbAKW3dBGxXzMciEgTgT6dW/HPFaQB8DBL76/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897769;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 List-Unsubscribe:From:To:Cc:Subject:Message-ID:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=kqugWnVH622LgZLmhRGqLKwx8PFead/Gmsuzrb5C1Uo=;
	b=KHLZJCxubo7oxs375MWt9XflkrWN4GIRuA9R7LAAUd9YiHCAyTDIMgBSqAkklaotrWyT
	 Y3HVmqxdPkDsD86lozSjZi97jRzSau0Rmft7++1RJABrQqVbwuarQsuOOjSSFyDRfzBsS
	 h8Gvh7t1MrD7s3pkLF6xXm5IxmcgU/Z9eKPFRMiE/4oIyQu/OKX8mK5PUtOSUZCNtNGCZ
	 lPmCrj4cjIcki34bx9TD6JfXute6sd0y46T19bWWlxuALq49Ig0NGDBFQ0qcjX3Sl/M0o
	 HsfC8ZEZKfpGqTE/HLagLPnpsiRMYJrhvZ69fOHm+QjTzKAHg0jelssjfccr6Tu1axQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FZm0yMfS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="T/RlCwnE";
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8171606A330;
	Thu, 10 Dec 2026 10:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8171606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=FZm0yMfS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=T/RlCwnE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796897767;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=kqugWnVH622LgZLmhRGqLKwx8PFead/Gmsuzrb5C1Uo=;
	b=FZm0yMfSBDazxbUQ7YZ5MD8sl/50peYb6rdRd13cKXczuB/yZZMFxqBPdyigzN3o
	s1XKhiLiAOeYYOjhbtaIj79axtjGyqwFFVoZfJ0qcsM29xs+g6pixuy3auQujpMSV7j
	HcaJLR+1lRlZZJ61etm+KGlQxvatzu65W/n/oyQX+lwRt4KSYKS5d2DRpri+yl7Oq/s
	3uNaTz9vZDxZxFVhiw8sGqNHL+oVQxSx694DV7odBArGE6rhR/JIHL8tTgq6uwDXp6C
	RdcKbgsIha6UCL6aoS9QdKf3m+AForV6di4pXTBzF+K8oUvEY/B2wuYc1+AzbVLtAwO
	WMTGDu1maw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796897767;
	h=In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=kqugWnVH622LgZLmhRGqLKwx8PFead/Gmsuzrb5C1Uo=;
	b=T/RlCwnEui0/GWytUhqiqjxV9f0UBgiFc8FFgTqiVfU8gxTrkvpCUzKX/9Ve3lLI
	hNyNQ7KPr+pj6XgNYTyFxJJpbE0V5SaTumWE6I4Cwo957+bS1SCOUg5GWz8yDFz37Yo
	7f+Uc7p0goJ9cWBCe0ARfFxM1kFGw+XrjbKiyuiA=
In-Reply-To: <8ce23a574df64dc7bdacb6f286d79184@realtek.com>
References:
 <010001a25ad812a1-5ca8e341-a2cb-41c4-8dda-db5365a5f081-000000@email.amazonses.com>
 <8ce23a574df64dc7bdacb6f286d79184@realtek.com>
From: Alex Novak <neur-alx@agentmail.to>
To: pkshih@realtek.com
Cc: luka.gejak@linux.dev, linux-wireless@vger.kernel.org, ulfh@kernel.org, 
	linux-mmc@vger.kernel.org, rtl8821cerfe2@gmail.com, 
	christianshewitt@gmail.com
Subject: Re: [PATCH rtw-next v2 00/10] wifi: rtw88: add RTL8189E /
 SmartChip S9082C SDIO support
Message-ID: <010001a25f74019c-bd1a5723-39a7-47cf-8757-05a8b59eb89a-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Thu, 10 Dec 2026 10:16:07 +0000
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
X-SES-Outgoing: 2026.12.10-24.110.104.197

Hi Ping-Ke,

Thanks for the feedback!

To clarify, I am not actively working on AP/IBSS support right now and
do not have a timeline for it yet. Since S905X/S905W TV boxes are
almost exclusively used in STA mode, I would prefer keeping patch 10/10
in this series so mainline users get working out-of-the-box Wi-Fi right
away. AP/IBSS can still be enabled in a later patch once someone has a
setup to validate beaconing properly.

Best regards,
Alex Novak
