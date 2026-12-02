Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214807;
	b=UrpCLwuV0GlolGsprFY9RqW//KSOuZSWHUy3Cn+q5NM2ZytLLL8Sgmmbgh1jGvTcuS2w
	 lJ7WCFxoMUljHI60B3gcVn2AwUVF66kgjMc9rJCuafFblsaqbAuB7/h5FunH4BxMx/M9p
	 06Uv/kQrgog8tvTQG23xKqnmyinHowUYao2Gn8WAPPhEtpFqAMRA8vWcbtqW+G0vsKewR
	 jzK5n1we1mC8ECDE5pWHHyZ/xVO85WW9zw2LqL76DA2LkaU+gnD34K1LYZkCUSzou52sl
	 DxHgkQFIBHfLpL25o2EA1LnN3WKH2dpxLP08hSr5zwIY47oLeuivM2w1Cgwh4eP7oeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
	b=N1t+f6T0J5y/bvT+nYr/PYNQeY9nEEw5c0aWU3LJ/lArw3cpGnIChWxL5P2qlnBqhdi6
	 gxMvljJFvHxIOPjI88wUydewK0BcdS+rEbbz/7JMyrQx/8cWlf2hSmoyToR9D3cLOrgEM
	 W9dGvQbKl0FaxT+WnRpiiZ6jqEPOVs9EwU64rSLRzEBl/vsC16fs0oZ8TLEDscoXjsvF8
	 JFJWyKFVL9cfzbkd65p/QvPYiK9XFfEvmOynji579J9XgBgDFVC1mhl988ogIQKl8GpxA
	 86iQARQ9MFQ1GqP0gL5pp/UF64udE0X31ToMzhCzY5kW5zb83DG1sQ/Wa1rVXg77EkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B6C606A327
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 12:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B6C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w24pHAlk
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso4514081c88.0
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 04:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796214806; x=1796819606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=w24pHAlk4uma0gqxWDW2AGk+GRYn4zIGiER929cv4lJv7BSOJYkFxUJlqsI1r3FmOn
         COECHJ8wqaO1/8EtRYTrtjvjSaLAU0fNV3qaxJ4USGXLgczzs0Y6EWQWUQeBh21n8YP3
         WIp9snIq4eKCVH3KlDeY9KAEx9F2QkSqeiZsYZ8eArXEUUxtPKVxzaRSHth2/RGMhW8K
         6+Krlat9gCOYktChNOYaNZ1XohnR1LCViNTJ1C3beja/molvinPRKrO9YdBJ/MY3UY0U
         PW7i4WZThaN1JuE3QWUGc+mFBP2k7+w5x5FdS9bGaZl+2qkTXqy1vNq12uR99THXPB6D
         pJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214806; x=1796819606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X3TUL0Y54sZ+jScmqknQw+EpUaDETg5FJS96xvjFo7Q=;
        b=T1Vs+5eTNijXEiA4ZqOtp/4MPtACAJ1yFAPz06FJZ5TkVlZJXV4b0JpphWi7d3/d/7
         eV+5QL3umLPgpyMaF6QJDWv6OYqzM1xvFmfyqnJZrt9zkiWJME/4qyfsxlYdhbGba45U
         QJ9nWHudizXaqs5mLkp/Ln3uF8Hwk52XWlbhPceHAXWbICrHTRYyfPKBbdPQokGz7lQo
         GMb59wDJrFdnjQfP+DEbsFTYtCNn/ZwTIbYjErC7GX5A7AxgM4GRF+MW8KMSvCEaG00b
         Jz2KjJBD0mzkUZ4vmDRBSs/94EI0kg2x8cIMP92b9Mf7YpGf+Vm3bw3sOuJ1Ufw2v6ws
         BKdw==
X-Forwarded-Encrypted: i=1; AL+hErH1dyWk185arEe9UcOWNMo8ohWAUfDDyzodbMbagVv9LSDyNGD+H2U8n/ffqKrPZOPSJi1kqol33pg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PRFEC+WO2YXv+eufJIAivqojVqE+tWDh1BxdbVXB6E4eYinUz
	IuOmU6YPrcYiSTsr3cCii/csRDLClGS1X/ctTO5y7wL3qL+waw4+v4GncGiEscdGc4VSgg==
X-Gm-Gg: AZFdTZd0x4l8O2mwp1yBA1u2aaSQI/L9VaEnVafqveFKBqq6SOWIwejHsbYCRTj4bJm
	NCP+n2tT+IYNoEe/QQh5wzzMflhiBX51bG6CZ8GB8uh4+h+DaplGbDdrob9x8TnPCmMazCFOphO
	OZl+HTVdlqexZRTQ/jMgnThsER4q5Gewt490qKAKTmjqRCRZmAGmr+Cd2UsjuZkfYHZaBzpC5dr
	sEOqIXX7R5QrHFDflk+kNsAVwOiIvqQZayIFTACOndB42GfdyvEqr8Y7vF4BDMKDmek+IFmyL9o
	joJUkxz72JkFIJDw/oJj0L+JtNXlCP5zwMSfV1bwI1Tdk3s51Ur5DmmYsjxoONhLkNzGC+nPz9T
	9fqQrJ+ILfuAD1YUSGm5Naawg/hhA20eOKwhK9oEDOq3GY2jZ4rl24wSL2rq99+CMq9ozgaZtfJ
	aXjTRxuOAtv5Y4PmSsJZTa0GYPsaBd7LnvOVKHhG6J3wR8T2I3NMWs+n+O18iuzczCCqPxQkwMJ
	48sP5j5d2ccoCSUqWdZ4Zgq3N9V5TWkXlggmqQP7IqnQ6S/mg4bDBJpIcrtFr2JFOyuf8xbHg+o
	+Mhv201v5FseExT1iP0=
X-Received: by 2002:a05:7022:b058:10b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b5568a32damr38491486c88.20.1796214806108;
        Wed, 02 Dec 2026 04:33:26 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:8953])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm86868873c88.0.2026.12.02.04.33.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:33:25 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
Date: Wed,  2 Dec 2026 12:32:25 +0000
Message-ID: <20261202123225.45487-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 2, 2026 at 11:34 AM Arthur Heymans <arthur@aheymans.xyz> wrote:
> it reads bits 6-7 of the message ID as an
> interface number where cw1200 puts a link ID,

As I wrote on v2, cw1200 only uses non-zero link IDs in AP mode. In
station mode these bits are 0, so this does not stop the vendor
firmware from working.

The vendor firmware is what existing XR819 boards ship. My series
"[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
from Nov 2 runs it in station mode. Now that the open firmware has its
own file names, could cw1200 also support the vendor firmware?

Thanks,
Pablo
