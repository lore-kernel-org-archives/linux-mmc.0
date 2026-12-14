Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265086;
	b=Pu2bpbIrmToxABCd1XC5sf9AmVMgzxqjKX/h/2GngIFJnJHhXt8sTUQVC7nrN0YQQlYv
	 +H5ku3EAElkOrTXKXEKVPncjFep/RQebfBDDs/kzTivzPvuBYTGrzZtdWWHJLOBd1fI3I
	 3ujxRc1ppE5vAvuAq3kFCdvJHK6iA9hY8uUkHphlmjsAo2FqKCqOwoRG7lWC0iPF0/VMz
	 mZawEfAlvcNZ5vTEvmdfepNXfXYRCUob7dnjCcZJn54LiVTXaTM29z23XXxVeWo1RLIO/
	 wJw580NhYBJHDFbpTN/LH0t7eku1QOgz52+jlqaJbm4CezOfYLVIQaCSsRnMW/QAmhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
	b=082dtgjT3sLIciQs/2pfb1MVdeMxhjPgRbLc1Jf7v1NwvJnB6h0PYAXeYiqmpu8dg4cD
	 w+45yi8LUqNw4o0oNubZn21GPcqpgsFNhOlolHhNclkd53E6frOrMmh7wa1Bd5kRqJCLN
	 qAYiYXQpygxCQgVt6WMYg88u4ABt5iBsqgUHY/RqjnMJJAV6ZABA4AXQuhb+5h1pLBH2B
	 1jtzhOO8F3uzglhF4NlZDNREAoWF3RF3QIiu2yo+aT2PJizsF6z9/i5A/B5RktXs3qkO0
	 Lvo5GupLfdYMt87MfJZkMfhJr8UYn/Jt/Mb8jvJ2awonQd8zkOFMmM0XC4Wa0yKcuqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRYlsA1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Aenenr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4F6606A32C
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C4F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRYlsA1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Aenenr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB1be1745321
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=; b=jRYlsA1yg6RB1C2X
	NFCY86ZR0cPnaGyaswahawgrwmMXueqfuTpc1+IGrObt75gDnAlhGKhjplzvAm3m
	ElmVdB6LgS26RKvRI7JSqNIcR7bpTzLYMiORUDuXIUUib6rd+q9g5RHhlyemy6vD
	zrFhIOrtuBY0am1iqH5QPXGFgJ137/vjLWhtV7dNifsgcCLXG9Bfl7d3VbBw1g/I
	LyO2E4PWrUXEZHyoADl0MT6uTSoFmkUohd2hkJwznUn+Aye1rh7+DuBbrl2B0DaA
	kzVKLEp6K7sQaSNHFIXiDJ11POgPp466rMp+/1jJhyeJX6lCR03pGcoK1xMnQn4e
	KFf/hA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gs7w7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 16:18:05 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1969392a12.0
        for <linux-mmc@vger.kernel.org>; Mon, 14 Dec 2026 08:18:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265085; cv=none;
        d=google.com; s=arc-20260327;
        b=kmHF0SyahQEpab1WXvwO+sd4RACEtUt92c5AcAMYz+CfOhlzQzKjfBvA0GMkG8UYbb
         Pqa1KsgOKVbrBDBJNuIqi8EjQib68wPUa5T3RssBaWzyM31OCvF+yvDQcnowNhNScZK+
         +5VtCv9zKDoqF5OZ6bE+1VtBPTqTDo7bf1j21TwTEdBLVZvu4qh8RhVyhsM9nZpXuwDr
         Ph38so8p5f6AjyLHzniSD6tJ/vNAWtFA8c8fK2F4xXmHz/zVV5++2cxMV6i0xCCjD1eS
         lsXtKnKyTyBW8tGNYmLlws9RbUcJ/Hjom6aIg+jK/xnH20g1heBEc88EwPVB1O2CxdhX
         4TkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        fh=iqmc7ZdefES3hkgbcUPjyMxMLsgUYHpIh1LN5gvEExI=;
        b=hOiOyWJ8o+0XcN/3nXRgqRUSoICY+O2Qb8OwF5bpbHWy+zer2MiwXJPrLB0h+i9jGx
         pW688VsK7oo4L0dMIkFHLJPGcgnRC4MZJ6SArs9Hrq0aImPBaeELcEFJ6lgTJRmHhxsy
         c6E8Cz0NybJFRKTEQwkDoDewBEakcNPfg2UOK2Z1OHfLP/31tm2+ypRqPrgaBQL7Rrta
         mEdrKKnfNhywvcNIjBgyIRNU9C+pMUSQeu2Egc4CiK69OiCKDdoY2W6vgdCImJNV9Fey
         XVcs5mcA97EYyH64TKrFsI8YsZD3DIKtoHCDhR5MH0wUag54R8uRMVKTVG82jiSvF6+8
         bDvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265085; x=1797869885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        b=E2AenenrYNvVNM9IIBbbc0gOuXI+CebTeybKgcRzlNrteqH0py2q6wKjZRh3X7eYZu
         1IcKsDY1o5zYVdDVNcTNQeIXFyj4kXmlCEpwuZ7l0XBSHokP+ykaofW+Dtd2Ep84p1ql
         JKxDOvY+X80IQnuzyPMEYlz1UR7GmYXFb3gE2waEfZqehXhTBgJl+RdSdFrSHAwTVXD5
         wkAJ2n4ypv6+9ee8PvaOtRcTew6ysAO6iV0bYTlbnFdQf/JMECBW24SXxIAN7Vsyh4bC
         ByBeKb9bOTbmnYj3LWcWlXd35KpTIlejnvr7Lgsy/wEsz7vTO2LrmGg5TMG/a3pSLA2L
         M2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265085; x=1797869885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        b=KX8P55pPCVeLXj6p2qdfk86MaXbDCP1BM7z+axva2Hzrui3SkH/XP/ntra3DJjzW9I
         JWOkfmZzFW/vnlY6eSBRZpVP1MBMNrrtdVq1JPVyCjW7e6mWy6Z4Z76t6wbcjiBfTzSl
         LC0s8uVbYEg8CzKdJddS0KnDHWTTXTKotAEq0v3Y/TNYHtAzumjhFgEbEFKusukvAuLu
         nzHXA8mTeBX3wEVgRE2oRkJ28UxIV7bsXDtVrN+dgOIbMDVC/kaaeiVm98IcJl/cTEzD
         TuxhNbp4a+MGALn5Ko8i5ng+V8MK2Budae6Rd7lqcoVVub9lBOmLvoZ8b/jTp8KZCapd
         dRxg==
X-Forwarded-Encrypted: i=1; AL+hErEyyx5Rb9yEzJ68XgcqfJc4tTSGRkBN8hfs4xK8qv1e7hXqPXCVCdkrZu6twO/8JVs1SuKtzjbdWaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OSlb8D6p+IS0/yYrdJa7+p0899CiALsUtapsEusss7LA2eZMU
	5s0CrA/3gLkzk6vBrwuEOiGw2I3pyrGxdbb7qgqSxRa3JuUeV43AJ21Y1+Wfp/x7r56qJ95Irwn
	I3FO9dI7XAPOXbxu+QZYTDlD2+XEDBlvylv0w2f/l7izMPQzFycS5Ob0BzugEUCj3SC7qip/ABW
	QZvo2ok8N9hxJW0j4mY4QoJ45sSkYfvIvRRRXUug==
X-Gm-Gg: AZFdTZdxQCKpf/2MAuQ1CCl2Kr0UbhFyQQT4+QcKy1b3IwF/u+3zd6vSyvA1Nl6YTmo
	9Ee6OiI/xWfLVEXltUwN4oHkYjv0C6aLgJBw7WJXBPGo2KQsBMyQJuZbVZ0DbKThWg+/RLUx7GR
	Ph5gz31RS0v/eDBC4UpkFZJyt2JOtG/dK/uG7RrolMgzBd2GgXUce4b3br1Z85ni58qX5d
X-Received: by 2002:a05:6a21:9198:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-42341a26191mr5840539637.49.1797265084767;
        Mon, 14 Dec 2026 08:18:04 -0800 (PST)
X-Received: by 2002:a05:6a21:9198:b0:41e:a0c0:1235 with SMTP id
 adf61e73a8af0-42341a26191mr5840508637.49.1797265084305; Mon, 14 Dec 2026
 08:18:04 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
In-Reply-To: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:52 +0100
X-Gm-Features: Aa3M54ogmvB_xSBcDrNs3rovolQBw_ixy7jmzH5Yk5lSCry5-Ddg4CHGDO5OBCA
Message-ID: <CAPx+jO_925A6-zKWofvnOHYLkB334_F9qewr6FaUJX+h4VeY1w@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci-s3c: handle interface clock enable failures
To: Jiawen Liu <1298662399@qq.com>
Cc: Ben Dooks <ben-linux@fluff.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX7DDz0UvSYQ7t
 XDLZ6Wxdtfgt2WVMAbesVovTx//5wf16uvH0ZeVYASW+AaTq9jHXefunzqvaw8y4O6NLJzKY3Gj
 Q5lXyTp/ZvJzNocmLmbWoEXTDzLXtGEPA7BIRc2jP4umNLe54DKtl5amewtUlSYsrcpvRkfqaGi
 4+DpahvhCgoSZE2wzjf7cF11i7Tn2hKhTa8doP3dT2B1MZJceDh0xz8RKg48GEDSP/k9JxaMKHU
 t+JHLWQ9j9/4Z7PyEaNmFYjeX8/GJoFX6MGPt80oKmK27VR0o0zeA7QB2yUTpvVRMh7MuRTBdQ+
 +maSVpd4YBeZz8atFqzAlbFh4As1nwbjMOMpqQXFCP6RTDT5Lyl3Ce0WeI8E8p4q7o0LJDfOq29
 3S0KmDjKJE6JN90tvEYlLql12LBWa4Ixp6GwZUvk/mhI2Rtm7oqxvzbEmFDIFceJCOyGfv28HYS
 VpSI09NiR3Am5YNoYvw==
X-Proofpoint-GUID: coqy4-PwtvHVz6yCglfjGenH_Nn8GMNv
X-Proofpoint-ORIG-GUID: coqy4-PwtvHVz6yCglfjGenH_Nn8GMNv
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b2016bd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=dZbOZ2KzAAAA:8 a=Bmm7XzFuK-6vwQyRbqIA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX8Mzfgax9q/o0
 I5xuPRD31/4P/prgKnRxiX6N2U9Xv8ZNTpTpR3W4h4buImKznuHML0KHWeuRAdIK/ILtgcV1h9L
 sHPmSZZbpQnc8V9PlljH0SAaoVrqajM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Sun, Nov 29, 2026 at 3:26=E2=80=AFPM Jiawen Liu <1298662399@qq.com> wrot=
e:
>
> sdhci_s3c_probe() ignores the result of enabling the hsmmc interface
> clock. The clock helper unwinds partial preparation on failure, but probe
> continues into controller setup without a successful enable. A later
> probe error also reaches cleanup that assumes the clock was enabled.
>
> Propagate the original error immediately and leave the successful-enable
> cleanup labels for paths that actually acquired the reference.
>
> Fixes: 0f310a057feb ("mmc: sdhci-s3c: use clk_prepare_enable and clk_disa=
ble_unprepare")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/sdhci-s3c.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-s3c.c b/drivers/mmc/host/sdhci-s3c.c
> index ca6120adb21ed..e847ed93a42e9 100644
> --- a/drivers/mmc/host/sdhci-s3c.c
> +++ b/drivers/mmc/host/sdhci-s3c.c
> @@ -534,7 +534,9 @@ static int sdhci_s3c_probe(struct platform_device *pd=
ev)
>         }
>
>         /* enable the local io clock and keep it running for the moment. =
*/
> -       clk_prepare_enable(sc->clk_io);
> +       ret =3D clk_prepare_enable(sc->clk_io);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to enable io clock=
\n");
>
>         for (clks =3D 0, ptr =3D 0; ptr < MAX_BUS_CLK; ptr++) {
>                 char name[14];
> --
> 2.34.1
>
