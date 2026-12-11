Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51B63606A69A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=De2W+kQN
Received: by kanga.kvack.org (Postfix)
	id 455E96B05C6; Fri, 11 Dec 2026 01:22:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 406936B05C7; Fri, 11 Dec 2026 01:22:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31B7A6B05C8; Fri, 11 Dec 2026 01:22:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0D8A56B05C6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:22:51 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7F8EC40941
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:22:50 +0000 (UTC)
X-FDA: 85530708900.25.182F4F1
Received: from mta0.migadu.com (out-205.mta0.migadu.com [91.218.175.205])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6F3D64000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:22:48 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=De2W+kQN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.205 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796970168;
	b=FxG7zETYpO+mvSTHAcLiUm5LCw/uwu7zySfAlOY3S7evcmuZL0iC0fvFZS9Iqe9BfX1L3V
	hKICNQvyLNgSA+ISw82sGnzRPrwWfduE3M2btWQVbRKH1AJKbTcW7HhaZ12huFUrA5xnaE
	laXOkkUWA9kp2UYSduBtYZxozRYGUmE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796970168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=9D8IZWLeEQqZjwk8kp4DBn+OkD7CPzx/RZHJyhMt5b4=;
	b=xPyHKRlcqkM5BAJfsNjVNMtQtuxc6CPFz8uAIi5Ww3qdlaochKufpVYFSdBiOlI47++t+k
	w9M0XVrDkFSK4iWoPd4SG0N3Snaysz/TXMl5KM3xgfTxPKavBlA6B2T+D/iuHrnWxWcsiG
	HfpB1mebCWuS//qLxiCfQTn+Nt2NXXc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=De2W+kQN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.205 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=rYSHaL1lHBPfJJ4QGOzVR/zRjiGQ7DGlexDN0gFbJBo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970166; v=1; x=1797574966;
 b=De2W+kQNocgO/vll8UfSVxkMn1gubwR3YS21WR1CADbXjjYOOOyG/AVZ9vV0mn8pnIcHm4zw
 GoBPh2lJpJr4+rqYcRGRNdwuJlMyCF4NH8hmG03hu20iSiyKC/qDXl5hCPeAsTUYgYBdiOwmSk3
 7+n//DdaySvXYiqDAI7hZnYk=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id fc07816600542968;
	Fri, 11 Dec 2026 06:22:46 +0000
X-Mizu-Trace-ID: fc07816600542968
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	Harry Yoo <harry@kernel.org>
Subject: [PATCH] mm: memcg: document the stat-update vs reparenting RCU contract
Date: Fri, 11 Dec 2026 14:22:23 +0800
Message-ID: <20261211062223.515838-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6F3D64000E
X-Stat-Signature: oj4tg7s1pjh3a6b49nufzxysaju39g9w
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796970168-636780
X-HE-Meta: U2FsdGVkX1+julBfOsmB6YoUKozXRboB0KZLgLW7YNi7q1S7H0FdWdBau+bAk7Q8f3gxwm+GmQ1X4IXzQtxQj/AxXzcje3mvIVSOPjMBnPAldDyKHtlI6Auk0NsI7PMVXcDC63nhPCcRmEJsNUy1pOgKl6FpZq1F68MGnH8/nw4HnY/4XGTYCi0UN8ULMhvD5ZNuwcd3HHLmkuKzEhCwN6NR1nCXtBEWGvOyA4C7NItqZ1A/r9DB75vKGBJfX1WX+K7QMkGWrCNIiW7rFIf/CEcBQI62IQ8wIq8WPtFlLPjz5NHLknIwyRTrPtYpvnp39zWgccrxhmzkQFKvYGWhZzXyUPyLsCZMhyBeKQUX5+lrDR18Lbrqt8W1Xt52xz5oH33gDtLQL1Jpj7fBzbI8ENSjUyjHKfXc4gBQWNjSiblwK2BLrgCKjLxw+jpEblKVlppyHq/DrOqBrpvUDq//jTB+wYZsNGnjUA1wDG5GfK7eZjCa43da4MueRx1e5kAXmzD0Ktd7m7TNQYh/lb3+N2A8zh0MdOL6ZkRz5rMLSa9ZSCUhNuYY5bN9cjGFe3EqkX3mcDx/ObdP4ImgBYpOP1r7S4ctF7sMiqbH9WS9Ey789kNSyIeb8TpIIidTDcxMXbXl2rwJ9Ne6Fby6Mg6CdTjR61JA1q0xJ4cfI3LJsJALIecUqKMHxLoSxJYdvNwA68iR1EzCjDoWZ7oIa1cpH/EWSJuEobHkSYU4CqTXDIvlD3TU2p4Dcjou5J6iz9S3rqewkMuxSQnhbQSpL2HR7ubuA0hPkWMi4WYVICRB1+iTzYCAKPQa/y0U2CBYoR7l1U8k2SHE5YTRb6wrDsMLXdWIj8r+xJOrxUPkuXhunVA4EzKnpqF8nPx5+HanH+Czbn27L0OSJpYR8Zn1vO6A5mY/0Rk6fsVTIAyY+c2CgbSqJV3HZ0H7fsxlKbiwJC3JsSUcP1DvKTVgYQTlxXZ
 RE+z5Qca
 G60Wcoi00NdhKqg3R4sr3fCahrPQ4M2kl6mAgi44Fo6sBdGuaSKam/cX2KoZaKDdfyzwN021lfRGwZ35Fz+6JUpRli4OWlrzqarRqL4p2it/NXT/BV5sYyCguMc9pkbNaD2fTfhmJnP1idJks91wcqJJp6+G8Xj8dWaiytPTKctZqVx0iJpn8ekSdaHh5xzeEwYGhEAVp3tgz2kQLTU2SPf83gA5tFtNVNdmC3YhvAtCasjtjJ6+pii9v4jBkX+KZMgn2MOvfOjmkPBuAy+CSoCY2xZBN4BZEWB1fPRKYTjxcuVJgmYMrsk6UwfDn+qht464X0dbjSTnCBTMYsyvFV3jMQxZZxLynsNKeWntX9RYy14iPpQQcLeDrd69kKPBKeGQp+wjBkwvLK68nOhSLOTFQjozrcrW5sDXsFDwX78EPlsXxj2d8t3K278Bz3UioCyJ2O7F8NwJ1/z5FDwznE2gOvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

The rcu_read_lock() in get_non_dying_memcg_start() must cover both the
CSS_DYING check and the stat update, not just the walk up to a
non-dying ancestor.  This is subtle and was broken once by commit
7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying"),
which lost stat updates racing with memcg removal on preemptible
kernels.  That commit has since been reverted, and the revert has been
queued by Andrew Morton.

Document the contract on both sides: the updater
(get_non_dying_memcg_start()) and the reparenting
(reparent_state_local()), so it does not get broken again by mistake.

No functional change.

Suggested-by: Harry Yoo <harry@kernel.org>
Link: https://lore.kernel.org/linux-mm/axsZJTp9BJ0sccsi@minisforum/
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 6c5c7ef3f3d2..e5f8a07a7967 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -257,6 +257,10 @@ static void reparent_v2_lruvec_state_local(struct mem_cgroup *memcg, struct mem_
 static inline void reparent_state_local(struct mem_cgroup *memcg, struct mem_cgroup *parent)
 {
 	/*
+	 * Updaters which did not see CSS_DYING have landed their updates
+	 * before the css kill path reaches here (see
+	 * get_non_dying_memcg_start()).
+	 *
 	 * Reparent stats exposed non-hierarchically. Flush @memcg's stats first
 	 * to read its stats accurately , and conservatively flush @parent's
 	 * stats after reparenting to avoid hiding a potentially large stat
@@ -886,6 +890,13 @@ static long memcg_state_val_in_pages(int idx, long val)
  * Used in mod_memcg_state() and mod_memcg_lruvec_state() to avoid race
  * with reparenting of non-hierarchical state_locals.  Offlining a
  * memcg is rare, so do the redirection for all cgroup hierarchies.
+ *
+ * The RCU read lock must cover both the CSS_DYING check and the stat
+ * update, not just the ancestor walk: the css kill path waits for an
+ * RCU grace period after setting CSS_DYING before reparenting the
+ * local stats.  Without the lock, preemption between the check and
+ * the update lets reparenting run first, and the update is lost in
+ * the dying memcg.
  */
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
-- 
2.43.0


