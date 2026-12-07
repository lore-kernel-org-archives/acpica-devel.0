Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625195;
	b=tOmi9NaTI+hT9202DpxxsdCLp8zn18NuQtdYJH2AuGAD104cKNd+c1ZNjeuQi3xWQy1e
	 h2hOuIgtfWwzexkmSB3D6gx7phyXbN1j2JQwCMWguWfjZ3UKBOZ+rhkFs9t3MfB/Po2lO
	 CGTd46fFWuXQdR2hf+hhktMinBRqIVPBHn4JE5+8C28hQDlJOz6S0nkjkAI0WwgeFz62B
	 XytyqLLjYjUkBFCy9YBhOt4rPqUUr240W1SfeU24fRnfb/G1KmJU2gdmYOawQcCPXkchC
	 2CBhLgn11TjfIqsZRM8Z4KKFxSE+q4iZkwo//mm4KSs5g8Jkn58zTK02QnH8a7MfCag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625195;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8Y0cAZIbv/9R5gM+biEG0sMd233BrGmUGIiAZ6b8K6U=;
	b=0yB9mERt9+p72lP/2jPsQHdb0p36B5ozqAxbnDdOdjSAstOdwr5bYrgHxJ5KBA/GQnSe
	 re6ZFbQcG1HiVyr39cy8I6Vy26eCwW8TIee6HqMIF1/p0SVxxVRdgV/4WKja41ISXGStx
	 dr/oW/704p5GjMibd6/eMqI28VoAufaUDFTG0QrgfurS7EnY2SuEkbb7Oe1GXIp/MXs4t
	 6EsP5X1/sZ9EbWb9X6NzLFB0a/3oRIvVyzpf5ULVwRGITvEG3A2tn+WnTqEC4NxjDpito
	 B4WZ1tw9oJ+VbB61cTG0F+6p/dzNtP649gfcR+RHY39KIvEFLfjxXNNrxui+eKkRTTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jf974zPs;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAE0606A31D
	for <acpica-devel@lists.linux.dev>; Mon,  7 Dec 2026 06:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jf974zPs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796625182; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=8Y0cAZIbv/9R5gM+biEG0sMd233BrGmUGIiAZ6b8K6U=;
	b=jf974zPssfCx7fcKoyAd/6v8rjBg7+RrdMmTnG7g9bEWdY5tD7b1QWsRaJ2PfHlcdKUqP8xR4aVlWtrHXvFkCR+EpdXEMUZEzcAC/DBqVYCFDmPYAX2Um3RbJyctKjqXzakoTeNnaMe+ocmi422MHHo4jGncXDKSsGJoENujZRU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=19;SR=0;TI=SMTPD_---0XGPWK9v_1796625179;
Received: from 30.246.178.33(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGPWK9v_1796625179 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 14:33:01 +0800
Message-ID: <112e4d8a-eb9c-4aa6-9c47-f05b18c98f3f@linux.alibaba.com>
Date: Mon, 7 Dec 2026 14:32:59 +0800
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
To: Pierre Gondois <pierre.gondois@arm.com>, linux-kernel@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>,
 Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Maciej Wieczor-Retman
 <maciej.wieczor-retman@intel.com>,
 Pawel Chmielewski <pawel.chmielewski@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 Breno Leitao <leitao@debian.org>,
 "Fabio M. De Francesco" <fabio.m.de.francesco@linux.intel.com>,
 Terry Bowman <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
References: <20261130172112.348520-1-pierre.gondois@arm.com>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/1 01:21, Pierre Gondois 写道:
> MCE extended logs report raw CPER severity values to
> log_non_standard_event(). GHES relies on the GHES bindings in
> ghes_do_proc(). The rasdaemon interprets the severity
> as a GHES_SEV_* value.
> 
> Translate the CPER severity with ghes_severity() before reporting
> the event.
> 
> Fixes: a2995f7dab51 ("ACPI: extlog: Trace CPER Non-standard Section Body")
> Signed-off-by: Pierre Gondois <pierre.gondois@arm.com>
> ---
>   drivers/acpi/acpi_extlog.c |  2 +-
>   drivers/acpi/apei/ghes.c   | 17 -----------------
>   include/acpi/ghes.h        | 17 +++++++++++++++++
>   3 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>   			void *err = acpi_hest_get_payload(gdata);
>   
>   			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>   					       gdata->error_data_length);
>   		}
Sounds reasonable to me.

Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>

Thanks.
Shuai
