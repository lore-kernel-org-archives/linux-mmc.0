Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207661;
	b=M4nvNyS3WgmNt18QMbhAJnhVsf4IiBqOsk7UvawW5Gs5rDtE/6d231CzJGfvVdxb0oGe
	 +rGn9lqInCS+KxLNzk/CyALBWekit+MsHBysb6FNP+Gl4cJ3GmEsp8UK8lVGeqBAh7MXi
	 2em5uoa/VfYRjLGSmUfzi1TmziImdwccNbSi8wF7n8RkiMncFQcsFfOlPRHQYEmduBLpa
	 g7R9JFBTzMVQjXFtf1Jz+DTQcNXiMGoUlaSTcGB5880pvAmqZDLhULWG/sn4Vt4FeBGEi
	 0vRnC469Hgbnx+i7MOyTX1Dn8ygfEq3HDE9QnI/cRnQAQEny7QSeLSeDqHWoKYllrpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
	b=TWsSOAvXZVc2dPwNRArSHj/+JsoIafK0yrYXo1C2kfMVIKrTmpa/MlnRMCS7LRMTNoXX
	 tjIFh7iGiij5SAfPwED1iaRqDrYsaO5tAqWVpHLn6il/jjRRhosuEZDnHDK38h9eFLzZU
	 /Zx33XsTuqy6VhfSQZN7v8pJ9y8kVyMJJf2Pz1DqX2T4ndwGioK7h0DxP9494oVUzjBv3
	 PiGrsVlWnwpij/aGAYM5v7+RweU0RqNtf8zLnUd4TAp8RUbBVbh/9cy0Qtp/4CEisAMAf
	 V0LF3xSCeaULdKkHvjqa8jhKJmuWKk6KKCAiXcWpkYO26N9VL4NPF0NOs70QEysh18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FEA606A327
	for <linux-mmc@vger.kernel.org>; Wed,  2 Dec 2026 10:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lJAAuUfj
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9056522f8f.3
        for <linux-mmc@vger.kernel.org>; Wed, 02 Dec 2026 02:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207659; x=1796812459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=lJAAuUfj8gLH8YA30yD9/KVoSRzUCE/lDOeaTp1adp7LUZb0QLMBU8eS692r+h0jXz
         avreXoWE5xqKWss3WADQn+Qymm6ABoyr9yhjQQrrzrnUcmpp+0VwrgT8vLyzUN3tQ1Qn
         InKWVJ0u5dpW5BxigLZn9H68+noFDXEYxX+w+uEaZgU8PoRfjVr7tioSV8suK4k0ZdTl
         pKc4pfMgulsLJu/2nOqvr5sDqTdAqNGM/ARVGyv47wYIW3PNWn8TC087vKg9I02BB5HV
         bfT+ZPgozMkHWIFrWXZvFFm1elMccp64VoqssQlR245x7GzgUIXKoYNUw/nEWN0F4OnO
         fXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207659; x=1796812459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGXbTkZQ4EXXJvGRiRekSejYYkwW+xyjTUP1UJt0szU=;
        b=oFcy2bWKMA3F2Yov32P26+KrygB+IRu3pWUSNAD38gX3nvTi7utml7+RmmgJ1lmMVE
         JaBLc60ltHSZ1RtWuhSZsGsw/nsW8XWwTJj/8rt8+8GbNVXolfBawEjxTt6fXfT2F7pS
         ds3u/yjpP46ZEazIoSMMzYe6JhY21KO1FLfkR5kdWM3CgBsN22httqgNwwgpG/fIerIo
         LfJpco8JUfUiVWGaVCocadkK51ZtehVZw7HINYNlyivcHtSxHRHbtjgiNsvDFPa74Djv
         XEX3lEJJS5LjkZaBSy+XstKN0jEGe5G0h0t9DyQsl5vM8orwmbUNOPiMxc3powFB/gbk
         IpZg==
X-Forwarded-Encrypted: i=1; AL+hErFOyqIzBf7Fw+Gve6GZACtqacpyGjDlCda+oZwi8RmA9FHtBBKUKaQvNN8sLRLCU8c04znn+7YCYFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MKEPyxcQXYk+mqUnnyDmx8Iahk5GUO1BXZ2gXe4ab0d9AZ9wr
	Zkh8PlcQEYqwTuetNnpQ0S2xAS1In0+2yWGpeHyorPyFYferG82Cj2dtkBpnZIInVLU=
X-Gm-Gg: AZFdTZebDDkrE2bICQOWbPMhoujb5grHFGt5N0P9FOzZEMry2yiPfKsvEOa2VTjQd1Y
	PWsGoDztlsqc1Mtu4jB+xY4gSiKZ6g7j49nKSkwp5sPh/O8eS0egQdEAHQO7LPqm0LR/9YgQyct
	0ZRWJkQX1pIG4m1HePmLhmm3dmAAOI5FsiNrxi+4w/TQW2GN3NzlYBHorqqSxoYDCCc4MqcYAdH
	74m4DSBMKEzVvgh6bw4S7llO8JyMvdgQgWLj2mLlIuVNjg6qqXIPBgB51Jk4QKnqsHIZOMJOtYb
	TvlWTBiG7cYFSAK4t5Aer32peC19knfhHivWS6mmtUTgJPoRkeD/yC5kg3StlptKHYBjDdDoLiG
	M+9nshnRIUgUWRqTJ/PlryWg9DeATP54dZkItOniHihI+JMzTIMz8uVILzjkV7BwZ07LYBcTytl
	hLtR4PRi+jdD2dRU27JkO1ISdbIPM26yPQN38IHVtCvoOc0J3OI7HnjJpVqm9e0Gx75WCwAWd/P
	XjsufC/vY3UCdX10RxGwCTHkFiSX5V7WFABHDUaqfny6ISy2o6hySG1/PwcKRLP2PuNJXNHPajy
	e2qr4RGAck6m87GWqvVcFUo42i98GFW4p0hgm5WXwiOt8jMuYRms/Hk2nV2UysnrNn0GfgVYbZy
	FmdihDPoOJuBEH7rl+c7xixjFFJPLzA4y2qlH4Uedil2TCWiV/fAJc6WT3Rwm0WrICBnFU17cJo
	bRrtnCw8qJwOJqBx+dxU+ggsPdZ/vJedZeVhmAK29JWd0rCQrb/gSI/xamxMGJRs2zgQ==
X-Received: by 2002:a05:6000:2dc7:b0:4a5:bb9f:9c3c with SMTP id ffacd0b85a97d-4abb4c7ac0dmr88885398f8f.53.1796207658881;
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm78473354f8f.58.2026.12.02.02.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:18 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: Conor Dooley <conor@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next 07/10] dt-bindings: net: wireless: add XRadio XR819
Date: Tue, 02 Dec 2026 11:33:30 +0100
Message-ID: <20261202103330.1-reply-conor@aheymans.xyz>
In-Reply-To: <20261201-stoop-dilation-9eb0563bdd6c@spud>
References: <20261119175002.458988-1-arthur@aheymans.xyz>
	<20261119175002.458988-8-arthur@aheymans.xyz>
	<20261119-cyclic-shoplift-fde1709c7180@spud>
	<20261201083900.1-reply-conor@aheymans.xyz>
	<20261201-stoop-dilation-9eb0563bdd6c@spud>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 06:20:57PM +0000, Conor Dooley wrote:
> > should the chip's supplies and clocks still be
> > described as optional properties on the child node?
>
> I think that's probably a good idea.

Thanks Conor, I'll add the optional clocks and supplies to the binding
in v3.

Regards,
Arthur
