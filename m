Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131913;
	b=LOSibNvl2b61U8Eus9G2NwqC46G6H2BkqT3qOdb/05N6OMqV1MWz+ITj1p5tLiAwr0tq
	 wiZh5OmgfbAeLvsJMab2fd1pM/yTpC52A9XqAeUcwrI/xE8lwCHNXdrHLNWg3dmxqOZev
	 LpKqHWOpqIIl008Qwirs1tB0zBGtIc0sljIEKcIt0+0d0sCoVe5O3fK2t3hTJBv4RDDxs
	 BcR5UvY3K824yAzWyuLwwsYS62QaksK+Ja3DvoHFaYQHQWuM/YdmGIaVsj2d+S1YlI4wn
	 mb3CjbwTQtanp9gI+N/VLmlSxxgQkjpVzrCQmnF+8AcDeRCwsQNU0houjdijyAho55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131913;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ORvUaCFseXClAewX3DbMotyUg77liYxiObFj5HTpeYw=;
	b=LaSXpJJElsNnFprkURLQ5op+XsdhkWfoiZD4UuXKSJMmfyTWZasfmy0BHWGXU9RtgDSl
	 1czIhnWBlofIIPoMIiUZs2YltXsvrd9EAHYHcbc+dmlGEekC2dF/Xc4rNrCGT83unMUU+
	 rfd/4yNQ+F2Josk5Sbatt1u12jBFqdGWkd9My7BiWDps7JJlPXKjxgd6SyOQsSt+U3GwI
	 koTpB/Go1X9DYJrV5SOzh1iXI34WbgHgXhWUJhAIoid3RmKMBJmfa4PkgYrj6NxcfPXFM
	 pMOGwp0qbIKVPVoTIoVQASCU30yPiNnvb3RHhCHE8Phd74+OOOMKSW2Lm4uW23TkUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y9eoXRxy;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 825BF606A320
	for <acpica-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Y9eoXRxy
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7D0D152B;
	Tue,  1 Dec 2026 05:31:49 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E75943F7D8;
	Tue,  1 Dec 2026 05:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796131912; bh=790/pNF4rFRU2qhD6Pzb5Psq09kpLF0fWT15zooqBHg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Y9eoXRxyndLlIbOK3SpeJU717f/YHLToVf2Dq4yfGSoefdgCQVFCEgSM9vzdawx4o
	 /Lgwd28MaebqTNHNDbeoLZ6Yml44i9S/z7t+yW0iK09ozkEJdr4FiTWDb/CiO+oSc+
	 LFr7gbZipEnyWLyPAQPJKWR6leraxb8Guc7RBvmE=
Date: Tue, 1 Dec 2026 13:31:46 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <aw7MQsqblpjwrYhZ@e129823.arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
 <aw7HFiB-fgaf69_R@e129823.arm.com>
 <20261201132430.GD1856591@ziepe.ca>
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
In-Reply-To: <20261201132430.GD1856591@ziepe.ca>

On Tue, Dec 01, 2026 at 09:24:30AM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 01:09:42PM +0000, Yeoreum Yun wrote:
> > > Could you make the above a helper that can be called from
> > > arm-cca-guest.ko instead of making it an SMCCC driver?
> > 
> > So IIUC, Do you want to move the abovce not under driver/attestation
> > but under driver/virt/coco/arm-cca-guest while keep one smccc device?
> 
> He is suggesting to just use function calls instead of creating more
> struct devices, but I rather like your solution and think it works
> better overall..
> 
> But you don't need to do this once my other series lands since you
> will just extend the existing arm guest attestation driver for MR. It
> isn't a new driver.

Yeap. I saw your series. once Jiri's patch and your patch merged.
Let me post next version.

Thanks!

-- 
Sincerely,
Yeoreum Yun
