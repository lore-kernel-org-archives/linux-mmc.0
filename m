Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893618;
	b=lii0AlyeZJhzW+wOSkUrLxqlrlY4ksXSxFyFACWRXdPpVkT/FrBAIiOQFCJihN4jfKU7
	 EFnDAw6qDIigfWH6W2RhQIs9oJXdbxmwDU/6ZKTNuKDxJrdBTf7AEIGzjHnO2U9zu4Tgu
	 lUgWuOfUn556/TFmqU1zpf80lEqD+Poa8duuKH+pGS7oCNewnwtynggaBhysRFdNH3vyp
	 4b8DLvH5qvoWXo1vepACefYcfuUyldL9awPTlX2tRYkrT2mcM6BTLtmwzspGVa1Isxtu2
	 uIJbW2Oc/hvAWEJ8EskcNVr6Bqh3AVttQmvuWbZeEsf54k94XwtrrkBUKLPKpL5Eu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893618;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=RlgsYktNzV6tA3EK8EDUZBCSXbRu6vlu2T/2GCWvBiPD36b0ZZNnuNi5rJ8e0WohVMw6
	 1cduLGX3diuC5/LtMzO0GySPIRbNoQsAJhO6Ay6g38xHmJO1mA6P4tuIxEmMEBwY4No1W
	 QqTOBF2dDigDLANoK76ARUUaCVPF4xIpIHFIyXT4UGwCXCa5IIEvNVbCtfxvWD9R4XzQd
	 nMtX9+K+XoMO8lIr+B2xP0apfDNMSxUVIdLFo0eO757jg1tdqPrBg/OiiosdSVnF0jmlH
	 cufxWMI9O0jBrZzyY1K7+JF78T9X275cTlf3aaNo1/ZjC4S43e9cE2SvoyokpJttX1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=3qiaS5Zi;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=rV7SNxXx;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E2E606A330
	for <linux-mmc@vger.kernel.org>; Thu, 10 Dec 2026 09:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E2E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=3qiaS5Zi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=rV7SNxXx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893616;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=3qiaS5ZipPubRaphutfPJayk0d0PBp0dRrf2CYSSr8tBTdkWI6InNABKdibeTZW3
	0/8v4Y7xecsfrMn9g2GeHIYe0klxc47C2dyZhnBhDoY+UwMOjjM3Am2XVfO8hLcPpPo
	8s/PALXvFo+cqCbHA8hNofVYhtwk7kMZbI6FBcR8HvhYb9BAUd3EM3VN3fXBJ9KqBzy
	j1K8BsGNTlfxHKx4RvfnY2CvpVXZehGHbl+RF4zQcnoeYnULO4EMwB5odKcVgwBFRhj
	PlxgqEwrksAwc6KGc9zfglNUiVWxN8M7XuZ2Resi0iI5Aq94z+NbaTFs1SZ+m1fRyTm
	t0Y2e1u1Aw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893616;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=rV7SNxXxoYzXfVfq4PFy6RqBDWvg6sRU48knQg9AEHveupob00osJKBrU1FYDLnq
	Kr+UcHLZjYYfaHkyMW6ulTjz27QxT99fdvEHgteMhJvjds5gAccQ2E/Wv0IsFvEuWMH
	grAnFm7XJ2M8aDo3ip5x1SMB40ptHl12JmMIS8Fs=
From: Customer Care <care@chinamailservice.com>
To: linux-mmc@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8B?=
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
Message-ID: <010601a25f34a9db-ebced96f-b36c-4167-b153-982cf87df703-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:06:56 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
