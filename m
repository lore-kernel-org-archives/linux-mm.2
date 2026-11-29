Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF61C606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mlZJPG8r
Received: by kanga.kvack.org (Postfix)
	id C889D6B05DD; Sun, 29 Nov 2026 13:36:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C61786B05DE; Sun, 29 Nov 2026 13:36:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B76F06B05DF; Sun, 29 Nov 2026 13:36:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 941AD6B05DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:36:00 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1B20A40862
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:00 +0000 (UTC)
X-FDA: 85489010880.30.8C0CE47
Received: from mta1.migadu.com (out-166.mta1.migadu.com [95.215.58.166])
	by imf09.hostedemail.com (Postfix) with ESMTP id 165C214000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mlZJPG8r;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.166 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977358;
	b=CeJI6I5TKaaeQR8DFkca3wTtOSzTsDdyPQPXOETJv+Ci0ObAlU60auvidskjbTJ0f4ifOd
	K8ZsW5y3I4FuEVM8ex5Dek2kmVllnAI91YCGjb66sDWippSPIKJwJpIFDT/YC1nqhEqDFz
	QHI91oHd8HHgSQBT+GVyQMnQPPr7UvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977358;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eX5RCcizbTQwfs0IBxsnOAX6hE/NW7ep6WRLaZGq6aQ=;
	b=FH1onGiUzh6JeKt8bQZlNpNGDk6CNA2HYvo4oWMrQRKtAibZu4gDJuz4jIs2dbe+5bQbg6
	UBfeskuDR3C1pBO0sc+q0o4QpxThiAFeR5B8Ge9r7OShfOM+tvhPeuAHlSezFPt2Dbdbff
	fbFy4Oisec2Lt/o08wCVSmJ1TOpu51g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=mlZJPG8r;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.166 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aa1+K4p/1h0ILivyRBDL6auZ/Jo42FZeiDrO/s3LJF8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977356; v=1; x=1796582156;
 b=mlZJPG8rlZaZ7GvjQjO3oT5HVBd5i1Xra87VyThw49aeCTXEbqO9y0TBPjQA2EeKyQB751jV
 Ud74pDVH1echkLaxYyfTawD1yxwVfCUOp7x3HZzhiI/EPdHZ29o6W1NDQFukJyetUEcfuOT7K9P
 jhxf0w/bmU092aA46ga9kiE4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 09b0f708a5565917;
	Sun, 29 Nov 2026 18:35:56 +0000
X-Mizu-Trace-ID: 09b0f708a5565917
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
Subject: [PATCH 3/9] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Sun, 29 Nov 2026 10:35:18 -0800
Message-ID: <20261129183524.1052436-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 165C214000C
X-Stat-Signature: qiqoqya7ikhok3afs4u76dm4mmrjxskq
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795977357-123060
X-HE-Meta: U2FsdGVkX1+HglvOsgxhMli/fMG8U9on5V9oMs79VZprotL9CwHdcrlxkQ2lChLKC0dcMgiU5tV4dO9lHCrv8aoXjsKqMJIeAGeGkFe/gtjrhEmR02c9l23dFv5nTQiqwFPWBH1W1cimGul5CSzOraFAMVbv6Q0wP8HWkjtnGe8u+oIAGP4GoOsx8LzipK08o1kypiAWFbA03cHKXvuje+QRorjeGnzTnVE8NJXAMwRf2a2FcnGARJIikoDK/USJjKu7OjXbZeIcNVlf1f4L1f57UnDzkGvrdRxeXYTv6NtLvAfusCAI1XgAPF+Fc+qn6/MBZjQ/cVb6nrcImV6tneRpRZ+Nd5xH19qpGpkaN4GhfazvOybeQ3h5nG/z2+8KFl2ZpwW3IrPmJ39gwbm78GfU02gbpi9HPczsKmJeGJWlQ4HssHjCKTA7+DBjI2H+l75SKhXLe/Wk20WQpLfJOTup/OZsFOpammrWd0e/07Z2rLGyWT+TtR8tYaDNpgYu+yDa5GjRH6oUPFM6QPzmbTXhwJOXIjJ+k0MJ+Rc2bNmDSqnm/dVxXHFhElwrahie8i7WxqYk9RKcREJPfD8lrcpYBkpO6zrNfsuUjJkVFqTY1gvuYK0LJGaBxGvxHjyLDJuyzDiqPoxGzRLtsDKmKyuuiOp99TS3xoqc+F5XJSzkcwuru1ZSFUBG7W9AagYVAMYSCZ07G/+DALAcKQoCl1/0thxdLQVKTSo0iFwMguOsMpoMaMb5VbHxVMYv7iEV3wFpiQ58ONh8tYKgna776t6jCX3fCyKcrdQ6Z5yaxdfKd1mFRfKAYj3gPTlk5kBpsUli/uDfA27uUvOb8TCks6ccV+ikq378EI8gLkgq9FVoScHv1/aOO+cqeHp9DVms05sAonv3aTYn6pN7Nljf6s50GmZ4R/qu0x1RVfofqydvnUkr86VTzUg4dohrpb45oOdahFJDrtq8dowMtSw
 nJxgX0yJ
 dSMtIbttD214rCSwYIfUIZrGUXL0D1dAZyZR3kkm7ptf8/Mpyv/nLEtX1Ee/qpYesKQYX22x9sDkV5ceTHjyzWmy3tjYV+3ldDwSljELfDS23glgOtEeVfVGddi2YF1I3kVy8IxManfqMJ1lJ2yph92WZSujV9xrp31kug/XE8WjrSdbNbKjcqwCte02Aq1aKeduU7dlsZr979rSpjgZpSb7ubz+aH7dal7IcWfCaewS2NJkaC4W5kGAE8NgcMJyGWdwPOOgeaH/RiMDKBtoz4pN/o5+Ipf0vWWoSt102TCwzS1MTgxWWbg1jmUXPBVOsKIumSBgSW6MNSx9ANkXGFM27Tdhf6zojjMJNuNATqsGJarQcMU0qNAfGyd7AcRUogDNVLsH8lzmkksSx3kq4Gupt9H4jdDq9y9kDb2bJTSkk/kbRmt7QBgrMpn8jz6t9RjK2vRJ4xDaMIB2eB+Qt+jhs2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir
until cgroup is depopulated"), rmdir can remove a cgroup while an exiting
task is still linked to it. The task is unlinked later, in
cgroup_task_dead(). This breaks the freezer counts:

 - rmdir takes the cgroup out of the ancestors' nr_frozen_descendants only
   if it is frozen, and a cgroup with an exiting task is not. When the task
   is unlinked, cgroup_update_frozen() marks the dead cgroup frozen and
   counts it again in every ancestor. The count stays one too high, so a
   freezing ancestor reports frozen=1 too early or never.

 - If the removed cgroup was the parent's last unfrozen descendant, the
   parent is not checked again and stays at frozen=0.

Clear CSS_ONLINE, fix the ancestors' counts and check the parent again in
one css_set_lock section, and make cgroup_update_frozen() skip dead
cgroups. cgroup_is_dead() can now run with only css_set_lock held, while
other bits of the same flags word change under cgroup_mutex, so use
READ_ONCE() and WRITE_ONCE() for CSS_ONLINE. The parent's check relies on
the previous patch.

Reproduced in a VM: freeze G/P, kill the only task in G/P/C while its exit
is held on an fsfreeze'd filesystem, remove G/P/C, and let the task finish.
G/P, empty and freezing, reports frozen=0, and a later freeze of G never
completes. This patch fixes both.

Fixes: 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir until cgroup is depopulated")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup.h  |  2 +-
 kernel/cgroup/cgroup.c  | 33 +++++++++++++++++++--------------
 kernel/cgroup/freezer.c |  8 ++++++++
 3 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..1fea62e5028c 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -462,7 +462,7 @@ static inline bool css_is_self(struct cgroup_subsys_state *css)
 
 static inline bool cgroup_is_dead(const struct cgroup *cgrp)
 {
-	return !(cgrp->self.flags & CSS_ONLINE);
+	return !(READ_ONCE(cgrp->self.flags) & CSS_ONLINE);
 }
 
 static inline void cgroup_get(struct cgroup *cgrp)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 3d56f7417fb6..73da6bfb9ebf 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6397,25 +6397,17 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 	 * further task migration and child creation by disabling
 	 * cgroup_kn_lock_live().  The latter makes the csets ignored by
 	 * the migration path.
+	 *
+	 * Exiting tasks can stay linked to @cgrp until cgroup_task_dead().
+	 * Take @cgrp out of its ancestors' descendant counts in the same
+	 * css_set_lock section, so that cgroup_update_frozen() for those
+	 * tasks sees @cgrp dead and leaves the counts alone.
 	 */
-	cgrp->self.flags &= ~CSS_ONLINE;
-
 	spin_lock_irq(&css_set_lock);
+	WRITE_ONCE(cgrp->self.flags, cgrp->self.flags & ~CSS_ONLINE);
 	list_for_each_entry(link, &cgrp->cset_links, cset_link)
 		link->cset->dead = true;
-	spin_unlock_irq(&css_set_lock);
-
-	for_each_css(css, ssid, cgrp)
-		kill_css_sync(css);
-
-	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
-	css_clear_dir(&cgrp->self);
-	kernfs_remove(cgrp->kn);
-
-	if (cgroup_is_threaded(cgrp))
-		parent->nr_threaded_children--;
 
-	spin_lock_irq(&css_set_lock);
 	for (tcgrp = parent; tcgrp; tcgrp = cgroup_parent(tcgrp)) {
 		tcgrp->nr_descendants--;
 		tcgrp->nr_dying_descendants++;
@@ -6426,8 +6418,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 		if (test_bit(CGRP_FROZEN, &cgrp->flags))
 			tcgrp->freezer.nr_frozen_descendants--;
 	}
+
+	/* @cgrp may have been the last unfrozen descendant of a freezing parent */
+	cgroup_update_frozen(parent);
 	spin_unlock_irq(&css_set_lock);
 
+	for_each_css(css, ssid, cgrp)
+		kill_css_sync(css);
+
+	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
+	css_clear_dir(&cgrp->self);
+	kernfs_remove(cgrp->kn);
+
+	if (cgroup_is_threaded(cgrp))
+		parent->nr_threaded_children--;
+
 	cgroup1_check_for_release(parent);
 
 	ret = blocking_notifier_call_chain(&cgroup_lifetime_notifier,
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 6ecb42084ecc..a85f8897ffa2 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -53,6 +53,14 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 
 	lockdep_assert_held(&css_set_lock);
 
+	/*
+	 * An exiting task can stay linked to a cgroup after rmdir.
+	 * cgroup_destroy_locked() took the cgroup out of its ancestors' counts
+	 * when it cleared CSS_ONLINE.  Leave its state alone from then on.
+	 */
+	if (cgroup_is_dead(cgrp))
+		return;
+
 	do {
 		bool frozen;
 
-- 
2.53.1-Meta


