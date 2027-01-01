Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842754;
	b=KlEwqWyPPWoH/gJ0PLsm/Mhcd6LxyMeXS3ZhB1DV5fGEbxbD+EhZRuigN86aNHAgHFEP
	 Prt45QjKz5NzvMazL3/Qg/T8wrppeniQy3lk4MM59mFqpthoNw8YLuwyECQc5ylkuqqxR
	 eFnEqsqNm+jm+KUUlPA3wQu13tYkvdYEj7NvXQbXyZJe+JNK9FEuCmQ7tFJCKc4LLlhrV
	 2xb/iHEgM/9KNXuYEkvIS41EsPr47ONtzqtSclV04NrJ7QBDQ6MfY2Mm7x56+7Lle/iML
	 yJgJ6zG6tswpOyjWrPFG9mM5bQBsisfYIZ51xWODFwn/OG7ka0j+Z5kJDNUa1giyM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842754;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TvbMq228nsepVQ+LyspucCbmyb924LiNlr3UvjPY47I=;
	b=t6sECv6H830ozQcVegA0N6gSvg/m0MdHbWQ/knFkk9vvJT3LcYGQp0KlGjQXe7quVK2G
	 7vsQrK3hHYiCwZ1jTW29tVQjUEWQuZ53WkqTWNL8r1u1Mvemx3Sz2dNlmFQmBWjRZANLG
	 s4S+3LWJnu+p+HpZlpiMy7pVHHMtenxrQAAT09Cb8ve+DP6gtaHVHM92qK6brsrzYI5jU
	 M+LyU9ly29voZ66uf68p4Gqk8C8ClXNMm5GhPD4Sns6VeH3fQbXTxq7Lcc6AExMt3u59Z
	 TnOUNzatDX0/+YDg9eqfA1ugbYs6dePkUX3ncpr1kUslgFTvit52yQpP2Pcoby7TZog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zhwt620z;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C379606A31F;
	Fri,  1 Jan 2027 22:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C379606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zhwt620z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798842752; x=1799101952;
	bh=TvbMq228nsepVQ+LyspucCbmyb924LiNlr3UvjPY47I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zhwt620zBPOEuYnjz9LVGf4sjnW7TTn7DIbIMg/LbzGEMDyIZ4xKZ1ZIG/0Kyy4uc
	 jJngMrM4LPrrmXwiYtk3ZEgefAE6VqgZFMPFJ8rNeheMK7bXyDHXVyvQOVGUkIUTp5
	 vT4dwdqBFupWANIpkNtZgVng2+JbR3/okLHPn221+G2bicxWgz09Qxp1Zkjf88c1V2
	 0khgxiSDi49gYL5O4TAjWTw0cZ8FkqgrG3koX7agQJnVp86R+bITPeLc4v3Q30in8+
	 ESP9v1ILcmXF9kOZ2aSlUG7UXLrjnNZg/23V/KebFEdP0hdERR5BJcCUVL+wVgC0Xy
	 /KjfXCejeh/NQ==
Date: Fri, 01 Jan 2027 22:32:27 +0000
To: Paul Menzel <pmenzel@molgen.mpg.de>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wenbin Mei <wenbin.mei@mediatek.com>, Pin-yen Lin <treapking@chromium.org>, linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] mmc: mtk-sd: Do not warn about expected timeouts of card detection
Message-ID: <eoW4kTsQorZJNs0RBWid6WygadNhHS9-KoSiyf8qGs14XTt3-Y11hZ-AjI9FHlENdQe_eHcU1gk-m2nPXnL16v8gLdarCnALw2coAL4JuQc=@protonmail.com>
In-Reply-To: <20270101222334.160331-1-pmenzel@molgen.mpg.de>
References: <20270101222334.160331-1-pmenzel@molgen.mpg.de>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5a4c4be9240f4c38b401ecaf3e4deda0bcfbeaae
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
Content-Transfer-Encoding: quoted-printable

Hi,

On Saturday, January 2nd, 2027 at 12:24 AM, Paul Menzel <pmenzel@molgen.mpg=
.de> wrote:

> To find out if an SDIO, SD or (e)MMC card is present, the MMC core sends
> commands which only some of these types answer. The timeouts of the
> others are expected, and the core handles them. Since
> commit 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_c=
md_data")
> the driver warns about each of them, for example on the Acer Chromebook
> R13 (MT8173) with a working eMMC (11230000) and a working SDIO Wi-Fi
> card (11260000):
>=20
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D00000C00; =
host->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D80000C08; =
host->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D8 arg=3D000001AA; h=
ost->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D5 arg=3D00000000; h=
ost->error=3D0x00000002
>     mtk-msdc 11230000.mmc: msdc_track_cmd_data: cmd=3D55 arg=3D00000000; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D00000C00; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D80000C08; =
host->error=3D0x00000002
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D8 arg=3D000001AA; h=
ost->error=3D0x00000002
>=20
> Device tree properties like `no-sdio` cannot avoid all of them. A slot
> for SDIO cards needs the CMD52 reset, and mmc_sdio_pre_init() repeats it
> and CMD8 each time it powers up the card again.
>=20
> So, do not warn if the only error is a command timeout (REQ_CMD_TMO),
> and the command is either a broadcast command with response
> (MMC_CMD_BCR), which no card has to answer, or the CMD52 of
> sdio_reset(). The type tells CMD5, CMD8 and CMD55 apart from
> MMC_SLEEP_AWAKE, MMC_SEND_EXT_CSD and the CMD55 to a selected card,
> which have the same opcodes. CRC errors, a busy controller, and timeouts
> of all other commands are still reported, and if no card can be
> initialized in the end, the MMC core says so. The debug message in
> msdc_cmd_done() still covers the expected timeouts.
>=20
> Tested on the Acer Chromebook R13: The warnings above are gone, and eMMC
> (HS400) and Wi-Fi card (SDR104) work, also after suspend. An occasional
> timeout of another CMD52, which wakes the Wi-Fi chip, is still reported:
>=20
>     mtk-msdc 11260000.mmc: msdc_track_cmd_data: cmd=3D52 arg=3D90000002; =
host->error=3D0x00000002
>=20
> Fixes: 9463571b29bf ("mmc: mtk-sd: Increase the verbosity of msdc_track_c=
md_data")

Is this really a fix and not cosmetic change?

> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>=20
> Notes:
>     Code and commit message were written by an LLM (Claude Opus 5.6 in Cl=
aude
>     Code), which also ran the tests. The tested kernel was commit 4282ca8=
931bb8
>     with this patch, further fixes, and an out-of-tree GPU driver.
>=20
>  drivers/mmc/host/mtk-sd.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>=20
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index b7a45d56d897f..755dda5cbaa8e 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -1345,8 +1345,28 @@ static void msdc_recheck_sdio_irq(struct msdc_host=
 *host)
>  =09}
>  }
>=20
> +/*
> + * To find out which type of card is present, the MMC core sends command=
s which
> + * only some types answer. No response to these is not an error.
> + */
> +static bool msdc_cmd_is_probe(struct mmc_command *cmd)
> +{
> +=09/* Broadcast, for example CMD5, CMD8, and CMD55 without a card addres=
s */
> +=09if (mmc_cmd_type(cmd) =3D=3D MMC_CMD_BCR)
> +=09=09return true;
> +
> +=09/* sdio_reset() reads CCCR_ABORT of function 0, and writes it with RE=
S */
> +=09return cmd->opcode =3D=3D SD_IO_RW_DIRECT &&
> +=09       (cmd->arg & GENMASK(30, 9)) =3D=3D SDIO_CCCR_ABORT << 9 &&
> +=09       (!(cmd->arg & BIT(31)) || (cmd->arg & BIT(3)));

What are these nameless BITs and GENMASK? Perhaps use #define?

Best regards,
Roman
