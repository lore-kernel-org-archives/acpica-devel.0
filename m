Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374959;
	b=LTA84DLEQZGNp/t5vGfXkUecvK7fQ0PoTNnXDky3COneU8mtHfHxWDZctF2YdOVSibd8
	 xl9o9Rvd1C3aP2c5PtMXOF3CckRl2QvwODNqqEF2IEiK9qczVh8n1bPPF0JyFnWul6J2f
	 Agi8Wp1Wh9jae7RkPnXr1GpFmn8PABd178C6UEsq98q7PYEaBPe8QtV7qMcPtfJvVEHwn
	 nUNv4LcWoPMP/ZyzRmIZSMfRILkXUCY1xV8U4B/N54l3gEguqMVNQT9q0UKDLTCnEXjUV
	 pJDKv3iDKzkjgVv37FAes4v8jBGAa1rTXapp1oKa6tuYUd7AbGS2N5dm2V6k9EgV51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374959;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LlQkuKKnnVBETduj0l5KlKXjKV9f7RdMedZipNK4CJM=;
	b=cUiRwI0pI/iIVbXGYHocTY9TyqmwYNwuP7jqWqy3+dbJp5UDWYEnQB9R423tAwlYJoIp
	 hgOTcat3EnR21vWn+e4yK80jTP5VrGGGfDxoljxAuO4NGq0y01WfhxLcK5/RSVDubKfDT
	 sYe9Cd4Bz0T8DkneP59MdDd5BGGkUT7md6TfvL6DSV4KkZ00Hr3xTzDnEyjGCvM7ticGq
	 S7/BanEECvAeaQlB2qJXizNby4/J7mqxVPSPSaIOheSwPP0mE2HjqRn7FK7ocyUNJX9kz
	 7VBsqsA7urlxu0lyq4qRWiWwkMJ9oUviZ/0KIfZEq+Bq4BvnA8UoMfcUEMkYtdgTIkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vnNdbfAL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539D2606A322
	for <acpica-devel@lists.linux.dev>; Fri,  4 Dec 2026 09:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vnNdbfAL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8A9784E41883;
	Fri,  4 Dec 2026 09:02:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 592CE603C4;
	Fri,  4 Dec 2026 09:02:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 435F911EA187F;
	Fri, 04 Dec 2026 10:02:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796374955; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=LlQkuKKnnVBETduj0l5KlKXjKV9f7RdMedZipNK4CJM=;
	b=vnNdbfALGetLyKDB5IDknxa3TBA5pGVE/4lMpBCnsEgN4L/lYDExY07D2SSEUr8MtZ9vYg
	496w9tU6QpXaPFITfN/WvGK/oHVRUfbegbxCCXU3cRmTSZc/F6sJe5JoyPiUvf2DQj4Ip6
	7fKbkiwRNvKGcVT/xYNlTtQw04KMWsAE9MgodP54ge7b0R6UmfjeS8y0S7UDYh/IaOvoZG
	nO5w7QuTDoWYnHIiqfTXsNNKMFNzhTufRd8VSEA2/kFYPR9e72lk5Oy42YlrPdsrpHjU96
	dRosFR3kyErkYeBjEcXld1RbqVt1g7zhg0R01qGJI/EZBXb99pjHxQIklaz6Nw==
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
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v9 2/2] clk: Search clocks of ACPI device with its companion device
Date: Fri,  4 Dec 2026 10:02:10 +0100
Message-ID: <20261204090210.8950-2-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204090210.8950-1-paul.cercueil@bootlin.com>
References: <20261204090210.8950-1-paul.cercueil@bootlin.com>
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

v9:
- Search for the ACPI clock *before* the regular path. As we now search
  the clock with the ACPI companion device only if its name differs, we
  won't be shadowing an entry with the same con_id provided elsewhere.
  This makes sure that we respect the precedence of an entry's dev_id
  over con_id.
- Only use the ACPI companion's name to find the hw_clk, then create
  the clock using the regular device name.

v8: Reword commit message

v7:
- Search for the ACPI clock after the regular path.
- Do not recurse with the ACPI device, as we want to create the clk with
  the regular device and not the ACPI companion device.
- Only search clocks with the ACPI companion device if its name differs
  from the main device

v6: New patch
---
 drivers/clk/clkdev.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..23cf7396db72 100644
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
@@ -100,6 +101,8 @@ EXPORT_SYMBOL(clk_get_sys);
 struct clk *clk_get(struct device *dev, const char *con_id)
 {
 	const char *dev_id = dev ? dev_name(dev) : NULL;
+	struct acpi_device *adev;
+	const char *acpi_dev_id;
 	struct clk_hw *hw;
 
 	if (dev && dev->of_node) {
@@ -108,6 +111,17 @@ struct clk *clk_get(struct device *dev, const char *con_id)
 			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 	}
 
+	if (dev && has_acpi_companion(dev)) {
+		adev = ACPI_COMPANION(dev);
+		acpi_dev_id = acpi_dev_name(adev);
+
+		if (strcmp(dev_id, acpi_dev_id)) {
+			hw = clk_find_hw(acpi_dev_id, con_id);
+			if (!IS_ERR(hw))
+				return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
+		}
+	}
+
 	return __clk_get_sys(dev, dev_id, con_id);
 }
 EXPORT_SYMBOL(clk_get);
-- 
2.47.3

