Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272553;
	b=I9WL6sfpGecGUCN90WOAMqqeGgqH5/kloAVEYF95FKmUocFfhAAd9PTnf6aOFALEMHXl
	 6TeprTpDDJy6cAHoLUI7BEXtUed6UJ6xf+jht/OqYSTHhMjFUWp6kOvdjVWAEa4r/2ngb
	 CqxcxiWKWF+7HE79gYwXIyWBYP5BZG2n7aGq9Gs5w2Oc+z6E1Dqoxp9D1aIqdv6uaq6yR
	 YMtAkZm+aYRg57HjPOMVasBXvD8xuib2gxe6r6tm6lHKAhkELNUK2LSpddE9pSrC2vN8e
	 wcD1CxlnpaaknTmOVKw+VVsFsVo1WG/VCyYQlCCV9/Ih7ssw0TAfhWrNFvTlMtWbH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272553;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=RAuOHD1+Dl1HmgIpxWdavNuOqPn5Gf0e9tfBAGDs0fs=;
	b=VFoHMC+j4sHkPmwz+3j+w4YX6DFfdRJqL5M4eJjTSdRtJ8jtS4ZW/KKTLbcruw00qMVB
	 S6RoFH1+TJOTGUglMMocrznzNPEajFnHTWTy3DeYmMp8whNynKFpZYjkOK4B9I6ApUhGn
	 50YnAQLFsWmBfdNR437UsREw3cf6GeRxsEEvr8u0Zy6U9ZPvX7Ywt3EFbzNAfCUuUlhQE
	 vBrYcl8Fdb8e1GB5WW/ySDi6IT6wREg1y3uUXpEkzQYYBkug+V8C+qYySrN1I6gJUjZ6t
	 73CxRl1mJ9qhG0YPSnpHg1o5JpKhRnUR2t+tNVi99ySAZXmcrGhxiGfNkrABswdp/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaT6r5wy;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB04606A326
	for <acpica-devel@lists.linux.dev>; Mon, 14 Dec 2026 18:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB04606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaT6r5wy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797272553; x=1828808553;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=RAuOHD1+Dl1HmgIpxWdavNuOqPn5Gf0e9tfBAGDs0fs=;
  b=UaT6r5wyfZbTyf1c8FtF3/C6QuO4QhTmRxOnr6oJ3E3Atppf9JxQiCro
   BwU6X96r4tWE0bg8Eh5J8ZT3FSzhiLCtpVNO7HwPPUBK8w5l0Cxl8y98i
   kt2fz9rVaa6ZeQMmLl4Lxo6V0bQ+mT1vklNhyA2QPt+4e4BsurDLPNGxP
   LeuL7orAQQ0DbLheE4/u48u0tIi3ff2OFyg0/zyzQxf1hOI7sLnqoH004
   VZ2nJkNuA0cpvl94bLKKKWN7tBxvk+SPqALX55k9u9LvP8vydo1bANKan
   6U/2GZp7XtOzSTkdKUDSK4zx3/b8V/AwWpRXyEobYn+BLyEc+NlIT5knT
   w==;
X-CSE-ConnectionGUID: BzoRrqlbSZC+DzwHRQJ0uw==
X-CSE-MsgGUID: PcB4YuEBTq+JZYGyD7Tm6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6244749"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6244749"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:22:32 -0800
X-CSE-ConnectionGUID: 6JdfiOegQCi7zIArteAvyA==
X-CSE-MsgGUID: GCKk0UVyQMigUTgRRCkJFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17175023"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:22:31 -0800
Date: Mon, 14 Dec 2026 20:22:28 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	ACPICA develompment <acpica-devel@lists.linux.dev>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	"Chmielewski, Pawel" <pawel.chmielewski@intel.com>
Subject: Re: [PATCH v1] ACPICA: Make acpi_evaluate_object() free buffer on
 copy failure
Message-ID: <ayAz5HY7gNuRXCIM@ashevche-desk.local>
References: <5137545.GXAFRqVoOG@rafael.j.wysocki>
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
In-Reply-To: <5137545.GXAFRqVoOG@rafael.j.wysocki>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 03:31:15PM +0100, Rafael J. Wysocki wrote:
> 
> If an acpi_evaluate_object() caller requests return buffer allocation
> by passing a buffer with the length set to ACPI_ALLOCATE_BUFFER to it,
> and the buffer is allocated successfully, but the subsequent
> acpi_ut_copy_iobject_to_eobject() call fails, the buffer is not
> freed.
> 
> However, many callers assume that they need not free the return buffer
> when acpi_evaluate_object() returns an error and the buffer memory may
> be leaked.
> 
> Even though the above scenario is quite unlikely to occur in practice,
> update acpi_evaluate_object() to free the buffer and clear its pointer
> in that situation.
> 
> Note that acpi_evaluate_object_typed() frees the dynamically allocated
> buffer on failure, but only if the return object type does not match
> the requested one.  On other errors it returns without freeing the
> return buffer and the acpi_evaluate_object() change above makes it be
> more consistent in that respect.
> 
> Also note that acpi_evaluate_object() callers need to check the
> return buffer pointer for dynamically allocated buffers even on
> success, so clearing its pointer on failure should not be problematic.

This makes a lot of sense!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Especially I like the commit message as it's obviously written by a human :-)

-- 
With Best Regards,
Andy Shevchenko


