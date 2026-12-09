Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E85CC606A33A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C/Dv3afx
Received: by kanga.kvack.org (Postfix)
	id D14A66B05B1; Wed,  9 Dec 2026 11:55:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEC5B6B05B7; Wed,  9 Dec 2026 11:55:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C294B6B05B8; Wed,  9 Dec 2026 11:55:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8BC8D6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:52 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 04C601C3C61
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:51 +0000 (UTC)
X-FDA: 85525046544.21.F44907A
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	by imf09.hostedemail.com (Postfix) with ESMTP id 19736140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:49 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="C/Dv3afx";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.102 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835350;
	b=2P7HN9XByinTBe+GidHW2124VVoo1PpINnzz/1g/FvWddjV1c95lPihPhGArwso4xx2jLm
	TjFFuJLQFcz0cQk7PJjhX1xbVgcJnIIu5YEskzo24d8D3iLVcycENfKtC9P2/pGDMd8u29
	CKPvdQtJj6gKX1sLgCx0Z6MsMY2Tgp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YY/RD3liFgDiFhtARvtUDlFtl8tpAzDwFfyweaupLKo=;
	b=v6iykzLgYXG/zuM4vGQj03O9xiGQ+jKUJfREB12kS5V7/L5+wThFdR3K8gwRRzK6wSXzfl
	AB9Ox9sJxvp79Bx4WUAOByQ52Ckio079z5W0S9ubbA6XZlnWOstO51ASml+fxcU4WM/zwa
	YLIniOk+6968/EIFMYXd1hwaCiJB+oo=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="C/Dv3afx";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf09.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.102 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Gdi3wLcUYhx4yP4BkeYmd/2MHZrVZGj44jj1QDau/iA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835348; v=1; x=1797440148;
 b=C/Dv3afxN4RByA7gjVRw+wo9u4Hjm8KK0JvbctONe5b4X62BizFB6N249WhGfp2ELxMJGZA7
 wz6BAhsEqwyZWjhk7SNRzE5rP5ErLk14rX6KkGgdL/ZZdf835oQg5i8LwmNQaOPaBzP9ezUPduv
 BIgEhdDa/qHW8usTmlwjiaJY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7a0b175ecffe4680;
	Wed, 09 Dec 2026 16:55:48 +0000
X-Mizu-Trace-ID: 7a0b175ecffe4680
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
Subject: [PATCH v4 3/8] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Wed,  9 Dec 2026 08:55:20 -0800
Message-ID: <20261209165525.3433580-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: eq738186zbz74np71ox74ybsfcarko46
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 19736140006
X-HE-Tag: 1796835349-295599
X-HE-Meta: U2FsdGVkX19f8IJesDWnlxCl7EIwKUsjlsdT5Q0axQWv3eDBp+0XJ0ijT/wpFg0gotGXrSxMxgXxgw/j3NflOV3LJrQimHs4sizBWNE2+PVgIZhQQ8Le8LztAwbnQVBD5S36vOFNHXvJ0B1yCP7ODxzBWutaixit4/OZ9QnH9AIy7J2QksbBhPf6RfFquOZX71xH25N8bwDgyH0r9wfpks7e8dkO10JXzNUDb1p4X3LXi4CIWh88Jl8DwMkE5G6glnxVrh9UTtyb3gJ/fksKplxtfeK+ASMIpTxONuguLAR/kO2PYBp5BcXwk9SqhZcEOq/Fa81MrKdPc4ZNwtJHyuDTyVElC9UKpFrkHLbtAQVrYXVeYHi91P+7B1XUcCt+1w/L9VktG/CkounMALW9A91CHKpI1tb0wATe5G9rAh/TfpKCdQoYC41nqrnoWQyRjxjQwKldTLxei3Iiunx3LijUKsxzunqj36abv1jrG6dYQxhDhHg6vvmd+krJHvoQw1SkOL2+VihB2KThMFUIhca15N8ftzmdr+4erCFY1tq6DQeFLHnpabUO2d9URmF9eJYHcbMH1IDvhmY9CzaNu35J8UBNeuDQ8IYX+zX6hF0X2U4EA5PHl8fBVoW6iLimZ9CTFELHFylJrkIaUE+jWzr4kJAaFJ9C9AnsxpZN1uKQj3cjJnNeVjL72pAfk6aPUtlUceums/bAJF8Scuh4zoYlveaCcbIwlzYPnsWTEMJFCpej7CIHNirjbnHHpBRG8323xp5SsCMjzkYNkjPiQKum69K3fSghWQ2W4IJg8nQwr+zJfRi1Jclgh/PG+7DjWuTmt8DIk+SEKuQm18mAQxTSBBE+rJ7UNzh2SbyOTJy06pzlP5RB1KhAdt/Az/fCv2EqSfosEpvFRn4/Hhb5nrIy3IcOWpIn8b94+Folijd0fTRSRf5hT+FBrSvZoc2UlnSvI8ESzyI5lia9KIH
 ZvuLMvbb
 0ojPqrqH56nKK51W9+JzUH3UqE1iqdjByepp6+OAKxUKAeWZWV7+uqZuVmMMtyeLsuOPEzRGLejl4Ti1Nq/LwoeqHwgBe255iUdm0uqsLXm1ICHRWYqlRNKCSFNTNx+/c96ImLl35AtbEX7nJWbbYwZmbZd4/bIVe6LyuHe+DH2+xBIR6hN4akHlH1sAS0YVljPj8IFp8gC8vM036CN7vJjb+LbgH5A7D2RQy8b2XZCOPzz7OULQlazoIZlKHFw6KIOnw+PptVboDWRleRgQCKmASa8bW3wY+x1WWxQg69Q2+Q+LY3+Oi/iZQfCO42Ou/Gx8/eE29FUBcJbqIRg7V5PI22H/JgkvoSmScv2X1aityfy08SI+0BIJs8kVYVdcF0iGbDlEYo/azY+e8HRQTEMw79+wGGqLTkfx6lrqDGMYowRv7LvYJTDvAPMHhl4errQdHsl5QEXlANUiE8a4AQlPdWA==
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
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup-defs.h    |  6 +++++-
 include/linux/cgroup.h         | 11 +++++++++-
 kernel/cgroup/cgroup.c         | 38 ++++++++++++++++++++--------------
 kernel/cgroup/freezer.c        |  8 +++++++
 kernel/cgroup/legacy_freezer.c | 22 +++++++++++++-------
 5 files changed, 61 insertions(+), 24 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index a3e2b570f8cf..d4cc4600cc5a 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -50,7 +50,11 @@ enum cgroup_subsys_id {
 /* bits in struct cgroup_subsys_state flags field */
 enum {
 	CSS_NO_REF	= (1 << 0), /* no reference counting for this css */
-	CSS_ONLINE	= (1 << 1), /* between ->css_online() and ->css_offline() */
+	/*
+	 * Between ->css_online() and ->css_offline().  A cgroup's self css has
+	 * its own rule, see cgroup_is_dead().
+	 */
+	CSS_ONLINE	= (1 << 1),
 	CSS_RELEASED	= (1 << 2), /* refcnt reached zero, released */
 	CSS_VISIBLE	= (1 << 3), /* css is visible to userland */
 	CSS_DYING	= (1 << 4), /* css is dying */
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..c9ff0e093ce9 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -460,9 +460,18 @@ static inline bool css_is_self(struct cgroup_subsys_state *css)
 	return false;
 }
 
+/*
+ * A cgroup's CSS_ONLINE is set before anyone can see the cgroup, and cleared in
+ * cgroup_destroy_locked() with both cgroup_mutex and css_set_lock held, so it is
+ * stable under either lock.  The other bits of the flags word can change under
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
index 7dc1a51fc45c..83a4f694ee7d 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -2356,7 +2356,8 @@ static int cgroup_get_tree(struct fs_context *fc)
 	int ret;
 
 	WRITE_ONCE(cgrp_dfl_visible, true);
-	cgroup_get_live(&cgrp_dfl_root.cgrp);
+	/* the default root never dies, and cgroup_is_dead() needs a lock */
+	cgroup_get(&cgrp_dfl_root.cgrp);
 	ctx->root = &cgrp_dfl_root;
 
 	ret = cgroup_do_get_tree(fc);
@@ -6427,25 +6428,19 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
 	 * further task migration and child creation by disabling
 	 * cgroup_kn_lock_live().  The latter makes the csets ignored by
 	 * the migration path.
+	 *
+	 * Exiting tasks can stay linked to @cgrp until cgroup_task_dead().
+	 * Take @cgrp out of its ancestors' descendant counts in the same
+	 * css_set_lock section, so that cgroup_update_frozen() for those
+	 * tasks sees @cgrp dead and leaves the counts alone.  Clearing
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
@@ -6456,8 +6451,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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
index e2bba2842475..b905df5e416b 100644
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


