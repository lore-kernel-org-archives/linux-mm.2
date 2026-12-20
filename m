Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52544606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CE30f6Lq
Received: by kanga.kvack.org (Postfix)
	id DE2656B05BA; Sat, 19 Dec 2026 21:03:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB90F6B05BB; Sat, 19 Dec 2026 21:03:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C5A7B6B05BC; Sat, 19 Dec 2026 21:03:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9C5586B05BA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:03:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5E80340F84
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:16 +0000 (UTC)
X-FDA: 85562713992.19.C45AEE7
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	by imf14.hostedemail.com (Postfix) with ESMTP id 55B30100013
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CE30f6Lq;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732194;
	b=zaKY8/UnQa0W2OJz8y8vaigl7ybfgVREmTHlZePekom5lO80u7nLTTz7KCVdpFvtf6q89H
	zAD8a7lcRxhtF8FKjnlFgr2TwnVlJSkgkyQTnr5tQJveIXAlpgJchyA+1laMEcfG1uxxJt
	wAQp5FHYdeAhahN4JbADDxPmF3MRZyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hHHSr6l3ErlxazuL/kS+VlNarpe+ACyH6Ay1M4J59qY=;
	b=5FCsE95h8EF2nX6rWXxWRJObxhSKWDB2FtHP9enOXgeY0quMPQpyPZTF8UJyzVf3zxBOJI
	IdMxFYLTeVBJjB53vx824ae+usAlEic0LYbFzDxTxl7MIu8k/Eow+W1ssuXuGkjdmFjsrm
	+6mA/Puwl5UL3PXeluuKsB9MlI8vCLc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CE30f6Lq;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=FvfwIN3e9vpcaeZkGuhYNL4lADI2Fvj/bTbmwoKpKuY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732185; v=1; x=1798336985;
 b=CE30f6LqQ6uWrNmBjy0pgWt69KoUrx/3WbcqnqCPQ//MXmEF2aVxuWnKqFyNsbvtLyHXuSY9
 Ngin07FSXJ4kx419UZtvZV9IU9yF8tvNdnf4I3nJFIh66m7ep9aQ50BCCTMa3IJ9M3FM/06Whi6
 KvSEP2eWgmcF6odzIkR+8q88=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6d6acd23275246c5;
	Sun, 20 Dec 2026 02:03:04 +0000
X-Mizu-Trace-ID: 6d6acd23275246c5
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
	stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 3/8] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Sat, 19 Dec 2026 18:02:35 -0800
Message-ID: <20261220020240.1706607-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 56ifxirukhnj56563nr65g4hpmfqfnbm
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 55B30100013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797732194-608734
X-HE-Meta: U2FsdGVkX195+Du5U+AtWKk+g1G9YrJ9fsdDoMiPVymel0j/RZ3RlIWx5J/wPvh3xev/U5H7pwY72vgyjaZbS/n+N75hqTJulKFl3TXWsX8tuDZcAmCsJSxfFjqivuPq/k4Qj6NaBcoKHAVIu7gA9h9AzZdpfJpMkGBKGcBk7CzWGaJcCYpgpEaaFJOqkdU5KiNSl5RNY5RWOSPlN2V8G3qZsM/9AUNsoZq1gOREVqcv6wHQUr5unycaXfpUdiGD2Lc9lDRF2XXxP8IUhHGvHsLm25nZFVooDom+5jF6B2tjHLzGvcq5Mw7BQ04vBfVLvBjmNSZy8wHkUIGZbjhw8aRKIM0uiNkjeJT1GOkFIIXARCi7Vt0aXJHLmgEkTjVMXWzPvo8HtsvCsFaLClGLFFmfhb4q58D63Y/XrqWfos0NGjR70gVS02PY98PoY9kNVYyE7XZubvDyZo2hyRC757K73P/fMqpxKwbgCQnkubIPfvnWEWpM6Y/C1V74klxcLyPdAeS4+pNAANSQ6cgrgC22MxbjuTJKhBLhDqB4dfJVfvJvAXtuJCzqzNJ29geVheCeXbnnAICBHr6/gxolPcM0mGX8CZayl1meTzK8xVfNvZmiv/ubp7VHQwrL+pbGKDDT0fiiU7WCG2168reSBdwE1qCmMz0Z2x58PXU2hiQ01XGMl1e0Y7zGDWzEnpFf2CxU1x6vgakAVk/iNoXN9q2ufJmgq47JF/RK3+X7WwT5gwkDpTUPzIAPMQGpx39ihGEhk5povf1chsGYxdOMHPo+oax0gs3nn9co+0j+y5NORGGBKY/q+LZSVdTl6WGbHpGQgr8zkMFVooS/rD68H73bO/Add1sbOx39NedEmhWDqbnDwG60RAU9naVCgl7fTDI0RzN+rfcq8TiJOOSY+xOF/IRWjE8+aNMJKJ0kdpusX3kSjN7p6Ww5EAAsbVhWdB8Aod92Itr2nJxUqqx
 tL+eZ+xu
 JW5IThhfZomLukam/K48iOYkG3qmQxe/FiNNp/DM6vk6FgImSOOdjLE34KXXkmzhRvBxldsWRa4YlFIiYYktvkFdjcr70qW4lo3byX7Fk4TOhs0IC1cbStTemnryrlX5uSu3h3KvJosZwUkRY6lJ9lKjprTStC89O1h9JoCPkllWo2EhCgopBq/nNrLJn+nGlOlFCsH5HlMIr2Y2uur4IqSHrCoWEfiqoytxHrOtKTGEHpUkUTYV6mkV5zoWCKyh955R2TTuQL0fPfVXpLnDX6lCJY3oFHMfg4tlkPxtFk0t6BLLoAFYYTerbw/kJTZGPfsnWisZWebgYPv2q+9N10X3p1s4ql0mzLEF1Dv+ram4RsCAW4Uymjkk0ZXoPtIqInt6zBs/GS3HxeHDSny2DxRVKcubdtM3OvulvCYbrDR35SjHyosStQrCIoprHoU77eIPqDBfKZEU1j3AbVXj2G3V2Bg==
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
cgroups.

cgroup_is_dead() now runs with only css_set_lock held. A cgroup's
CSS_ONLINE is cleared with both cgroup_mutex and css_set_lock held, so it
is stable under either, but the other bits of the flags word change under
cgroup_mutex alone. Assert that one of the two locks is held, and read
the word with data_race(). Two callers held neither:
freezer_change_state() now tests it under css_set_lock, and
cgroup_get_tree() takes its reference on the default root, which never
dies, with cgroup_get().

The parent's check needs the frozen state to cover descendants, so a
backport needs commit 4e381a1ef59e ("cgroup/freezer: check own tasks and
descendants for the frozen state") first. The check in
freezer_change_state() came with commit e1aed52b68a3 ("cgroup/freezer:
Fix exiting tasks left frozen forever after rmdir") in v7.1, so a v7.0
backport can drop that part.

Reproduced in a VM: freeze G/P, kill the only task in G/P/C while its exit
is held on an fsfreeze'd filesystem, remove G/P/C, and let the task finish.
G/P, empty and freezing, reports frozen=0, and a later freeze of G never
completes. This patch fixes both.

Fixes: 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir until cgroup is depopulated")
Cc: stable@vger.kernel.org # v7.0+: 4e381a1ef59e: cgroup/freezer: check own tasks and descendants for the frozen state
Cc: stable@vger.kernel.org # v7.0+
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h    |  6 +++++-
 include/linux/cgroup.h         | 11 +++++++++-
 kernel/cgroup/cgroup.c         | 38 ++++++++++++++++++++--------------
 kernel/cgroup/freezer.c        |  8 +++++++
 kernel/cgroup/legacy_freezer.c | 22 +++++++++++++-------
 5 files changed, 61 insertions(+), 24 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index ae0ff2d7bd4b..ba4f34545974 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -51,7 +51,11 @@ enum cgroup_subsys_id {
 /* bits in struct cgroup_subsys_state flags field */
 enum {
 	CSS_NO_REF	= (1 << 0), /* no reference counting for this css */
-	CSS_ONLINE	= (1 << 1), /* between ->css_online() and ->css_offline() */
+	/*
+	 * Between ->css_online() and ->css_offline(). A cgroup's self css has
+	 * its own rule, see cgroup_is_dead().
+	 */
+	CSS_ONLINE	= (1 << 1),
 	CSS_RELEASED	= (1 << 2), /* refcnt reached zero, released */
 	CSS_VISIBLE	= (1 << 3), /* css is visible to userland */
 	CSS_DYING	= (1 << 4), /* css is dying */
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..31b0e8ec523f 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -460,9 +460,18 @@ static inline bool css_is_self(struct cgroup_subsys_state *css)
 	return false;
 }
 
+/*
+ * A cgroup's CSS_ONLINE is set before anyone can see the cgroup, and cleared in
+ * cgroup_destroy_locked() with both cgroup_mutex and css_set_lock held, so it is
+ * stable under either lock. The other bits of the flags word can change under
+ * cgroup_mutex alone, hence data_race().
+ */
 static inline bool cgroup_is_dead(const struct cgroup *cgrp)
 {
-	return !(cgrp->self.flags & CSS_ONLINE);
+	lockdep_assert(lockdep_is_held(&cgroup_mutex) ||
+		       lockdep_is_held(&css_set_lock));
+	/* only CSS_ONLINE is stable under the lock, see above */
+	return !(data_race(cgrp->self.flags) & CSS_ONLINE);
 }
 
 static inline void cgroup_get(struct cgroup *cgrp)
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 3a5a7b8c4631..7c473507576f 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2536,7 +2536,8 @@ static int cgroup_get_tree(struct fs_context *fc)
 	int ret;
 
 	WRITE_ONCE(cgrp_dfl_visible, true);
-	cgroup_get_live(&cgrp_dfl_root.cgrp);
+	/* the default root never dies, and cgroup_is_dead() needs a lock */
+	cgroup_get(&cgrp_dfl_root.cgrp);
 	ctx->root = &cgrp_dfl_root;
 
 	ret = cgroup_do_get_tree(fc);
@@ -6623,25 +6624,19 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 	 * further task migration and child creation by disabling
 	 * cgroup_kn_lock_live().  The latter makes the csets ignored by
 	 * the migration path.
+	 *
+	 * Exiting tasks can stay linked to @cgrp until cgroup_task_dead().
+	 * Take @cgrp out of its ancestors' descendant counts in the same
+	 * css_set_lock section, so that cgroup_update_frozen() for those
+	 * tasks sees @cgrp dead and leaves the counts alone. Clearing
+	 * CSS_ONLINE under css_set_lock too makes cgroup_is_dead() stable
+	 * under either lock.
 	 */
-	cgrp->self.flags &= ~CSS_ONLINE;
-
 	spin_lock_irq(&css_set_lock);
+	cgrp->self.flags &= ~CSS_ONLINE;
 	list_for_each_entry(link, &cgrp->cset_links, cset_link)
 		link->cset->dead = true;
-	spin_unlock_irq(&css_set_lock);
-
-	for_each_css(css, ssid, cgrp)
-		kill_css_sync(css);
 
-	/* clear and remove @cgrp dir, @cgrp has an extra ref on its kn */
-	css_clear_dir(&cgrp->self);
-	kernfs_remove(cgrp->kn);
-
-	if (cgroup_is_threaded(cgrp))
-		parent->nr_threaded_children--;
-
-	spin_lock_irq(&css_set_lock);
 	for (tcgrp = parent; tcgrp; tcgrp = cgroup_parent(tcgrp)) {
 		tcgrp->nr_descendants--;
 		tcgrp->nr_dying_descendants++;
@@ -6652,8 +6647,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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
index 5d6c47271497..47eda6c7f4f5 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -52,6 +52,14 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 
 	lockdep_assert_held(&css_set_lock);
 
+	/*
+	 * An exiting task can stay linked to a cgroup after rmdir.
+	 * cgroup_destroy_locked() took the cgroup out of its ancestors' counts
+	 * when it cleared CSS_ONLINE. Leave its state alone from then on.
+	 */
+	if (cgroup_is_dead(cgrp))
+		return;
+
 	do {
 		bool frozen;
 
diff --git a/kernel/cgroup/legacy_freezer.c b/kernel/cgroup/legacy_freezer.c
index 1792523d119a..b744dabe391f 100644
--- a/kernel/cgroup/legacy_freezer.c
+++ b/kernel/cgroup/legacy_freezer.c
@@ -391,14 +391,22 @@ static void freezer_change_state(struct freezer *freezer, bool freeze)
 	 * in that gap would freeze the cgroup again, and nothing could thaw it
 	 * after that.
 	 *
-	 * A freezer.state write doesn't take cgroup_mutex, but testing
-	 * cgroup_is_dead() without it is safe. rmdir marks the cgroup dead
-	 * before the thaw, so a write that takes freezer_mutex after the thaw
-	 * sees it dead. One that takes it before the thaw may still see the
-	 * cgroup alive, but the thaw then undoes its freeze.
+	 * A freezer.state write doesn't take cgroup_mutex, so test
+	 * cgroup_is_dead() under css_set_lock, which rmdir also holds when it
+	 * marks the cgroup dead. rmdir does that before the thaw, so a write
+	 * that takes freezer_mutex after the thaw sees it dead. One that takes
+	 * it before the thaw may still see the cgroup alive, but the thaw then
+	 * undoes its freeze.
 	 */
-	if (freeze && data_race(cgroup_is_dead(freezer->css.cgroup)))
-		goto out_unlock;
+	if (freeze) {
+		bool dead;
+
+		spin_lock_irq(&css_set_lock);
+		dead = cgroup_is_dead(freezer->css.cgroup);
+		spin_unlock_irq(&css_set_lock);
+		if (dead)
+			goto out_unlock;
+	}
 
 	rcu_read_lock();
 	css_for_each_descendant_pre(pos, &freezer->css) {
-- 
2.53.1-Meta


