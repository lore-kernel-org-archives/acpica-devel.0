Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305228;
	b=sj5dmyLkmCHNbGNjYbtVGht99haR4GjiaK9ULfFPXaxwYir7jBqYdAiS3B9lA/kN2wFi
	 jCaQ4z5EISD5a0KAJ7hAOKSwOjMaJ0sbcgo25DGq8eqCjhMv+ZCYfp0mn/qmZIDjYLDSu
	 dSnO0nCmhj1wieqO4BmO4HekYToIbJu5hmf5+D2W5LvLVKSNqwg6GdyUnG6VlSKl0Rgow
	 4Ea7BxfY4bDH2Xq6hTOp0nv3ZzhSbqYmIT4lwjG9TnZO3tsXedQN7mLub79l+E9aF/5rj
	 Rv0kiF9uLiFwQMipV8l6CNyuardfe3UtTcGMIYre1JCCyPyE+J0wtcUADGzfOsthkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305228;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=sifFPR8BCKhSO42Uk0IASWJJrhWG/K18S9tv3CwhMeY=;
	b=ho+2z3zUi3syzneb0WWxPzYJJxYAZyLWCab+7QU7/sL6MpadgdUtrx7ZhIAg/EDma2pv
	 Il2G1ed70T9ywlVUkIz3sfjTC/ySNwL8kd009i3i8ygeRN2eSPm2csa6id4SYyieqd6Bm
	 RANL/steFZgO9AHjy9QO0XLE6kpvgQGr6CydJ4CbCfbWY6ikhVDZrBTQzr5oVxZUcxyt2
	 j2MA8Xmu7KoHidk76TszrWRIk66kI6CKCDaizeD504qMbr1zYOcPnd2SJc2r0Ws7kvIBK
	 dg1iCEhvYzDWOteDd+fWcalWDKyQvhQ8DnodhZhI3ZsJc4rB38fm4+ImmUSelasBwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dIEdON4k;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 744BD606A33D
	for <acpica-devel@lists.linux.dev>; Thu,  3 Dec 2026 13:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744BD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dIEdON4k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 035F7152B;
	Thu,  3 Dec 2026 05:40:25 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 32BA13F7D8;
	Thu,  3 Dec 2026 05:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305227; bh=8pEnTk/RkaU6G618sVSoZYn3OcACkCIPVcQaC6V60Gk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dIEdON4kQfbOwx6MCQZVNiK1j7glFN+SPRE3KNiqR7GtvByxw+nIWJC0tvafl/pmO
	 8YdaRixkps9iZJ6PiqQPwyXkxT2ZwSF1xqTPzD3TrKkADqmy5ZMtnRyIVXbjE+ROUN
	 h23tvT356k4S8IoZsALdRXY4JhgABnSFZ6VU/Hq8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:06 +0000
Subject: [PATCH v8 01/22] ACPI: APEI: GHES: wait for RCU readers before
 unmapping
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-1-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1993;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=8pEnTk/RkaU6G618sVSoZYn3OcACkCIPVcQaC6V60Gk=;
 b=IzOTsPuuDRJ9AbZ4AiUXS4cZBUFGllByXVjmzkldDJFVRHQCLesGiCV7ylgH2FBKF3p7391WK
 /wEWZ4MwXkYC0SwoigPKtLfwlppx9g5xdI0UfXdjFZ+whavF2Pio1tL
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

ghes_has_active_errors() walks the SEA and NMI source lists under RCU
and reads the mapped error status register for each source. The
corresponding removal paths delete the source from the list, but unmap
the register before waiting for existing RCU readers.

A reader that obtained the source before list_del_rcu() can therefore
dereference the mapping after it has been released. Keep the mapping
valid until synchronize_rcu() has drained those readers.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260708141859.0FA971F000E9%40smtp.kernel.org
Fixes: f2edc1fb9c81 ("ACPI: APEI: GHES: Improve ghes_notify_nmi() status check")
Fixes: b73cf7eaa6ee ("ACPI: APEI: GHES: Improve ghes_notify_sea() status check")
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c82efea..18dc77491277 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1598,8 +1598,10 @@ static void ghes_sea_remove(struct ghes *ghes)
 	mutex_lock(&ghes_list_mutex);
 	list_del_rcu(&ghes->list);
 	mutex_unlock(&ghes_list_mutex);
-	ghes_unmap_error_status(ghes);
+
+	/* Wait for RCU readers before unmapping the error status. */
 	synchronize_rcu();
+	ghes_unmap_error_status(ghes);
 }
 #else /* CONFIG_ACPI_APEI_SEA */
 static inline int ghes_sea_add(struct ghes *ghes) { return -EINVAL; }
@@ -1660,13 +1662,12 @@ static void ghes_nmi_remove(struct ghes *ghes)
 		unregister_nmi_handler(NMI_LOCAL, "ghes");
 	mutex_unlock(&ghes_list_mutex);
 
-	ghes_unmap_error_status(ghes);
-
 	/*
 	 * To synchronize with NMI handler, ghes can only be
 	 * freed after NMI handler finishes.
 	 */
 	synchronize_rcu();
+	ghes_unmap_error_status(ghes);
 }
 #else /* CONFIG_HAVE_ACPI_APEI_NMI */
 static inline int ghes_nmi_add(struct ghes *ghes) { return -EINVAL; }

-- 
2.43.0

