Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A2D1606A332
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nTMP1MjC
Received: by kanga.kvack.org (Postfix)
	id 8B8C36B05DC; Sun, 29 Nov 2026 13:35:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 890856B05DD; Sun, 29 Nov 2026 13:35:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A5F86B05DE; Sun, 29 Nov 2026 13:35:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 568A16B05DC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:35:59 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E346C1608D4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:58 +0000 (UTC)
X-FDA: 85489010796.15.412B137
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	by imf29.hostedemail.com (Postfix) with ESMTP id E6D29120003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:56 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nTMP1MjC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.162 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977357;
	b=HznLyauJZA+15TCKpt5AYqbvQQmO4u/LbGNzSG1WN9vy4SEqCtn/ijjtPsRu/gvZChgT9v
	npLw4eY8Zf0HX/2lXz+P/gKKDgvQiNpc/+nA4m2SGFwLEj1oIhgI37a0zre0TA94oRu/mo
	NnRAFCer46tVeaJ92ccZdsWXA2SIKrs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JI5Waw7/DBJOzedaq3/tzbkzyliyfv8bJhb/He+gPuA=;
	b=Ii/MqOGUI/CbIU13BFF8EoW5Ih7EPUDQoxrUlMcAf280s70reh3JuepsquTgZc+6dSJmbW
	ooXa4fDr1fpV7vo7nI54NlMOHQfkhdX2su/iQSgM28niRbZgry6YFdr3Vt3Tv2FsysB5aE
	tNXK9QX6S/g9iW0JiEivnoH5wDU9MIY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nTMP1MjC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf29.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.162 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pPFU0P2Rd8ijkpHpUVKzfZ3phwflJr1gsBxbZqnEZ7M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977355; v=1; x=1796582155;
 b=nTMP1MjCUUc/RqBB+egJATAVA2U2VwkMnQpGQtAsVEb3iUQ8xEuWNq4h0u2K0EU6KOwDCEPg
 ySz6zMzJK4xCny3MG5OvqmSg7CLy88IpRb/vcOnQzMnzcnmEb6mMesLE/8vMetFuc8JbORxw2aL
 PfPiZyhM+r0rN9D8HyVlJwTc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 8af986d38a3ea014;
	Sun, 29 Nov 2026 18:35:54 +0000
X-Mizu-Trace-ID: 8af986d38a3ea014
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
Subject: [PATCH 2/9] cgroup/freezer: check own tasks and descendants for the frozen state
Date: Sun, 29 Nov 2026 10:35:17 -0800
Message-ID: <20261129183524.1052436-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: E6D29120003
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: zmffjn8t8opaqizno8bhnhr4gtoky6sk
X-HE-Tag: 1795977356-831187
X-HE-Meta: U2FsdGVkX18aA0ObGGvkw4+pYMYiR1pA33UDVXD/xUncVBR/eczAqhQx2A/Fi/fCV3Bext0j5SWqWjUTCR9BIXlA/QcH7n4vsxJ5ojnpIXgBpHhR+8cdJFolGQWB857tc2of2xcbMiXBRiqQCIsDfWrouSmhV157MQ3yxErBfNM1Z54rZnc1bydM8KYkK2+N3kfxGJbcgrO6Sjk47XNrb4YdLyP8z8CYvCY+Yn5dFNeybuT05jx1BcZQCDZhCertEOQPwMNgJgYH1VjxZ7T9q/VuALQy6a5l4HnF2/rJlxqS62nc13sPPQ1sQVFXtY8iIJ9ybiWtpbBs/LMUfTXT6DpS1lluzN0mtvh9RVvU8iQacAeBk6cT9L/QQtqEWDyUP11XLthKoVXDdb4PnF6s+TTwCh0c2Gmc4+wEyYZQUXf0dmL9QAzbtiZhRi0xMBG0f5raAhhY0XOk0Q7DOXnNBH6MQu06snPdKiL71AEFcMVt0GPMXgPEi8Cs0qY0qar7WEaBEBmFAG2f7VdgzuP3ArTKhcn35gWJX2yh41esEbWG5N0G+Hol3CMKTfZ7R66+8VBTr/2UMjwvW0U0kACQISww4njIXNK6SLyYvNjRBIp3KIUt5YbpM6TlvwYE1pqIhpGjJklKBevK+HFBIDYHU5Ehj/Teyxk3T5tyM54Tg32w4P+LlnlPYmdnSu44KREwJl+qMIQ0vbZmUItUVPyXwViryub81IY+ZHmzux1F6yUzMGMZWVf/keQS8LNRbEvoYH9Eww5Jgm8Q6zd+4bXDNHhDvDW8yl6QpWPr/RnLG72im0yH7VN2aJHCQKrS6hk9F4t3mD507Ep6D/Fc1fH/+UofgATlxKxy7LF8h8ahXpMLO7XJYeWr6uR6Gx0b1+Kp2JQVQUX54fUvGZXAzoBf/mF2tfuFhgZjNHnJzoFnRYWJCukiInaBCoA3lJqPnyuOwZr38JIyBJ0uKRzUQ5w
 Ce9I+iLN
 SBoPeaqphx1OWVhiWk3SLXxKSetEPQqP/hQ+VxqtF4SjrkZqZ4IFLFKp6mluNK3c1pX01Mxwj9utsWr/3yrZMxmiNALr2nC767IfAlnJVDPennDlyWLVloORwi4PzsCJLj4HtmER5jWpHe1vnyCIUO8ZU1fZTO5LklT3aP0NBBLfls3eVmwxvOtBPTjsySXL7VxZKy56TE8tyM/auwkwYkirLUESw0OkRtej4xBkGxYqGu8aUoh6VXyfgQu6du9d3/PFK6AgviUrdCjkci0d99SXcE4Y/wuri6S/mNkQLgrE031silFbvBSbheoodr5jsOA3GM5WJx2pSwck8n6sHiVU0qGSFPU7tknvZFlD7jGUQTqQiRh0e4AAKVkUJqVNn8rVDBwKThhBZRTZ+yEvT7BljWWA0/Cwo4+W9mjq3dGnN3QIuVQyUtlk+wji2aKUT0STbQsCvYaFRPvDVWRAbPPazMw==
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


