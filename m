Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04100606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fqOW/IaW
Received: by kanga.kvack.org (Postfix)
	id 666C26B05BA; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63F246B05BC; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 554DA6B05BD; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1D1426B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 94625A6820
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:10 +0000 (UTC)
X-FDA: 85507167900.06.0D38779
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8AF8E4000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:08 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fqOW/IaW";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.33 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409668;
	b=nG6fRdaXZsgzcCooK0TRIT73/xTBnK+Nkr92hkbo7ZjLw+ZhoOC4roBLPv4CMOfoOCHG7y
	4p31dzTnGv/q4vDC89bB1+CN/uT/kZZasndQnxVFapByuNYVnlj0R7PNUVoGidn7x04akT
	PwUC05bj/M0p2SLS7VZKG1t0vUsjwLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Znf5pqoY63+WQ5aLMaAl7DT/ubsT6W9xh8qDbMSunIY=;
	b=hjgp7x95rKIOxAM3+k/HnPwWHy8e/E+byRezo+yhO840ybjOGAbGauGNSBOc+ZoiE5HO/v
	lUf+TIrwntK4Pi2bG+smzp8N05XOq8s08oT6V2FxlHKbbfuAmlDvC/SlgiTnU7YoNxDiRh
	cjhN/Jes4/ZTsBZqHc/S3qU9zncVOAk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fqOW/IaW";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.33 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+e1ZAXV+ezf7LsWVMv/VuIB8jSussHiWHUyFfO0hrvs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409667; v=1; x=1797014467;
 b=fqOW/IaW4oOJRzygqQs+mrwu/KkwnXuuGo1Qfmn/20XnEe/J4v/+wfefFVgOPg4685u+ct/X
 TgXTN43usl6R41jDPuiHNyjbqj65k3x/t6ookEkvaUTNwo4hiDrF+/uyw8H3L3VBwtrJTxy1Vn6
 ivRRUoBx2w5J8SmHYcKruMQg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2cc926876bbb3169;
	Fri, 04 Dec 2026 18:41:07 +0000
X-Mizu-Trace-ID: 2cc926876bbb3169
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
Subject: [PATCH v3 05/12] cgroup/freezer: don't update the frozen state of removed cgroups
Date: Fri,  4 Dec 2026 10:40:34 -0800
Message-ID: <20261204184041.1489976-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 393ao3p77pg5d1adeuricyjfz4yfn5sx
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8AF8E4000C
X-HE-Tag: 1796409668-872082
X-HE-Meta: U2FsdGVkX19LuMKLdv2yh7ozfiEMHANpwquhxVm0R1mvJ0DTIzFFebKOX2+Dt6+APCKtEJKHMx8S903xdfHdBDPKAQ5nq2oxg7X6sLV0ZoL44OYWVs5t+lfpvc0vlyuJz1YdtnhJC1o0XDdf7rNlpLULj6NudYggeXf71KgiVonUwjX1khStBS8QRvg5VhSeXkznSx7/L0+awGIbLdTHZTWXQAI4QbXAkrRv9Ghcimf1TqlNKkDVjIpkxVb050oJgl3/2+0ZZK/kTt3ULbpcdxx5Cppl08bs7vcm08ubmjXp+OJOi6b8XLr+uZHBOoVulAkChhZh0YP+9nhZyFZ9kyZT5QrQK4akjWEP1bqzROQ1TIgc0NbRr4Q2z/8hfxdcU4WyeICRagIUPwcQw3lxQ/Jh5ubgqfPXMecudJlqFi0Dqmvp3r7/r8Bi3+k310exeezHwN7+r5O0FqAnZpgdML42GZzkItOocXppKWC9DZkq4j71gLaryLZ+MCRijbNGLYs6OB5lV3MLK2KmhOEzkw4XyycWIqJi7SATORCL1J1FnICCg7vGWdffMRlW8CDgzJxeDYHowKvq8fUO+lzlX4bG/9jPHAW71xNSITMtog4Nw8crQCH3y4xckesDKkzz5fY/7U9jT4tIxMCHUGVOueKzmiLpFoGcVditS2WuHOwQo2MYX5PzVd6Syi0enKEoS6kIlyFCSmjE0Gh1EXhg5U6MjfIUyM3KffKYhr/N0W3frU2yov3EYl/3ZJ9XAHEZkuoyyfpI6Fu0ars+NXTPQ3ebtp45w+TK9+/9lDhBkpuYa6UrWW/wvNpBeAM82bOoR9wubVvlgCy3UAQJqCjXGRz55zHXXeBdXDfhCZhNEqGMvcv/8S1RqnlOZYUj+euvIS0NIxn9TNG890hbSSRkPtcTGRy4yEVVt7Gzv3wxOrh7dPm0tZBWoF1nACV6MpccNcj1iCkfG8VNlvS4kHH
 0OxFPZMx
 2RemgcfMqTC+6vfS+GtAyN3diYY3lynVrNJdMasKeQ8crV/mEkhVbYWmWOOpGCqFJauSJFceOElWTuIUnOE8S5KTmQERSjdqaqg2X2gIHXUTCSVsMyWWeJh9J3jtArDTfYZIgEHXcPBhErof58uNFmiBeo7FgBsNLusp4EHWL3WjR+lh5H1Sa2OM4Xzt7XHV/bX0o0VHAD1UBEYJUOcHM+yy9o5lTnxpCmGooOXUkhzqY/1sAWwDujRi6o6rx7vTiBidXCZX/UPfeIQPNBo9xH+4yTOQ2cKmBTQ+pU8YPTndb0DVpi8gHmUVkuQxcBSkZrX17Y61LZEmKOZlDQt0Tmha+oZcrxRvIVCleE/ignyPAwM0qZQNRqcuwT8Q4IaoLQ2GzvRPQxqeNMwv5BvX8T8rBvVzfjtpbRWNK6NRxite7ZDhGQmJVXeHRWN9chv0SxudB3yArWYDtmiywWBtv3zs4Tg==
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
index f38da8b810f1..29e4c5160c6a 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6441,25 +6441,17 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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
@@ -6470,8 +6462,21 @@ static int cgroup_destroy_locked(struct cgroup *cgrp)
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


