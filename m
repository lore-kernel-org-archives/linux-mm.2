Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17534606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SA5blGn/
Received: by kanga.kvack.org (Postfix)
	id C5ADB6B05C0; Fri,  4 Dec 2026 13:41:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0C2C6B05C1; Fri,  4 Dec 2026 13:41:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B223E6B05C2; Fri,  4 Dec 2026 13:41:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D0166B05C0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:23 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B185E160561
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:22 +0000 (UTC)
X-FDA: 85507168404.03.EE7AE38
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	by imf28.hostedemail.com (Postfix) with ESMTP id C428FC000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="SA5blGn/";
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409681;
	b=Rs+uekHKuxzHjwrvNmtpSuoQi2bK5HyzdwKzM/Ld78xNEmdeD9kpHfd+Z8/D2pUKtHGb+H
	HZ3jEB0Ua759F69pXDxxndW4z3Cv6WUc9LZpcGqqD4UBYn1doqX3jq7Snj2+825zXnRf6H
	HKH8Uz/vm3+mhsBKplTvxRB5Z8PW74o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bbLn4G3HVhoXVgNCQEdYEwlnx+SULY4GvLRoLSb97rk=;
	b=JzH4LywPvnTOGs/hMXAfnJLudVPGaemgA3LPx4F0u682DCTTAQTTSoVOi5aBxwTEMWWIQI
	DI2ugVBE6CpNlCdjTn1l7CdkB9drnfYzyLuOifCPVYg+c3WeC5cn9ktUe+oZftyRu3b4P4
	xzNB43mAPoQRHvl1zgytp9G8ql4vFas=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="SA5blGn/";
	spf=pass (imf28.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hiE/lAtTReIOXp3jTQbPYwd+RZK5rPOcK7T09OYFwTk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409679; v=1; x=1797014479;
 b=SA5blGn/K4JjjlaSPJxhEFKc2mo4po7mEBqNkvv9kne67bPkRZ+yfOi1lf6bgu074F1SYEp0
 cftYRrBiF8Czb86hQs9KPOFuAatSWNr3QFtVQHLyn98sCAz+XiKY99yCJRBsEJhWfwhXLbSVDRi
 S28dfxQUqV4qZPffN+ctndNw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0af9b8ec07afaefd;
	Fri, 04 Dec 2026 18:41:19 +0000
X-Mizu-Trace-ID: 0af9b8ec07afaefd
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/12] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Fri,  4 Dec 2026 10:40:39 -0800
Message-ID: <20261204184041.1489976-11-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: djn9kdx9c8eh5r7gtg3hyonpztusimp8
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C428FC000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796409680-474127
X-HE-Meta: U2FsdGVkX1+FgMMu7JJJWOCmvbPz2OGGiMAescuOSnlJV2bRSNqqWmpG6ZZVmnRsTCipw5mquIIp3SuwdtolI2Uw5WFwfGWO9p+c/erIHtT2q8RXuqJwdiZGeP1VmgFXIvX2bMV5PqjDhmDitqWq5YJpRFX4LzCyL2DwkB8oH8HOoBOu6bZwrqhbeWJQg6wXNMcjWdCuMofDv6fRJpZMhrSXKgecZwkG9Jo4P/449Lqo4p7gXrAvOzttdlCgQ64dNUwdRKpeIQ1EVvp5M6UmGMLdsw93RZhCrEmGcuRkaofRX+uHqHnyPxitu6NJyP14RBKXnHG3RqbBak0E9BxhG9n5YnXGikj1M/hhextLQtDaBeFE2+/tWd1RYAOp1ZDrvzau54HjC93RInMWtvmW3p3yhQa4UFsCe1wrVTtmSMwUSuC8Z9YjZYqn/nad61rKiKJfbI91fL0Uf3eeOQt9MNJ4qStEPZrk7sjrQQDrS8C+YpuH6KVR6Z5Aw2BpCshB3SeoUo69VuvAaLfXV4yJUjmCDxdViaaARKm2wsePwG0JRX1EPNML5KXvEs1FWSzQWE4cka2X7nWHQ2DnsiEhMmztYBmzaI7C6IXq0ZMa7AjDm+jm9niRKaeN74Zj6l2V9CE2b/2KItAmhNFRdf/XrNXVmVP4Us7pZHX18gcYll2dtgIEFetvGZFHY6LPWcieND5xp2XoF2auqrruXBCAre5fFGwB9sncwg/7hcTmXrNdRCEH2w0noXLaZf3tAx5jEpa0qIEV8pw/q6JbMK9A8e87s6urGGjdzN8OEEDYpFyjMW/2i38rRtDS+SSSsrCXIC6EQjyeGtjPgXuNQ5tvjun/2WRAax8mjQmB4f6I0dJ/3stQaL7E59zE0rXlv2ClKiDRHaoIFFO6ieajPrCTuommbdjKsPG/Dj2n8+3SmNSIwickcForj0NJs+6JJdt4oDajUBZUzx7HQSp1Z5v
 s19lzArZ
 oMx3G1qQJJAF1Xbrx5ppnG52Xnbqzjhks57X8R3dyrJsC37gTwVIL+hMjLtufN/wJWTBmu7CTa6wdExsNnSfiEoVCJyU80n9TrPtLHtLwTnzb7rY78JWtxCmttoaYAlOpA49QunMhNoktB88KX9Y56kT+qkJ1dHqNZWsApwarzgSnpKnGVEhKmYZWJfV9tm9iN4K/2IWR78yTewTWSud7dJhApv6n29qJ2rXrZatsb1Y0pN0GT+qHeg2CID255Ya3xNfxvgHYeUw0h+V3AKh9IUNSZda7avnHFxk4BMDJo+keHXwIi5ABK4H1oHG7A4Ft+BqWRLZLwq4x7YcfnLg2+hR3oixJYroDHnD6g+bGtBkYIauuOSvD1hKfLpfYoyqqpaEo4YKykk12aLxJIzZ4N0ZOT7Yi0T7fDaTlCIEhbzSymNTFXWZL+oA6HdrhZANdtF3+tRTrduX8NTsuAGBAB0lL2UchuvIqGn9z1E0i+4IDrnI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the part of cgroup_kn_lock_live() that runs before cgroup_mutex into
cgroup_kn_break_active(). It pins the cgroup and drops the node's active
reference. cgroup_kn_unbreak_active() undoes it. Later patches use them in
writes that don't take cgroup_mutex. No functional change.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/cgroup.c | 52 ++++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 29e4c5160c6a..644bc653b180 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1669,6 +1669,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
 	return cur_ss_mask;
 }
 
+/*
+ * Pin the cgroup of @kn and drop @kn's active reference, so that removing the
+ * cgroup doesn't wait for the caller.  The cgroup stays accessible but can go
+ * offline at any time: the caller checks cgroup_is_dead() under a lock that
+ * removal also takes.  Undo with cgroup_kn_unbreak_active(), or
+ * cgroup_kn_unlock() if cgroup_mutex is held.
+ */
+static struct cgroup *cgroup_kn_break_active(struct kernfs_node *kn)
+{
+	struct cgroup *cgrp;
+
+	if (kernfs_type(kn) == KERNFS_DIR)
+		cgrp = kn->priv;
+	else
+		cgrp = kn_priv(kn);
+
+	/* ensure @cgrp stays accessible and break the active_ref protection */
+	if (!cgroup_tryget(cgrp))
+		return ERR_PTR(-ENODEV);
+	kernfs_break_active_protection(kn);
+	return cgrp;
+}
+
+/* undo cgroup_kn_break_active() */
+static void cgroup_kn_unbreak_active(struct kernfs_node *kn,
+				     struct cgroup *cgrp)
+{
+	kernfs_unbreak_active_protection(kn);
+	cgroup_put(cgrp);
+}
+
 /**
  * cgroup_kn_unlock - unlocking helper for cgroup kernfs methods
  * @kn: the kernfs_node being serviced
@@ -1689,9 +1720,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1717,26 +1746,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
 	struct cgroup *cgrp;
 	int ret;
 
-	if (kernfs_type(kn) == KERNFS_DIR)
-		cgrp = kn->priv;
-	else
-		cgrp = kn_priv(kn);
-
 	/*
 	 * We're gonna grab cgroup_mutex which nests outside kernfs
 	 * active_ref.  cgroup liveliness check alone provides enough
-	 * protection against removal.  Ensure @cgrp stays accessible and
-	 * break the active_ref protection.
+	 * protection against removal.
 	 */
-	if (!cgroup_tryget(cgrp))
-		return ERR_PTR(-ENODEV);
-	kernfs_break_active_protection(kn);
+	cgrp = cgroup_kn_break_active(kn);
+	if (IS_ERR(cgrp))
+		return cgrp;
 
 	if (drain_offline) {
 		ret = cgroup_lock_and_drain_offline(cgrp);
 		if (unlikely(ret)) {
-			kernfs_unbreak_active_protection(kn);
-			cgroup_put(cgrp);
+			cgroup_kn_unbreak_active(kn, cgrp);
 			return ERR_PTR(ret);
 		}
 	} else {
-- 
2.53.1-Meta


