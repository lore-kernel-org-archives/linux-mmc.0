Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347719;
	b=ZyGLYQUm05V9elWdaIeVLDfa3IWNIVAdHPx47hfSa443nFhD5+P28q5J7ZwGt5euLqti
	 GsMqr1yiSE1/3FI4dHeYch6KTPJqAcMlXRdSqU8CKg6r0LdfAWUzaH8PgZKEMM/ldv1ed
	 mUDfO6BtDTmIEpHTmyazANN/15QpviMEZfySpDh6Zy2Y+Jj+HOAwMylU7/gzBxwUAk95d
	 hu7pnHUXMmWGo31sYjbVOpNIez3kvgR5yxSsH+5ehQAv2MXZXndTQSQIT4yNDgGlH/8qZ
	 K/IV9aD6DlT5zuDXjLX3ySIQsocRxicwadC7eXqLxEyiCHk67FjvDuGqtY9lthPAFVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
	b=UnqidMQ8xppTi1eyjH2eE/V1bZdJxTTpv5Tnuc/6KcM2SeFJ7PQf3VCmZlByAyemeR/b
	 OwijlTv5SuslEdbicIl3zw6Rrshg9RhcV+6PskuMWUNrJslmUTB0SYYD9p2TeqzyI+XlL
	 bnka0U2MJoE1azAaaV+fVCw7CVpPP3pd60OURwRahCnDydEvgFYOXek429a3G7EJ8lR2n
	 gOFLYdoo00nlejeyJuLwIoDJXUMdGqe4PgDrXRvPFMCR8MPaG0O75i+MEGgb6Vqhipmuu
	 WJ2TkTxpl6p7ViReDaZ6uPkjUt7eZSywKVsvncA/9RMccUATHE7FpyyEgIUk2cmjrJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wy/kBcJ7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59E9606A31F
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yghrcf6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wy/kBcJ7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ROW351298
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=; b=Yghrcf6XE/CTCyq/
	qmJLCQGMOHlDLlYFr7gw42XQJHv/DSyv6iT1wXt37lRuAFcioWgcKmJIZuaTZ/T/
	t8lwdPUELaNks1jS9mcru9z4V415xlB+Vd0c/yoDvxsyWlDIM2eY8smvzVf3YXSP
	Gh7TPXfWPmreZvAHI6W1NmOFPE+/m7/Ok528g3Kw8MSSicY6HL4E+5XUoPR22QTf
	Bu4Vg0+IlN/OUcwpsQtcYUJRTjhr1t7epdA3DGGHj8ca8oKk4Gxgah3rKM769vTz
	1RkpmfxKOIftupmt0uLeMwKP9BWpSgUf6JbDMFRG+4hB7dh/s8Va9zL1GHsN8MOs
	ukTNow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv2a6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 15:15:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1322198a91.0
        for <linux-mmc@vger.kernel.org>; Tue, 15 Dec 2026 07:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347717; cv=none;
        d=google.com; s=arc-20260327;
        b=QIOzASIneg45cAp9e5UU2PjuWNaiWDXOYK4Nl11rxeKVeAbKsO06F9z3lYqmTSut/B
         pedWgVOnLpEPcjvshfdivyX3BVlKn0kHb6IQrjxsiAXyKOFAfxG79GAXXrdPbmALhviI
         rua7Wc2OGxba61NdMGCUGho2cp6Ny4FOf0DyUkasG8mhfHbHR028pZrh2VB2MsTi505N
         5c2+fSsaVfwry0NxoAftCgIILeE5EabPz/RTmYqZrZUPwO1ErNsQvhuaQuOSNxGXetg7
         FUIK+2pyeXSC8JUXcP09nHlGhxiTr8/UyD2FTEAikaUPSJvb1QbMgeWXsBJyFEzoRCzi
         P6tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        fh=C+ZI1cyuLIq0PHaAKPQlohym3uObg16vOU9pVFePGF0=;
        b=L7/vEdPVwXwY9TZf7h6g/uN6ymtWhm/PObgHJ6vnF8oS9eAx+5XZET7kwOhw/s+iw5
         eMwpqPPOlhW/nxrWzK4H5qriqe02sof25s2PS9hiwkiJtq3tTpMcPLn3zbvBMeLeRoEM
         SNEyFGRexiG8Nq3onWMpOhF6swc/5yzpieiP1JQkr6ci+O+A8l7aCuLiEfWl8FNZ0tzC
         YbRYVF7fz1ntl9+YsH7OnW3CMk+8XYaQ9IyrX7oUnzb2pHobRZwCWO4WQf0+S4ldt3YW
         hhoM2fPdHJ22Dx0SBt7ktflz7Gb6qGbxDMzY8DPtx0zR+62FT6Xq9VbZAHjHjLVyLlBR
         hfqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347717; x=1797952517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=Wy/kBcJ7Y3o0ttrCiZN/jZVk/Ab2QoiYOx8AAUlk1N+XTTdYM8NypvqInHRsD53quv
         65tXA2IfebTEYyunXY/j9jSNEw+aLrNAljma5IHe93d/jhe4NA1Z8AVUyIvwnIwJnev6
         s2W4/HskZ6vODYkJ3BkI6DgSIxZw/6+QUTiOg7xMRe45YvTHSCRW1c/8YNnJESRDIbVR
         gfUqqxdn37IeGrUFK/YVBapAM7PRdo1Ku1lfPjBn3KLgM2M8Mt89QiJtc8+SHvaZayyy
         PfLgHah303xadSFnlp2WnCflQl5bOyJIPu/22bZNFYg21AIVBQxCO3Zk0xApRVBLYVLR
         Eesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347717; x=1797952517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxS+nz3DbAJ5g73t53u0MOibYsMdPAhpoZt3ygcnqtQ=;
        b=ELGqLbOUDhUum+eMyZpOoX1SO9Q33S+WQMtvUKnc9dOli1brmpLFyuxOIDJVJ879uc
         5TFtthQL+JOdNHGuRtFTOOnjszY0fssXfz5vbU5HDANCB+06eCs27qtZ5PhbDwlyOZZS
         0R/0GuLsOn17AHDCRJ7AGEwt/LSmy3RTC42ytvGU/BQrjsoF9sC28DO3IEbkF/XroHCi
         i3ty2jtPcasE4p1+XmUSe0uIkr40abIeHiLV2K0FRqWI6wJ9DvQmzzysHimsUh2jtX3S
         sbmFCEPwqS5iAKjMOFWY06okpUb/4Am8kmJPmX8narjCzacvaP64dialRMrDemFGJNfu
         keQg==
X-Forwarded-Encrypted: i=1; AL+hErEbzaOQz9wcyBPk1RuafO+AbYz0XYJKd8tBkizENRECNwBlQShybvc0LOdiGdptv5a7JKjb1GJuPG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSu1INAhhVFv0kCGQsLdlSo+Ucf2GXx5hmmmqom6hbeyorqCnE
	QGUVoryy4A9nmbjJAv/6Ir45R/s/yRjG+PXvL+1lvvXopl78uoNCLUJHvZEApDvS8aeYARemXUI
	os3gw8c++MbIicuEGU6NAkG+OZlkRzIqa54gJFbGTDICvtFV4ULnPciKD9krtTX32j4KF3re7t+
	DbfQXWbju9VH8BOuldyis1cjy4mkhThyzx6QZJKeZ9YGoGAw==
X-Gm-Gg: AZFdTZcwjqop5SKKcp8+eOkXKrwDkrVX/R+5lsXLZcWoGMSbXGlzhXxiCsf+gO7fsCk
	e4Hqvv2u46cFnhpumpeJRm5y+B29r98QQ5TjUmevdPQUcfOJxNY7656w8DH+sZleGVgUo2YK5i7
	B7ZZjBj7tPFPftVty7QOQ1YPphE0jkkzG/j36QaBERe6rqqVBtGGWFLW5y8os1WU0qpmpb
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr8446499a91.64.1797347716742;
        Tue, 15 Dec 2026 07:15:16 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id
 98e67ed59e1d1-3b8ea0305e5mr8446453a91.64.1797347716237; Tue, 15 Dec 2026
 07:15:16 -0800 (PST)
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208142201.19467-1-francesco@dolcini.it> <AS8PR04MB8820E6C86F3E51D20321F60490552@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261209122313.GA73904@francesco-nb> <20261209124154.GB73904@francesco-nb>
 <AS8PR04MB882067CF6BCDD5F1E229909690542@AS8PR04MB8820.eurprd04.prod.outlook.com>
 <20261210105221.GA52368@francesco-nb>
In-Reply-To: <20261210105221.GA52368@francesco-nb>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:15:04 +0100
X-Gm-Features: Aa3M54qixYAbarkOvymotEZdB40pw5Ads7VIixYb3L8yYJ6frVEGooKB6eyLMi0
Message-ID: <CAPx+jO_c4m68kYAJASZq8mYiYLzpcLoxSgTHKPk8DcPSREukvg@mail.gmail.com>
Subject: Re: [PATCH] Revert "mmc: sdhci-esdhc-imx: remove duplicate HS400 bus
 width validation"
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Bough Chen <haibo.chen@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>,
        Ulf Hansson <ulfh@kernel.org>, Frank Li <frank.li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        "francesco.dolcini@toradex.com" <francesco.dolcini@toradex.com>,
        "linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>, dl-S32 <S32@nxp.com>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXxCNVI1rzQc7s
 2cNTPkzVTf4pUwQBqWSZS/Mm/8JmvNV8+sI687Bc/cfv9XJkFvDysYZ2u7F5Xc4kh2d+7mqxWu2
 qXYQmI8V4Yo6ZPink/mSUOKQJhKEXck=
X-Proofpoint-ORIG-GUID: WAZvaziLovtnMbjIgUNgAyozEHV0LAYL
X-Proofpoint-GUID: WAZvaziLovtnMbjIgUNgAyozEHV0LAYL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7zQz8dRD28va
 YBMBMfHYYnUjYVUVAg86pp4uumFjlSGLFQAw/VQLlfb5lAtbF+MBze44k7+vjzSO3Cjwkbr3Swt
 DbmfS6nImlk6VNtZqFwnHhOSm/qWx/Unr1pc49ZnJzUX+P803/+K/2MhD7OTx4fxNDyXkVkLnvk
 qDU6nr/jA0z4SsOWKzLDefNfs/zqmMIbCMCiBGQXsSiQP+ttRu7zyhpXKeOyyXnBWKzZyQ0B1cN
 rEV2GxabBo0zZRvcSH2z7Nwll7ANRe+beBabNaG11WKTkzRfMQmZ/yjI4kSmBVN+EVOBnoW1E1k
 OonGIFDlsPvd7SmUA3KAQT35r5c0GtQkPBhiQAwNAnjHjSc3H7eJYI+xSqDThl5izCkd5G2swXz
 KoiPfjVTNFxn2P3rmKEGX3NGVcS45HjqXERY6q2vcgHgAep4aQuQop3IXz0U+YSWp9hhGFhyUV5
 Nhp+oJoE3djDNzIEB+w==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215985 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=72X6XYsr2L6ys7SOXK0A:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM Francesco Dolcini <francesco@dolci=
ni.it> wrote:
>
> On Thu, Dec 10, 2026 at 09:11:31AM +0000, Bough Chen wrote:
> > > On Wed, Dec 09, 2026 at 01:23:13PM +0100, Francesco Dolcini wrote:
> > > > On Wed, Dec 09, 2026 at 03:34:33AM +0000, Bough Chen wrote:
> > > > I disagree with you.
> > >
> > > To add some context, this exact warning on this exact driver was alre=
ady fixed
> > > twice, both times with Fixes and Cc stable:
> > >
> > >   1ed5c3b22fc7 ("mmc: sdhci-esdhc-imx: Propagate ESDHC_FLAG_HS400* on=
ly
> > > on 8bit bus")
> > >   81dce1490e28 ("mmc: sdhci-esdhc-imx: make "no-mmc-hs400" works")
> > >
> > > Some previous comments on the topic from Ulf [2]
> >
> > How about change the dev_warn() to dev_info() in mmc_validate_host_caps=
()?
> > This will also benefit other drivers using mmc_validate_host_caps().

Yes, that should be fine by me.

>
> This is an option. Ulf is in copy and can comment. I already linked the
> old discussion on this exact same topic [1]
>
> Francesco
>
> [1] https://lore.kernel.org/all/CAPDyKFpYDSS04bbWC4AKv-O+tEwdeqWNWrENGo-j=
2nWOcaQWzw@mail.gmail.com/

Kind regards
Uffe
