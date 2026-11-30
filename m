Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FB03606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rc4XLDMC
Received: by kanga.kvack.org (Postfix)
	id 174B36B05C4; Mon, 30 Nov 2026 12:35:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 125A36B05C5; Mon, 30 Nov 2026 12:35:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2F726B05C7; Mon, 30 Nov 2026 12:35:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3FF26B05C4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B492D140B6B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:10 +0000 (UTC)
X-FDA: 85492486380.08.6091E60
Received: from mta0.migadu.com (out-13.mta0.migadu.com [91.218.175.13])
	by imf19.hostedemail.com (Postfix) with ESMTP id 9704E1A001B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:08 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rc4XLDMC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060108;
	b=2eqIpj8Lula0/kqF0NFCe08tqBrflMUdXX01lUm+to78XON+2IWiiXJGNMOCMLB8PtAwNu
	K6wHtX0Urw7po+bW4t9DUh0Xy1gycq7tu9KaHoNqzwJ/SItsWGiA5rrNIPZFzXoghj1Ncv
	yKJwLUuLgHSbiy8OA/c/4GpYXU2sr48=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JI5Waw7/DBJOzedaq3/tzbkzyliyfv8bJhb/He+gPuA=;
	b=4N07e4A7dc9Uw6SXRVZ4CHzOB+H0oAAEbba5e92J/53Lxrp+iKc6MyBpyvYQwfpuzgxrJC
	ZmkeVUkth8k9//UoU+BYqLUNSfnXetY67yKRbPLhh7aqOSqFfSVxUE4Hi4PuF1pWvxURjv
	hx1Lfkubp1JdXson1Bs4sUqG88USZo0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=rc4XLDMC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.13 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pPFU0P2Rd8ijkpHpUVKzfZ3phwflJr1gsBxbZqnEZ7M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060107; v=1; x=1796664907;
 b=rc4XLDMCLWaS9DoxqQ125kh7i5iYnNTJ3Xyn1nXlU+v/6WOtZBPH/z+ft9vynJw90ryW277g
 /cYLL9WGZlYMkoNal1eLjcYJ2RkqUlRBj8Wfd4VGUK1UH/gtzma76b43LWISyKb3KxxF5dbc9y0
 5DIVq5Xxprg/3KNO9wILVlLY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fab6fb6718ea6070;
	Mon, 30 Nov 2026 17:35:04 +0000
X-Mizu-Trace-ID: fab6fb6718ea6070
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
Subject: [PATCH v2 03/11] cgroup/freezer: check own tasks and descendants for the frozen state
Date: Mon, 30 Nov 2026 09:34:17 -0800
Message-ID: <20261130173425.4117363-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ti4gzti1bxbeh4tznm1bgsdmtctzx3az
X-Rspamd-Queue-Id: 9704E1A001B
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796060108-551185
X-HE-Meta: U2FsdGVkX1/3o/X8aRqE5BzK97JADKBUvq4wWScQ3ryxyz9DwTD8XAxvPeVXJ/9D6J778SJWggm2hSQP7tcOwNk+DEK5wnKC9NEYLH3dff+6+RTc+Bgtf5k3jYPto2mjb+WgHuy62bKPWDj8751qcWZUHxNKFweFoBzmA2YpvTi+pmtXpJJK2oUNu2jOwX8hgQUK6RjfYXa72YsLGJDMc/XUEHbnGdo3yem0C9dZp8opMdhc4JrHQ+GRulPH9eyesYS0qVgVPf4q+9FT0VjmhMHEhFRTmXIjHKepwCOMWssagpuyiqNPpepo4AHJsQWyK+GvhXKl2SO0hZ2c1pypomp97lPVCHrhwgm8qaLoXBrSSTdCKj5GLCmn+KgOe+uRV5KUERtQDioRUrPMrOKaY0VsrQ4oXJyQVnYKQnyA7lly4bPu7mmL9/rphaxycFiCqtswu9Dy92Ss+zyKL5F96cCk5WZw+YbySMQ2HfyMqzrjVt9vzEwPAocauTCekBHKFR+2wK//YkfaTCLLegeOJxlplHL2foiz1kD03qy3+UR9UxZYhXIBclQO9cN2sjOJjPwXN6xFKjVL8pqBRyqVz8pkBSxkM2h29Haavm3eO5YnNfWLn5gaBrbkhrIGc4LebVv582otwyh27SsZbIh2qOn3dyUF+s85DTwlQ3uK/gGR3dkSKZmjgvtcDmVeUqazNoOJ2v08K+v9aX4El4VOJ5Iv/jNTq78xXsDxT2Paw4HYy4x/aHwGwSVKbvC3q6LhKSf1l1Rmh28MOn3cmR4kB26ztV72qS8EqJ7WjJbbcuVmooYMlFYAATElSuKI/HTPt2NdASGx1kDb4t59ihl0vSS6M5tAQbC3QUZvLXKcNFxOuxYlxbH5kwu99rXd2EojbRaINUAnK+gUZC/ORXl3VEXQ4GS4+1jeDlSLpnwF6FNvctP2oqUmcKzbUdQSUDpP45qID540sTykfMxrrGC
 wvQr2lJm
 LVmFWY2m7eXk5oONcp9tgLC5RMz4sugYaJcJUZSdVIWn1mKGO8kbMryUBabrhoAFeKyFzgVl7jklO+i8xz52rBON5WFMGn0I+AvcDpmyN7uPSVTohrLVH5Ly39KeQBEiWzG79TYaCJCdSW8vOUdq9kE4vG1nI94Mc30BHbuY9PygYP51TKiHM1h0WBD4UWOgIV7hG+xjIt8CWvGCu1p2Zz4h6G6OK7d+0SRKamI6QmMXG/gcsWR111fzjaakpS24Aqh1ifT6oxzEt8AIvUuiiqXjLaCSxdQYiFZ0mgv6/woGnOtMFq4oU5bj7wwZwuRiCi83TAAhegrx9zBxjWaOy8oMpx7S4y1UmPG6S3/VI0SKvO9RX1subg8gZ71+Tx1Ud3VVCA4hKtES2nZaWpYfM6BBh4gUfbzQ06Iacjby9KULbP3DaVffxzL7gWdYMZ2JJIa7iqZw7+ONNoA6vCHAcnHiHGA==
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


