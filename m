Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797572908;
	b=rpZJcaeQNgab3af8j9eF3id70SW6zSDn3Xa29c5FiGFBewm3cQFdVX1dyqbV3F6bxvtw
	 ZE23TNAeutIKyXC8ztJd3d0jPd1wK3JCFm1+l47mOmq6h+904fPakYxdprEj7XwxBX7nT
	 W+nOkEhGTNQ6zMrjGu8zt5nBysYiA5pIrrGDnmxzMFrmxWdAPVnAyHY6/A7KCFvYvILHY
	 cpIOUSOYh661QujlHID1Pa6VZOwL7NCTFwY+bv2W+bD8aHXjyUOXk8nv1/GcwNT9ON5h+
	 4gHL3D2mZtRv2Bf8Bf1sXBHSYLFKK6KpZTqsZ4kdI8ev0BG9V7PAVxn1EaxJcXJT8nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
	b=zQTrBZ2DjPto7DiewRvWCcGKPB0wUYf8cC8ijw419tKGUFi9fDd1wSbM623/udWJvvKf
	 YkrqtIIasgqX6u60Jo3E8+4c1rR8h+r16nfS/SPZoBLsTrT8TkeNvwHJGKLChw1kjuRmk
	 ERnYvF2+ZRlTCTMhii6ZuxONJqHQblmOvQByaQwxpfed3cTTGxS74/bwdYdJh3cxIea+B
	 qze9QMKpzWfC5KXAtbWFBDHJ5QsgV8HZP08t7rmCdjOSuYq5MBlDpPBtD69Fuv/mXPRCa
	 ybMjfW23jWxx94WNpuKZCiFSaHHNcDql536Vf1L8zhIRSpFTVHmoGEPMQ4cMLF/APig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=kQ8Ws805;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1632606A32C
	for <acpica-devel@lists.linux.dev>; Fri, 18 Dec 2026 05:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1632606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=kQ8Ws805
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so12237645e9.2
        for <acpica-devel@lists.linux.dev>; Thu, 17 Dec 2026 21:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572906; cv=none;
        d=google.com; s=arc-20260327;
        b=I0pFlF+BgqnFlAroV8T2UGzKbpvYdkg/mA5vnAMR9OOvlgHsjKKfXMCCkPfHR++8wF
         3VHpjPyCKIHP/2njzXwCNNS7v7CpC5pXq9PRv0yKAORw+2nerZrzNJBfROXvm39cTA5u
         qzv6Ko2vMg+YnSK9B/izuDBBjujqHWx8tIcyGX8vjU82Qr2acVlPoeNlLCZvzPvle7u/
         +emyVtlT2AKDSadlYUW+fF8wWws3PpXYP0Cyg6NOJ2YaEHTBCsVUawSFacU/6CtA4PfW
         nJx0DUosPiOWEYYXDQC6XYmGwsBdUNgHWC188R5qt2PI/q7Kw7FI2tFnu4GSN4NtYWd1
         iBDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        fh=UworabilHKAO+/Pg5gto+7wiEq/IIuugtQyPX3bAc1I=;
        b=QPA7MhsY3DPH6kz1/T3j2fdRbLtgbW50qELfjhp5Nn8jAyTwvZw7/8Uh0/W2Sf4jsc
         sjjtfHc+uNCBhMjZ0r0rlCxB5vYGSg/dDIfcC3JTC+iKAs0D8bZu5o04rr1PVbcTR8jn
         T0ESgDNQ9jbi39cROdSbkb1++j8KxwCTKZWBefjyQd0okjIbpbLX5rTwgREUv/1IE8DR
         g3kwgGJ0H3E8csDY3IBSkDwjOyf31rVFrlgY3BgiwYklXpTIEnSNv3FGoz0tnUsSIhD8
         n2ujXP/V7v1d6BKTcHxdWo+e6eXSX/kYA/9flGP01sNbaqUmNmTa6IoA8f4tsiG+UjYu
         fQSw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797572906; x=1798177706; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=kQ8Ws805Jg+UboceRa2E6zY8oDofdmU8Z98TQWzes/XU5s9tYc9p4Q3GxIzHl+el1g
         M7TAAQmx2PTPiLr4mx9GynmvEgd1R8lGwoKFvRKnzSQR/8D4Moi8je2ybeBpbF7VNxPw
         kt9NwZkeCT9sFfAQAQu4agtou75pS+LCMtZsZ//VV+5vaTULeXlKvDYTDNJF5mS1jtxK
         zTtGw6F4CLpCoeMVM60730F+xk+o4csoGLYvNjMEdewneG2S3puo//3aMxBWU1/WECg5
         5tZMy9BQQWTamhy1ebOmilJOFH/ISe5C8pvifXb8S/XFgDm2nFDKHNCc9fPzmbJFCaqX
         ojAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572906; x=1798177706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0TgqZH/+AVq2gj9OuPhoxc58pXYk1JzOKgj1HWPBy4=;
        b=VSI3I6UJqHlE6jMkXvCgnkxP8K4Hc/jYlUxPPduTCteePf7RIW6qJcyZUH6tDy1XBr
         INxE/OXmKp/oTpbehm0VLq+ikBZaULVHRycq2dzoUqQqDXRdenwezovkIlMojHpy4ISv
         I88ebzU7dxQVUkFefVsz0H+Yqa+mF6wj7jSTmVm+0iB9fnzeBBdopbFr0XAnD2V1qOPn
         +Z/q06oyVTOop5FsKmLPDBcsH3oQKIj4Bp9MnukJwFiRqnx7QHUy6d5tTep0DtAEvanY
         HghCZ9e6UilK5v5kOqylhPApouqtn2at+JkIeDr/uXOckWz6Q5q//hzNLt97sqT3jXV4
         TotA==
X-Forwarded-Encrypted: i=1; AL+hErF2XV2zEFwnOVvamyAPTBmTd+yJUm32G1mQTuqwaOYZwSFwVkY6Z1JczAnnHkElA1baNxuAptDtkPbud2g=@lists.linux.dev
X-Gm-Message-State: AB4q+uFscgA/LgfNGkG/phM9eauaz0cwYYp1pDNKnmF+U/1XlssJGTEB
	GYbwTp1t9h9uWCPySUdo4nyuHTf6VNMbVmb+UAaRMelHKtV5xpzcvV7I5jpEaL7Qd+dgy99DzUR
	J1/Un/zUYnBBYMs4kdr/FNY4Z7tWei3SDcCgmOc696TpU1PIkjhZeqBY=
X-Gm-Gg: AZFdTZfBdsdsTb6hNVX+9U+cteKaNYur6IVO9r3SgqwEBCsZG/DpBi/j9oSr8Bogs64
	Uz/kvbR/LAWtrk1/fWe/qkW6MuhsTqoRASE69d1woG/u3SE4SwQltAHeLk8kz5PU41EgPPmjI+A
	zjc1w9UWCLfjOGLRe8rC7hwvq1q0jE1RirXVZe70Liv+MVRScM9SV21KF9/eYTYQhHr9sVYPspY
	MP2dBRGwJ9Kc1/FDhbObYV8byudQ6CnHLlN+8+apeB7tNPi/s+Pe9PuZSK1E6jnkAQ+4BzD28Su
	i40NtO21vN3rFQwOtajQCxBG/0yB2BSeY2K+gNaClrcsJJSLOs9G9ekcsyEOvtb6meHQLkNAGek
	lgR83vz6d6/y12ULnU8Br4d2pcJ4q2lGQE+dyJbvy4Ay6jPAQoo09wu52/YRTY0iFTOOmabHO79
	M78gEvmnYJiwuMmddTHAlrDU63uGGHtWtTjYudHe3c96Z5H1aLEHDcbabEEpP0qE1IiS3mFqRsa
	oyl5A==
X-Received: by 2002:a05:600c:3f16:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bd9e0fa802mr64974765e9.34.1797572906233; Thu, 17 Dec 2026
 21:48:26 -0800 (PST)
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260924073714.1650588-1-himanshu.chauhan@oss.qualcomm.com> <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
In-Reply-To: <20260924073714.1650588-8-himanshu.chauhan@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 11:18:13 +0530
X-Gm-Features: Aa3M54qlzhUBurwzO2Exo4I7gpnDkDgcFH5klTpSWnBaodKZggUpd5eA1oRd5pk
Message-ID: <CAAhSdy2AxtRdQtgYv0AzBd21pfkxgDDf3OWeLap0rhgiFyyoAw@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] riscv: Introduce HEST SSE notification handlers
To: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-efi@vger.kernel.org, 
	acpica-devel@lists.linux.dev, anup.patel@oss.qualcomm.com, ardb@kernel.org, 
	conor@kernel.org, james.morse@arm.com, lenb@kernel.org, palmer@dabbelt.com, 
	paul.walmsley@sifive.com, robert.moore@intel.com, sunilvl@oss.qualcomm.com, 
	tony.luck@intel.com, zhangzhanpeng.jasper@bytedance.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Sep 24, 2026 at 1:13=E2=80=AFPM Himanshu Chauhan
<himanshu.chauhan@oss.qualcomm.com> wrote:
>
> Add config option to enable SSE in APEI. When it is enabled, functions
> to register/unregister a ghes entry with SSE are avilable along with
> low and high priority event handers. If a SSE notification type is
> determined, a ghes common handler to handle an error event is registered.
>
> Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
> ---
>  drivers/acpi/apei/Kconfig |  5 ++
>  drivers/acpi/apei/ghes.c  | 99 ++++++++++++++++++++++++++++++++++-----
>  2 files changed, 93 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/acpi/apei/Kconfig b/drivers/acpi/apei/Kconfig
> index 428458c623f0..895a843d0e36 100644
> --- a/drivers/acpi/apei/Kconfig
> +++ b/drivers/acpi/apei/Kconfig
> @@ -46,6 +46,11 @@ config ACPI_APEI_SEA
>         depends on ARM64 && ACPI_APEI_GHES
>         default y
>
> +config ACPI_APEI_SSE
> +       bool
> +       depends on RISCV && RISCV_SBI_SSE && ACPI_APEI_GHES
> +       default y
> +
>  config ACPI_APEI_MEMORY_FAILURE
>         bool "APEI memory error recovering support"
>         depends on ACPI_APEI && MEMORY_FAILURE
> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
> index fe10ab0e02f6..1a6d21f7992b 100644
> --- a/drivers/acpi/apei/ghes.c
> +++ b/drivers/acpi/apei/ghes.c
> @@ -17,6 +17,8 @@
>   *   Author: Huang Ying <ying.huang@intel.com>
>   */
>
> +#include <linux/err.h>
> +#include <linux/riscv_sbi_sse.h>
>  #include <linux/arm_sdei.h>
>  #include <linux/kernel.h>
>  #include <linux/moduleparam.h>
> @@ -100,6 +102,11 @@
>  #define FIX_APEI_GHES_SDEI_CRITICAL    __end_of_fixed_addresses
>  #endif
>
> +#ifndef CONFIG_RISCV_SBI_SSE
> +#define FIX_APEI_GHES_SSE_LOW_PRIORITY __end_of_fixed_addresses
> +#define FIX_APEI_GHES_SSE_HIGH_PRIORITY        __end_of_fixed_addresses
> +#endif
> +
>  static ATOMIC_NOTIFIER_HEAD(ghes_report_chain);
>
>  static inline bool is_hest_type_generic_v2(struct ghes *ghes)
> @@ -1682,6 +1689,63 @@ static int apei_sdei_unregister_ghes(struct ghes *=
ghes)
>         return sdei_unregister_ghes(ghes);
>  }
>
> +#if defined(CONFIG_ACPI_APEI_SSE)
> +/* SSE Handlers */
> +static int __ghes_sse_callback(struct ghes *ghes,
> +                              enum fixed_addresses fixmap_idx)
> +{
> +       if (!ghes_in_nmi_queue_one_entry(ghes, fixmap_idx)) {
> +               irq_work_queue(&ghes_proc_irq_work);
> +
> +               return 0;
> +       }
> +
> +       return -ENOENT;
> +}
> +
> +/* Low priority */
> +static int ghes_sse_lo_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_lo);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_lo);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_LOW_PRIORITY)=
;
> +       raw_spin_unlock(&ghes_notify_lock_sse_lo);
> +
> +       return err;
> +}
> +
> +/* High priority */
> +static int ghes_sse_hi_callback(u32 event_num, void *arg, struct pt_regs=
 *regs)
> +{
> +       static DEFINE_RAW_SPINLOCK(ghes_notify_lock_sse_hi);
> +       struct ghes *ghes =3D arg;
> +       int err;
> +
> +       raw_spin_lock(&ghes_notify_lock_sse_hi);
> +       err =3D __ghes_sse_callback(ghes, FIX_APEI_GHES_SSE_HIGH_PRIORITY=
);
> +       raw_spin_unlock(&ghes_notify_lock_sse_hi);
> +
> +       return err;
> +}
> +
> +static int apei_sse_register_ghes(struct ghes *ghes)
> +{
> +       return sse_register_ghes(ghes, ghes_sse_lo_callback,
> +                                ghes_sse_hi_callback);
> +}
> +
> +static int apei_sse_unregister_ghes(struct ghes *ghes)
> +{
> +       return sse_unregister_ghes(ghes);
> +}
> +#else /* CONFIG_ACPI_APEI_SSE */
> +static int apei_sse_register_ghes(struct ghes *ghes) { return -EOPNOTSUP=
P; }
> +static int apei_sse_unregister_ghes(struct ghes *ghes) { return -EOPNOTS=
UPP; }
> +#endif
> +
>  static int ghes_probe(struct platform_device *ghes_dev)
>  {
>         struct acpi_hest_generic *generic;
> @@ -1728,6 +1792,14 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 pr_warn(GHES_PFX "Generic hardware error source: %d notif=
ied via local interrupt is not supported!\n",
>                         generic->header.source_id);
>                 goto err;
> +       case ACPI_HEST_NOTIFY_SSE:
> +               if (!IS_ENABLED(CONFIG_ACPI_APEI_SSE)) {
> +                       pr_warn(GHES_PFX "Generic hardware error source: =
%d notified via SSE is not supported\n",
> +                               generic->header.source_id);
> +                       rc =3D -EOPNOTSUPP;
> +                       goto err;
> +               }
> +               break;
>         default:
>                 pr_warn(FW_WARN GHES_PFX "Unknown notification type: %u f=
or generic hardware error source: %d\n",
>                         generic->notify.type, generic->header.source_id);
> @@ -1795,6 +1867,17 @@ static int ghes_probe(struct platform_device *ghes=
_dev)
>                 if (rc)
>                         goto err;
>                 break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               rc =3D apei_sse_register_ghes(ghes);
> +               if (rc) {
> +                       pr_err(GHES_PFX "Failed to register for SSE notif=
ication on vector %d\n",
> +                              generic->notify.vector);
> +                       goto err;
> +               }
> +               pr_err(GHES_PFX "Registered SSE notification on vector %d=
\n",
> +                      generic->notify.vector);

I had mentioned on your previous version to replace this pr_err()
to pr_info() or pr_debug().

> +               break;
>         default:
>                 BUG();
>         }
> @@ -1824,7 +1907,6 @@ static int ghes_probe(struct platform_device *ghes_=
dev)
>
>  static void ghes_remove(struct platform_device *ghes_dev)
>  {
> -       int rc;
>         struct ghes *ghes;
>         struct acpi_hest_generic *generic;
>
> @@ -1858,16 +1940,11 @@ static void ghes_remove(struct platform_device *g=
hes_dev)
>                 ghes_nmi_remove(ghes);
>                 break;
>         case ACPI_HEST_NOTIFY_SOFTWARE_DELEGATED:
> -               rc =3D apei_sdei_unregister_ghes(ghes);
> -               if (rc) {
> -                       /*
> -                        * Returning early results in a resource leak, bu=
t we're
> -                        * only here if stopping the hardware failed.
> -                        */
> -                       dev_err(&ghes_dev->dev, "Failed to unregister ghe=
s (%pe)\n",
> -                               ERR_PTR(rc));
> -                       return;
> -               }
> +               apei_sdei_unregister_ghes(ghes);
> +               break;
> +
> +       case ACPI_HEST_NOTIFY_SSE:
> +               apei_sse_unregister_ghes(ghes);
>                 break;
>         default:
>                 BUG();
> --
> 2.43.0
>
>

Regards,
Anup
