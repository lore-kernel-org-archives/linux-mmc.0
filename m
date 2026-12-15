Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347830;
	b=1pxxhqZKMLQC2eBC4JH/ypOdKo8lOEYwOrcJtn2iL1LQ/+1SzAAbVkgCCNzxpHq65bms
	 ZOQL3yOR6oi52vCqQTtPRTgDQYEfU8o0KG4czp78cdJYWvDWDrphYtcLxXDxa/AIH0HgP
	 0ZNk+1DynStQ8jqja0gc/CneoU3eZFqhfetjLZzBgSdUw1BQQ3OqD4qt1LluHjVIMnqMu
	 7VWPfqMWkyBGsgO0Y8FrHmC2WSenhLWjwxBf+hyFiPu2k8TmtT26UxSC6jG7Z16gniiXx
	 rNfeUvTRDjn/8wEqi0Cqi7jTUml6yaO+ZlzhBnZlSzMDYDh25yGF89g+WdaRxPZowJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
	b=TNkcdIY3cRrm4aaBi43Rszx17xtI9+dat4lFa5JIAylRRplPJQF8iZLzCy0Q3/onjpnD
	 xVeukhN404RNaJ6Fpily0dVZEDeOq6dY1pquW2rwarRxef05mAffa/P8szHoSRssV8Sxy
	 e2aK+vqDMYUK/0dE7BqbW9sjXHdRgLRBsvKR9cKYWBxvyjMOVR1GJClnYOC9GdmmuMUec
	 zSbuoN13ZiNDIIBh63qLF03WrceuYGZBfUDnqZXaDp1fxDGtwNU55HBjaGqvuyH5eZ35y
	 s6dKXVuPlcgO6e5ZUF7z3NhbLmOOvF0e9qQilpYD4WajHO7zr5eZGqtRJeufZCXzreA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D0P/1E5g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E0/U4zaM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1F0606A31D
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0P/1E5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0/U4zaM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14S23191533
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=D0P/1E5gj3dR2lMd
	HwkRN///MMDohGKV/gMCJBUQ8artPU1/oWmfpVWmwAtDgu2NAsMH6MrOoSjVFUNo
	No5ljeaZ0wATJWzYQfK89KmBSUZ6IU0JYuQvJI1HjmSzfaEa2RtBNuAHt0dOW83K
	rY49cEQfDv94rtXlQ/25cUEAATAXck+Ghghv7AxQjfCrE6iXgJK2nybYjemXs453
	8fmYzj/Ip7ki1JboQUbRvNuEK5oenLtxd7957aUyF5L5Ho1qE+TUB/Sul81QR5qo
	znWfTpawmSg9f0Qjp5GYOJ1DdAs8NkwwFBcr/nVosUJB9L7+u+7Rz/skIyjtanxt
	ITx1Sg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e221v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so10268385ad.1
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347829; cv=none;
        d=google.com; s=arc-20260327;
        b=AedWDT8YFEs6e8E+caustWZJzR9fWOHzQ4Gs3dpZm/o6+ecxLp+ohRBDfqoynkrfxC
         L/2nd7uDuonhLutwBzW3QFAnTkIlikP4eKv6qmv/aqC1ahf3ffiiZHQ7zOSdwc6K9+EK
         B58W2MCEoBBgSbxS8UKH4BgAYJwZgp563xCTXnawuwJ7Z2XqL//c5dmhfDpufnM/5fJa
         JlPKgKGsGStLmb3Mar+/IzMQCQhS8NZc/rlTf3+7FwyDu+Y0zApkqj+t6phLXOMvymeA
         /5lU7eMNmspiptRr62GrOUkAbchxKqPsJo+VSB5sUzF+Kz24qU80neC42Uca2PTa6dvk
         t+gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        fh=WT4QIdwJDP+yZ2XEKuNMrt40ywvrVQr+aQov83K13CA=;
        b=nm/O7bNTlJLQSeX7hAECk95Ky1EVmGpCeLb/4QYB41nPj+TEGQa93CxZLdJueSeTKk
         5WNnencchFnsfNNzEiGrGPEa76spfu5I8orbYJgRnH1aldRW9MlYbOGFGqkYtMi3P0fP
         I+YNws9VlMImTU2ItFtl5Zm8+wC3uhfOpaImge8DHWVzcdEAohUIRz8BZ4sfK0SqCCyY
         jHUsRk9brzWQTYFma30qWcSbLyyzCtTgAkbNbUZpneVIMBzz07sGqPmO1BkMEuBz/WGQ
         p/UmCPDxLlo1gw217CneBSnpl9tj2HnYvMVVY5O5TChT+7XNVIyUe1RvlpFr+EXS1mEM
         G6jA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347829; x=1797952629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=E0/U4zaMO/vbhkIEKYPIL05zhtx1yxwHF600tK1jPLu4sr3uxlF1Wtez7eFyLFR4XA
         Gw2+LJH3ivAjCReGJOrVbtEhVIkXuIQA7FUMAnFxBu/owVQY57uOnoqr6yiKg7gSYp4r
         sBGXzcnR7EnU2Y9neV9zReOANz2dmyrJeKUGEn8ZpgYYdJOUVhuzOvzuvkiXxpMF6H3A
         G5MSs96i+yGyb6XXCtYplBkcJZXqfxLr4w/jG9R0D/FTJAhkVzdSPA4ViOFo4qdboCqT
         hG2qxSRNpApoVipEmJnIsovBIR4h4e7X5Ix1nvGW/gMBzb3JODl/xx7yVws2JyekQw5Y
         P9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347829; x=1797952629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=U6/Ehc9jaWkPgS4+mBMOUWWU9eIIommlJcr95BhMUoQO77L4reVYZKVhI/w7ZJARVe
         X3yjoReHDlZ9F4ShKtfV/VsvMhLqrLWo++BWM2kVRI8+dNcYh+MAv4dn4mEcnEoxjFgw
         TmxIEQ63pt11a8mj+Bz8tIG9ada3qbI3/ZTePzu9Um4qtuPcbHwvbmx+i5CTpy+klKHC
         8m9pBTy8YPs+hm5HEeFjOcUbklhi/olMT8OPiyrOHIAQZMvwUIbQB6i310dIl1dYAnTk
         oUpxXLVSdpoxKair69+89KKRCfOcNcifcswEnQxzHgE9XZvqxGnkeSg+L758opP2h4Ol
         Jzwg==
X-Forwarded-Encrypted: i=1; AL+hErFmA0LWGGUq6B2I778UviwcDPfwWPt7Rj5tWVt4tlH59foYBKnvl9sE6HlW6ic8EyLqik6DFVbnT5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD6S/ESZifnYidRKNR/zvvdUiXl0ehi2Hfr7QC25xFRSs6fB7A
	murw52tJBuNLZNHe8Dhgwy8ZLlxXM1SH/BzUJnksgwO4Ox6Fw4PJ+YpppGi7t3H40YXfpUDuLPB
	MLpRRFWsSzkBAMSG4LVKhKzRdQtJw8h3Llfc7xM/rEI6a7/N5ev6tlay4qlXatSXYET3dX5shTH
	eanXP2g0EL8HiSFreHEkF+QDCeJVeLk01Bj0sU3A==
X-Gm-Gg: AZFdTZduhLesXi77sfMcUkScqVQIw+WcT7Xfotgkq9BVvSu2+8NmXFhG0h7FZYAuJVv
	M5i5h2bj92kprkzpKtkt5Lfgz1EXFxQywUGElSdxrzOz3uus3KDM4BF/zjsN2icNUib4HcAUfhK
	+DIOOJ2SIy9f343d6LQZAE16T7pdSD2Gd5rJQTiOaCL+YfuVjQGEEx/DC5eL24Jfufn8Zd
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id d9443c01a7336-2f5047be3c2mr22751965ad.65.1797347828647;
        Tue, 15 Dec 2026 07:17:08 -0800 (PST)
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id
 d9443c01a7336-2f5047be3c2mr22751445ad.65.1797347828097; Tue, 15 Dec 2026
 07:17:08 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:56 +0100
X-Gm-Features: Aa3M54qJQY4-V-9ogbUj8gtvjdWeFY_KmeJHhV9XD77HtWen5QJwAG8ug0A7Ujs
Message-ID: <CAPx+jO9nLgKLHgE63-XZS6xCT5iBCGnC7v2Zw-6km2NY-s__ow@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
To: bengris32@protonmail.ch
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX0fYkxNZJxEck
 w/zXd1u7dcmu6451tumcYpa87g8qGUAZoHEAKcUZh6dYVsPnyEjlSg8ffMcOZec233nMUhBU4Om
 yi6kwBueJ8ftY5YLNCXgd7QSKa5tffM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2159f5 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=zrwDylcZ_elSdy0zgZcA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: O9Un8siRFNAkUpSrcSioxl18T2RhP6RN
X-Proofpoint-GUID: O9Un8siRFNAkUpSrcSioxl18T2RhP6RN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX70kwqcuk7/P9
 ajD2BJv+BVQeI+zioqGfnPkOxaEfIMOMdOC8T88DfI5EXtaHDSlCty9CwYmMMcdRDS7GnTCFXd5
 0b7R/CUP0R4NdGCdDXSLk3hT+HO9cy40l1MJcM9Qlkd8FBuzC45VGuD9SVgh+YaD3gstVzyyIS5
 UJSrytZUiLWeGUXvTllAX00bDY74tRR2i03qTvjl6gbV7zOL6B6frRTMuwNoRpDRnjzJu3VBe+Y
 fVUbMZY5AbYXE9DsfF2kyeOV+pgsjJJKyBBW/UUKefnLJkDHBuRlULV3MknPy/Rb20vj3R8hYsN
 Bc4QomFKccxfMCOu2xXWB6oBB+vP3wLegQG1ekR4LHmJg0D0kL7PkkYsZxdvhDPwgbfWNF/hI8O
 ZFBZkWmNouYcHbR668ASzyy9Pf0eDg1ykt9fQrXVMuyPiW20mkeOZ7+ApynAVRGjuuErhurN+iw
 Uek504pRRq0vOxok1Sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Wed, Dec 2, 2026 at 8:13=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:
>
> This patch series introduces required device tree compatible string
> and platform data to support MSDC on the MT6797 SoC.
>
> The associated device tree updates (adding MSDC nodes) will be submitted
> in a later series that includes many fixups for the existing MT6797 devic=
e
> tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
> Ben Grisdale (2):
>       dt-bindings: mmc: mtk-sd: Add MT6797 compatible
>       mmc: mtk-sd: Add support for MT6797
>
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
>  drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
>  2 files changed, 16 insertions(+)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-mt6797-msdc-support-088b9b4c18d2
>
> Best regards,
> --
> Ben Grisdale <bengris32@protonmail.ch>
>
>

Applied for next, thanks!

Kind regards
Uffe
