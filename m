Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037766;
	b=L0p1m0O2mDrQkubQSVWEvhC4QI6995T4/D2Jt4+V6pDc+qBIWfB1tLgzmYoTOBKp1pfa
	 KvMQaQ+FFmqoibmgxDuCGwfIza9+haCfpjU0EfEdInqvgK5arKfSeTRtuDFzgVSQJNcVX
	 prfRmtSMWHB9MKhAajvosFldDOlCEEUXa+gbPdsJKWOt3Exc9aMlWd1XzpfkyJB5ibR9k
	 JxlvOqNo7rzIvslHni4BbrmLQpRVJGdXxSjVJbm0E3spUdWhwH32ezLQ2TQZOiCwg7JLi
	 JjjVf6hl/UOL/rU7ZwTDDelyRyu3leH4N4UE4Ih57pdd5UW82IQqONLX9gKHaAJIZNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
	b=NWk08MTBpCRz1+dgs0aZoOoYnu4IM0u3FwL+adokTyqlzK1xQO2w2VxeguAYkOKWRWGR
	 CC2k9KNA4e8rjnN5XjGrOM8Fg0DFHwil/g8Dh55Ba2kVJSn5wDh9Jfp+HRZX5x4tRNMOh
	 S4VPa1KVeKOtVjyAkHTpxTKJoW2IA9rmDufs4Wm6wmHGMDU0yVHCi9ANT3S83TtA8L89t
	 f8b5bi3CXgLCjRRz/GN0i8VfYpXGtXr6xBIVgMXvJjnC2B0rQrhtmYq7x0H7DYb5oMcsW
	 yc6P54psj9Hk1K+mEv4tdDzzNRAZUSyamaq19hvsohsNQdvH02VMoykpI2LF+aLnGdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nx/C+MLW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC07606A325
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC07606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pL9TtKUV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nx/C+MLW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkSc3935371
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=; b=pL9TtKUVbn1uUR2H
	7zvtCT7Pe1Rgpk0JNmqyaRS+Tx3PHb8oteDrtiWKvIUJSNhkOPc7ims67cWogEBM
	oYQYgD9t3IE1pLgdMLKy9kFHU5bbCrXAj79m+ibmCFDcQ2cJ7MTks3StXeRbRuFA
	Jb7jR2YEaIdhRnBq02bwa3e+9pmJafnDBuBpC5mF8n+KE9VeZFPV8CNRwTmqBzYu
	LFKIO/iUdLlDB2OhZ8KqsIkTR2R1DNb2+x59LgNjH1UxnZThjpsMabAMZ+a6Z1Ki
	obqpeamKn/4JhYJ/PtfKcqHGQmU2EcYwhGTzsllQs7H/W4RJBfYecZmMtpserh9L
	3sLmMg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjhvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 11:22:45 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so7029998b3a.0
        for <linux-mmc@vger.kernel.org>; Mon, 30 Nov 2026 03:22:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037764; cv=none;
        d=google.com; s=arc-20260327;
        b=iQaVWwDxO4XaZdWZIPirvDhOn0OsJN+rAE50hAdD9P3l8yDZVLeWhbu9iPFUhj0/Gs
         sDeWIlf5KsWyIxbjP8gVDNuULMLeQJJbKjSHxCAXeoRuwZXM4yxDV34lcIC2vaWj8+cV
         4ZU5AqjwP9C+acvtGEnoVyrb/kDFIRNWrWcCAV3uBMndZkrO3jMZnKIoRRoPPtIiqao6
         dtxZBcC9qQkY7N+1KXWTzCC68QnhUqqSeTxqECnQmVlChTk6em8p6SLGzxgifjnouGrE
         qBZp9iKdGlnxQR3z6QTWVEH0VwCLKaGzqJsjuSnIRNl20O05kcBYIxucCEGoqwT/6MDX
         LWbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        fh=EhFj0nwuqxWz2U+BMgp7nrkUvCgjcY1q5uRaRhLXYDU=;
        b=GiHI+UV0zIjfYiP41ltbX9p0xrEeRW/obwP50DxXjJHxC99Vf4wbDbU2E+Q7TXWqCI
         rPmdH1BPaq+VGOCtOoKwacpseSzxPkapBZHJlMEXcaoI6bpDTii9KXFhA4X9ydFi6Z7/
         eEtgDJNa+Ru5wIoytHHzKfDq1kLNHdKnVKf4bifuIeQHAxhof5TIkUX73188aD7Rjlld
         DqAy+9x+OKsyJqwDxflSBCXOJT/ftIvEF+aBD+Fh3Bvw04OWfND933eY9lgmuAOm+gnG
         LVDbCknxqQBeklDm4c4ogrOgfPbXdKhaf1UDwBmW1/oPg7icIWJyhOXDP4UEry3qp2Kt
         NGwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037764; x=1796642564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=Nx/C+MLWXqB+xBkEKWs31gengBgJC6ECMmm5zvpBMhHY3Xc8ASF3zWYG+myLroDgpY
         ziL7Aa9FESSVs2q4e/5xBpk6XCiwjTLABQUZtQGyz1EWqbfBh9qbFfnSofn/DAs90z9U
         rYFvmqhWK8lDz1qGhFddRNEchPFnU5rqGASs5Y/euOEgAWKP83Ca7U8d9Ng6hn0yDM49
         x/7J7Kg1OBCOSfNv4p1HgIjBhZmeakAn4P80D41VXvdaeaOJX+ZTKlBwVQrf/JaENRQv
         /I2kjN8HEkN0WIRYa7LbSkgUZXGQ2ps4q+mEK3+SkmaAH8yt5O4yJpqvZXiDRdGN7cZ7
         /sAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037764; x=1796642564;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWL6VdTm03uhnR45t3/kV6dfzsTaSmgG2LdtjpT1jnQ=;
        b=KVv5CKBWiKxPi+5BXcp5QSmSbApRdK7r3fkgaQmgnlotENMMky3gbldVrNptmlS79c
         RalNw5go4Zj54rZPWUiBeYyvIDTW58hG0jKxBjtzgUpGOFgcE3abT3ttq3IpDn5ksF/s
         hWM+m/SEEMFyqg+4u3gwEyrmCzDKHO8uJkpGoc3xe162+Xlveb5CaZcgWiMMRxblsDGq
         YsUYDhSvHNamVSn5qJRvoIOimYb/GViucojXgjKWxg3NMnKg66KHmRXbLGhyhfROYQ8l
         21HdmyEcBRnFqqBMzCDrROmov3GGoidD65tL94cwwoFoGL6V/zL022HUifh1EcF6RpDq
         IGpQ==
X-Forwarded-Encrypted: i=1; AL+hErFxVn7kGw32TU+E88mfPUxRA+eN1YuKG+2sDO5zEKfQxuroCaQFIYqQWXYx9IKJFN4vL0bWCGXzCXA=@vger.kernel.org
X-Gm-Message-State: APuU4Z91/ueWAWcSrSPnf0VakV/zJgdiq46rLmv4aEOlCrvUqgThy6DG
	G0j8VVEwe759wA3PYSXdunnp3t1/dp4f8EPZbKjtH+8l7b4tSdsGkd7L94KKy6nRl/v8XeO1Yd4
	RXcuIUmhgsykScG9OdWpf7K4G57VAeGlW0PQ+vcsckEkE7Z1zAq+huMjGmuEszjYVisTmsr2x76
	Vk4gqaIk2fpTZ4vwQcUoUrb8A1UCOh4UljppfrOauRis/dxg==
X-Gm-Gg: AZFdTZeJ65sOm0CQr1rzExhSU9mjp/+C9hfI7RWoyaNv0GMl67AEIU81+MG5ua/O0Dr
	RqvgBOwmVClkK3Jhh8zlXHj09VMXBFMiQ1dnepc1S91onEnw4mEEdZz2faMqbOcCOtDsYugnvj0
	P5bnQqstE70Aw9nCS8mGcWqIlUMy81mePxIYl4TfMxPH6BhbUYv/BLad673w==
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id d2e1a72fcca58-8c87bacc478mr30508765b3a.9.1796037763936;
        Mon, 30 Nov 2026 03:22:43 -0800 (PST)
X-Received: by 2002:a05:6a00:852:b0:89f:7ed5:865c with SMTP id
 d2e1a72fcca58-8c87bacc478mr30508742b3a.9.1796037763466; Mon, 30 Nov 2026
 03:22:43 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109210714.3862-1-ilpo.jarvinen@linux.intel.com> <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
In-Reply-To: <20261109210714.3862-7-ilpo.jarvinen@linux.intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:22:32 +0100
X-Gm-Features: Aa3M54qOMYDN1jpMstqGRUsDch8quc-VFKjnPxBmkcq1moQXVU-3OdgDx-gP900
Message-ID: <CAPx+jO8zsRQ4usGMQX4JSRopVmuDO4AA4hMNpeB96Gi8bJvhZg@mail.gmail.com>
Subject: Re: [PATCH 06/11] mmc: sdricoh_cs: Depend on CARDBUS
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
        "Maciej W. Rozycki" <macro@orcam.me.uk>, Ulf Hansson <ulfh@kernel.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sascha Sommer <saschasommer@freenet.de>,
        Dominik Brodowski <linux@dominikbrodowski.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfXysm1ozdh6Ibj
 dEIL8pPNrY0rlAWNK2Piubz6NDjQmHn6SQlvrEByec8iPeaafYkjAS09nfh67j4rPHtKIeaBq5g
 /pXE+Kj0BI8I18gjxy1nWlgg/V7K6gR2B1AMlrjtqpnIbF7ue8AzVPlZxE/eyWskwHNVJrDfqmq
 aobgh7T1MH7CqR3lVkGVTILHun92Z0LK0KBN4paXZiC2AfKMGSzVt9FyKJK6bbzRpvDU2LtLsZh
 Fy7FPn7dp5KxUahHeHdTOnsdue9lfoxwhI2DXLAwLW7e3678wu+iG+gozNx1+3dA1jTAazGe8T4
 hYnlCDnEW+M8u98+ZFnUuT93frR8taeMrhtOONFxf94mEJXN2amyds9bfdlXzy3BMxGZY76l2yP
 59eQuHg0N6VjUajKbQzcDQ6IpM+BDS3j/Vtg/IeoJh/mTnP4G8Hs1lUKTJ9Qf0j3sbqGsVnGkB1
 t449L0CGXNuV9QZPO8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX9lsvDjJp5pg2
 gWBGkI7YX4LcdWfUo5/8C2OL4+YuYnL1VeAmeTPxq5/LU2lJdZjPmHUYBE8hnRkRiOiY+v8U8fN
 CnYapc2TSC4+/I1QL6lSM3L6Rg+ubxY=
X-Proofpoint-ORIG-GUID: PKmddYbWWB-XYJDq-dPxh4Gwv9uwk4em
X-Proofpoint-GUID: PKmddYbWWB-XYJDq-dPxh4Gwv9uwk4em
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d5c85 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=QyXUC8HyAAAA:8 a=VwQbUJbxAAAA:8 a=b3QJYkDzAAAA:8
 a=qERSdpVT5wi8nVa4vgcA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=ZYrClHXAzI6hOjfCDBRe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300045

On Mon, Nov 9, 2026 at 10:08=E2=80=AFPM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> sdricoh_cs accesses the SD controller through the PCI device of the
> Ricoh RL5C476 CardBus bridge. An upcoming change makes the PCI core
> ignore CardBus bridges when CONFIG_CARDBUS is not set, so the driver
> would no longer find the controller.
>
> Make MMC_SDRICOH_CS depend on CARDBUS.
>
> Signed-off-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>

Acked-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
> Cc: Ulf Hansson <ulfh@kernel.org>
> Cc: Sascha Sommer <saschasommer@freenet.de>
> Cc: Dominik Brodowski <linux@dominikbrodowski.net>
> Cc: linux-mmc@vger.kernel.org
>
>  drivers/mmc/host/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc425e7c7..6b18b66c10b4 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -692,7 +692,7 @@ config MMC_SPI
>
>  config MMC_SDRICOH_CS
>         tristate "MMC/SD driver for Ricoh Bay1Controllers"
> -       depends on PCI && PCMCIA
> +       depends on PCI && PCMCIA && CARDBUS
>         help
>           Say Y here if your Notebook reports a Ricoh Bay1Controller PCMC=
IA
>           card whenever you insert a MMC or SD card into the card slot.
> --
> 2.47.3
>
