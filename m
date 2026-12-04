Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7EE7606A68B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M05E/0gs
Received: by kanga.kvack.org (Postfix)
	id 222066B05B7; Fri,  4 Dec 2026 13:41:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F8E86B05B8; Fri,  4 Dec 2026 13:41:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 136236B05B9; Fri,  4 Dec 2026 13:41:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B8F2D6B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:10 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 012EC1A02DF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:09 +0000 (UTC)
X-FDA: 85507167858.09.AFA79C1
Received: from mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0ED3EC0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:06 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="M05E/0gs";
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.26 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409667;
	b=HXFYPIIURIkMF/sDq9wydlKF+z6mLiIdCuBTqlI+7HAA2Mc3Lz8P/FUd+YR4CXcB9DY/2i
	yH8a+DMbAGn9tsR/LJ1+z5Sr/vz/wv3JUNtDG8okfREUaVxPESXXHuYePXrez1QOZj/L0Y
	SIRjPlzaM/edogX6JlEORpqdxvTkUpI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JI5Waw7/DBJOzedaq3/tzbkzyliyfv8bJhb/He+gPuA=;
	b=dqFGm8bg9Zaq2WTNgPidHrz+DDiUqdiNFHJyZQqNbUAzCnpuTiwtBZhYwDD1PIuQOP2IzS
	5NLFMKKcUmyL+uZTybfA/HORivwF4btuIKu3XwuspahDq3ph7qEFe9RPPbAGz8Kgd9Wic3
	nX5CbXeDDMglqlyYUR3gS7q++11/65k=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="M05E/0gs";
	spf=pass (imf22.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.26 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pPFU0P2Rd8ijkpHpUVKzfZ3phwflJr1gsBxbZqnEZ7M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409665; v=1; x=1797014465;
 b=M05E/0gsUh6amGC+MTiTIxzPylIXdMEhMs1Yn8hlvGGOh3cD/xoBNKR/s4TrUW6cUZK4hV2g
 N1u4dn1NVtd+38alRi64M3Rk0duZBHcIH9GcfZVvU2oRTMUzFwXrao66rZmqFUiXN++ZSQiP3SD
 gqxBSwwdBrKioSHDmeKbGTb8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id da21caf8ebc22a9a;
	Fri, 04 Dec 2026 18:41:05 +0000
X-Mizu-Trace-ID: da21caf8ebc22a9a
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 04/12] cgroup/freezer: check own tasks and descendants for the frozen state
Date: Fri,  4 Dec 2026 10:40:33 -0800
Message-ID: <20261204184041.1489976-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0ED3EC0008
X-Rspam-User:
X-Stat-Signature: ok75yjkgnnbz5xqixuz6o66maz8e7xr1
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796409666-105454
X-HE-Meta: U2FsdGVkX19GpsCFIKy0YsXVoP4nwxT6+FccN1QCxRGVeOsX0hE0MFn8ZvSBQyO96Lb9JSxYEJI4szDDrPkxWxI+701KN6o66V8+H5dW6tRyCGwbRzC+m49F4i8T18ea3/LKLI/VXoUnj1C3VwNhdMBsukUrGwOB4+XI2j+lwAxgTAvFw5mhM4IosmEvWHCVogU1HSwJGB6mGkpG+LuQkOX7OENKAP5GIHylutdaWm9DdRM0t0TPCjnLfaXgGLQXJ8Cd3bZl0iDvI9TWHgtoa0WJSg6mxy+jbQ9JIIgQQYmAP0keHLh1/hmPaonqkhweaRzBi++4ydnMXu+pTKxtgKkZ2uh2Iztq2p/FdEDxwLgE6r0gVzSb2WTc5Glgd79S7N4atl/yjBtfMay6UvaUhI7fJ8ibHQn6NcyY51bWhvXLN69ydMDYPNSmt1UY5pBM6x1wP9jw7ZlTvN8QOkMPtjEigGzYhmXX7xJFM2yZpjV64x96b9PVXRJ6TQ2Zkg8l5TjMbRGE7x6eGH98C44yrX9biBfpY+ApFAyOjZLpU7r0i1lcjrP9PBUdyfm9G6XOOkC4oJh15yCd57+zZ11tPXvrPauR7Lgo4i+FtcFb65YfTswWxMw6OmRh+C9hFP61BTnjUJGbOhnreFT+b7xIM0TNWJ3VcExI7XWNWhMFpx7hslMMFkIuTYqBzFlwusrtiuD//UJ7q4LMrnBS4uh6YV0bOZHb5Zv/5hq8hr2XEVdNT8GB/EVL8bT3nmRfmwvTSwlOs5EI9IllWUb/NU/7jJGF0AhyV8kB//aChF1OGsjkw+iX1OunSa3U+lyh8OL+uf4gpqV2CzrC5Cvgakw+m0t6d73iH2F2rd+HZEpzECC2inNy2WvmoyJN7Ne6e7l9yyGQOKVj+c7P6XAFmEPRBQ/4J/VzuHIEZNUFMdw2zZdTsF5UW0ZXXq70V5hBaCnjz2NRbHxHsvLK2PKaYql
 DB5KxLoC
 CCRiLjav5oI4EBw1FYz5BdGRKM74MEDxwFXHw9CHLgJZeE5NNNxegYAybxt6v2tnc231dWLJNo9+EmKBRu6A9H9Dz7Ei84WdpYcD6an2ngiYZW7ptRDfTJDc9ulGusTcLtMXoyWtSAdgIpScdRELWnSEWVkIlBxrRjU+H7w6yUoPhTege2grV30tH4vtFkksQnQNbVlwx/4gpofZpgFGNaKyqrBudY+S4L3Oz+J2CrYNNPTJ+LEuNUdKS6F31lnLIyK4CNweud64mVj/VEmn6WKfLs68DLPi+pCCxOCCCnje8cerlYm7QKABDop5w4sfWFeGKAWiW/10EBdcbbqjqjb0aDnNEYRw1anbQQHJnnA5A1MVKnJN000GQSWXFQtciiFeJAIerQ9ZSJMqfKmswVlWqQsQHcTd6Wje4Y64ZQR2Pgr4oY8DnWYHqo05iaqD+miKGu9Kppf1Qg7F/RBamAw/W4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cgroup with its own tasks and child cgroups can report frozen=1 while
part of its subtree still runs. cgroup2 allows this layout in threaded
cgroups, and in domain cgroups that don't enable a domain controller for
their children.

cgroup_update_frozen() only looks at the cgroup's own tasks, and
cgroup_propagate_frozen() only looks at its descendants. So a parent can
become frozen when only one of the two is frozen. The wrong state can also
stay after a thaw: cgroup_do_freeze() skips the update while a descendant
is unfrozen, and a stopped task is not woken to fix it.

Use one test everywhere: CGRP_FREEZE is set, all own tasks are frozen and
all descendants are frozen. Merge cgroup_propagate_frozen() into
cgroup_update_frozen() and always call it from cgroup_do_freeze().

Reproduced in a VM with a task stuck in D state, writing to an fsfreeze'd
filesystem. With the stuck task in the child or in the parent, the parent
reported frozen=1. With a stopped task moved into the parent, the parent
still reported frozen=1 after the thaw. With this patch it reports
frozen=0 in all three cases.

Fixes: 76f969e8948d ("cgroup: cgroup v2 freezer")
Cc: stable@vger.kernel.org # v5.2+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/freezer.c | 63 ++++++++++++++++-------------------------
 1 file changed, 24 insertions(+), 39 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 35112d62318a..6ecb42084ecc 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -28,53 +28,39 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
 }
 
 /*
- * Propagate the cgroup frozen state upwards by the cgroup tree.
+ * A cgroup is frozen when it has to be frozen (CGRP_FREEZE bit set), all of
+ * its own tasks are frozen and/or stopped, and all of its descendants are
+ * frozen.  A non-leaf cgroup can have tasks of its own: threaded cgroups always
+ * can, and domain cgroups can while no domain controller is enabled in their
+ * subtree_control.
  */
-static void cgroup_propagate_frozen(struct cgroup *cgrp, bool frozen)
+static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
-	int desc = 1;
-
-	/*
-	 * If the new state is frozen, some freezing ancestor cgroups may change
-	 * their state too, depending on if all their descendants are frozen.
-	 *
-	 * Otherwise, all ancestor cgroups are forced into the non-frozen state.
-	 */
-	while ((cgrp = cgroup_parent(cgrp))) {
-		if (frozen) {
-			cgrp->freezer.nr_frozen_descendants += desc;
-			if (!test_bit(CGRP_FREEZE, &cgrp->flags) ||
-			    (cgrp->freezer.nr_frozen_descendants !=
-			    cgrp->nr_descendants))
-				continue;
-		} else {
-			cgrp->freezer.nr_frozen_descendants -= desc;
-		}
-
-		if (cgroup_update_frozen_flag(cgrp, frozen))
-			desc++;
-	}
+	/* __cgroup_task_count() walks the css_sets, test it last */
+	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
+	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
+	       cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
 }
 
 /*
- * Revisit the cgroup frozen state.
- * Checks if the cgroup is really frozen and perform all state transitions.
+ * Revisit the frozen state of @cgrp and propagate a change to the ancestors.
+ * delta counts the cgroups below the one being looked at whose frozen state
+ * changed in this update, negative if they were unfrozen.
  */
 void cgroup_update_frozen(struct cgroup *cgrp)
 {
-	bool frozen;
+	int delta = 0;
 
-	/*
-	 * If the cgroup has to be frozen (CGRP_FREEZE bit set),
-	 * and all tasks are frozen and/or stopped, let's consider
-	 * the cgroup frozen. Otherwise it's not frozen.
-	 */
-	frozen = test_bit(CGRP_FREEZE, &cgrp->flags) &&
-		cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
+	lockdep_assert_held(&css_set_lock);
+
+	do {
+		bool frozen;
 
-	/* If flags is updated, update the state of ancestor cgroups. */
-	if (cgroup_update_frozen_flag(cgrp, frozen))
-		cgroup_propagate_frozen(cgrp, frozen);
+		cgrp->freezer.nr_frozen_descendants += delta;
+		frozen = cgroup_frozen_state(cgrp);
+		if (cgroup_update_frozen_flag(cgrp, frozen))
+			delta += frozen ? 1 : -1;
+	} while (delta && (cgrp = cgroup_parent(cgrp)));
 }
 
 /*
@@ -210,8 +196,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze, u64 ts_nsec)
 	 * and cgroups which descendants are already in the desired state.
 	 */
 	spin_lock_irq(&css_set_lock);
-	if (cgrp->nr_descendants == cgrp->freezer.nr_frozen_descendants)
-		cgroup_update_frozen(cgrp);
+	cgroup_update_frozen(cgrp);
 	spin_unlock_irq(&css_set_lock);
 }
 
-- 
2.53.1-Meta


