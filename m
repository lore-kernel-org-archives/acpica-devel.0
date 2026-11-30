Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066940;
	b=oc5Szal7Bs6l9LdPnXFdygwTcBX+tgSIHwM4/ZidD6P+ZNU0l8JTUSBaqQPrT3hGQbta
	 P1xa7MhEJCr0j+Ue6W/2WyrMcQr355C0cIW/4+BqMp341v7cLwcuu7YJGPzYJF5Sb+OEF
	 Jk8JeWDy8KK+UeOitxkIFjfApOmSWPZSsDFF0wkt1jtKbuTi0um9n8wVu4q8K6n32X/+a
	 /DpBttlYsHYEBUi7uElNpc128W314iuYhhsPTH+Lwi43u7IynEjNjSL/wR2fQ6bQSLiCe
	 gSsP3oHyM7z1c6DH+6eZIyzUPjF4iz3LeBf0r18/nyn3TBRTQwQTZWhaf2gCJI+9Icw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
	b=zZrt/ZUmapRu4J7kq6N/T5EqKH1J9WjfEWBNHfoKW+CCXXYZC+Fdh4E+hcNdbInuENhw
	 9J5ce6REhJ6c9HdrYXO4RLq8qjiA3G+/J5A7CQXPaZDZ19xgWLpBDv+Oamks99q8M5Isf
	 rBi8Q4L5PEFsX9ioiuX7Whz/qqAfOIdK/Vn3AVk4IeoFur4OU6zAwPQAkT1zBYxWHXFxe
	 YWoxWfLaUly2rZ7Ovk7nSIzXY/TjYiXsD04ph/m1DK+0Fz/z4aOYnE7U1gawJbwgL/hsc
	 bVQ8Pi8QM74G42cAPLnV/p3AMYTENhsGqNG3i+N1OAPBpk0PGkAXRbfhSao2KK7BHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6AFevQ2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883DA606A32C
	for <acpica-devel@lists.linux.dev>; Mon, 30 Nov 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAq+r1NS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R6AFevQ2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmVnm2972392
	for <acpica-devel@lists.linux.dev>; Mon, 30 Nov 2026 19:28:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=; b=BAq+r1NSyHigAUg+
	O0ArNRHcFsYejT27TE8CdjZjfgjilwihCDSZo30TiYC5dIX1j7mq1yQlDdg00kXp
	MUrD+v0YB4b+NuL5V2l6STI7JLcuLg5sj/ZXZB2v5TPN7r+QA2ZV9SJ0Nr/k9lpD
	k+s7Sch0GiPC5HHy6IXFpHUKKvnDA7Lfj6tIkAFlJPEnVjMgHmYwT7WdwSNVgmUz
	gAv8TFwBUbGXh66w1RSPtvRisU4W/3kC+94r/XflQ1rUfb5LajFNfynm0EbEWrSF
	O0vwHHySKucLc7TItwsJTD+yDMGZJduWFpvUZSkMUCovnUcIQE9bXbKtMRKz2cRC
	FQjdrQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793j8u2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <acpica-devel@lists.linux.dev>; Mon, 30 Nov 2026 19:28:58 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5bbce6a34so68449c88.1
        for <acpica-devel@lists.linux.dev>; Mon, 30 Nov 2026 11:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796066937; x=1796671737; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=R6AFevQ2yj5r7X4oelixfzJOo+S8vMnU5xMh8R1EWz/Xh4yR3fc02gsT0KRKLr1RfP
         TrnCZRNJmZv1PyfQUI18kZI1yAzmScLmaRXpyvqIIuLoQ+7ERbJ5a83j+lKn+QSyD/Hg
         MmYjfe9VJ6Kl2+ULtKXlWaJSltiujS1oxXB165UJzyYnsDxCAyQK0L+2P8b1s3f8sAIW
         Lv/zxuQxV/39ycU7iUCBI6w0plgbqVdmlmwBfsVuSMKTAdnRk5Q08F1UWo2zwK7bmBJE
         VixA0WocJnLO6DyLcZusXGi0u+//UyszDLaH3ZjqXWe4dE5rVx/x/f6Rm0gcGTnSOR9K
         X6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066937; x=1796671737;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dKrIWHNfYsR/sJhx4mKWYoAUVtazJQhQC9B2vPK3ISo=;
        b=QPbMgNWKlzpunWTnYP2+J+c/jqjXLLblvr/GxksPf7E8nydeGaHXSyYHrdQ3vP28BW
         tNsnBeMRlUzO+nDbJh2cGgUyIkwMmuCxngRsMNdHkW9OrGsyEJiBX5AnvVHxLMr95btz
         lFxC8gJS/6bVXE2Kb/WHZdUGb6m9bCo1uZf4BdzpdCYnW8928MzrN/OkyaSfe5Nq5Eep
         8N8di0am5RLb70/e05jGaVxGg+P5Eqd1Q/bcffpVl5jgAm0P1Uy9qUdJT0c9+39Th/FS
         k6WC6Xres/wxBSa5X5S3nYE/seW95RUFRJwE5h/OTwVxVAs/CHmmJQvWqTVUe6H2fC7+
         pDSQ==
X-Forwarded-Encrypted: i=1; AL+hErEjeugUYdCkthXtYzm6P/G+vZAns1WEk1T85WDUa4Z7cKaB6+175092U0sv2WuEZfThN9/OCrDymrRnjN0=@lists.linux.dev
X-Gm-Message-State: APuU4Z9XTcXvOupPGWU1dtKdsppSjCgJMcwNaFnHccsgJRcnzL57UBjG
	NwU/3zR+tuN/teg3jtxlHIG5gT9I/F13arYQAmlLlBvpggLCLAnVpoRz7etzavarhBI618LKYjI
	cusKzOk2u68r1RW2HGHzbtVxRxA3RzOY2PVVUVwCGjPa7NHhXlN50TqjwlgxkEAAuXbY=
X-Gm-Gg: AZFdTZd3O5lEPSpuEg0yRozukrVpD8oofjrPg3o0W4RBpL3ZBFcPf8CTWsW+KWsqMUs
	YE6J2QwUsXrU2FMfksj9Urkyp7fQStVg21UaWq1Smnx68b/Xdkc5sQ2gJrVZWHPLbgUsCHxnFNE
	hTL3H2sjshdFuUM8anINcHQruQvhZhSD/NaqUj64drf8KrJ/YKrymL06fAeiRFBRgqTy8sxmFHC
	oVKwM9rQi8EeTtK6iTm/sUL40jA184hnskpV3TVfPBpWYz9Jt7HbQwi5ngCbjI0O8gmGsBou0GE
	j3GUKqL1Mai+IQ70fqDiFh+HwFDPnZtpEzt5KFPrVZhPeCuOTrwkC94LYrAuUllbmv0/77aREEd
	8WDb38MaNKK15yI9gAsxZaOv3HcHNgF+Pw9bIjxz1Tz7wShUadY363qVKBKm6hjL0d8RPbiiCtz
	tnlZl3HIdDIBjab5D8AmXVVpVf6Akx
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612932c88.19.1796066937043;
        Mon, 30 Nov 2026 11:28:57 -0800 (PST)
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr46612910c88.19.1796066936475;
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm77230392c88.3.2026.11.30.11.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:28:56 -0800 (PST)
Date: Mon, 30 Nov 2026 11:28:48 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Pierre Gondois <pierre.gondois@arm.com>
Cc: linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>,
        Len Brown <lenb@kernel.org>, Tony Luck <tony.luck@intel.com>,
        Borislav
 Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
        Mauro Carvalho
 Chehab <mchehab@kernel.org>,
        Shuai Xue <xueshuai@linux.alibaba.com>,
        Maciej
 Wieczor-Retman <maciej.wieczor-retman@intel.com>,
        Pawel Chmielewski
 <pawel.chmielewski@intel.com>,
        Dave Jiang <dave.jiang@intel.com>, Breno
 Leitao <leitao@debian.org>,
        "Fabio M. De Francesco"
 <fabio.m.de.francesco@linux.intel.com>,
        Terry Bowman
 <terry.bowman@amd.com>, Dan Williams <djbw@kernel.org>,
        Kuppuswamy
 Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
        linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev
Subject: Re: [PATCH] ACPI: extlog: Report error severity using GHES bindings
 in MCE
Message-ID: <20261130112848.000035fa@oss.qualcomm.com>
In-Reply-To: <20261130172112.348520-1-pierre.gondois@arm.com>
References: <20261130172112.348520-1-pierre.gondois@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfX42JYJRzU4sjS
 z3OFc/M2nEqcoDPuO0XRGBGi/Q8hlE73+XryOCKbeX450e0FmJNyuk+vR7DsyUEJ3cXPsYehryi
 dZmwMAi3BzuX0Yh57SN/88k08tUNfCM=
X-Proofpoint-ORIG-GUID: PEZ21On7Wi4s2_I63ewTWehDRwNyKFZV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3NyBTYWx0ZWRfX5NcJjqr+TiE2
 E+KCjaxHC3mTIT97s/rNz3UZD/2VJ4LmxYM5VQELe8Pkb7k8luYgkfbMonFxDoKl70U9YOBVEgd
 t29uiVF1XY5PkKtcW/V9N0LNM3S6D8fnq2c6MXyS9imnMdkVPjBcrsRXLZ/6aDFVsehKGReUN1F
 OLMWpmD7YqgoN+3B1mnw2zelIxLS7IQ1G0wW17jUfAhmrMneggO/T79ZVXffXu7SBoH9wXF2kKY
 P49TUk4G+bI+tuE7EiqyFqpJRuZE4SumJrqlf4ZYCCmlAh4Bd6W566axcjYfuv8ClGwGnC4W7ZC
 Jb9qi/TvqRqMeH3pmo39rJaKYNP1utHvO/47GSPViU/Uhn6hUBjMl2iAUW1DlZu4qI7ZDAwOZAl
 CFECDr/XFpjMsL03qp1xc4IgUpRIJJ0RWDNYZ/zPgxfaQ08FEK+A/F2Rqzr4NOxvstoK6m6A+m2
 3Mo0SwIw4An/l9P3+ug==
X-Proofpoint-GUID: PEZ21On7Wi4s2_I63ewTWehDRwNyKFZV
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0dce7a cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=o1xrJUgRQe7ZY1vRkZgA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300077

On Mon, 30 Nov 2026 18:21:09 +0100
Pierre Gondois <pierre.gondois@arm.com> wrote:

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

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  drivers/acpi/acpi_extlog.c |  2 +-
>  drivers/acpi/apei/ghes.c   | 17 -----------------
>  include/acpi/ghes.h        | 17 +++++++++++++++++
>  3 files changed, 18 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/acpi/acpi_extlog.c b/drivers/acpi/acpi_extlog.c
> index bf5f7b1a9aea..45efc10b51fb 100644
> --- a/drivers/acpi/acpi_extlog.c
> +++ b/drivers/acpi/acpi_extlog.c
> @@ -247,7 +247,7 @@ static int extlog_print(struct notifier_block *nb, unsigned long val,
>  			void *err = acpi_hest_get_payload(gdata);
>  
>  			log_non_standard_event(sec_type, fru_id, fru_text,
> -					       gdata->error_severity, err,
> +					       ghes_severity(gdata->error_severity), err,
>  					       gdata->error_data_length);
>  		}
>  	}
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index 5d888c82efea..1d98368d9f78 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -321,23 +321,6 @@ static void ghes_fini(struct ghes *ghes)
>  		unmap_gen_v2(ghes);
>  }
>  
> -static inline int ghes_severity(int severity)
> -{
> -	switch (severity) {
> -	case CPER_SEV_INFORMATIONAL:
> -		return GHES_SEV_NO;
> -	case CPER_SEV_CORRECTED:
> -		return GHES_SEV_CORRECTED;
> -	case CPER_SEV_RECOVERABLE:
> -		return GHES_SEV_RECOVERABLE;
> -	case CPER_SEV_FATAL:
> -		return GHES_SEV_PANIC;
> -	default:
> -		/* Unknown, go panic */
> -		return GHES_SEV_PANIC;
> -	}
> -}
> -
>  static void ghes_copy_tofrom_phys(void *buffer, u64 paddr, u32 len,
>  				  int from_phys,
>  				  enum fixed_addresses fixmap_idx)
> diff --git a/include/acpi/ghes.h b/include/acpi/ghes.h
> index 7acf209061ea..dec7eaf9f651 100644
> --- a/include/acpi/ghes.h
> +++ b/include/acpi/ghes.h
> @@ -54,6 +54,23 @@ enum {
>  	GHES_SEV_PANIC = 0x3,
>  };
>  
> +static inline int ghes_severity(int severity)
> +{
> +	switch (severity) {
> +	case CPER_SEV_INFORMATIONAL:
> +		return GHES_SEV_NO;
> +	case CPER_SEV_CORRECTED:
> +		return GHES_SEV_CORRECTED;
> +	case CPER_SEV_RECOVERABLE:
> +		return GHES_SEV_RECOVERABLE;
> +	case CPER_SEV_FATAL:
> +		return GHES_SEV_PANIC;
> +	default:
> +		/* Unknown, go panic */
> +		return GHES_SEV_PANIC;
> +	}
> +}
> +
>  #ifdef CONFIG_ACPI_APEI_GHES
>  /**
>   * ghes_register_vendor_record_notifier - register a notifier for vendor

