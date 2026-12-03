Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305292;
	b=GREaNYj/LxqMzJFxgETCni06Qv3mi4RbwyYNwkLDyZB4myuQjE5Iro4rfCiCoiO9GgHA
	 djCGex7XxQUGQP2L2ix9DaV+WrCQGO9tLDP/99veT6OC0GvFtzzi83Cx17JLYJOa5rHfV
	 rqjyKCMhwkF0kjXcc4OPyPR1tXGwDvQ8dcD8NFT/fdXMnM0gn8ne9grLkxgrXc/Ij0/sS
	 HMGvmlcmfxV5VHPUuUtakOMV5xWUCEbuC+Jw3Y1gKAGprdjlr/ovhxF1TLsouakBW0Mfe
	 kIe6vGnTiAMbe3qOeJblIupnNinTHRP9ggd30DVF0uorjGZA7cF1DJsNqn40Ux0qIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305292;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3mOw/nSAfQiZ1BYw1V51eE+Zkq1IJUjBL4DvAzDQr8E=;
	b=vuny7c/Vw4sJMo/XdKEZKSIDmJl/HEUV2wBHyH2+jdlWcvoL8LSQaYDblS/i8/kWL6iG
	 n5ztmZ+5+QajpLnI86fUO9JY/GdAoy6koqLv7Xd5kTgOCtyPWnQup5fBV+wM1DEfRLZVh
	 vTP3fX84N769BizHeO2hc8haHRVoqbwfPvLPUdmHUNeYZXMriOP80rv9pdbt3+YXxwhAG
	 o8UPvyaLfrWAmTnLZu0B8ABzwz9tg2p+ll1jn/EEp2fLsKmnU04fP5x0PtmK0RUvXzKB+
	 VaO+XWYbKsu1Q+ThWtMvEL1dGXf352ErgXP4bhDZlIRtaMgtLQObmVPcI0S2SfT+XxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 856A8606A33B
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 13:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856A8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f9qEItyV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 396DE176A;
	Thu,  3 Dec 2026 05:41:28 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6CDFF3F7D8;
	Thu,  3 Dec 2026 05:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305291; bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f9qEItyVJAMTk1e12TcxZi1Z7RLvnF237ljSRawbEKdhCpMNkheeeGITzBjhnBMsF
	 ZUc7QUqxGNa3BW5Daq49Eg+Luol22gaXlvUtKXEelO9s1niR/oUqDF4w39q3oTElmY
	 Hs1TtSzUFHzPQkr1/pmIXUeHLGQWTrn6VBcETjYY=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:15 +0000
Subject: [PATCH v8 10/22] ACPI: APEI: GHES: keep task work valid through
 error reporting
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-10-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1621;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=Zg5CroJ1hTJ74NQKSNoiVmjyuCYXqlICjJ12uwHqakw=;
 b=fNmePew8BAOJEttq2N0TchRCtjfqf5pOJ+qGzRCdiHA6BJWRfxZ1pJSeFmAMwnfk33/tAvnfM
 VmVhTYaCJJ/CqX3b6kuc6EmZDCYOCZ/m27s/pGOyVyVuOWtShQOOFQ5
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

memory_failure_cb() returns its task-work allocation to
ghes_estatus_pool before handling the result from memory_failure(). When
memory_failure() returns an unhandled error, the diagnostic path reads
twcb->pfn after the allocation has been returned to the pool and may have
been reused.

Keep the task-work allocation valid until result handling and diagnostic
reporting have completed. Return it to the pool through a common cleanup
path after its final use.

Fixes: c1f1fda14137 ("ACPI: APEI: handle synchronous exceptions in task work")
Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708144441.6E1181F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index b48b1f56a429..94f539f5d676 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -521,14 +521,15 @@ static void memory_failure_cb(struct callback_head *twork)
 	int ret;
 
 	ret = memory_failure(twcb->pfn, twcb->flags);
-	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
-
 	if (!ret || ret == -EHWPOISON || ret == -EOPNOTSUPP)
-		return;
+		goto out;
 
 	pr_err("%#llx: Sending SIGBUS to %s:%d due to hardware memory corruption\n",
 			twcb->pfn, current->comm, task_pid_nr(current));
 	force_sig(SIGBUS);
+
+out:
+	gen_pool_free(ghes_estatus_pool, (unsigned long)twcb, sizeof(*twcb));
 }
 
 static bool ghes_do_memory_failure(u64 physical_addr, int flags)

-- 
2.43.0

