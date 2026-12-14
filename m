Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238011;
	b=eWwgPOO8qgOm9ipJ/RuuEnvbveKBKEB/CzzRgo9SB6SK9A1edFwAZGZvd6gsYWaL20hi
	 ZHDBNkpfetsA1WuPgIOJKnwwjjqmqRJISpWlw0jSj7KHG97lyvu67W2fLsmSHO77kppgz
	 LM2H9pQCFiO7rV2KdeD3UXvdfS8nkIAORAgbNSWwKof+paVGxzYfldI9YKe5MEQML5CDW
	 bY5Etpq4BHXQkJu4+Q8C46ZD7nVR1cv47me65k0Tn0/F+glclxzLlW4PSTC9xkzgXybGA
	 UgAuPNvds+EOgUjq2R3hVVBgpgjDVCrsSZL4UAhJud9+Xoa+X9GHgPaWG1fSbdoM2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238011;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=IxAWqpki34N26bTkqXdvEzz/PC1cKXRUfKrHZBCjWTQ=;
	b=CVfjB7GfDDdOk5MoMF8oUt6tzhDWokyzzNCm57IxdlsvfGMVVZ3L3/abVwbgGR94qNkL
	 NSXRtyOAYE6eb84DcVYcRVv2kgclsm85obiep/+zumuv3ZI8RC1VBXEhY9FNVc7h/dVMq
	 x8MZlWR1dS+LUCX8j/5xFZlKW5xDuhcKvh8sNPVVxz1UPHFOXz76RgfriPRZeL5YirbUS
	 vtXw+x1Zkx0zY6iQiCt5IVqi6dC4B8ZL1MQz/flGDd5lAwaKgbRRLQNRQnvC/QaaX90Q6
	 y/gj1ctVbkNaKSwyfJMhHF5mliM8f+jyIAtjlgJj6UyMl0EdDmeuQaA6yuEtPJxjmxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HpRxQX5R;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC2A606A31D
	for <acpica-devel@lists.linux.dev>; Mon, 14 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HpRxQX5R
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BF80A1A1AA0;
	Mon, 14 Dec 2026 08:46:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74BA960223;
	Mon, 14 Dec 2026 08:46:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3EC9B11ED2B26;
	Mon, 14 Dec 2026 09:46:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797238005; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IxAWqpki34N26bTkqXdvEzz/PC1cKXRUfKrHZBCjWTQ=;
	b=HpRxQX5RXirwg3xy9cdi7JsUHoiduzphS5aJLk77DjTTpSLz8esic2A0HfRJkEWJjbQk2O
	j+7Rj2ZzESanLvwPDrlC27R0mdKt8cK/lAzX/ffZSimhBAhxIRgvoN2LNJ9Ty8CA3bC7M4
	kdUIRiVPJNwjbiFqUXhJsAS42qLRCQ9XCAar1LxFiRHfb77tqxIHKN4AgfA1uuZTgXBLG5
	9z1Kw9oE9WZpiYeR57cXisi9yerETZ1wy8F/ABFffociaJ1WeBUEnqByqHBXZ0CUvlEH08
	MDDPg3SirWEmT7STXAD816qbwPTWObMxVM9SgL0yG43v4kZ0rxvlTIUFSHGi7w==
Message-ID: <3ccf3e38ce760c678319a5fe381a6879a6c82a10.camel@bootlin.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Brian
 Masney	 <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Russell King <linux@armlinux.org.uk>, Maciej Wieczor-Retman
 <maciej.wieczor-retman@intel.com>,  Pawel Chmielewski
 <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org,
 linux-clk@vger.kernel.org, 	linux-arm-kernel@lists.infradead.org,
 acpica-devel@lists.linux.dev, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, gregory.clement@bootlin.com,
 maxime.chevallier@bootlin.com, 	thomas.richard@bootlin.com
Date: Mon, 14 Dec 2026 09:46:37 +0100
In-Reply-To: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
	 <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Rafael,

Le vendredi 11 d=C3=A9cembre 2026 =C3=A0 20:06 +0100, Rafael J. Wysocki (In=
tel) a =C3=A9crit=C2=A0:
> On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@boot=
lin.com>
> wrote:
> >=20
> > Hi,
> >=20
> > Here's the v11 of my patchset that adds partial support for ACPI 6.5
> > clock resources.
> >=20
> > It addresses comments from the never-happy Sashiko.
>=20
> That still complains about a possible NULL pointer deref in patch 3:
>=20
> https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40bo=
otlin.com
>=20
> Is this real?

It is "real" if you consider a world where it's possible to have a valid st=
ruct
device "dev" pointer where dev_name(dev) =3D=3D NULL. Sashiko seems to find=
 a case
where it could happen but reading the report it does sound like it's blamin=
g my
patchset for preexisting bugs elsewhere.

> > The two parts (clk and ACPI) are needed for client code to just
> > clk_get() the ACPI clocks, but there is no dependency between the two,
> > which means that they can go through different trees if you think it's
> > better this way.
>=20
> Well, I guess it's better to route them together, but then I'd like to
> get a tag on the clk part from someone.
>=20
> Anyway, I think that this has just missed the mark for 7.5 because
> I'll be sending pull requests for it next week and I want stuff to get
> some linux-next coverage before I request it to be pulled.=C2=A0 Sorry
> about that.
>=20
> So please take your time, make Sashiko happy and target 7.6.

Making Sashiko happy is a task in itself, heh.

Ok, I'll hibernate this until next -rc1 then.

Cheers,
-Paul
