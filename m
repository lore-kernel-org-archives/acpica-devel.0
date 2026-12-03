Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288559;
	b=2gy2+YUmfUYzrzdpn/f5trzLC9pWUiD/YkUXtkHIgo5WMbsO7Rp6Y4NPtZVSi10PvnHn
	 +ojHBoqxxBSdV7P7C3at/1x9DlCKqMpPe7XCFz6wnBHsaV+1+2K2CpcCCh0l/fN2ynVWF
	 r32sZQBxXJJbPMg1pO3752Lp+4UnNUTk4SvV4jsYGu2rdaKeP9C31or/g3tPZxVXAYIM2
	 urQjiNKTtLqYkJSZBh+0z2HLlh00TS+0sXFWstMYymtI4IaOmPA3vE1rT6YG9y63X+IRg
	 wDvoT2ntPezHlbnhCjoPrMSEwpph63hJPNxW4/DcKG6CtZ3REd/7sxnKxFBosBjQfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288559;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=xA49NAlbubeqty5blvyVl0OTcJM0rtsA0+MCsqCPayI=;
	b=G9rTF2z8IHUl9GJEOitizoby4vpqfyeAAmJoyQ7Oqqh5Qd8052EIiK5t/abDNe8+0Jfg
	 bdYy7KlPW7xnfsRbypCk/9cVfkLPjT7/u/jZM7XNHyvzLTYBy6wiXXXKrFzIWvrpIIs3q
	 q6zVY5g/k/639Be4ALTbYqc+Czu0LWX0drN3b3m5t0eE6d3baGT5FLePNvZnSC3KBAEed
	 hOep2q+gE8ZtNJur+fAzxbGycSVStgD8B215RKY9+d5mqrNjLu8vfmS5cA5ibTB+w2+N7
	 qRlRyusBWf/BpJ92yhcS+wwVO7b0FtXmkjT20VuQnGxYbIcQmM5ZrdFkWp9KRCG5nDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hYiNNreV;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA1C606A32F
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 09:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA1C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hYiNNreV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 59C05C2AC55;
	Thu,  3 Dec 2026 09:02:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 01527604ED;
	Thu,  3 Dec 2026 09:02:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CCB3C11EA1D22;
	Thu, 03 Dec 2026 10:02:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796288555; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=xA49NAlbubeqty5blvyVl0OTcJM0rtsA0+MCsqCPayI=;
	b=hYiNNreVSYo51iESGvQE3ddhyIMXxDuJ85xKsm9nDUKVqfMBki+FHQuNdNdWPSZ1mXroan
	zDMTYlHEnDyCIaaLbHCW3fwpuLDOVHQGwhF1HOYC3Pn7fTedJxin+F3tMWCIFHhDd6j8bC
	JjQD15UAovxW0bmK1ZraPxitHmSwoIrFdWdq71DlC5LhwNnKg2ZbkW4ZmIzjXHE8gj+LZF
	tnXf3EeAr1VpC/RZn8tC1ytTQl4Ct4RmoOZAtlnR3/C4v2+SCiIEiKNWytXb0PIiZjZckH
	gmtknKA+bAixiQy5NpiDEpbNpZJ0KOzoyPByLGqcRBD65wcezELriQU/wKwN1w==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v8 2/2] clk: Search clocks of ACPI device with its companion device
Date: Thu,  3 Dec 2026 10:02:21 +0100
Message-ID: <20261203090221.8601-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203090221.8601-1-paul.cercueil@bootlin.com>
References: <20261203090221.8601-1-paul.cercueil@bootlin.com>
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

If the device passed as argument to clk_get() has a companion ACPI
device, use it to search the clocks, if we can't find the clock using
the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Note that a wildcard clkdev entry with dev_id == NULL shadowing a clock
registered for the ACPI companion device is not really a concern: those
clocks are named "acpi-clkX" so if it happens it would be on purpose.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v8: Reword commit message

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..8bd7cd9b25e0 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -6,6 +6,7 @@
  *
  * Helper for the clk API to assist looking up a struct clk.
  */
+#include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/device.h>
@@ -100,7 +101,10 @@ EXPORT_SYMBOL(clk_get_sys);
 struct clk *clk_get(struct device *dev, const char *con_id)
 {
 	const char *dev_id = dev ? dev_name(dev) : NULL;
+	struct acpi_device *adev;
+	const char *acpi_dev_id;
 	struct clk_hw *hw;
+	struct clk *clk;
 
 	if (dev && dev->of_node) {
 		hw = of_clk_get_hw(dev->of_node, 0, con_id);
@@ -108,7 +112,17 @@ struct clk *clk_get(struct device *dev, const char *con_id)
 			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 	}
 
-	return __clk_get_sys(dev, dev_id, con_id);
+	clk = __clk_get_sys(dev, dev_id, con_id);
+
+	if (PTR_ERR(clk) == -ENOENT && dev && has_acpi_companion(dev)) {
+		adev = ACPI_COMPANION(dev);
+		acpi_dev_id = acpi_dev_name(adev);
+
+		if (strcmp(dev_id, acpi_dev_id))
+			clk = __clk_get_sys(dev, acpi_dev_id, con_id);
+	}
+
+	return clk;
 }
 EXPORT_SYMBOL(clk_get);
 
-- 
2.47.3

