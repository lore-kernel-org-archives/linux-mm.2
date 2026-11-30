Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CC05606A684
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BwDXry5R
Received: by kanga.kvack.org (Postfix)
	id 916586B05C5; Mon, 30 Nov 2026 12:35:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8ED626B05C7; Mon, 30 Nov 2026 12:35:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B6336B05C8; Mon, 30 Nov 2026 12:35:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 455BA6B05C5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:15 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D4D221A0AA8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:14 +0000 (UTC)
X-FDA: 85492486548.27.4D25472
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	by imf03.hostedemail.com (Postfix) with ESMTP id D729C2000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:12 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BwDXry5R;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.19 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060113;
	b=Z3Jkomzi3cCWDYsof8R+X3Rp254s9442lwZmCorcbcCkGfGD8QZCmhnQt4aVcyPkWG4E4n
	GcFmab3bwqsKh4stSSFl14VeS2yf5R6ogEf2yF4R8hnw5EJGkPrKmzbNjf4BnaLuCPm/JZ
	AV5W5lYZnB0GuoSBtgg6tZmY05NJkho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=82XkjXwNQd/v52rND+7jwhyCxoaOHdRbd9J3MEkxXo0=;
	b=fm5HnPUOCjAk9OaASxrWUMsN4vEqeNxyxrG3jSVg50AbgYoiDv8ZNdKiKuHSUHHspK7D/4
	692nYuzmXm6jou1VGUXLmrrUA9iLRoTlnvc6fDB5LIEiR1UPHEKUJKLPEaXylbEfh7swO7
	wMBnnF+QzQKA+l93u1olnA3AH718agE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BwDXry5R;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.19 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hGbp1/bCLuGOaZWmHRht02IlWIvPYmFl4DPbgSqxcpA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060111; v=1; x=1796664911;
 b=BwDXry5RBPWowBPWMdcreN7ZmHyTtgHSMtkpaOjPP/TbXdC0wATCwK3M8O/ULg87g8lvMaCl
 uV8t75pjHDPQbno7SB9RM9W1A+kh2K7H0TM8K6IxbSEsfaNLxx0EdBg+1sPGqXQrGW4Dfe3t3Ij
 rDgLuMRIPQl0YaExtPNq4Ewk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3404a2271a4bc3ea;
	Mon, 30 Nov 2026 17:35:09 +0000
X-Mizu-Trace-ID: 3404a2271a4bc3ea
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
Subject: [PATCH v2 04/11] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Mon, 30 Nov 2026 09:34:18 -0800
Message-ID: <20261130173425.4117363-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: D729C2000C
X-Stat-Signature: 7kskmekmwsmw1bj9ab3kn39ityimz8mf
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796060112-878135
X-HE-Meta: U2FsdGVkX1+Nar9gfHKnJShJIEnsyL0JiiiumuMftyiWTcZGVxJ0LyxL6IZ1Jhv1I7904M75NIj4DhDzgIkCPLfrDYu5eJ6gTuFejV5h9kUbkFIs6hsxVEREsXlEdz9Khnuo72eSoAj2fCzLfPrlv83CY5fVaHCrobokumSbEizi918aBT1tcGpk5SAwP3tX5Mf/Wn5LLITIDOXf1px+KgPhI34n9uOYzoFjmFYDmXqifk3AN1ougGBbEuK+5WGZ6zIk2OYAlR/1MuLYLoe2p4+IRcWVtcUkQFe9grSyC+HmNp0vQ6mPD7lklp2CvgqmZP7d953phJqnY0/tbbwmbvtrsljxpwXkHXY34WWUrKTpyppjB1np3Qj8vCO9x8rm8i7dciVI1UybMdTdhbd9W3f2KpMC+QP8AhghhW3Q/Sp6cZkocZJz2Lu/ya/zmRkxZD89ro7nLbk1bFHqb9n3KgLenfqwXoXIFqVuRxee1yvQGsAk4PcjvZQMEgMzj7ERFKSsIKjOOhtJPtrB9E2UY2ke+gVribesK/7zLrZ4UippQDI0+ANZcheEJiMFk1ZoXgoyseybYB/RGv7ZNXBM6ZAV9p+yJLTmdsVSdR6N9j+4QFo7+7AN9Uqzx4/jk7Fi6ll9au41SaVJ8KJFtIFhcDSIUDxn8mX0+nLTntr/eY73rY4OoQb0jDmeFioOGR28XF6ihhq2/vqzn1DHyFssybTKk9f8TDBpChWdBOERLIUpIU/xUa6636jXCtaTCu9niK190LYV8CnAgabyNfIK1nlFElCMt1YAvZbv0sJcpL6yn3w2swQxBsQ3dsj5GyNvmDmJWCiatYmNfBqtwJf1zdvfqzRN97SzbhAW3SF8tFilIL6ObarH3xRG48NUoiD91h0n80tFLRsC95Y50ZgnbWLO2l1J1jLhpApNAqiFY7Zk8nxG6eZ38qunx3FMEgctgukYfBtcljskil0RcvI
 wk/bbD4W
 P4IQopHuBT4cOOm1lzb4FcgJY08cfLz77iV94en67ztip1p3JDXZPHDfXQV1McwqsGHCurEVZmPe8Y7Cvn8V199M85b3JiwF7c6Um5VdaXvDJGAmRsQJsAlGDKcojJlMFBAcid7l1GNE4phhJA/2Fo5or3YdeUZtFXRU3vgEGpTo+6/s09iYhULQLis4KND2nDKv30qH83auDLSfJbwqPOtn3EwR7ZrMsEu3QJm+u6lt9aqwBrsknbqdny//btEiDuSwIGA490mQJ8Jwa/XULKMuuxDX8FjQ4vImhmVpB6UDtD4CaqejKRESkO2KV1CJCFigbxTL6MglXSdAXwcnvc2B8U6tKu4rFk9TmSzmd+n4/SxnMhePBMjTTz0oOolfJZWF8iYmsotaRgmJEBmuCfddv+TwkmIy5ASNNjRCONjbzSJbFydwIaTBrBxnmCxeF+44sJ3xqQKbGM93h4y0o0IlmjA==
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
READ_ONCE() and WRITE_ONCE() for CSS_ONLINE.

The parent's check needs the frozen state to cover descendants, so a
backport needs "cgroup/freezer: check own tasks and descendants for the
frozen state" first.

Reproduced in a VM: freeze G/P, kill the only task in G/P/C while its exit
is held on an fsfreeze'd filesystem, remove G/P/C, and let the task finish.
G/P, empty and freezing, reports frozen=0, and a later freeze of G never
completes. This patch fixes both.

Fixes: 93618edf7538 ("cgroup: Defer css percpu_ref kill on rmdir until cgroup is depopulated")
Cc: stable@vger.kernel.org # v7.0+, needs "cgroup/freezer: check own tasks and descendants for the frozen state"
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 include/linux/cgroup.h  |  2 +-
 kernel/cgroup/cgroup.c  | 33 +++++++++++++++++++--------------
 kernel/cgroup/freezer.c |  8 ++++++++
 3 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index f3c65991acac..7279613d6804 100644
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
index 0fcd2c1b0da9..3972cf413797 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6426,25 +6426,17 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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
@@ -6455,8 +6447,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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


