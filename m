Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058970;
	b=z3MT0MFwxz8GSCiN/SV+jXeY7rbTHhhFhFjFm4kKdmf5BniXa9BNimAryPWoLhw8kn+7
	 w1xzvrhWqlDRz8eVdlEafp4PVq3eGKRgIjJ59/1EcJJkvDWwEGBy1LVhyjURL7GaZ1hnw
	 w3sajVNy8VK5wU4efyWnzNnUk58qmCst5ZV1Kg3tmMWaBT/pxTCBezjHXZTKXwPBaR5EH
	 KSTPxymBvH2JMjNvH/xZWdp8Apz2kz0K9RMRGn8+rF1HRdICQTPfpiyRxcYEZNQD46JxK
	 59Lh3jVwxXGU4fcA++YVcmWmbnsneF+5scfapCEougdWI4QALgI84iPaOp1rdOOlCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BEzbaD7l/tdsirclobc5BohmT/Kdw7rnnmO4mXGTEhY=;
	b=iVp9D4nzyn0K2+xI1JRvLAeiP870qKv3tWMGQof2EHimX+HVUP9Jh2VA/AC7njqrDWpR
	 U5HQcLkLgCj9C+F2gfhHKLfLszR37vzPKFu19SFMbKMj7LLttbhNLmlodnIjZQgOZpvJ0
	 X9yyLUJrEz2KqWVdOQtxOUhGTfFrty3ki2sNJB/RPfCkfWv6+WP8n+abI3/t59/tdPCqp
	 TCSY/qyKFqIL+P0QHgQ7W+TtU8spUFNOq7JqvCr0GUH/4eUhQEwJq2OB1bzs3sOs7PQQH
	 niWnbQigDuMPr5YBCUKCQvU5vor6yyP2wJHWTCYU9KSDydrE08iWR0q8kv2FVUM75Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IHJMsQlZ;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD43606A31C;
	Mon, 30 Nov 2026 17:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD43606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IHJMsQlZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058970; x=1827594970;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BEzbaD7l/tdsirclobc5BohmT/Kdw7rnnmO4mXGTEhY=;
  b=IHJMsQlZ6a9FLAa1AS4Qe3Ia3X6k7GiBorUG46ecRa6dejiAIyrrRgW8
   gnS4qAFupCMEIsRHcsMHtdO/PTBNYnNYj49aEUNyv+3QAxugml7FgZgCv
   MHG55p+d5rkgjTTDMsX/T6z410LoLVmK4CEI1L+7OhIRrT5or2FnhH05R
   mAjgiA5lu/UJpSD0yS4nINCJbLEhr72P98/g8rp5jBdYLRbRZ2DRCCNfd
   VwF5b7daoTkYtKJNxd+3uQx1ioYsLi19cJXXHNu8y9zCTJw6/OKi23hs8
   6p/GCRO9otOfQUsJ07P3yEMsSrql1f9oyBuaf+c0Lx1IEy7YJopFTu2jP
   Q==;
X-CSE-ConnectionGUID: 5+lNcG/HRhGctlI0Ln+5aw==
X-CSE-MsgGUID: DXof43+yTx66agbhH5HmgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4806935"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4806935"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:16:10 -0800
X-CSE-ConnectionGUID: OprP2UMCQ/2w9yIvkiEf1g==
X-CSE-MsgGUID: gf4ie8kTQBCBQusmckdW+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13289975"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 09:16:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY4yx-00000001bEj-2GiF;
	Mon, 30 Nov 2026 17:16:03 +0000
Date: Tue, 1 Dec 2026 01:15:30 +0800
From: kernel test robot <lkp@intel.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, acpica-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: Re: [PATCH v6 2/2] clk: Search clocks of ACPI device with its
 companion device
Message-ID: <20261201011220.DsUj74jS-lkp@intel.com>
References: <20261130122827.157946-3-paul.cercueil@bootlin.com>
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130122827.157946-3-paul.cercueil@bootlin.com>

Hi Paul,

kernel test robot noticed the following build errors:

[auto build test ERROR on rafael-pm/linux-next]
[also build test ERROR on rafael-pm/bleeding-edge linus/master v7.4-rc5 next-20261127]
[cannot apply to arm/for-next arm/fixes rmk-arm/clkdev]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Paul-Cercueil/ACPI-Add-basic-support-for-ACPI-6-5-fixed-clock-resources/20261130-132826
base:   https://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git linux-next
patch link:    https://lore.kernel.org/r/20261130122827.157946-3-paul.cercueil%40bootlin.com
patch subject: [PATCH v6 2/2] clk: Search clocks of ACPI device with its companion device
config: nios2-defconfig (https://download.01.org/0day-ci/archive/20261201/20261201011220.DsUj74jS-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201011220.DsUj74jS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201011220.DsUj74jS-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/clk/clkdev.c: In function 'clk_get':
>> drivers/clk/clkdev.c:116:36: error: invalid use of undefined type 'struct acpi_device'
     116 |                 clk = clk_get(&adev->dev, con_id);
         |                                    ^~


vim +116 drivers/clk/clkdev.c

   100	
   101	struct clk *clk_get(struct device *dev, const char *con_id)
   102	{
   103		const char *dev_id = dev ? dev_name(dev) : NULL;
   104		struct acpi_device *adev;
   105		struct clk_hw *hw;
   106		struct clk *clk;
   107	
   108		if (dev && dev->of_node) {
   109			hw = of_clk_get_hw(dev->of_node, 0, con_id);
   110			if (!IS_ERR(hw) || PTR_ERR(hw) == -EPROBE_DEFER)
   111				return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
   112		}
   113	
   114		if (dev && has_acpi_companion(dev)) {
   115			adev = ACPI_COMPANION(dev);
 > 116			clk = clk_get(&adev->dev, con_id);
   117			if (!IS_ERR(clk) || PTR_ERR(clk) != -ENOENT)
   118				return clk;
   119		}
   120	
   121		return __clk_get_sys(dev, dev_id, con_id);
   122	}
   123	EXPORT_SYMBOL(clk_get);
   124	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
