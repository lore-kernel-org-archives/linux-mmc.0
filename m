Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797432935;
	b=MkRuTMSXUsxBICOkZfZhRD2kUog3I1H7kbn35xwuBecC+gGAiLuI+MVkBMxjToxylJ9t
	 Z4hOZUUEbIkoV8Q3iUKQfE8A64sR48hLYOQbdDk/dHYwsRKbRQ4QINZkjAkvwg1Uwq74+
	 IpwvK8rDO+VPpwPgEu3+P1w2Uk78iF6NUC2+m8/bIkz7ctKQiNoK4llqyNAysVH3ACwtK
	 HZbMfQihVkztgnnQhBYEi3WdZuusqIWAyNMCgxwEBkQZKSBEJHLxStD5aQ1pdS6E6mgmM
	 UeUOqg8DcVyZv2C/xXU9Tbj0BtX50OBBD359t26ZVVv5QG9A7StIFKNj5TYbMB9SAyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
	b=wPFMsNRtO/idJwucxqwlV+q8D5cBJ1pRa6k9mPfmv6OZQ0weWmw5Fjc1pdORi3SG1xBZ
	 hj4w3I6jydTSfT++oxs1j9RzKIco6JYVO5aiUx6jfVyvMduLKfnDwKum/4ZT5eGn+nHA+
	 mylxoWHwtewLu6dCD568buFJcPK0lSIBudjX8N7I7wY9hLFAKfirAcpL7VVMldgH1YTI0
	 VzZUV4jZn65ydYTMg2ZlLRwBlolcBa3bwa8WWiDaZWRsGZ9bEcjK221dGHX7FnYo94EcT
	 6IkHbaLnOAGY9lWVejyl0A2x48TjG5hQM6XTccWshq4+fCPqnqgoagyx8Fa8TDEnugg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fD53mIum;
	arc=fail smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0794B606A326
	for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 14:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0794B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fD53mIum
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5602618c178so20731431cf.1
        for <linux-mmc@vger.kernel.org>; Wed, 16 Dec 2026 06:55:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432934; cv=none;
        d=google.com; s=arc-20260327;
        b=gQwqb/5oYe+5zIrz7wSk46LMm/e6aM2lK5cYyqNsQKKw3h4/QxH2IHK6u1b7cyswPr
         fkuNR5uURuAfT7zj1YzPl4B/z28zLGebBQwvxiPm0Z+p/U1YAfRYt9F8bPDsLWJZOX1M
         yeuPbrHthDWPKmh5wZCkl0bNLgXMfgN/tssO7E8ks0szlrFFXDFcGw4CoDM1y4NdAzPI
         bZsWDp/OKk88/HriUWetLBcpI0wOa75ZAN2nMLPPtYLgsafJ8C2hHjzTTLczuvGbkP2P
         Mg0wUAofVpQF9Tp7rehqxU2yp1801h2TEc2hp+9uSotE9IVCZqNGCAfWvynoFGahAQyI
         jZ7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        fh=z1jcMSf1Ru7Y7ci9ZyVjRz98FxS6TvQ3jkv7ZltZdo4=;
        b=Asou5Ww6KObFz1P3qCP2PMn8kyxSviHpa9KURjFCYhtQA+7xd0f780RWBC8JsRJtyN
         pLmHia/4gQmgjysbmbTp0179/aPY195QEtL6FLJvBKNqA4GI24gn8IHPxRXOdRCEkR0r
         SOajfi/HzeeIaGeipIKyTCocVjzWZkkIO9B4QobOF+aNev+iCtTvcgqMV9WsRBLAZxmg
         eBwzmTGahh6Lrp2KJG/bvMFsApE2dc3Y1GuP9p7VZEpjHsD8v2BVc0ACZA68PNdWFqBn
         TK0KCTeQMQ5dzYlsoM9bU0K6k0vzKphIE8BOv8+Fgwh/NudyU1ZCLPEL55JrxsizzFp3
         I7AQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1797432934; x=1798037734; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=fD53mIumg4P+n0aZPeUSrB/5WjU5Fs2ElUi/UV0L1++DSZcScTMpa2LMbKzYMsXseQ
         y4HqB+rcYd2ggmT1tCki5Eef/j3JUhhO3xtyzdSG7SiHgzB0dP3yYO4q7t1v813YPcX/
         FGd2il3d2cwkKdYvVuUe4CnX4yMU+vbGVe0nQkHe2O4hH0l6rz0EgOl2PWSphvKCfz1v
         +2+3OedgAxDRZQZKh5cN+OGBW3DmKCzbEcaZBLAWDXkbq1sItZnX8U7bm/6LCK7WzjLS
         WvjEoucHaDxzv3Jn0zss7bRkHonHJNINdt5lB4zugoAiE74wxAloUfUqSWevDW9JjPY8
         Y4Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432934; x=1798037734;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mnkor/u/YVyfgTjAMqQEr38oYBdzrapjTTWPq4h79Hk=;
        b=Mq4Lz7edYb9LqPM1PDHftUduEvgb0hjvMkfomKvqG/Sgq+l5VqmmI55P02OByZSwbH
         u07/6QnNNEZkRlOvsCqHUrXebh9f/P7IPSSfw5IiCkwSg5vtN7U4dhJJMpe5z+cy94BL
         9ytQHitvrkrfOGd3KY0BkzvpigM2jEKQW5O3O0JPJ8VwSV6jXtWUysGkLPaiflWlLmLo
         6DFCUVtzexxEDGJPazZ5VMs5Fsjc2MXLktZ4sPDNtpzl1idTGc9hM2eWKRMLFrnfa1TG
         k6SHv/nefa0/8hssOw+L/H/7TxKAQ94Sab/H9vnk+aZmAmrVnDuNDGlwLnYVg1tjWaX0
         n18w==
X-Forwarded-Encrypted: i=1; AL+hErHXFNgOIHy2BL+Ig6m7YlghZoTo28+He3P8JWWvjabn7hEoM//jaRyEa0Jqs0YRCSVTDYKU7BjzJLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyTcnMggALdnh0RpyckiW5DoixyFYISyc4x9hDzOlvMrX1I8nO
	GyfZBm6FJnsxu/goSe77dm0qo3J6maUjlI6PTJi33QFiAvWIWmBARzAZg3v/eEbzBh3ovvLUXMr
	rp9HlVPTN5Lde8EgAiROLyNCbMnBq/zhNYMeMzn9+Qw==
X-Gm-Gg: AZFdTZcsO0Z9VnqOWGiRI7gltXLHXIrlwir+94z6U7eTrLh2sZMHNMgEfnqYhIUUtiS
	ZvKDGpAM3h+XDmNOUdCGD3xJe32S8x5T7KhPgrYIPojVSAtPHLu1TURlRGlkuPiCjFRGK1/w/ut
	LD1j6mPZ49kSqxM1POgxs0maW56YImOS4PbH5+3ZG5hSRXatzsnplxSRWkf/6jWuc4PHMkJA6WZ
	j9ploVpQAXDOoH6LHXW2wdCea092xVWu4L0oNPlTiilMbmBCQvCaNkG4/WJhGEcE5uS7Vzg6huV
	rWFOwAZqGOKR0PrHOKYJzv1htpJEvT0FHQDpf3ejC8aHgCQN6A4b2PmwHcXXRXk98fwdqLHEWw5
	SJcqjXF5Dxxklwekby3SSFNlTz14Yfs5rdyTI87swI4u61PeC+YNDsnUvXf5PuUqynn+0CA9+5x
	zbKTdWDwvRLd6P9thGvZWYrflXPrnu8y36AXJDFxQbd0+6Us/ehFy0
X-Received: by 2002:ac8:4a8c:0:b0:55d:3795:f941 with SMTP id
 d75a77b69052e-5603dc96357mr41513551cf.29.1797432933945; Wed, 16 Dec 2026
 06:55:33 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-acpi-mmc-v1-1-00934babd69e@thegoodpenguin.co.uk>
 <2ba59618-e537-4593-a840-744b2f26eb4b@intel.com> <CAA6zWZL1bSYNkOsRpANDwHSAK+Cp8GvbXnNHiP9fecA3ZP+Ctg@mail.gmail.com>
 <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
In-Reply-To: <2ab4873f-cc98-418d-9358-df781e06c025@intel.com>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Wed, 16 Dec 2026 14:55:23 +0000
X-Gm-Features: Aa3M54pq1i7jxVbk7lOENptHzstqEfXc-qeTR35cgMOp0fipo-dGFoYv4MedKCg
Message-ID: <CAA6zWZK0rTobMOu-EvBvTfzarDyd859x6pVCfJQ8zXDLKKSf-w@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci: Use named initializers for acpi_device_id
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Hu Ziji <huziji@marvell.com>, 
	linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

> Patches routinely prepare for later changes and say why.  The commit
> message must be able to stand alone.  Yours goes out of its way to avoid
> mentioning the actual motivation for the patch.
Yes that is by design. I can align the git message and skip the cover
letter altogether and make it self-contained if that is what you
prefer.

> Removing an inappropriate comma is ok, but for the rest, is it a
> documented style convention, or gratuitous code churn?
It is just a style convention. It seemed like a good idea to align the
style of these lists with the rest of the kernel's code while I was
touching that area. I ultimately don't care about it as it does not
bring me closer to achieving the goal of using named initializers, and
so I am happy to remove the list terminator in v2.
