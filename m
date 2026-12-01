Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=38.242.233.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122556;
	b=FJaapYZgiNCMbduWEeVISjDlyt/spsTA6kcuB8WuSllObOOTbdUKE27i7BCLXDdy4S3e
	 ZITZWy/9YMIjg6lrzmE26pV/2x9Pv85rQz9yuEwhlTJtYNfuEqvRgO3EbuOJswR37tP0X
	 aLg47bGmANuh8ftG9zmy6D1BPL70XNFAS09AmMCeYYDuJm8e5QcLse7dvNf/8zEtbZke/
	 LWD9Yj2yCIZrUmhAJoh/jSbhvF/Zom/qJVSa1qFT3c5jDfPsI7RrZFcBMql2/woxzhqL5
	 /QY+d87LEvbEo2S4zTkbWnvByhvA/Bd1SSp57jJcWdD8bOzeTTqPBOEfcYKYpFG9zAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122556;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer:X-Last-TLS-Session-Version;
	bh=g+dTPLNHdIjlDH74AzR4OlO/JZ5Z0euXuDjtRcZBfME=;
	b=cMhR5v3udkRx48vVHSfm+BnMnP5EVvVKcBHQiDhNFIASBnuZeapDNZVqMyhBcQizTBuN
	 9wrTkpWovKp28pFu/jEBouUbQ2NkSloTap3kSYeairIu19uAcIT8NYqMZhMOS9sKyvnvQ
	 odQoctvAapkv/kXLtzndRcjPgkIX4rZyFJFMsBF8cZbrxTS43JCARdl/XTIYNMZFoO54H
	 Z4uSu5/yDEqIHeZIw6VYRjOWJH359u5p5jYZbKv/Tb4fLubvwmuTlZNe15KNCoEc8M+Me
	 g5Us/ptHuQWHD91cm9Nl7ijAW40K7VZkBFHa98iZIToSfzycvZZY/PHbY6NeRvqq28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=merkens.bayern;
	spf=pass smtp.mailfrom=merkens.bayern;
	dkim=pass header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b="ozrs0B/Y";
	arc=none smtp.remote-ip=38.242.233.37
Received: from mx.kappa-family.de (mx.kappa-family.de [38.242.233.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B05606A683;
	Tue,  1 Dec 2026 10:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B05606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=merkens.bayern
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=merkens.bayern
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=merkens.bayern header.i=@merkens.bayern header.a=rsa-sha256 header.s=dkim header.b=ozrs0B/Y
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C9CC1894613;
	Tue, 01 Dec 2026 11:55:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=merkens.bayern;
	s=dkim; t=1796122544;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=g+dTPLNHdIjlDH74AzR4OlO/JZ5Z0euXuDjtRcZBfME=;
	b=ozrs0B/Yjh9ZmV2CUop9aay9bCLllODburWoQLPG7HvYv27c/VWG7+XkH571mcl5DhCSjf
	RpWIpkF8Sr6kB/LpaUhRRzrJZ+g8KLkkEIIeIf2yElyh7xtCW7IKqo5VjtwaxVCKfedASZ
	cqNp0BDkk1NanSjjUj5Psjz8FcjS1pE/EQNn/f+nG7OwVZWwduLgHcjrOcxf1OGx5iLzex
	JConk+NEHexvwK9tLSDFQlIQ0d8hqnhDMJYZeyLGwnmHRfu6Zhq8Btq24YhyiVRrvlrWDe
	T1tD9FBawCt8EIZVVfybtKpkRhdhRQyPf98d1QVtIIqpkHbGY3jiUr5LWf1+Mg==
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Tobias Merkens <tobias@merkens.bayern>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 1/1] arm64: dts: rockchip: Wait after SD card power-off on NanoPi R2S
Date: Tue, 1 Dec 2026 11:55:29 +0100
Message-Id: <2998B5ED-59E8-4EA5-967A-027526B1ADCD@merkens.bayern>
References: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
Cc: linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mmc@vger.kernel.org
In-Reply-To: <y4l6ZwP_SdyhgbQK0CfbMQ@sntech.de>
To: =?utf-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
X-Mailer: iPhone Mail (24B156)
X-Last-TLS-Session-Version: TLSv1.3

Hey Heiko,

Thanks for the quick response.
I have a look at my mailer and also trying to get a shorter commit Message b=
y my self.=20
Then i would submit a patch again but for the rk3328.dtsi=20

sorry for the inconvenience, first time getting all thinks together.

Tobias


> Am 01.12.2026 um 10:49 schrieb Heiko St=C3=BCbner <heiko@sntech.de>:
>=20
> =EF=BB=BFHi Tobias,
>=20
> Am Montag, 30. November 2026, 18:46:20 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Tobias Merkens:
>> On a NanoPi R2S with a UHS-I SD card in SDR104 mode, the board hangs
>> after a reboot until the power is removed. After the reboot only the SYS
>> LED lights up, and the board does not answer on the network.
>>=20
>> The cause is not confirmed, but the likely explanation is that the card
>> is still in 1.8V signalling when the SoC is reset. The boot ROM and
>> U-Boot then cannot read the card, because they communicate with it at
>> 3.3V.
>>=20
>> Commit 3c6f98b6e64e ("mmc: core: Add power-off-delay-us support") makes
>> the delay after switching off the card supply configurable, and its
>> default is 1 ms. Set the delay to 10 ms so that the card has time to
>> discharge before the SoC is reset. This keeps the UHS modes of the card
>> enabled.
>>=20
>> On one board with one card, every reboot hangs with the default delay,
>> but every tested reboot succeeds with a delay of 1.5 ms or longer. The
>> 10 ms is about seven times the shortest setting that worked.
>>=20
>> The devicetree change and this changelog were written with an AI
>> assistant (Claude, claude-sonnet-5-5). The submitter reviewed both.
>>=20
>> Signed-off-by: Tobias Merkens <tobias@merkens.bayern>
>=20
> For that bit of changeset, this commit message is way too long.
> Please try to write this yourself - way much shorter.
>=20
> Also your mailer mangles message-ids, breaking threading and one-patch
> messages don't need a cover-letter.
>=20
>> ---
>> arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi | 4 ++++
>> 1 file changed, 4 insertions(+)
>>=20
>> diff --git a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi b/arch/a=
rm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> index 308e526..cc53a3f 100644
>> --- a/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> +++ b/arch/arm64/boot/dts/rockchip/rk3328-nanopi-r2s.dtsi
>> @@ -27,3 +27,7 @@
>>        };
>>    };
>> };
>> +
>> +&sdmmc {
>> +    power-off-delay-us =3D <10000>;
>> +};
>>=20
>=20
> if this is needed to discharge cards to survive reboots, somehow part of
> me things if that is more a property for the rk3328.dtsi, instead of later=

> having dozens of of patches for each board, after more people actually
> discover the issue and possible fix.
>=20
> Afterall most boards follow the reference design and 10ms on reboot
> (probably) don't really matter that much.
>=20
>=20
> Heiko
>=20
>=20

