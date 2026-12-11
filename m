Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992026;
	b=CBnUdzUO9RSwoZl/8/TJnjB4BbDdtNr+pvCn5zDHeyTurpNEhqzpH44byiXy4ZJybddp
	 zG4lJVCP5XHLStxQGHgKJe5Go3lcaNtfNiEhj6fhnqFhcR3BhP+ZHNGQg4URrP9NLsg1e
	 wWon84P7Ac+5xlKBmRjxqoP9iCqtatQV9vNfomxiAtDZW/Q2x4pM2HvQKXwxyn6Gx3KH0
	 qLuok8xr6g19KH0u4XV92Fok9VMaB6Q1jnfoPQmd5UQdKOCv/u3DcSqAq6YBFNTmNgjr/
	 5xIQZgfjz3oDk4SN5SIX4diB+MEafxQ3b4BRWTxEdI1aNmeaoPoHUcOPq/HcpsaRvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992026;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=85kdKacGur1GC522Ta6e6CbLpOEnjT1ucFM0WWW0bhI=;
	b=YOJnzts6HX4V63vfAf7uYNxIGTiIyRv8JiMB1jA5ye13iLOpRvHa7oji7ClGvsOtqGce
	 L8Ho6q1aUomToJafsiKBww6WMo36hejzO0usNICaBsLvXK29TDji9SeP13fnJ5Zoz7Vbo
	 YbJw3heRvkmb9l9s4C2dd2hvg1+VEKyheO3/3oyDMbKpc6RyahJVeEd9tv9A2Fr64j1Uy
	 9jO4dWMLhwvhq22GUkoIaRWmywh1sCZIWuWP3USFgWZp+iEX4JBsZHiQ7amm5D7Ez+VJN
	 O9igomnK8H386AgNYysPXqQ1wDvmUe3OioPLCEPvfLQz59cK1MRDDCP0H8nWG8IiPUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GrVWmtuk;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565F0606A31A
	for <acpica-devel@lists.linux.dev>; Fri, 11 Dec 2026 12:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GrVWmtuk
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EFF061A1A4E;
	Fri, 11 Dec 2026 12:27:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C400860223;
	Fri, 11 Dec 2026 12:27:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C096D11ED00CD;
	Fri, 11 Dec 2026 13:26:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796992019; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=85kdKacGur1GC522Ta6e6CbLpOEnjT1ucFM0WWW0bhI=;
	b=GrVWmtukIqhMPQ8Mdc+bxT47E50i77NMWkHq6HNZdesGOBrxvZrauDvjbq/KVZWQfrosYQ
	CEFeu/JYk5Qml9WfBD2BsF5yOD7G47sp5oN3+7Hcxb/lYpZqXkoeMPcGg00mdJolZc/BD0
	HHjtt9ediHjJh3Fj5JXa5HmkMfsuV0W4DpS9ufjlN+1I3ic/peODUPCFbNQLMQpOFMq6jv
	kkKPmSG/RRkslKD66zNdS9P2OYHyWgovqOkMOzhXBxcR40qyRqn/QQKk/7J43e44yinfMe
	XT05R+rTfbvcFvnmRCOEQrFSOAkw3gTz0VmGP4zPpAGJRQnAqLyXfVVnAN2y2w==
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
Subject: [PATCH v11 3/4] clk: Update clk_find() to support an alt device name
Date: Fri, 11 Dec 2026 13:26:19 +0100
Message-ID: <20261211122620.106367-4-paul.cercueil@bootlin.com>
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

Prepare the introduction of ACPI clocks by updating clk_find() to
support an alternative device name.

If an entry has a device ID, it must match either the dev_id parameter,
or the alt_dev_id parameter (if non-NULL). The order of precedence is
now:

dev+con > alt+con > dev only > alt only > con only.

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v11: No change

v10: New patch
---
 drivers/clk/clkdev.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 9f1cae139828..8e0afe03f7be 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -28,34 +28,41 @@ static DEFINE_MUTEX(clocks_mutex);
  * Find the correct struct clk for the device and connection ID.
  * We do slightly fuzzy matching here:
  *  An entry with a NULL ID is assumed to be a wildcard.
- *  If an entry has a device ID, it must match
+ *  If an entry has a device ID, it must match either @dev_id or
+ *  @alt_dev_id (when non-NULL).
  *  If an entry has a connection ID, it must match
- * Then we take the most specific entry - with the following
- * order of precedence: dev+con > dev only > con only.
+ * Then we take the most specific entry - with the following order of
+ * precedence: dev+con > alt+con > dev only > alt only > con only.
  */
-static struct clk_lookup *clk_find(const char *dev_id, const char *con_id)
+static struct clk_lookup *clk_find(const char *dev_id, const char *alt_dev_id,
+				   const char *con_id)
 {
 	struct clk_lookup *p, *cl = NULL;
 	int match, best_found = 0, best_possible = 0;
 
 	if (dev_id)
-		best_possible += 2;
+		best_possible += 4;
+	else if (alt_dev_id)
+		best_possible += 3;
 	if (con_id)
-		best_possible += 1;
+		best_possible += 2;
 
 	lockdep_assert_held(&clocks_mutex);
 
 	list_for_each_entry(p, &clocks, node) {
 		match = 0;
 		if (p->dev_id) {
-			if (!dev_id || strcmp(p->dev_id, dev_id))
+			if (dev_id && !strcmp(p->dev_id, dev_id))
+				match += 4;
+			else if (alt_dev_id && !strcmp(p->dev_id, alt_dev_id))
+				match += 3;
+			else
 				continue;
-			match += 2;
 		}
 		if (p->con_id) {
 			if (!con_id || strcmp(p->con_id, con_id))
 				continue;
-			match += 1;
+			match += 2;
 		}
 
 		if (match > best_found) {
@@ -75,7 +82,7 @@ struct clk_hw *clk_find_hw(struct device *dev, const char *dev_id, const char *c
 	struct clk_hw *hw = ERR_PTR(-ENOENT);
 
 	mutex_lock(&clocks_mutex);
-	cl = clk_find(dev_id, con_id);
+	cl = clk_find(dev_id, NULL, con_id);
 	if (cl)
 		hw = cl->clk_hw;
 	mutex_unlock(&clocks_mutex);
-- 
2.47.3

