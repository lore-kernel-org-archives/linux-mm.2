Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 837F5606A33F
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 03:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8e/puaK
Received: by kanga.kvack.org (Postfix)
	id 68DE16B05B5; Mon, 21 Dec 2026 22:17:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63EF76B05B6; Mon, 21 Dec 2026 22:17:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5566D6B05B7; Mon, 21 Dec 2026 22:17:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DFE9F6B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:17:09 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4452F1616C7
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:09 +0000 (UTC)
X-FDA: 85570157778.21.B15A707
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf07.hostedemail.com (Postfix) with ESMTP id 71AF040015
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:17:07 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="O8e/puaK";
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797909427;
	b=c7bS9lOclojFyl/z5LyRSUV6J6YfTiBjFMJtJ4pieZBShSOL179OZ4XV+e8ds68835Gve8
	f2eGgkofab8n5CaVRgFB++1yzXmJ6H3wexkoM9DgxEi5sEyNSv7CiOS9ywSK8VCotfgNYE
	lSHLHWGuQ47qVP4ZdAftUDIPujlTtjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797909427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VwvmXGp4vNCYdr2qIEha9bB2mnRK9VaMKvQebJSkxmk=;
	b=RIAGHSCzNUDBuhVi8UtvIyXQFM6LEUqdLeHeMaLjUS5Y+ft1SQHMBy+tc9RNai6XbuiBCI
	rgvkH3+/kul5dqcBZ4S/obBNcoZBsGVBlI4PIs6PHXf5a6sqK4xzLNci3EaYn3jsViWpLi
	5qK6pDiFx6RKOE62CXN3yMYDupjZuys=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="O8e/puaK";
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=VwvmXGp4vNCYdr2qIEha9bB2mnRK9VaMKvQebJSkxmk=; b=O8e/puaKh09h75+YivVDWSbnwi
	C89ZyBZKAUEbfXyEEJO+jWfjnp7U8kzJ6hpjT8cnApJIlJ/0SoFxoVbN4of4/FW271kkOGB2AzW7J
	DzfJli5tutUDDduTIlWvRzmHrzjARg/6N4caE849XUkn9o/B2eW2MVpdHZ8xk7XcqIJMR5LGTAA3p
	+zBJ/gYX3EBjTvnPMWj7wPVgLhyAND6R5v8QMyDnbYdlW1QKd4Jvea9rc5NzR0JbmI9tUAOm1gfGp
	bmbQ/p0CWcVnebKUSqq0eClkXf39jztI29FuU7OcrUaZJBzJp0pn16sRx93ZDiuLmPOmTsYBvJEEq
	TS1gf+fA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN8-00000009YK5-1cSB;
	Tue, 22 Dec 2026 03:17:06 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 05/45] tools/testing: Count maple nodes freed by kfree()
Date: Mon, 21 Dec 2026 22:15:57 -0500
Message-ID: <20261222031645.121343-6-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 71AF040015
X-Rspamd-Server: rspam03
X-Stat-Signature: d1wjjfe7xghwxub6s7jcns3cumyocu5q
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797909427-404382
X-HE-Meta: U2FsdGVkX1/Q7EdyqVCHzzEmtQPYq4WcESnBW9F4udhDe8gL89b9wmdxQb7Z3jTAQtAB4FI/4P+/fBKmTzPrrBi7Vb90prfkyY+kEUaAMk+avF2SObAePCC4UQrV1N2HDAHcd73unAxOXhm0DUfXeJBdwalW+uLvfdN+iypK7GGKtaXMGLACMRV6+P6jYt7gEZ/4bV9gX7LFuiraOZyST4c+iug7A8hYUp0KjPv8trg5vSiNCv7N7Cha0PcvR6M0rtsCxehZTJ89CiSH5EP/5dSjj4IZt38NW1uamJBiN+iX9CNNYIMvN1caHRhjughWq2elsTVFzf5Oc71U9j3CXJBfD0KNeee+kT+yGVHjHtUHr+pUfJFp2CXFy+SLJuWkt7Qexel5r+2pwbwaETy2222MJN9JyzX2Am3vvjcTi1KirFm2aeA8vrTFP5cHg8KU0HhABl5lWNwMcBWUGkq8xG0W1Zpxy2EFKMJnxuUHRIDFUOoNP+APHBZyHQYI8FHDgte8MVs19rrbM03irGbtq70cGAQGJu5mChvZhTtCiNuYDUuZG/DE4mnD/yLbymQ+Bm47L7vSIvI5sClYz15ZH+xiHeDkqVty3SoSuhyptNT+OiSqWiP4O3bU0Tenzho1P6ZsJoDG2nTLgfPVOpK8HnGm28OX9VTBkZTh7sh4GRFtwXm05H5I9IZ2P9SGi5D+laBqSpsOCTWayM//fYctRLCopqENpuE2SmPlyOKviL4dTvLAuuw5N+2E2F3/5F4IdwqnvbALFzJS67r57EOcqHC3vF6Fxn020qeLJ7YcSTWJytP7P5D4OXWEwagZIkVcA5tWuZAC43nS+35yhtmoE5yB4T4Viomb5wV44DR4Oo/k3Z7GzyzRxrTKzKsbTuxFdA91zO436xz1h5ulVrp/+6v9HkEU8GIZ/A49Sl2YCD0SY08Yk/eJ3p5aXk427iqXbbxmbinSPpdHga3GeIM
 hYz9bTe0
 qslRpw3YxkPI1Jp7RiJOkCIM1e7Z0zDXO+59jmifEmHcL9LmANI8uwcj9e56ONdoiGFmnITyRXc5bOlYYL6pbps4XvHvSyjuMBAONSi5/CQcYPQFdmpWia2RCvelg7bWt7MLGMrZpzthXCUZ32ujxry5QMF/JMsqpn0zi5ySauoPUUsKNHQbSGuvBAiLGgBMEh7yP1MpDnCT2QFclOIX4tCVdJ3YkYbSLUyuqJxNjNr3yP0B36dI14rSc106eUE6Bqlmm1U9nuDQJkfItQZ1VBE7yLywRGUeNYsyiYYCfKEtdCDQXzR1HspcPxWLUW9anpYAJqRwV3c+NR8Vpzy7/BZCs6YER9JQwZUZBfCLMA6QkHXP1pTIiMjT39VhvC+zy/rqZKg4heUqRumOG9blVNkX9FjkCSfXmfheI5R24GPuLpO9fC2RK1iiFDxQzBrXwkhXwShx2eZiM319xEikE2FqzoRhLVfCn4imv17f0N+SGlkNERRBSgSBXXwv7TyI0OehP6vTM5nBIfBA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the sheaf conversion lib/maple_tree.c frees some nodes with kfree().
The harness kfree() is free() plus a kmalloc counter, so the node cache's
count never comes down for those and a leak check over maple nodes counts
them forever.  Send them back through kmem_cache_free() around the include
of maple_tree.c and rebuild when the shim changes.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/shared/maple-shim.c | 3 +++
 tools/testing/shared/shared.mk    | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/shared/maple-shim.c b/tools/testing/shared/maple-shim.c
index 16252ee616c04..2e39888c90f8f 100644
--- a/tools/testing/shared/maple-shim.c
+++ b/tools/testing/shared/maple-shim.c
@@ -5,7 +5,10 @@
 #include "maple-shared.h"
 #include <linux/slab.h>
 
+/* Nodes are kfree()d; send them back through the cache so the counts hold. */
+#define kfree(p)	kmem_cache_free(maple_node_cache, p)
 #include "../../../lib/maple_tree.c"
+#undef kfree
 
 void maple_rcu_cb(struct rcu_head *head) {
 	struct maple_node *node = container_of(head, struct maple_node, rcu);
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 04d5c5e4c861c..065bc0bd809d2 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -21,7 +21,8 @@ SHARED_DEPS = Makefile ../shared/shared.mk ../shared/*.h generated/map-shift.h \
 	../../../lib/radix-tree.h \
 	../../../include/linux/idr.h \
 	../../../lib/maple_tree.c \
-	../../../lib/test_maple_tree.c
+	../../../lib/test_maple_tree.c \
+	../shared/maple-shim.c
 
 ifndef SHIFT
 	SHIFT=3
-- 
2.47.3


