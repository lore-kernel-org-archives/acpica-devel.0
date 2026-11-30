Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057097;
	b=3yfCwXb3f5UTK4ufA5DvLvclUj3XtCvgpF/G95UO5etIi8cVYD7R7efCmSasvYMe7zAB
	 t//ib3A+GC1nHTPWScZR+39+7ST7mydNTzlyiPzBeMKUabSB5gcs5mzCLgNRnKOLLj46O
	 4ABSOHc5zAhJMbpGFwrd438qzns+DVSOIEaLy1PeK0ojQzvp9XHgVg4krFvaMcSRFg5dj
	 COeybWVqQ4eEt200BItEEyq6tpWvKJgUN+mT4lUN0eYxbs24ng5NjohkvSzKNxFbjkEw9
	 nQBaawotO6zEeKxfFEjrYj6ZzyraNN3i0JeAvBZZRvPb8Is8+doRhS3zbFJm47zHwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZjqGnLn3kvNIq1ZfD2RTAGbYfaVLcrN+XyuSIt2Ae3o=;
	b=zdSMfX2iuH55eZO2+ZIPuLJGEujsiPSUAyDI9wt2QWWrerAsAuxGP0oriYJie4usbwko
	 g2VIUQ6spvcKq09MzaLn5jN+Srwgif/djGGg87bsNK6UIEegGa28P9dNlvHQv0tfQ6Ggv
	 7kGvTH5NbdT+iWDEOpQ4rXaguwuk4jsyBKY0KKT3NTurQWpdOliS3jqsouFviG/fwDKzP
	 fxYMx2zgsuFQN5BXttOqVLQ8JbJll8kMJ2vAxaUyn5eZx/oAruzr5QmRJze2LGkRal/3x
	 Qvfdy5dLkeCc3Ab1ucqVlz7zGvwbLlk34tN7g4CQhFPegvDvFJehisHnkX6Qz9+0BDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eqy+qoQL;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3318606A320;
	Mon, 30 Nov 2026 16:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3318606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eqy+qoQL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057097; x=1827593097;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZjqGnLn3kvNIq1ZfD2RTAGbYfaVLcrN+XyuSIt2Ae3o=;
  b=eqy+qoQLb1xq5K+MtlN9cDjP+kp5vqoCmKrkBDuprsHk1b7PfXsFBEgg
   UlL5vybgVF6yg3edVnZkNnhikF2iTWaxPzuiYzC9jKBukxvosRNwS26kG
   SQeVrq1QZcqPN6EmIEvoroqFhIfX5P3mQzkvMuBskovMNxh7T6nIUW7Li
   LHWt3Sg+sXKn03fTLKwsIQSHAM51UJQioXRcmEwU1SJxGlJ6IM3yqWji4
   UvXF+TpsSp8ClRtjk0HutbJwAXBzm97Ngv2uKJimLf4kSHriPKNuyuFew
   KXHu6SfIjvUTKzTB1vLKCZ8r9Ajdm2LwidpvSTH3eBqQFHwX67MBVvC7x
   A==;
X-CSE-ConnectionGUID: nKsGC1ykTninjAtzCBoxaA==
X-CSE-MsgGUID: MSnqifMSRbqpyVfM8lrOuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4862237"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4862237"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:44:56 -0800
X-CSE-ConnectionGUID: PlX77PWdQziu+9lwjAqdXQ==
X-CSE-MsgGUID: rZKmiKTJSiKkCZkGxLfFRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4478265"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 08:44:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY4Uk-00000001bAR-1350;
	Mon, 30 Nov 2026 16:44:50 +0000
Date: Tue, 1 Dec 2026 00:44:19 +0800
From: kernel test robot <lkp@intel.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: Re: [PATCH v6 2/2] clk: Search clocks of ACPI device with its
 companion device
Message-ID: <20261201003418.VGtmNGd5-lkp@intel.com>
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
config: arm-allnoconfig (https://download.01.org/0day-ci/archive/20261201/20261201003418.VGtmNGd5-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201003418.VGtmNGd5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201003418.VGtmNGd5-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/clk/clkdev.c:116:22: error: incomplete definition of type 'struct acpi_device'
     116 |                 clk = clk_get(&adev->dev, con_id);
         |                                ~~~~^
   include/linux/device/bus.h:222:8: note: forward declaration of 'struct acpi_device'
     222 | struct acpi_device;
         |        ^
   1 error generated.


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
