Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=24.110.104.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857584;
	b=4pv3kFdHrSoR+C+rXK671BpXQDRjJOrMMRzUAxsBObEPAxbQJU6BeCnCFtgPsNuIPG/D
	 uqy5AqI2OLiTup8zgIDLCVrCUwrrWNngDtHDTvAVhhcwuidwwjK5xiLh4W59D5VPEYh+K
	 /WJjPts+CEHiU6CRAd3MZBtKcuTlf1kn8zRUd/ZcsfCe6WlUkzw48o98wrndYr6ys90Lk
	 k2Vg4jyqJW12io/w4Cwt7OvIwnfmHBOHv/MxkhIdDh46gDr1LAfOCb1vJM0QJKFgxU/Oq
	 xl3pzQu7kD32EG3xnZUI2Vr/795Oi2WyRQPg9l6PTu6tNHxc7wH1f3RmcXFU5xqdtTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857584;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-ID:In-Reply-To:
	 References:List-Unsubscribe:From:To:Cc:Subject:
	 Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID:
	 X-SES-Outgoing;
	bh=HbLBVksniAr813wQkqcdUE2+TGLUCsiK8Ja1j5ykWpA=;
	b=jJfKzO/FENGJ0ZM+d9drNEEmIsLsDL4QsLg5TTiBcVkaMoXXgs2X3qS6rarN+ldljK3L
	 krZtS4MbmYszEUeKPY0UtnjtHm1mUTwlIb+RlcGbMMOxlf5a46WvWlPz7ZoQ2HLWRcdpO
	 I0YfmfZF3AyZDJwFDHTVoruS6sPqtiQLRkXV/vZa3i1ujBIzLwOV7/VhAy/pztpI3tw69
	 HdpjFItV+OIdJo5EaBZvcwjx9ZLWVcHEmI0RlYi/YUvB2njQv5gwHHa1KsRWIhIOTX49D
	 LY/Sxq4SG/QwPspMkp4pQeB0kJwFDoi47Mx5iwIKhQ5HnLNmKOgU16QtoL9tNl2yKEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=agentmail.to;
	spf=pass smtp.mailfrom=mail.agentmail.to;
	dkim=pass header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=rLXHcIAY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=opQQELuc;
	arc=none smtp.remote-ip=24.110.104.197
Received: from i104-197.smtp-out.amazonses.com (i104-197.smtp-out.amazonses.com [24.110.104.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39247606A31D;
	Wed,  9 Dec 2026 23:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39247606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=agentmail.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.agentmail.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=agentmail.to header.i=@agentmail.to header.a=rsa-sha256 header.s=tu4eio4jzssygxnjiy4day36ybs4eupz header.b=rLXHcIAY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=opQQELuc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=tu4eio4jzssygxnjiy4day36ybs4eupz; d=agentmail.to; t=1796857583;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=HbLBVksniAr813wQkqcdUE2+TGLUCsiK8Ja1j5ykWpA=;
	b=rLXHcIAYU7uP0b4BvyA4nXchjQC2Z6+jZewCHSPJY3EcPSWlU60dLd2UEmlocuBe
	NyXgUt/cFZxmRsat9a9psrg52UEBBcGFNmKZuiph6QakK/Ra8DnidoeelU+WHPOpB1g
	boX8Ud+QI5pBzMLYIk6GKLsQFon0hYr8aLWSEsy8n4eiekcIJKjuXe/qr32hDKXxlao
	SxNchqDvpxhdIlPW8UcKSPZpEEdSxE+9cS+x+rJrdoDnyEA5N0hV6nHBcj0WqRqUH26
	4lloJcLgsROXx1CdR4DHqZ5LKWvag1OkiSI1FUooxiotYejiBaGfT/+PqZbOhjVmy0M
	bsaNqmNMjg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796857583;
	h=Message-ID:In-Reply-To:References:List-Unsubscribe:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=HbLBVksniAr813wQkqcdUE2+TGLUCsiK8Ja1j5ykWpA=;
	b=opQQELucBNuHdFd4jgZw6497bDtcYtEintWIQtiw2Q2GWQl07aLCh5mhhyvAb2TY
	Ov5m36/+vdpbC6FHs07YVgJkuPiSSvXvTSzkdAffG8B2gfFRLIFt+D1jE8tyCm6O4S1
	O+AVMO+YnvyMhLrv/UyGSg//nirfqrLhuuCXSm0Y=
Message-ID: <010001a25d0ed629-379f22e8-03c9-495c-aa63-ba316b677ab1-000000@email.amazonses.com>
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
Date: Wed, 9 Dec 2026 23:06:23 +0000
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

SGkgTHVrYSwKCkhvcGUgeW91IGFyZSBmZWVsaW5nIGJldHRlciBub3csIGFuZCBubyBydXNoIGF0
IGFsbCB3aXRoIHRoZSByZXZpZXcuCgpZZXMsIEFQIGFuZCBJQlNTIG1vZGVzIGFyZSBpbnRlbnRp
b25hbGx5IGtlcHQgb3V0IG9mIHNjb3BlIGZvciB0aGlzCmluaXRpYWwgc2VyaWVzLiBJIHdhbnQg
dG8ga2VlcCB0aGlzIHN1Ym1pc3Npb24gZm9jdXNlZCBvbgpoYXJkd2FyZS12ZXJpZmllZCBTVEEg
c3VwcG9ydCBmaXJzdCwgYW5kIGFkZCBBUC9JQlNTIGluIGEgc2VwYXJhdGUKZm9sbG93LXVwIHBh
dGNoIG9uY2UgYmVhY29uaW5nIGFuZCBUU0YgaGFuZGxpbmcgaGF2ZSBiZWVuIHByb3Blcmx5CnRl
c3RlZCBvbiBoYXJkd2FyZS4KCkJlc3QgcmVnYXJkcywKQWxleCBOb3Zhawo=
