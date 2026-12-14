Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281882;
	b=1UigRjXawZOS6jAEOup9HmB40eXjrgXlcIhztgznHDzAzf6ev3DGMr6wJISM2yIyC0c8
	 ykP0WETc8HLBN7Ot6nCzIQW/UQhdFC6udo+HlS2jIPlPmVWZv36hllznIWoDn92vowdsw
	 /QEj8H0D/6ginN7/PMcLNbb7cILxsvo9Hp5QjCph9Q9WAbKhuCi2Fr+N3kBRNKOEirSrl
	 SvDuNdQVKpa2sgmfv8PlyC94Z4wtKN7qAjUS6PkDMslyCWa7VVfBGO1SO6pS2YksAbTQv
	 fGnWkoOmx5TsTqi4Ku//ch0HCw+vSM/iAHrKclBeDvd2YQmXN8U8mPYz43xukaeqDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281882;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cyOgova5lXx5ZjVRHCzlUIoxIzoe7SZKzoxO2o8bnOg=;
	b=FgQLb0cemHJQDjSHylAV20P8GGbuvUpjDcxrqDxU57VSuu1HjaM/p4slvIWZD1o7uFwt
	 IZiGQfbLqso3NEaPSpHTiMXn+9qcoivRkXmwMONctH24xVl84zU+u6C9Wp6ru9muaggUD
	 AwekMx+vIUyz3fuB1mdEYpVo73GU2owklNxEyWrv141uVdQU/9lUAHTfDnaZFhwc02+2f
	 C+B6cIX5RgABV9fWEOYOPt6Wt+PwtEA6/gWze40sHlgv6d9zvxIQlLd+A+8IM39p50Uw4
	 ZWQ1yPa3zJIgsohu8RcMe+7eIfigB3waolKSkUyRZmOfG0nx5dH4v3qJFiYjI/Ck02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErVhoSk7;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E1B606A32C;
	Mon, 14 Dec 2026 20:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E1B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErVhoSk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797281882; x=1828817882;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cyOgova5lXx5ZjVRHCzlUIoxIzoe7SZKzoxO2o8bnOg=;
  b=ErVhoSk7Uen+/qAyxbEqO3qgziWkFkAVntrxlUkNj5ube3znBtHxpU4H
   5q+kmOnNb+01hlSEJ90wc0CYVCOz4YSdQ3MkbSsJdY6s1SpqlDEdD6wzG
   KIo7QF8nesX2fF/6Wl+s2p2APpV8xdfy3rjAzQkxFZp9AYbHas4/T6TOm
   vdZgNlJ0Bj3H6KLxW/xFFhxlg0gE/OzO+xnE1qmrZ8ylH4YQAPn+vTbsT
   eFRQeZHRAEWuK/1warGDCUDk19YMLzKpbfXj5cGPbJIxvaESd1xsTY6Gz
   3Gdh3uzeFEWrIQQ8jGpTremtc0bxmP9pN9GRQ+2+G01ClRWoko/gweVMk
   Q==;
X-CSE-ConnectionGUID: 6rp/r30VSe2L+/k021y2BA==
X-CSE-MsgGUID: bDJyS5K9STuW5KsyjJsfMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6315997"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6315997"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:58:01 -0800
X-CSE-ConnectionGUID: MeqZSMGsQamOI5SQCFkd2A==
X-CSE-MsgGUID: a2iNTKtCQzWo55wRWDeMPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16677621"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 12:57:59 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdD7M-00000000HhD-1KLu;
	Mon, 14 Dec 2026 20:57:56 +0000
Date: Tue, 15 Dec 2026 04:56:57 +0800
From: kernel test robot <lkp@intel.com>
To: Kamal Dasu <kamal.dasu@broadcom.com>, linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
Message-ID: <20261215044902.1rOSFBhY-lkp@intel.com>
References: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>
X-Mailing-List: linux-mmc@vger.kernel.org
List-Id: <linux-mmc.vger.kernel.org>
List-Post: <mailto:linux-mmc@vger.kernel.org>
List-Help: <mailto:linux-mmc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mmc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mmc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mmc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu@broadcom.com>

Hi Kamal,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261211]
[cannot apply to ulf-hansson-mmc-mirror/next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Kamal-Dasu/mmc-core-Add-panic-context-host-operations-for-pstore-backends/20261210-180454
base:   linus/master
patch link:    https://lore.kernel.org/r/fd67a93e58b61e8e3129d5e7d743e7b471918290.1796941054.git.kamal.dasu%40broadcom.com
patch subject: [PATCH v6 4/4] mmc: core: Add MMC pstore backend driver
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215044902.1rOSFBhY-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215044902.1rOSFBhY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215044902.1rOSFBhY-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/mmc/core/mmcpstore.ko: symbol '__hexagon_moddi3' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
