Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10F5B606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=th1e26WC
Received: by kanga.kvack.org (Postfix)
	id 424E66B05E2; Sun, 29 Nov 2026 13:36:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FC816B05E3; Sun, 29 Nov 2026 13:36:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EC8D6B05E4; Sun, 29 Nov 2026 13:36:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EB3816B05E2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:36:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45F1AC08E3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:06 +0000 (UTC)
X-FDA: 85489011132.21.CE935E2
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5D9FD1C0007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=th1e26WC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977364;
	b=Qqv1/8Jykbe1hh54m9MOZZHDeQqwxcwIpDCAJc/9pGsQaQkZsY4uyGgxUPXjv3hKL1rhNy
	3b3ilMfh6/fQ6GlmNxCw8z8UfcnSMuPgLHlnjuIZZ9M1qAqzn1WA9g1/mzV1jZh7w1QDT9
	8IPnKvOT3ir74a5Wpl7qF2EGKAjaCFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EQXOLyTqH3t+R9+uY5VzXm+B3ATYpL9iS+B5Dh3JAFY=;
	b=us1UdxAqwz7zBeDKIUuQmuEN7wrbcoMeoRB5JwhbvYYFluqBHJnrE3dtxMHcMchVzuYr05
	zAraVYmouCXxSQCTdp4XrzMZl0KmCYrwphmwNNPqOtuvtAoZt6Z25+7bv+cHR6f9SrDMDO
	sM7Dg5qsGLv65jug68PwlK2uNsNz0OA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=th1e26WC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.226 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=o9tV5SLbWyr+/CMR6/quYXiLR8FQmHMRNb0u0jBM/4E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977363; v=1; x=1796582163;
 b=th1e26WCaTGDXApWfzyEMHBAB54go8pWGFRLgsHXpHeBSkmzc0GPDwmDWGij611He/ayWAon
 1+tiYmMasbRE973YsisLA39LD750n++qT+xozwlkroeM6PhRJynAcJBFru0PIg6UAo9uDhF8ZSY
 OX414TLIW6/t+4d0Rim9MmvM=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 166a31aad597ddf0;
	Sun, 29 Nov 2026 18:36:02 +0000
X-Mizu-Trace-ID: 166a31aad597ddf0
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
Subject: [PATCH 7/9] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Sun, 29 Nov 2026 10:35:22 -0800
Message-ID: <20261129183524.1052436-8-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5jp3pp5b1yjksabdxpmz5e4og5deftch
X-Rspamd-Queue-Id: 5D9FD1C0007
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795977364-637767
X-HE-Meta: U2FsdGVkX19TucQggzyD56jNzKnZ2Zm5Bi+6lCEKYKdVmffSRC3U30DhpJu437VJhAcDEq1azYLvpoqwUeEqzpKx/TUKOD4kvb3U5ogHJj33bAPAWyWvfJjYia7fobtM/7zW4zol4U882vBqshCN0w1us+a/tksWHh7rWK0Xp46gfvghvRHBioCiCJ683L/1henSuZthVD5MCBlQl4HB3h/Wgaa6mDdt3PVLh+mya76/24ARzX2IHyFZgTZDThLsHavx0bLfQUpVL2d1XSoGHtUsqY/Pr13uX6sxZSJ+SptidTylaMh++g2kDU/Q2R5cJamVlkFuKrK62nDKIcdJ3Hlf3hMRec1T6zlhUxES/zuacbQJmvpp9jhFlvnSNA9KCEVMBV67H7FJeS3i5Vaj105FgLfNqaLALulXL1rN4FX2jQU4sHzIQcqT1CmWaw9FxtORDLRemfK7WVn6dUUsU22vljjodGlt5IDJnHxW4I/7IJeRxMQ5yzKgQPyMEldIFjI2TF/17XhCzRnBa+QHrzANpckXPRipMgtg8ze605c1NmrMOwajbFEf0frVNgRZvSYFyKVld68y0pmyqUG+9LqODEd7OJDdxiCEHhNqFme9TE/hLXJj2eUCwJeqkgQi2U8xeUpgvXTVqNG2X6AK2qmm7B8l6iP08ruj5h3CpuRhVXxx3okIHmnNkbtfqiZECozTPLAk6odjab/DhTG7mr8lsPH7b5+DQDEar6Wn0f/usDzsRlxhopHIlXd3pASWVFdIWLXa69YTrvR1HgFsAtVBNpNaqu6WJcsddHhWvfsP11r9BEbNbo26fnhQ2ay9efPzXsGjpYQXjU5M0y5GFiTRKrASF6mrMcO+Lbd/namziPoHbav/CdUAOf0rjVWIhrheR5NmET7p7+zQ3/dV0gehT++WJw/Of3IAXJHLp1baTBW1QMzyQvnekOl/K8bcv9XyZ4Kt97gXKKkqNMg
 5VcfM37f
 MkMGawStKmTpRH66I4Eru9Jnn5ZqbfTPJeSz6PwEprsWyqWUYrz6lcniMF/cyWT6FsVcT930AhwEe0SL5MS3bCn0882jUZB5gxWUYSNjdByAtisgbRLbhtUe7anID45mWRLAiMzzntiWcrhR1UJU/HJuvb6N5VQra5cK4gZCrMxiT6zW+byiGsd1Bdx76ss5YhUtDdvhdCraxkGtDs+8Iia3Rl1XlTDZICeS8HGQHJqpHNkvimWNf6N7s54xeauz/Zvs+D+W3F2k/hDyF3Q7J+PYq9Wyu51c+uv/ZYuixOqNHCDSzI3KKAnecbQepR8QbPeUNQtvrpn0czY1BNhV8rEsfxks2zmZ0qgvhAz3jjT6Sga5lXe7ov200p3E3PfyDCE5Kr+OiJMXd+k9mKyyrbvO1b1eKtgN7jhe65XmaILvezPTavMpD051dDNGI5fP0oLo78/ElaqcZxzA6w6VxoEEoRQUxV5uAjCPjYcjrVHOlDq4=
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
index 73da6bfb9ebf..e16595905edf 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1640,6 +1640,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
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
@@ -1660,9 +1691,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1688,26 +1717,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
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


