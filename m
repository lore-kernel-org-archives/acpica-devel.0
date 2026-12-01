Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127374;
	b=I+I7KGDuzU6VEhlkASdtNidbs5EzDGWYsWhf0/Fbrb20WgG0ZyN7n5nqXHRMqVcIBT2J
	 5DrOCmRZxwXMDukZVQ1hlbFKWO2OUkSyiG9VapdHfohdqzVAUUIw3IeHJpTm/5BKx5puh
	 pEXe5Gacgy2ElBB+BpMaDMLKnStCQN23wfo7up3PaTJKUA43HAnSBtCEu1vc+MLiekauK
	 hgxw64gwKZBfk9vwH0g/zkefePSExokSKsnDSWj5O1SvDLiGVPv8ccXNCVQVa8l9Hzz05
	 vhXO08DFBpXWAI56oVd5sjggAFpPeTl5GPv+m9twIrjELhxT/vZ1Hrz007jsRiL/lUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127374;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=H+Gh2+sjwSU2eskGP4wDMoPwcf/YGQ47EZKZtnDqHjc=;
	b=Hm0RLMPgPZlyX/79pNPZMhWn238ixC3im4g7LaJc+anG8CIlJ4Wegt1YRQCXb5ejfyew
	 RWdSgsTFh6oFTtmmh4X2o/hTZKXsbBh4op7PRbswd/X4Z13/s3teqT4mxf5fkeapD8iKC
	 AjPviSsPiNsL+4ixu/GEpAfEsSzcENaSlY22ljwCf/QlPXNuneOVAOXQ1/hF2qASaNWCS
	 ddNSrGIXGQrrIUHZ+3vBqaZK49Hx14OxEpx2Zh9OBUQwHS05ni87aa/YchQ6dslrPTzrU
	 S9RR1YSk1LXjkf3ZEsU7vs8pKdJdAQ+FKWJ/3tbfG66hwRz5usjg+6DFdicLxQDAcXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EFSAry7c;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1880606A320
	for <acpica-devel@lists.linux.dev>; Tue,  1 Dec 2026 12:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1880606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EFSAry7c
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EE9051A1885;
	Tue,  1 Dec 2026 12:16:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BBBE2603CB;
	Tue,  1 Dec 2026 12:16:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4837811EA2476;
	Tue, 01 Dec 2026 13:15:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796127367; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=H+Gh2+sjwSU2eskGP4wDMoPwcf/YGQ47EZKZtnDqHjc=;
	b=EFSAry7cewP+J6m3oKaEfRTm7n67ESs9pcbZ0OV9nRurN70nofPaccIRQS6lgNDdIdEHXK
	yWgwTVVzrex9nymaYQevYGhFHbFReu4WmJjwndL/uN41EfQBBAp9Vg+e8gHihUZD/f/QKs
	dIOk98/A0JvvCYsAXCvyLTWJCNHrRNNWKpIQu8zLAVmKkIWd/ZBacrjflLCCkbhnzU/bsZ
	O09XFIDerUrs1m4uCPNsq8ILHUxCq0raMGgOWqjWvxOew8O80bV2zjUG/Dpi/tEdpKLyXw
	scsxY0848/CtiDdY9Gj1httIu6HAyGv+IrbqzFgXUd4dZaEyZNL09ZLZswtWFw==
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
Subject: [PATCH v7 2/2] clk: Search clocks of ACPI device with its companion device
Date: Tue,  1 Dec 2026 13:15:31 +0100
Message-ID: <20261201121531.111633-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201121531.111633-1-paul.cercueil@bootlin.com>
References: <20261201121531.111633-1-paul.cercueil@bootlin.com>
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
device, use it to search the clocks. If we can't find our clock there,
fall back to the regular path.

The argument for this, is that ACPI clocks are registered to clkdev
using the companion ACPI device's name, before the regular device object
is created.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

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

