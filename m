Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464506;
	b=aUuw/xaRB0Vih3B25uJTIZ9tkw9ymRenBSf5tF+9mbt/nb+OEi7bKv9fo66BXrJbTuWf
	 NEp5lq6dJtbYe/iYQ2Nq1ClKJct5kN/9TmJ+L38ldN0D+DsqwUaxLEMI5j9p8omD/SZi8
	 EAewbC/U8tRNCnWBuruSB0N5xLOhZQ1UC5092yBxb3xTef/8y7p6FvAObvcyGhU7vk/fN
	 ZlBMhLrcSJDqZ8j8FFsCWnpjaKEBqpHuF8FyJHFoZooxpRa/vvqAoZ1I8jX6bt8rCwMwW
	 NUGnXZ28e8dohAfm1MDCpEQpbi0o99lZk20bULMHpv9it0Ju75YCKZI7075F0AalGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yMVl9Odx0uzWqNTdItYb+3iDKxz9/sIONq9jc9zTnRk=;
	b=xOsDn9AMobMz2IrKSrKvX/k1qgZRSVivjPItHodFNAvABhp8LdkK8K+zwdj6cKzFUGAQ
	 hetARnEkpZK5rKKA47cOGj8MaL8wISF64HY4w6PwV+8hYxLn+1iGdfLKLql2ejK2GGb31
	 GVHvvxY7LboqB2kKjfCFzw62NySZvoon3rlFVaLHOS56eVINr+d7c3rard/BRwHwF8kxj
	 /n/oQOZX1NLVRiiC7zDVXzGaQd9QFCErLr57YrseX5tURfq4zMqjbR4Ne6Izlci/1KWeN
	 /q1yHsKo2bwk913PdC790VPC/Y6sYRGEoGgQqZWiwYSZvGmddKrp1FJwprP6XCYdTKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ohs1ji0S;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D060606A334;
	Sat,  5 Dec 2026 09:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D060606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ohs1ji0S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464507; x=1828000507;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yMVl9Odx0uzWqNTdItYb+3iDKxz9/sIONq9jc9zTnRk=;
  b=Ohs1ji0SmD0pOPtvdXYo551xEOcNJiTzTtH5qPOmQTmANTRLC4jYZGLL
   xIi7KgyAOlJnAuMtfw6oMD0hUZFDfXfLvHKVZxtNGDqf3PPv9UPOVlUHL
   UarCG0T/6Mme4KlklOkKnuW+70gP9h6//cB4v3w6ExzMdQpMBr+iFoDtM
   6JfvtwXo4NG5gHbVZbP0z2ZsBbWfgOHuCwydStY6rbmpch96aiNnXM+mc
   YgMaOnAXmbAtHCXjbpqSUtTSJzl9b7HpqwUtetDbuogsbXTgq5Um22ZYG
   CRitJ2Ql/biy65/Dd56GQoBROhHq9BPqAig6rZ+USu8++E4V7E2eMpujE
   Q==;
X-CSE-ConnectionGUID: gr9VA9RuS7C+FYfOF2L/Kg==
X-CSE-MsgGUID: Ft2vXYDlS9eXfUE08iVyLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5378812"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378812"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:06 -0800
X-CSE-ConnectionGUID: oR6ArIqSSxOrcGNk3EKMVw==
X-CSE-MsgGUID: yNoqapRdRdGXwqsIpxztgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14700289"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 05 Dec 2026 01:55:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m0x-2SEx;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:46 +0800
From: kernel test robot <lkp@intel.com>
To: Ahmed Tiba <ahmed.tiba@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
	Hanjun Guo <guohanjun@huawei.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
	Saket Dumbre <saket.dumbre@intel.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Oliver O'Halloran <oohall@gmail.com>,
	Bjorn Helgaas <helgaas@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org
Subject: Re: [PATCH v8 22/22] RAS: add firmware-first CPER provider
Message-ID: <20261204145209.BnvJva7d-lkp@intel.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>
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
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b@arm.com>

Hi Ahmed,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe6ff8d5d675c01793b9f051d16055dd4aa75244]

url:    https://github.com/intel-lab-lkp/linux/commits/Ahmed-Tiba/ACPI-APEI-GHES-wait-for-RCU-readers-before-unmapping/20261203-134006
base:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
patch link:    https://lore.kernel.org/r/20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-22-157aac88560b%40arm.com
patch subject: [PATCH v8 22/22] RAS: add firmware-first CPER provider
config: nios2-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204145209.BnvJva7d-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204145209.BnvJva7d-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204145209.BnvJva7d-lkp@intel.com/

All errors (new ones prefixed by >>):

   nios2-linux-ld: drivers/ras/cper-esource.o: in function `cper_esource_get_estatus_len':
   cper-esource.c:(.text+0x1bc): undefined reference to `cper_estatus_check_header'
>> cper-esource.c:(.text+0x1bc): relocation truncated to fit: R_NIOS2_CALL26 against `cper_estatus_check_header'
   nios2-linux-ld: drivers/ras/cper-esource.o: in function `cper_esource_process':
   cper-esource.c:(.text+0x344): undefined reference to `cper_estatus_check'
>> cper-esource.c:(.text+0x344): relocation truncated to fit: R_NIOS2_CALL26 against `cper_estatus_check'
>> nios2-linux-ld: cper-esource.c:(.text+0x37c): undefined reference to `ghes_severity'
>> cper-esource.c:(.text+0x37c): relocation truncated to fit: R_NIOS2_CALL26 against `ghes_severity'
>> nios2-linux-ld: cper-esource.c:(.text+0x398): undefined reference to `__ghes_print_estatus'
>> cper-esource.c:(.text+0x398): relocation truncated to fit: R_NIOS2_CALL26 against `__ghes_print_estatus'
>> nios2-linux-ld: cper-esource.c:(.text+0x400): undefined reference to `ghes_estatus_cached'
>> cper-esource.c:(.text+0x400): relocation truncated to fit: R_NIOS2_CALL26 against `ghes_estatus_cached'
>> nios2-linux-ld: cper-esource.c:(.text+0x414): undefined reference to `ghes_print_estatus'
>> cper-esource.c:(.text+0x414): relocation truncated to fit: R_NIOS2_CALL26 against `ghes_print_estatus'
>> nios2-linux-ld: cper-esource.c:(.text+0x424): undefined reference to `ghes_estatus_cache_add'
>> cper-esource.c:(.text+0x424): relocation truncated to fit: R_NIOS2_CALL26 against `ghes_estatus_cache_add'
>> nios2-linux-ld: cper-esource.c:(.text+0x43c): undefined reference to `ghes_cper_handle_status'
>> cper-esource.c:(.text+0x43c): relocation truncated to fit: R_NIOS2_CALL26 against `ghes_cper_handle_status'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
