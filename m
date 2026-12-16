Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417885;
	b=ADhEBkkmT4Bv3ZkEE32dhFUpxRpXuJJLY8JY6GfcQd8yqZR/onzLRqlHDe1BN+kiqp4g
	 4yS+odUSY4Q3jy4fQYAz8nviBx5xj4xHHFdbn+LYix90EMLDiSfC2zESJpDPBN9/S+Ngp
	 CjvmGvDgmwx5dL8CnESnJdjKvkYLJT7IHQvN3uXA/ud5vPnk3vVPIimJ5RYbtCTA5slq7
	 cU3w+CnFFwGS0CS9Fo/Xyni9Q/RzKKNi8yn0AwGtw4svjNSDduFR/iKvKiIDMpybCoail
	 Nc3NqenKUmynB5R1hydr/aolsEktbm4zdcj/d4d1pnNO71eBNNbR914x8PUvmawU4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417885;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=nnn8N5VSAzjizS8RQPhLzHP9LDxtoWzjSD/FuENzyCk=;
	b=M15ij2+p+ZezR1LTVJyoksnGcNhyfL/NhryGRufni8uBN8GUl9RFjGp16qqM7ODDtt09
	 Cpu2Mf3ppmhd8p4ksoaIiqY3lWZtT/+W7Hk9ZEyalq6lFLFsfi8+nqgRlSzgaQI7Hma1B
	 84qMtLnIaVlibLVgcz+d9GbTGlj00XIYz3ZGlsh3q+gSlev2/9UBDStv4ABiHFIsH3xxm
	 zmTHOL0xzp/mcDmzQPPFa2iL5413OdsTBUzd7He80r2uCvIuCXh3t7psdwA2s2YIU73K3
	 iOYQYMiIEszNdc7Hz2V3BnRz1tCdXZHeyB2fYfnN3LoHaD4oUqGUknICXfnCFkkYraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qu5DcK7q;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72754606A31F;
	Wed, 16 Dec 2026 10:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qu5DcK7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=nnn8N5VSAzjizS8RQPhLzHP9LDxtoWzjSD/FuENzyCk=;
	t=1797417885; x=1798627485; b=Qu5DcK7qybMGJnyitx0VpnsihsU3adlixCD6PRuX87Sf61h
	P8pUhmLIicXIxOFa28ruiJx2Fn3U1G45F8+LIcZENqbk/LocZpognHtx7agkrFth4C6Ws/1T9msnZ
	Y/zGtm7+1lJCIomHxS3BLHZd5XvQaAYiZPhbWKWw1lgJKSGA8IWVU1NvidApZfUdhsvMEKSx8eFyM
	zJjJaNcZSQr8/o+WdJEunGTEmfYP8TyFCP9/chyb/KMsa/z1PS32+sR5FojwyT0pTD3YeZtYZMEZ4
	AK5NHfk7Z9xC6STKmtf54+AV0lalqbhfaudcQa8eCqd6dlSW9Ic/IUQjA8QOtvyQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xdmUx-00000001nyq-22Rw;
	Wed, 16 Dec 2026 11:44:40 +0100
Message-ID: <18f49c7f71ffaa21896c6b3c280046c0fb90df28.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v3 12/12] MAINTAINERS: add myself for the
 cw1200 driver
From: Johannes Berg <johannes@sipsolutions.net>
To: Arthur Heymans <arthur@aheymans.xyz>, linux-wireless@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, Ulf
 Hansson <ulfh@kernel.org>, 	linux-mmc@vger.kernel.org, Solomon Peachy
 <pizza@shaftnet.org>, Pablo Mazzini	 <pmazzini@gmail.com>,
 linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 11:44:34 +0100
In-Reply-To: <20261202103431.3727508-13-arthur@aheymans.xyz> (sfid-20261202_113449_002982_8693BACF)
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
	 <20261202103431.3727508-13-arthur@aheymans.xyz>
	 (sfid-20261202_113449_002982_8693BACF)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Wed, 2026-12-02 at 11:34 +0100, Arthur Heymans wrote:
> The driver has been orphaned. I am adding XR819 support to it and can
> look after fixes, so take it over as Odd Fixes.
>=20
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 6e7b5f6beba4..3ee6e717bfc2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7209,8 +7209,9 @@ S:	Maintained
>  F:	Documentation/process/cve.rst
> =20
>  CW1200 WLAN driver
> -S:	Orphan
> +M:	Arthur Heymans <arthur@aheymans.xyz>
>  L:	linux-wireless@vger.kernel.org
> +S:	Odd Fixes

You're going to need a git tree and send pull requests, I cannot manage
yet another driver with patches.

johannes
