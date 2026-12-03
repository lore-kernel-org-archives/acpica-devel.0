Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305306;
	b=Odovkk83WFS7QxSQZTZ9eJTDou8si2J7SqPLw8VArvrXT/YZebzRaJoM2jxTk7b8IXG8
	 LDDTrfz3Qk928la4IykboaSSjMjl28sokiU3h3M7BqnrwXiLOD1/dhShNfXz5JcrePFGV
	 gSTQff+aw+RfFF7TChOVgFB3+7CS9/vZ5LZft/Vnv5c6CMFAgaNKIzBx2vHCyIMCYuwVY
	 FNrsDyaoSl/lWpzCRr/GM/Qjl/OKX5Lum08mLJiGPwfq229QzCuqFoesOKP5/K7LUprPc
	 Oi2wCMQ16y8g6A2c8qQTK6Xt8ctkcskIxjE1uoLdInzSsj0ZqCjHn5rte/M7iQPFoyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305306;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=TNMPSoNhKBJ4CZBw9yRDU7BRaWVLyIkVPGAqpn1yR+g=;
	b=XQZZUWFH7DNBWDlQ8Zn4xhbeOfU02IRqTtuMeDaFJ7DUDdQuypQQc5row3He0p4I7b9K
	 O60MGlEHniT5ILGkbsjE2ay+ByDVJDuu7r//ki+eebmOJVS3H6ZDudZ3vUYs+I9E0NCGr
	 4yM2mJeIYUJxYwOOopKmlu0bvj8eU+NVYXcQgZ7jf4sXO2+goFlKpSUZuzR4W+kbY4Gnj
	 AjfL5+F+i1xNqcrUooFUz0Nwadl+OEjtDv1EsyCNlGadO7avTP6Qa/gCFTkvPrZeKHirO
	 BVeXKpxX129Jv0bJFNV9K9UAPHnvlVxsBZOjn6cFtb6MIx401a+Nht0x729BxCSphbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZDYsKNI;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C48DD606A336
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 13:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48DD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZDYsKNI
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F790152B;
	Thu,  3 Dec 2026 05:41:42 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 71D0B3F7D8;
	Thu,  3 Dec 2026 05:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305305; bh=Q9TZ1nGdK8WXRuGmRXA/p7AfVXpKxCY3nZdLrQ5YE+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RZDYsKNIm4W/VWmjxB9+zLiCCo05WZFPV6UfCRE0YchyFvyZH/uvU60vWQqBa+D6B
	 20LGRk03xEi9MyRJVI+FVZQJX0rPeU/l6KeFANmPaGyGwplTTdHb0SStqZYswhqsbS
	 8FnNRhrbKeKWKyoHXQSCqgeh2z00AEqSRVj/SvZM=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:17 +0000
Subject: [PATCH v8 12/22] efi/cper: validate the remaining length before
 reading a section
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-12-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1255;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Q9TZ1nGdK8WXRuGmRXA/p7AfVXpKxCY3nZdLrQ5YE+A=;
 b=M5q4r+kHSIbSCe9Cv6AUKwdZ6tJkDOPDBAK37SinspwTuFtFnFUiSA6+lKTmDqPGc6I8dcNTW
 nxSNjn7Syz5A0M1Q54+L9RyGN7Vhe7cbeuLbR8m/AclX+GemDXA8PtK
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

cper_estatus_check() enters the section loop whenever any data remains.
When a malformed status block leaves fewer than sizeof(*gdata) trailing
bytes, acpi_hest_get_size() reads gdata->revision beyond the valid buffer
before the existing record-size check can reject it.

Require a complete generic data header before dereferencing the section.

Fixes: c4335fdd3822 ("ACPI: APEI: fix the wrong iteration of generic error status block")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708143557.91D601F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/firmware/efi/cper.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/efi/cper.c b/drivers/firmware/efi/cper.c
index 13b3e72c3b62..118953d41cc2 100644
--- a/drivers/firmware/efi/cper.c
+++ b/drivers/firmware/efi/cper.c
@@ -793,6 +793,9 @@ int cper_estatus_check(const struct acpi_hest_generic_status *estatus)
 	apei_estatus_for_each_section(estatus, gdata) {
 		int record_size;
 
+		if (data_len < sizeof(*gdata))
+			return -EINVAL;
+
 		/*
 		 * The <acpi/ghes.h> helpers sum these as a signed int, so a
 		 * huge error_data_length wraps small rather than large and the

-- 
2.43.0

