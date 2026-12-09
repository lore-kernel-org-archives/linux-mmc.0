Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810368;
	b=UB+tCsaMO4OsIt2hVV73U8vwDy7Vf2HLoF7jhdWqYr5hNm55Yv6Gav2hZ6Z+tXEroCxo
	 zvUp2futcgiM51wVtSLTkvaIoxo/XkRj8FpovQAPWdQFhlgyL7LSkQBqVO35j5uNOWrje
	 Au+PitluylmMX85x2phL/pgHnyIHEaMLBXSa8rvtLNhGcTaord5tmxU3M8+YAUbxf+aXT
	 MBvGpiM0rP/CLJOAKMYGdGNdxmIAJ1PCUN1v5SskgifD0zH/jaQ6Yo841n6OnzWuh5qor
	 Eu/V8/yzoJTtsLCN8DmHqeyRJpIUJ/3OzsrO2TIrJgPGUXVNQP+ZNcHpBHiT+fPDljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810368;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=MMwooAeRuSS/yijF2ThjGCUsVxWF9TGOHHwIQFS/oOdbNP9HGy5SQ2hsWRbGxH5pC14+
	 5JybM3xyuoXd35SZtxztMKJK8vv4TtRl/ckICzVrp/KtVrVQCsk/AJm6nr4leg2sCLkCW
	 iYAho+Y64ILqsJUa/6c3h5+uruJ8loFz0RToVAjFeCcjt9CdV6bFFuRZfYYGOML2v++e0
	 yP0rlzeAXKnF7YzXPK5mcLQ2T/xaeoJSczWX/XA45eD9Hf2IxE5tBZ1vgFgihh/+YAu4g
	 +gAhk1M05ls3XqBscO5cH5pbqpdv3oGHbu9O971pl7iQWhzQypGAs6asePFeYgW7s6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Njcx2JjY;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BA4606A335
	for <linux-mmc@vger.kernel.org>; Wed,  9 Dec 2026 09:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BA4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Njcx2JjY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810367;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xPcdz7vwPhYvEg+Xlwy6DHFfzHLTVXedz4vQKzaAhro=;
	b=Njcx2JjYe66M9QOgtPIF6mvCc/5IDOSc1ZwP1DeTzMxIDCWA8g8pI453cs8KTuyA
	xNOyOgLLWbWU8QrkRS6zMotBJMjtftBhnq9bUj2B7597bjIzn8IDJL+4KhQS6V1at3G
	oFlA/H1/I0kRSlE3QW7ADayXWdd3tGi4sk3xG+R0=
From: Customer Billing <support@mslogicmx.net>
To: linux-mmc@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3e617b-cf1239ed-5fb8-4dc5-a522-a54ec08f1e08-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:59:27 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8B
