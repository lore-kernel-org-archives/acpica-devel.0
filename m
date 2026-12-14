Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278708;
	b=HmQzuapjmNGdJA+uPepeqF18oZdepXSyh8pUoNo+kkbI4az5rT42B54DMRgmg7azOstu
	 ee3zyy3Z4XH2TZ2nDK42ToKSpKEbGRrGtG6B9H4qACOtpL3ffvBaIpkcyew+FVnMKQNH8
	 IKKpyW5xDjm14RMPMEmdvOstsT++i+q0NPr6bh8Z2Rw+usJZuOTrApKLuC0sfAzvsQc9U
	 S2t+sx1zXamqLYiRpbM3hFiUdOr9YVoFQb/y6aAUFcLYTIW96gTSibcy5xBZMZb4sLnf4
	 5e9malw4pY9yiIeR2r3IWWAo12qz7dkHHdprrcO3I5l79XBbeTto1sapgn5xpP6J3uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278708;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vKiM4S30Vm4/+CcabDzTA8h9OCNols4z30dvDmoTyW4=;
	b=alKG/6z05B5CKGUqsGM78SmQM2RbFATOKDrvLVgRXFjfyqWBeC8Jw9GPs23f/NlUIrUO
	 NRZORky1yis1x3xthlDQ23dIkNlU8HDqqn33+gzX5CiDF52SLdySMRp4Nr91878CzC/1O
	 +GNvBGPhlHw8QQmjt2eYknbFI5Ole5lpoBctPsXvPYNF01vcOFmwTQP9AhHXrcP0VQLHA
	 9ya3cUsPMdz1C+uf3MMggXpVhru+vNTdAWr37fGM9QdevPpasKbiq16v4WX+IO/vyJNms
	 nBCVaX6eflNOffWBSnzigfLKSqvVzuR6VGWorwR4GlQDdwxUkeFTZjkVA1RTOzWDZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJTooU+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5ED8606A32C
	for <acpica-devel@lists.linux.dev>; Mon, 14 Dec 2026 20:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJTooU+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885001F01569
	for <acpica-devel@lists.linux.dev>; Mon, 14 Dec 2026 20:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278707;
	bh=vKiM4S30Vm4/+CcabDzTA8h9OCNols4z30dvDmoTyW4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eJTooU+ETdLDZ23VczqRWG7ZYJyYt+Afqo7sJT29NWh3+Df2BsdGOlzHo/70ozgkm
	 sTVm1+EA1uo2ou+nRV6GVnaGgeSoc1e48PWBj087h7bGGSWfdaLzg0DtQudFGS9LuK
	 pRJqEqDX7MFyNKF7iZ4mOrMXzijQgLV3vdYHMUsZH3eIb05lNQ9wgOAfRH+x891p1j
	 PU4/w0OSZFDoEPJdp4YtstWrvSWLqWAQJvFIQvFpEv2tUrw9G87wW2CyNwaizFQoJh
	 YqIpSzFbjah+4T0+TsOsbF+wr+p+5XgbX+5bTG6rmz9RcT39CTOc0QCITDdOglBOzc
	 RrzYFcwo3f63w==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so233891fa.2
        for <acpica-devel@lists.linux.dev>; Mon, 14 Dec 2026 12:05:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5ry/XcmabXZc7z8XvETKLQvDuNdXTCDUrKa8gqdU3AFqfbNbHJ4aKa506/4+rOot+LdDtb/uebBowKYw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUdvaSVNv8xJUzyjBJ/hVQ2sMyEOIeprdxFqgJ4A1ToNOihTt1
	4NHUy2tYkAElOv07IP2qjz3Izdb/Vl09y3zfSxH4hP5I5+occ7xbB4feFxM2Jb0jii1YoUeuTzX
	AYomenmvAl/2bxwaoGvfORsg3ic2Vui4=
X-Received: by 2002:a05:6512:1382:b0:5c1:4a8d:9f15 with SMTP id
 2adb3069b0e04-5c518816983mr2028173e87.17.1797278705952; Mon, 14 Dec 2026
 12:05:05 -0800 (PST)
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <5137545.GXAFRqVoOG@rafael.j.wysocki> <ayAz5HY7gNuRXCIM@ashevche-desk.local>
In-Reply-To: <ayAz5HY7gNuRXCIM@ashevche-desk.local>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 21:04:53 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0g+oRwNQAh1p6M6Etd=jv7XJ0kUeVu4tO7zBN2+wtJEsw@mail.gmail.com>
X-Gm-Features: Aa3M54q8O7P-JSnDnKXWKdNcjVndq0jD3LPGlRV4l4e0d7je6UlDoyGNFDFu_xw
Message-ID: <CAJZ5v0g+oRwNQAh1p6M6Etd=jv7XJ0kUeVu4tO7zBN2+wtJEsw@mail.gmail.com>
Subject: Re: [PATCH v1] ACPICA: Make acpi_evaluate_object() free buffer on
 copy failure
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Linux ACPI <linux-acpi@vger.kernel.org>, 
	ACPICA develompment <acpica-devel@lists.linux.dev>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	"Chmielewski, Pawel" <pawel.chmielewski@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:22=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Mon, Dec 14, 2026 at 03:31:15PM +0100, Rafael J. Wysocki wrote:
> >
> > If an acpi_evaluate_object() caller requests return buffer allocation
> > by passing a buffer with the length set to ACPI_ALLOCATE_BUFFER to it,
> > and the buffer is allocated successfully, but the subsequent
> > acpi_ut_copy_iobject_to_eobject() call fails, the buffer is not
> > freed.
> >
> > However, many callers assume that they need not free the return buffer
> > when acpi_evaluate_object() returns an error and the buffer memory may
> > be leaked.
> >
> > Even though the above scenario is quite unlikely to occur in practice,
> > update acpi_evaluate_object() to free the buffer and clear its pointer
> > in that situation.
> >
> > Note that acpi_evaluate_object_typed() frees the dynamically allocated
> > buffer on failure, but only if the return object type does not match
> > the requested one.  On other errors it returns without freeing the
> > return buffer and the acpi_evaluate_object() change above makes it be
> > more consistent in that respect.
> >
> > Also note that acpi_evaluate_object() callers need to check the
> > return buffer pointer for dynamically allocated buffers even on
> > success, so clearing its pointer on failure should not be problematic.
>
> This makes a lot of sense!
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
>
> Especially I like the commit message as it's obviously written by a human=
 :-)

Thanks!

I'll be sending a v2 because Sashiko wants me to clear
return_buffer->length along with return_buffer->pointer (some internal
callers in ACPICA only check the former).

I'll include your tag though.
