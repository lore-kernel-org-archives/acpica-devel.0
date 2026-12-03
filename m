Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305236;
	b=esjdIxytOVfrm2i3F0GA53nAHUg1rnMABGSLJkPA+KejnEmnIZ6aj5/lwkesQe2o/1aa
	 JDbIPLaay9kRkVA1jPfzJsc4ARzkdz4hveW0h5Nx80iOCz8F1DrZJnBaHGk5Ekwf4UYMa
	 TLSjlIxEDt0tI7lIErcXGC9TpDMRIazKrF4vRUiPaizwR0oj2IsvwnXPLe97d2WU/aR69
	 4PnCWRD5ldAy5Vbpd5wfOSkZyjnpas/y8bLEFySNhmSvhNprggbhLv3JdUXhaJnDoAwI4
	 ez3WmJoW2EequevlK0gahRL/Iv6lFsxyzkU0/goGZmKJHrTkWidddnjLgt2Ow0RA+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305236;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Vdh63vGYem7q6ab7/rLqhGnzI/dYak6h8dHj6RawYh8=;
	b=zkps372kgYFL2MnVuRCO0D0h3a4Hk/d8Hkhu6siZ2qZhSCML7JQqFWaYFnK0YfnfJU1h
	 UfW+nU3PVf1RrH709zI+Oe8W3l7IT4r2iReQzqNAzRdlGISwSvBIOtAglzcQ8DR4taDuI
	 cD+52dXmMYS2Ps9rVs9EvLTWDawuYzsbqHGcokwABQG2AehXPNKyZFGAfxNjNUAIm0U8G
	 qw7uu6Pe1TXBdUXrcN44H2RkTxLydI/uQ0aRgYhfQy8G2R2BHXOQ2lXVY8sPEej9yb0h2
	 Y/ZcfjTai8EWQsQN47ucluEBoYCQg9QBPaxq1AtUel+kCy6tlEV/BwWZar58WFs4dRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ed8mp79X;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78A02606A330
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 13:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A02606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ed8mp79X
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 168BB1570;
	Thu,  3 Dec 2026 05:40:32 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2E24C3F7D8;
	Thu,  3 Dec 2026 05:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305234; bh=CcrvxayfpmTS89sLncwCozbzMAYlVnI0Al0l1srWlR0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ed8mp79XAjTy6P/8cidq1e+IcdK3iIhRNdRdES4X7h6A9W+iwRJ+baktTzAA3mazW
	 OXHdvqRz2UxUPhw5ZxLGomfBLGM/qh7N7xwr39v0NN411XjodIm/y7rQPkBk2S/CcC
	 8kxTOq41Dzzir9REH/OIUwwyAul7kN8EQAcmALEw=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:07 +0000
Subject: [PATCH v8 02/22] EDAC: ghes: avoid traversing the GHES device list
X-Mailing-List: acpica-devel@lists.linux.dev
List-Id: <acpica-devel.lists.linux.dev>
List-Post: <mailto:acpica-devel@lists.linux.dev>
List-Help: <mailto:acpica-devel+help@lists.linux.dev>
List-Subscribe: <mailto:acpica-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:acpica-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:acpica-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-2-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=3077;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=CcrvxayfpmTS89sLncwCozbzMAYlVnI0Al0l1srWlR0=;
 b=plvvkYtrIX/nKKOHwPJU4PAupV7m3QkZBVckyPtaPazvrcMfa78gxXVED8OMj4veBwLcWtAAX
 Q8U0JVjOiaXBL/e4Yja5MpqX8g4LHjCJ6wqrRMZye9P1v9U+uJ+eWaa
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_edac_init() and ghes_edac_exit() walk the global GHES device list
without the mutex used by GHES probe and removal. Concurrent device
removal can therefore invalidate an entry while EDAC is traversing it.

GHES EDAC exposes one logical memory controller and receives reports
through the global GHES notifier chain, so it only needs one GHES device
as the parent of the controller. Find a device bound to the built-in
GHES driver through the driver core and retain the device reference until
module exit. This removes the EDAC dependency on the lifetime of struct
ghes and the associated list entry.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
Fixes: 802e7f1dfed7 ("EDAC/ghes: Make ghes_edac a proper module")
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/edac/ghes_edac.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/edac/ghes_edac.c b/drivers/edac/ghes_edac.c
index d80c88818691..df36b3b9d8dd 100644
--- a/drivers/edac/ghes_edac.c
+++ b/drivers/edac/ghes_edac.c
@@ -15,6 +15,8 @@
 #include "edac_module.h"
 #include <ras/ras_event.h>
 #include <linux/notifier.h>
+#include <linux/device/driver.h>
+#include <linux/platform_device.h>
 #include <linux/string.h>
 
 #define OTHER_DETAIL_LEN	400
@@ -57,7 +59,7 @@ static DEFINE_SPINLOCK(ghes_lock);
 
 static bool system_scanned;
 
-static struct list_head *ghes_devs;
+static struct device *ghes_dev;
 
 /* Memory Device - Type 17 of SMBIOS spec */
 struct memdev_dmi_entry {
@@ -505,7 +507,7 @@ static int ghes_edac_register(struct device *dev)
 	return rc;
 }
 
-static void ghes_edac_unregister(struct ghes *ghes)
+static void ghes_edac_unregister(void)
 {
 	struct mem_ctl_info *mci;
 	unsigned long flags;
@@ -541,32 +543,34 @@ static void ghes_edac_unregister(struct ghes *ghes)
 
 static int __init ghes_edac_init(void)
 {
-	struct ghes *g, *g_tmp;
+	struct device_driver *drv;
+	int ret;
 
-	ghes_devs = ghes_get_devices();
-	if (!ghes_devs)
+	if (!ghes_get_devices())
 		return -ENODEV;
 
-	if (list_empty(ghes_devs)) {
-		pr_info("GHES probing device list is empty\n");
+	/* GHES is built in, so the driver cannot be unloaded. */
+	drv = driver_find("GHES", &platform_bus_type);
+	if (!drv)
 		return -ENODEV;
-	}
 
-	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
-		ghes_edac_register(g->dev);
-	}
+	/* All GHES sources share one logical EDAC controller. */
+	ghes_dev = driver_find_next_device(drv, NULL);
+	if (!ghes_dev)
+		return -ENODEV;
 
-	return 0;
+	ret = ghes_edac_register(ghes_dev);
+	if (ret)
+		put_device(ghes_dev);
+
+	return ret;
 }
 module_init(ghes_edac_init);
 
 static void __exit ghes_edac_exit(void)
 {
-	struct ghes *g, *g_tmp;
-
-	list_for_each_entry_safe(g, g_tmp, ghes_devs, elist) {
-		ghes_edac_unregister(g);
-	}
+	ghes_edac_unregister();
+	put_device(ghes_dev);
 }
 module_exit(ghes_edac_exit);
 

-- 
2.43.0

