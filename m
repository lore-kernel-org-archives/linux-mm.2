Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D80E7606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Vl0T6nyy
Received: by kanga.kvack.org (Postfix)
	id AEC9C6B05D0; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC3CD6B05D1; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D98F6B05D2; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 74DCE6B05D0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E5CF2A0BA6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:39 +0000 (UTC)
X-FDA: 85492487598.06.97F1F98
Received: from mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	by imf15.hostedemail.com (Postfix) with ESMTP id 07058A001C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:37 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Vl0T6nyy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.47 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060138;
	b=riRcvoT62hpST4wdcuB/a1BzkcfeEL1PMlPCsIj3ch1ul2LCqs7rzUpvz2eGfqkj9QIWFh
	AYyZ/46S/mUOwT30l9FK+JzAT5jvoijcgmt6+zu02wCj4Q/GIaX6lkKzaxrx4/gG4mNjwI
	Siq9hCkMSpBkmGlAgi9woMDSM06yI9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KfY8dEJKRVHO6SQcGjyZq/Xdr/Cva/nCEL6bk6ncSxc=;
	b=ptxTm+78IS08JJ9NxhVT0X7M67yh4FLDinDzG70gOwRMlSCkRFhexoHEnf7wKjWPUS/4Yk
	3V0hAZwzfTSyw8l+LG8sP1eZ6OVLOQx6WtPPVTJ1VQIhcem8WncvzKWpS6DQtgS3yyhyfP
	Xsyvwn10LHZw99siWLWdDGwq16/dmKY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Vl0T6nyy;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.47 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=E0scwvdw5nHS5ywnNfDCbUzMZ5lkJBl5B0rIKSa0+OI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060136; v=1; x=1796664936;
 b=Vl0T6nyy8L8RwBreGMA8bNhcCtTs9x3LHvtC7SeH7LCnZ+qS0NZyLw45elMP6spdXekoJLt7
 o55YqrnJ11npinCxWEpdtbLXr1inwsMlYB3BfpN9TWrfHMsTS1hMvK+pbQdhDPacUfx1h4ovt7P
 VIV9ktY5LHmC04vWCJ1H57Bs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f8c80813df833a2b;
	Mon, 30 Nov 2026 17:35:32 +0000
X-Mizu-Trace-ID: f8c80813df833a2b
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
Subject: [PATCH v2 09/11] cgroup: factor out cgroup_kn_break_active() and cgroup_kn_unbreak_active()
Date: Mon, 30 Nov 2026 09:34:23 -0800
Message-ID: <20261130173425.4117363-10-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 07058A001C
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 19nahdb6pp7z1pag16ixy8ndqeojptj1
X-HE-Tag: 1796060137-319154
X-HE-Meta: U2FsdGVkX193cQ2AKYu0Yc3JvlDSki3b6PUsHnVQQRkiENJCgg7GJTM232/FSKOH/agip36ME0GMDGTFzhT90XkL6wKxeqPaJK2hsh7MLv0AAG1mc8Y8J9fdgJNJqoZz383fKrs5AMc/nb6TrjgmLVlSOYsyyazKDoIEcZTHEb8SV5Ox9AB36xOWMQt2pcrW4FXaPgoJLHe4N6b/LSZwd+FrxAEy49icoOaL7CbM0jLpdfvcCJgsq7ivUVmd4fAvqDlmcxK5kO3U8WLDq8yup1PrA4ScyDlUzYqYhRPOKxUHAGgc9j8ql5pR5eCddonm3PaR+AGGYhc7uBDl2NyRKoKLHpYKCYJkYjh1J629Rlg2lZdnO6Yd97jNsvIzh6CidlLntwImQxXOeptqkoMulbi7lZuwvgZ2VZvJLgLSl7R/8QyffRWtXNA6vI1mZJLn9daCl6NU2SYBJTGicbBFjiG9OWVQ7zJosW9urou46mVLj+65yA7CwTAPCSAkNz+4cOxbRTPWZEJKeZmgpYyfOvInjyU2D6C+35rfN6NFpCcEbYms4/qfw2xo0kED1vGd2DgOSso0Xs4QbKi84QJ/JhJeCmPe/0BlmEhrdQ8JF3/OqIJU9sR5goVEAwz6IRl1rpIWLoQ+8kEVQdrAuzyYbygxhFhfNVrw3bsbLRpmKWvPb/4bIXYEYEHCiZMpWoIItoLoiI83nKBmKNA7YOTmBRZmXbPfw4TmHvDUPTXPlur2KBeQFqQU8tJbpEnu430o4GAsJ31nWvCW9g200P4neG76LA6XgzpvnFq6m3X6otwx/m535dcWRlw134BKfCymoQBqzQiqSrCA54TGiPtUMedOWdtp8rItqY7c99co2T860O0nLpRPfZiFr3cALJLqrQ0difiio6n/xP0237ONxF+zIVqbqtw90yFChRJ/bsbWSDvQdBHmTWzqKpOLSVegTdM+5O2YndKFnwcmfCA
 dhccEEqo
 zXPVOGUmZrXo2fQyhGyoFBk9XNxJK657yJSect45oiLdhRiN3hLd6zWazf50WkGO2lkpOSllBKPCQ9paUXmTfpqWg1Zsmzr01gHFzWbNYBrmBxfX+g4PmiemYGek8eelk/Cl380KO3+l7LekhJzjsHB7WzYvlDZ324szbUwlY1xW2th7T0vCLFtzmMcZIEeLvdAtblJea4bo2xOeB+y23FnFjVcKFc/SOPRQrdHhPxS7fpOpA3gj3oZPf+QXV10ulVAEZ/kLhfq+WS3/Uct4Pg+o46MJRDgGWXbKkiBPlHJGrtBf3HNe7gTErDWLtOm7SZsxaAH64d6A60IZWYZo0WiSFY3jp+jiZQw0Kh+dk1hRkrEq73w6FcBZMxuWT+24s4EB7Hug2l0a4C+/8j4mUxdMitIpyiPumgaVWmt/opUutd6AWDmACSXTnzk/nQRZzS1ob5QFg/1nDYBVmai88jQhSw5b40BY3N+q8Oq+CXaBiDgA=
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
index 3972cf413797..bdc044ad21d3 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1669,6 +1669,37 @@ static u32 cgroup_calc_subtree_ss_mask(u32 subtree_control, u32 this_ss_mask)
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
@@ -1689,9 +1720,7 @@ void cgroup_kn_unlock(struct kernfs_node *kn)
 		cgrp = kn_priv(kn);
 
 	cgroup_unlock();
-
-	kernfs_unbreak_active_protection(kn);
-	cgroup_put(cgrp);
+	cgroup_kn_unbreak_active(kn, cgrp);
 }
 
 /**
@@ -1717,26 +1746,19 @@ struct cgroup *cgroup_kn_lock_live(struct kernfs_node *kn, bool drain_offline)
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


