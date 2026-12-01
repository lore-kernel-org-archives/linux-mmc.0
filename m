Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128076;
	b=BLMHsJjy85zTmtmNj3JgvAv3me/er2iQytI4u2SUmp12IC5stTvldLR+Xz2TUmn1tixI
	 0Y6tnI/xAHw+A9Mi3BdJBl3OZBdO3HtHgCWIGonKEQwjZFG1iNjwQqEYM4hsVyQFQ8tP0
	 VTINV8Ha/N4QhpzSc1Q0rkr2s8INC5WoX2IFVq8m1Sxsri7BwfMXQre4w3EBTkkW21lyS
	 a1zTINWDfhYgTq8zAXmYPpG1Vn27Ks1J+eAStu6t5Pb0iRlbl+YA01QNVJueaqHTDE+k/
	 EdCOAYlZ9WqE1RkzSKwhiO8fDXlSJJ/WtSuajuMhBQ2EaZ2qzIK66ARJ/ASWArpupKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128076;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=rkPZN59no/NeGAesJJjwgWm6a9rlIii9b6JDu9QpUNg=;
	b=gWGJkFOw4u+XyYqBNWhoO3M95HkxckEOfCt3EFWIGSuNwlRfPXud9BjNLUtVW5mNqM7T
	 K8dDA3xPtnpOeFU4NX4gIwBp4sxhs1r+jQM63LuLBhcHXL1oPi9+Dccq5fSAuk486+1eM
	 TbAQNQNKAvEvNCB/wXlUfQzCWm9JTxDgNbEai65gp+NfySHybZj2EVaZTnka30yAfEOt8
	 ctM2og9oKz2KxNeFnjCCtFgRpdEudDuGlUgwSDDbqph7FfcKNRQfiyfvovVBoPkPCoCv2
	 8jc5Prex8LsuDzs8+8l7mFsOhNi8fq0AUZ5VJTuxZU2oHP5ULtTMmooGWv5yWojZi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=1Fxl5bnW;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9866606A32E;
	Tue,  1 Dec 2026 12:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9866606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=1Fxl5bnW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=rkPZN59no/NeGAesJJjwgWm6a9rlIii9b6JDu9QpUNg=; b=1Fxl5bnWe9WEXLqKjmBcOqjPdB
	nfTuIVwW9/uGl19rh/rY1WETcD4GWTanT8+qdlYvTPAkftN739CU3Ur0LNkZJnoiGASncIvUNxgr3
	pKpWQ0MYh+DJeWl9Wbm0O8uxWGs71APC7Z+MiuuxN85cB6f+ayAkOkrk3zQ3qbqmJ7yEFG1cIFg3F
	hfJNGWXayT7LpS1It41XTRstfxO5goQqCVSi8412SAQ9z/on4/s13Ce9oSw1s32zcy7T1ANwh1Lzf
	TxtKE5IdFwQqn6+5WSPDjCSyWQGe4444aLZnemUxXPm34HvwLjKPxXdStICiBpMWJVywQvC7r8LJv
	HKldEi0Q==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Tobias Merkens <tobias@merkens.bayern>
Cc: linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-mmc@vger.kernel.org
Subject:
 Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi
 R2S
Date: Tue, 01 Dec 2026 13:27:49 +0100
Message-ID: <GoQZw9l_R8OZisfbH_rLmg@sntech.de>
In-Reply-To: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References:
 <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
 <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hey Tobias,

Am Dienstag, 1. Dezember 2026, 11:55:29 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Tobias Merkens:
> Hey Heiko,
>=20
> Thanks for the quick response.
> I have a look at my mailer and also trying to get a shorter commit Messag=
e by my self.=20
> Then i would submit a patch again but for the rk3328.dtsi=20
>=20
> sorry for the inconvenience, first time getting all thinks together.

no worries, everybody started somewhere - the learning is the important
part :-) .

The mailer problem is due to the amazon mailer mangling message-ids.

I.e. this patch itself says (probably correctly)
In-Reply-To: <20261130174550.2304-1-tobias@merkens.bayern>

while amazon mangled the message-id of the cover-letter to:
Message-ID: <010201a22d90cdae-7d210d26-ef8c-4326-b6a3-c1b9db5e53b3-000000@e=
u-west-1.amazonses.com>

hence threading breaks.

b4 [0] has a web-submission thingy, which prevents that mangling altogether.


Heiko




[0] https://b4.docs.kernel.org/en/latest/contributor/send.html


