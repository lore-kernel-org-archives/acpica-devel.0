Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305250;
	b=V2sliT0GVvzu6O/rdzG+mmCGKQwQNS9i2xKZXH5MmlK706K/5qFAgmfvcaJL36XtGfu3
	 rvp8SfPo69s5t3xhsgouZcn28WsSB7EvxnOgFvsUqMEBhVY4fB6mXsUTIawaYY0mDyZ0G
	 I3U+c+GtRgYf6aVmbCEU09Sh5v5Cf9yVpF/A+/avCYUcCdv/y1oKbIlQdrP9x8P5etLNt
	 xQBUBtNiObagz4Wt4i/M7WTmbGqMFh+BqqbTsUsmEBfyni6nIltmMdedOfGX3/UUdGFe/
	 avJjrxTwlUgGnY6r3Z49Kb/p29NMPAu+oiwbM70iqn7O0n0831+EuGA+CPDVJVNoibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=X9jY83cxhGluqNphhQrvGUVEUcbv5JHTCRCvtxwAvMk=;
	b=JUWvEKLQ36XvFVQTKLhywKmdLeTfghMauw0B4lsnTgYx+LGbs0ufkbqeSsGBnvo5jU2y
	 /XAqOUHItb3reiPqiSMu8PbzYckOZiJuTFYtA3EMRrefJzZYQjE7GUdQgZqyzh8SOZ5Jt
	 MSjKZguS9d5F284LDU7tjGtYfGEXlNOihc1m5CJ8AzjRZvfCFwJG3ddXafhsyOa/QN9np
	 +1schHWwTQAE6KbV38MteMnXezwEDtalwTahEOViFzgF5nLiBjr01BY5xUeFdWjTVlQTF
	 0jOVT6UMgdirI7UXJ0TDyMvivyFjyMeUmTNfdcxDQc0+pmLRHgLrIiPuzx88qiPhKHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrd5hCHk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5C12606A330
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 13:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C12606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrd5hCHk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5071D176A;
	Thu,  3 Dec 2026 05:40:46 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 70DBB3F7D8;
	Thu,  3 Dec 2026 05:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305249; bh=UQc/HhMyQtWLnxTT3uvk+Cr8pS5z2Iu26GfmDg28U0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hrd5hCHknhoEMysgtR7QANkXKlaHp5CoKFoSZFGF3kbpya3GRFrL/rhysO/oifOgX
	 AIaU+dvP9WnBSRnytSzFErZDMkDll19gdqnW4fcxM8unQqnSQu2QmeUiPfceZElCBS
	 dGnfO/S/EHaE7AVSS4W+qoAsBcSMZHCrgM3Pychk=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:09 +0000
Subject: [PATCH v8 04/22] ACPI: APEI: GHES: drain deferred work before
 freeing a source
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-4-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=990;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=UQc/HhMyQtWLnxTT3uvk+Cr8pS5z2Iu26GfmDg28U0Y=;
 b=V6+9RBoIeDqef6moxTzul/WiUJBfuyvPhsp/CWUocbw6ZPmInJoweHx6hbWqdKYcfBoWGwtQb
 3BxvvHUuy/UAQAEQGO+8V9oqYOC5v6qMlPC0qdJvr9x6gzvZJTn0oMy
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

Queued error status nodes retain a pointer to their struct ghes so that
ghes_proc_in_irq() can process the record later. Device removal stops new
notifications, but it can free that source while previously queued IRQ
work still holds the pointer.

Drain the global IRQ work after unregistering the notification source and
before releasing the GHES resources.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617140908.9FEA81F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 03eee0b2500e..dd3a698990e2 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1926,6 +1926,7 @@ static void ghes_remove(struct platform_device *ghes_dev)
 		break;
 	}
 
+	irq_work_sync(&ghes_proc_irq_work);
 	ghes_fini(ghes);
 
 	mutex_lock(&ghes_devs_mutex);

-- 
2.43.0

