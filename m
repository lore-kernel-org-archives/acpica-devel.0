Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015978;
	b=b47kevyYzEYSno8rWJK9sCuShd/KUqlzA5p2a9TB8rkdc/AXKUdI4PaRrqZWsCaIeomM
	 mNh0oBI614Gf/BZ/oxyVdNDtwSiabmmRYnYkldB5VsN7mcSkOSFRV7W1RZPncjLrnmcci
	 Hzz/7zB/xYMAnX/f2QWXa6St5BnU7vusVCdUEuC7MMgNd2cpBIf3GmhaI4sYpYlC5VBn7
	 VS69Ud+kOOXCxiOA8YXD17nU1xuLm4VEYHYpEUtRrKf6JIYGGIUr3XF6kbXjYTROHP90n
	 1E+2pPC9dePi7S3yxNqmwQVeW6T8QfjAaor8VBzoNxiN39EB1Tx4RnjNfny93VXsDbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015978;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	b=VCAlC4qffC6+8Mh+ezfpdL9ypebdqaYJVIMpqUZ+UcAbeX3vJfCnAs+RBSzyhDhD34bE
	 +QWa244WwJxzSAT6wgKrRU6U2Q0QVrd/V32mchQcFMSEGoo4oynk6KzV4wqpreHHsxcsa
	 Ha169390dkErioq+dZJL/ZVDjAV2MCThHfaxgQBq/eX+SEFw2G/xp5V49jqK7nfBhVLuB
	 2GQzM7gxQPDU4lQb31tS4YDjjjcZmu4nIjPVqHJHSBk9EWqlvEKGFh/BkRS8YRyDjmAsl
	 TpmbktuWKEIKUGOJ6GFmPvQIWQg8sttm3mw/K6juGSFECBmOPR2YxYPVbVbj8w0UYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F3F606A31D
	for <acpica-devel@lists.linux.dev>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186EC1F01567
	for <acpica-devel@lists.linux.dev>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015978;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEk6gfZ78BI/JMF85KeICeaT88MvUBojRPSMzoiDzoeFKHEWMsA+ukEsgs+VFV5O9
	 SlJy8eon1TVq7reubFAVZon/vV1QiOhdp3eVfv8GjMkmjBe6xqdDoPGOmi3oxYwVxg
	 sDGa2ailVPiu/W7bF+4USwawIfnvDI3ZxaXVMuBaU8pSjTYS9DAl/6PNJT0jloagn1
	 H8zVFwBh9JMBfBYQRoQXy2R0bGWDGy6HFONnaf3CVEnoD8hRmTGNxVr1MFubcdSKZz
	 nBu2HEfhdm+bHY6LR1SH6jZV8cqsAxZdBx6BQtekF+oDvByHPw830B8XjzoFmdiusn
	 /D0PGz8248iZw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so13270721fa.0
        for <acpica-devel@lists.linux.dev>; Fri, 11 Dec 2026 11:06:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHl9ec8/2Ak+TMlcp77JdrxRIDsf8m3IF8NB67UPoQrC+IqAaogL/hdyAm3nEcPJPmzyy+rAu6iPSqsxbw=@lists.linux.dev
X-Gm-Message-State: AB4q+uF74vniq6mEczf5Px5CC8N3YmA74BIj30INThtMirjWhBTV/Qz6
	ipvu95KFs3quZz830/2qdtm0KBvdk7WpeyyjotlUXwc+bZsJmViOrOC5k4zba4EhSl7Cic7Nqv0
	BHKK3fEYTz3q2eS9HNZSJurmiXgQCaKg=
X-Received: by 2002:a05:6512:6d3:b0:5c1:5c55:2d2d with SMTP id
 2adb3069b0e04-5c5055342acmr877281e87.26.1797015976530; Fri, 11 Dec 2026
 11:06:16 -0800 (PST)
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:06:03 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
X-Gm-Features: Aa3M54o2-K-Kpnw90tkabR_K-BP0Ae_e-55UKoQvTcX9bYeW81gwAC_CW12Y5iI
Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Russell King <linux@armlinux.org.uk>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	Pawel Chmielewski <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	acpica-devel@lists.linux.dev, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
	thomas.richard@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> Hi,
>
> Here's the v11 of my patchset that adds partial support for ACPI 6.5
> clock resources.
>
> It addresses comments from the never-happy Sashiko.

That still complains about a possible NULL pointer deref in patch 3:

https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40boot=
lin.com

Is this real?

> The two parts (clk and ACPI) are needed for client code to just
> clk_get() the ACPI clocks, but there is no dependency between the two,
> which means that they can go through different trees if you think it's
> better this way.

Well, I guess it's better to route them together, but then I'd like to
get a tag on the clk part from someone.

Anyway, I think that this has just missed the mark for 7.5 because
I'll be sending pull requests for it next week and I want stuff to get
some linux-next coverage before I request it to be pulled.  Sorry
about that.

So please take your time, make Sashiko happy and target 7.6.

> Changelog in v11:
>
> [2/4]:
>   Instead of adding a new helper clk_find_hw_dev(), reuse
>   clk_find_hw() and pass it a new parameter.
>
> [4/4]:
>   Reword commit message
>
> Cheers,
> -Paul
>
> Paul Cercueil (4):
>   ACPI: Add basic support for ACPI 6.5 fixed clock resources
>   clk: Pass struct device to clk_find_hw()
>   clk: Update clk_find() to support an alt device name
>   clk: Search clocks of ACPI device with its companion device
>
>  drivers/acpi/internal.h |   3 +
>  drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
>  drivers/acpi/scan.c     |   6 ++
>  drivers/clk/clk.c       |   2 +-
>  drivers/clk/clk.h       |   3 +-
>  drivers/clk/clkdev.c    |  48 ++++++++----
>  include/acpi/acpi_bus.h |   1 +
>  7 files changed, 205 insertions(+), 15 deletions(-)
>
> --
> 2.47.3
>
