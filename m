Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911524;
	b=1rsSO6Tze/XSDgsyNjWYM3ovSH0aiYh9kq8biXWIDlWWhMuOTXbNaeGrgmN3etN6Q0Sg
	 V9+ylifLYpcx87Ne1o/r2AjF7yJFH7R5Bybt4yVdeGGn25Lji5nx8tO5T6sTdSy3fY4Gk
	 uaBHIxsNh6WXJAEMbXx3tdHhQS0N6CbUelXKckHPiYOQ8LLUUxgndlzxzb2RT31XLKOHY
	 hD5wgsbg0OqJdhFVkkidQ7hKB9xIwh0XhCo9ADvERtp+4WvNw5eWMeFXlOxCtE9sCEGpQ
	 zVnci+70SpjeENqYpQ1YOMgtDuBcz1foaTuL1+k3cjeUiuCcfi7lyosqfM0whkTVW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911524;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=I0Kri9T4PcBRR/Rbz64JjQByggIIR1SN8U9MY0AiAaxIbbPne3vDJjqHJue3ztP6OLBk
	 Y6+pbbJKmEEG/zukk+NEwCJTXYj8i+wk60O3OiFn9RRHEqO+tzDmKlFfsBenbIUwzrCXw
	 GOLo2I4NhfvkyCfPWXB8T1GXlwlQONlF+QeUkTxI88f3qe5Npqt5Ntp7VZUzaMoz/SDMt
	 0ueX93HSL7eEpkm7FTO0vR/diGaBabKOtADojTOtt4QT9zYtSHjSpoqu90cw97qj88oRr
	 RKDVDNKqya4jaH2tToSe8aOcG+shhop05SkPyuaauQ72cGINS3vkMFp26slw1MzQDpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89F8606A69E
	for <acpica-devel@lists.linux.dev>; Thu, 10 Dec 2026 14:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89F8606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvK7pjce
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 53DF6C08CBC;
	Thu, 10 Dec 2026 14:05:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C119D604ED;
	Thu, 10 Dec 2026 14:05:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E06811ED1283;
	Thu, 10 Dec 2026 15:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796911515; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=7dtduGQPm4O8Wc03IOdOroG2I4KXT2gTMqS5JSv3UUQ=;
	b=dvK7pjce01y3OoCnV6UMrrvHORTibBSPeRo7D8Jbmr85ZLsVaVYzoCLuUnkH3tIEAUo4ro
	QTxm8bXiIoFqknZ0Lgvt7X+h91SSqalWabJg5JR1czHJSkZGjTb4c+ha/qZuN+qJezVqk9
	/zyIY3sZhqrGIWP5xH9t6iqcdfP3pl7A6dHqkgXv/znuNE/mJld/h6/+dI15RzNNgpy4fK
	69OXzsd8B96PicEn+HzGYSZNeVavU7MJrKHU4QVNozinrT22CwiH3ASYiIH0SJW5i97F+Q
	sKQCBu5707w00WXq2QEjejHJFrmWKFv/fxT8REtvBftYjAYk8sMkahDrEMUl3g==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v10 0/4] ACPI: Add ACPI 6.5 fixed clock support
Date: Thu, 10 Dec 2026 15:04:52 +0100
Message-ID: <20261210140456.147872-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Here's the v10 of my patchset that adds partial support for ACPI 6.5
clock resources.

It tries to address the concerns that Sashiko had on my v9. The change
to the clk/clkdev was becoming quite big, so I split it into 3 small
commits.

This patchset was tested both for devices that are probed at boot, and
also through hot-plugging of ACPI tables using configfs. The ACPI
clocks are correctly probed when a new ACPI device is discovered, before
the driver probes, and are correctly unregistered when the hot-plugged
ACPI table is unloaded, after the driver is removed.

The two parts (clk and ACPI) are needed for client code to just
clk_get() the ACPI clocks, but there is no dependency between the two,
which means that they can go through different trees if you think it's
better this way.

Changelog in v10:

[1/4]:
- Fix deadlock occurring on the error path of acpi_dev_init_clocks()
- Move the list_empty() check inside acpi_dev_init_clocks(), now
  protected by the mutex
- Fix comment clk_get(NULL) -> clk_get(dev, NULL)

[2/4]: New patch

[3/4]: New patch

[4/4]: New patch
- Move code to clk_find_hw_dev() and pass the alt_dev_id to clk_find().
- Prevent ACPI clock #0 being returned when requesting the other ACPI
  clocks.

Cheers,
-Paul

Paul Cercueil (4):
  ACPI: Add basic support for ACPI 6.5 fixed clock resources
  clk: Add helper function clk_find_hw_dev()
  clk: Update clk_find() to support an alt device name
  clk: Search clocks of ACPI device with its companion device

 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   6 ++
 drivers/clk/clk.c       |   2 +-
 drivers/clk/clk.h       |   8 +-
 drivers/clk/clkdev.c    |  48 ++++++++----
 include/acpi/acpi_bus.h |   1 +
 7 files changed, 210 insertions(+), 15 deletions(-)

-- 
2.47.3

