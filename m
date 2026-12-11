Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992020;
	b=fkgBfkMFvIljcYHEmMAMb7Xbcw7IRKLAw10P7Fkk/RHiFRwtmIgxQZ+Nu5dmfnv87xcM
	 rPGNhqidiTLmT99i3AW11c99QwUDesEXk0rHV/Z3aykkvpl1Qr8wD/7JT9BEh+HIcORZj
	 B3q1XtFb78UXiTqhZB+K4yMp47ZjrpeBN7B/dfc9jUBHY7tLnwVFN0tavDyCfiwLn+9Dr
	 FjyPAyVojyGg0NbEvQYhf8YSkpawma2rxaVO/6Lrlx9nGPovSWCREmiIzc+N3nOjwyIYo
	 KU2JmFOb/EHIdvKeuCJvFY4ipGdCBdeV34/P06Kjr1bOLLh0emI5fwD2lFYOmF3TUZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992020;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=;
	b=35OZ7G9BOEJOPzcZQTHtxd+W052D1ONYI7xcCMKNkm2VumOnjS1CkggI4iDMv5cB7fGp
	 A/UhXA2SikHr8OXa9eGCOSXv4ejGZb7p6/OEyPvyO30ihZJGG+CaZokwebm4ypBRf/NcT
	 fjqWM9o0n/GQhE0rzxvmmeUAP5FrriUM6RYLV+rZ8HIP5zZJ3DO4pQNjICxMbgm53xcEU
	 Ma/Y1khZYM7YQx/bghuf2acPy2QkzmAiQyDXh8LgpRC5OXzVANMIWU/NYVJHix6GM6aGo
	 wyE6eqs7LIWsRS36p3FYm8uFLAVo62cGN3Fmdj3hu5nvO91/vb425a/qCh6itPshF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TUv0D302;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4192606A31A
	for <acpica-devel@lists.linux.dev>; Fri, 11 Dec 2026 12:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TUv0D302
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CCDB54E41968;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95C8760223;
	Fri, 11 Dec 2026 12:26:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBDF211ED0066;
	Fri, 11 Dec 2026 13:26:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992017; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=PQBOaa0Rtwz0iG/kCna2+oygGEHn9Q/Wk45tZ+pxtDw=;
	b=TUv0D302cPA5DXUOnTuZM5ztVQLdDDxSyu+2DdrxMrv0imiuIk3yWJcaKJjaz1mxEGDfbd
	j1V7rYmAgC2beoid3IuHFev0aNCaJF8/5MPvN+m/j43Rzic+08rJkIDYZ0HgDW/DJiUMEh
	9p3m/mc4s+KeLfrGVyojxeg+8N5z8XTVuserKdklPHovBvfSkE3OKQf4XJpf+w9XpErXWW
	utSstEQ6e29cAmDKXEAuGZL5sWsDbEZQRYlpUBOx6jxvqPwyKyPO1KOMNP5V76IXWtzo+0
	QuUdv87/S3PNjMqxDnmKiYqTnsHK1hHp1AlghSc2z7TnrkACkIUDHhRkhppPAQ==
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
Subject: [PATCH v11 2/4] clk: Pass struct device to clk_find_hw()
Date: Fri, 11 Dec 2026 13:26:18 +0100
Message-ID: <20261211122620.106367-3-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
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

This new parameter is unused for now, but this helper function will be
extended later to support ACPI clocks.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11: Instead of adding a new helper clk_find_hw_dev(), reuse
     clk_find_hw() and pass it a new parameter.

v10: New patch
---
 drivers/clk/clk.c    | 2 +-
 drivers/clk/clk.h    | 3 ++-
 drivers/clk/clkdev.c | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bfbeb..e2388210c47a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -547,7 +547,7 @@ static struct clk_core *clk_core_get(struct clk_core *core, u8 p_index)
 		 * If the DT search above couldn't find the provider fallback to
 		 * looking up via clkdev based clk_lookups.
 		 */
-		hw = clk_find_hw(dev_id, name);
+		hw = clk_find_hw(dev, dev_id, name);
 	}
 
 	if (IS_ERR(hw))
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9..a021bb7e862c 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -19,7 +19,8 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 }
 #endif
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id,
+			   const char *con_id);
 
 #ifdef CONFIG_COMMON_CLK
 struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4d..9f1cae139828 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -69,7 +69,7 @@ static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
 	return cl;
 }
 
-struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
+struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *con_id)
 {
 	struct clk_lookup *cl;
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
@@ -86,7 +86,7 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
 				 const char *con_id)
 {
-	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
+	struct clk_hw *hw = clk_find_hw(dev, dev_id, con_id);
 
 	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
 }
-- 
2.47.3

