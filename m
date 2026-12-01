Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130589;
	b=BOBs7A4ZFQ0aYFzJVtDkB1kIoBTt5infnXl4nkbvKfqbQaKGa6IsXeRHAs6aQ3yrKPq+
	 +ITEk36+Dbo8OA6cs+c/kN9kzlBdEe3RTejm+RpcAqsta4Lke+1AiOW+vleBeUrHb2PRK
	 cCHKmL29pmN8vs/rlXAHmNSXS0C7sn/X5RoNdv7VSP00soF23jXJgjjy+lVC6H0hm4L6G
	 ONAidHO6NDgvcEA4VQZi72ehGE+X7lRUaFBmHscxqpP7rNrbc610RY4JhQTmBIyLNwd0R
	 dt7dS3RhbLOYYSrYPToOKA47Fd/EmP9YSs4ZFXPx7+y9W4PIGgFjTs/zxhRdLwa2OQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130589;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DC4a5w2Z2HPHOKjOlxORLX/Q56jmd9GS8p5L15BGEgE=;
	b=YBQGOsJ9lz3suppXKi6/nvBnIr7zPWLG3TvYDz0z7zACt5Qoz51+F0WRUTSazLjNooM+
	 gMaoW7F38/Zok7klY9C0xu8ICPeVx/bu3Hlm0GBmawqhEv4Em1ujrfMvHcpfu4Wqn2eQj
	 h6hOijdhjYAWReZ9shibh8TfIyf6bx4mgqkOjF2rF5/oLEGy50G9enYmfQa8ysFA1Uylb
	 ePCQDdKHQqtWXJ2O4/t0Gy6Mog630qA9NHiwMKwqLebVr8D4i04iPgczz+CIIKbdVI0j0
	 eQE8g1LlCwIPro6z8w1KbHS8mVqsSxgfVTKzeGa/W0fwZiYsjCOyqFQVTCHuLRWg4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Mdvp8C/z";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2872606A320
	for <acpica-devel@lists.linux.dev>; Tue,  1 Dec 2026 13:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2872606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Mdvp8C/z
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 32BD0152B;
	Tue,  1 Dec 2026 05:09:45 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 54F423F7D8;
	Tue,  1 Dec 2026 05:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796130588; bh=nedqgT3IpP6JTwCIca23Lsxz0hFXjakAv15QZXvgwMg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Mdvp8C/zt9D8IIRKv7LMqvX8az4INlszPUXMlozHl+VrsU6Byk7gWgIGMadqxyCbg
	 KJ5ghjV9F5LhImuA+ZG3HhAlaBTMFPt2IviV6mFM3IKoIzlDl8pbp/Vea+/UH4xUz/
	 OokzVqBLSi/pc6+lvJ5qlXLkPF4mvFDA24/QnTLg=
Date: Tue, 1 Dec 2026 13:09:42 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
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
Message-ID: <aw7HFiB-fgaf69_R@e129823.arm.com>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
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
In-Reply-To: <yq5abj755g1o.fsf@kernel.org>

Hi Aneesh,

> Yeoreum Yun <yeoreum.yun@arm.com> writes:
> 
> > Introduce CCA Realm Guest attestation provider for retrieving:
> >
> >   - RIM, REM0-REM3 measurement registers.
> >   - CCA attestation token
> >   - CCEL event log
> >
> > used for CCA Realm Guest attestation.
> >
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  drivers/attestation/Kconfig               |  10 +
> >  drivers/attestation/Makefile              |   5 +
> >  drivers/attestation/providers/cca_guest.c | 582 ++++++++++++++++++++++++++++++
> >  3 files changed, 597 insertions(+)
> >
> 
>  [ ... 507 lines skipped ... ] 
> 
> > +static int cca_guest_attest_drv_probe(struct arm_smccc_device *sdev)
> > +{
> > +	int ret, objects_count = 0;
> > +	unsigned long lower, upper, digest_size;
> > +	long max_token_size;
> > +	void *eventlog;
> > +	size_t eventlog_size;
> > +	struct cca_guest_attestation *cca_guest_att;
> > +	int ccel_obj_idx = 0;
> > +
> > +	ret = rsi_request_version(RSI_ABI_VERSION, &lower, &upper);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = cca_guest_hash_init(&digest_size);
> > +	if (ret)
> > +		return ret;
> > +
> > +	max_token_size = cca_guest_get_max_token_size();
> > +	if (max_token_size <= 0)
> > +		return -EINVAL;
> > +
> > +	eventlog = cca_guest_ccel_init(&eventlog_size);
> > +	if (IS_ERR(eventlog))
> > +		return PTR_ERR(eventlog);
> > +
> > +	pr_info("CCA Realm guest RSI version %lu.%lu\n",
> > +		RSI_ABI_VERSION_GET_MAJOR(RSI_ABI_VERSION),
> > +		RSI_ABI_VERSION_GET_MINOR(RSI_ABI_VERSION));
> > +	pr_info("Maximum Attestation token size: 0x%lx\n", max_token_size);
> > +	pr_info("Eventlog Size: 0x%zx\n", eventlog_size);
> > +
> > +	cca_guest_attestation_evidence_objects[objects_count++].max_length = max_token_size;
> > +
> > +	if (eventlog && eventlog_size > 0) {
> > +		ccel_obj_idx = objects_count;
> > +		cca_guest_attestation_evidence_objects[objects_count++].max_length = eventlog_size;
> > +	}
> > +
> > +	if (WARN_ON_ONCE(objects_count > ARRAY_SIZE(cca_guest_attestation_evidence_objects)))
> > +		return -EINVAL;
> > +
> > +	cca_guest_attestation_evidence_caps.objects_count = objects_count;
> > +
> > +	cca_guest_att = attestation_alloc(&sdev->dev,
> > +					  &cca_guest_attestation_provider,
> > +					  &ctlv_attestation_cca_guest_family,
> > +					  struct cca_guest_attestation, att);
> > +	if (IS_ERR(cca_guest_att)) {
> > +		ret = PTR_ERR(cca_guest_att);
> > +		goto free_eventlog;
> > +	}
> > +
> > +	cca_guest_att->version = RSI_ABI_VERSION;
> > +	cca_guest_att->digest_size = digest_size;
> > +	cca_guest_att->max_token_size = max_token_size;
> > +	cca_guest_att->ccel_obj_idx = ccel_obj_idx;
> > +	cca_guest_att->ccel_eventlog = eventlog;
> > +	cca_guest_att->ccel_eventlog_size = eventlog_size;
> > +	INIT_WORK(&cca_guest_att->state_work, cca_guest_state_workfn);
> > +
> > +	ret = attestation_register(&cca_guest_att->att);
> > +	if (ret) {
> > +		attestation_put(&cca_guest_att->att);
> > +		goto free_eventlog;
> > +	}
> > +
> > +	dev_set_drvdata(&sdev->dev, cca_guest_att);
> > +
> > +	pr_info("CCA Realm Guest attestation ctlvdev is registered\n");
> > +
> > +	return 0;
> > +
> > +free_eventlog:
> > +	if (eventlog)
> > +		kvfree(eventlog);
> > +	return ret;
> > +}
> > +
> 
> 
> Could you make the above a helper that can be called from
> arm-cca-guest.ko instead of making it an SMCCC driver?
>

So IIUC, Do you want to move the abovce not under driver/attestation
but under driver/virt/coco/arm-cca-guest while keep one smccc device?

-- 
Sincerely,
Yeoreum Yun
