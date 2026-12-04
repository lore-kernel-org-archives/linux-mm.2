Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF402606A6A6
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FaV9PKZu
Received: by kanga.kvack.org (Postfix)
	id CF6446B05B6; Fri,  4 Dec 2026 13:41:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCE836B05B7; Fri,  4 Dec 2026 13:41:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBCF86B05B8; Fri,  4 Dec 2026 13:41:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2C716B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:07 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EF61D1A0360
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:06 +0000 (UTC)
X-FDA: 85507167732.15.67900BD
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	by imf05.hostedemail.com (Postfix) with ESMTP id E4C4810000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:04 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FaV9PKZu;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.203 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409665;
	b=kTHBWcME3XCODxPQe5NSHGNC51PAJb2kIjpCceR3iVrCx5eQUej8nKPPPYTTFseCwjaFiY
	cyYjUGuoexDHsJl5PMljOhX2yZoaCMmUWiIWefl/mE4AqRtgdy1eaJk5S5y36GmkBeh8NY
	9Vm1Knig8LsVS1+v2JfvCuCXrG+E300=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pa6Ohlnp/j5Gesj0L5RmjWBSkwnLYI9te2ILRQZOceQ=;
	b=zr6TRmcjpwQzfOkHJZfYlmqe7B15ScIBFH4/NBEn60UwN8FOB8+RRg4nluS9p314b8+jiR
	WbbF666oC5lmBjOTfub2CzSbpf36BhXfwImQkW4gxXx90ysomwogisQyaD1abN3mqOTzI6
	9i+mgvlf3KPDQyaxS8n57rJA/eQqRYY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FaV9PKZu;
	spf=pass (imf05.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.203 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RVV0+CcHZGtvsXnBtCqEo7PUOINhasWcS7LG/YoD2bU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409663; v=1; x=1797014463;
 b=FaV9PKZuhWvqc9UACnhUqfBYgY3XeDhlPEBQvHHxYl1doGwBdcPKC/ewXXg5gQT2/RGh4GlH
 GLsxnq2cxkFOZkpJQ4+Nw7r6jPuPdeKf/OFBKWXxGDn2kY19yNje+sAnfRGzOdwCJKaf8x3FjeO
 hrCSspIxq9eIlLmU3C8ni/3c=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4ee773bd2950fb97;
	Fri, 04 Dec 2026 18:41:03 +0000
X-Mizu-Trace-ID: 4ee773bd2950fb97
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
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 03/12] cgroup: refuse cgroup.kill below a threaded cgroup
Date: Fri,  4 Dec 2026 10:40:32 -0800
Message-ID: <20261204184041.1489976-4-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6y4is5i9egtawxqasf1q7eptj84rxb4n
X-Rspam-User:
X-Rspamd-Queue-Id: E4C4810000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796409664-697406
X-HE-Meta: U2FsdGVkX1/9bqWGNW37eGwaREBPNqMWduXVs/oUu+DVkPRSXEYdtvQVIW9RY2No9uU6CyEBpjuVdGIR2zZwi6WQLel4eJ1KS0NFysXvudD3ssFdjkYSwpUlMx3zdf1aqLKv1p2BbopGinAigcYxNDegEcx1ZMjPSki6T8nmejrKu83HxLyzHQKx5xzbbklX6tgStJc08NPeKvqHxMqMLmvTnio0kpSKToeLw6Y6BpzK+It60JRGTCSUMEoQvFB7MVNo7zGtZSLeUCE8zKgnHa6WvyyVa3Eh62pfskine/o56jUU7hGNliuUUBPlx5Z62TQzSJkUe7KzdUJAb92o+W0DHGrYq/QYyWb+DMjl5NmyI0WlJ4eIW+1AjieoccWdSb+MXl4OSXhsjA2RfWV+C/h5pVzl1gPAI7wlkAcC95Bw0ECA+LtKgRpJQAJFmsWnW5HErBTI1RUaAvNN4Jg6AT9hWq6/dl2PmZW9aIc1VL+xIjvaynBWWrHfvZnEAvf0QCII2dGcI/OceTRYvhH17qg+Wf7tiFA8f/y5E8DYFErQor2NIEVLj3A9/indQMvUkHH6qzzhVc5EiMLZntSUR1iSFBr3OXRRDPGsx+jsHIbBdLkHaIIP6tzc/hG9YNQ2nZJwvZvKUYwqE4HJ8Ld5rD9KNcW+ekYA7R/msYeTpTFWnlWU9nvVRIBkfjBJe03tPyGXaLvGfL2OG3an8EThnlke+G4ymNK0XgbsxMMjmqZEoOkKnkIUv4TCD1g30dYUqLAw1mpfg6zH55PYbbzKHCbAZQcH0JXM2koz8+DlJY7hBBwUUT8iRIn5xeh9Tg0qRl+MxU/GMU9WOp2SyZ89PBmXKMNXFbFyc4WU1hoLC/50m5CzkYIgA9AfaSc/WltM3OX2shEzlhGWZyHSgfEk3iWl2PAM17u/RjcM8yux8oii/B0bMmY35nUpkG4crSEZ580t5ewaJLmzVHPaoLz
 GhvLqpAF
 BVZJ2/X1WoQzWpVQ9fq7s4MqURtYskxXlqemIuLxZwJBcg4g/CxtW+nP39nHd50XMfO0FRCBZ2pKttaIVi/UQvQYriovEegJ2dKghZ+U+RxbZlkaFXZ9LuAMErIqiDDyBNXDcXvjkAWfoVtcTLw4eRfydewsI0VFG7d/KfTgS1gLlVjydGJzZSFGm+8fscqoR9stdScYxKDNXBxsPOm5hNZ4bqaLADMf2ntB3M8RRVC85zOUh2wTst1EIUVtiF2uj18drU/aD9hfzSZ12NevnpMvsAI7ZIzuqiEbyJtzCk2DSP6kBClOwdMxKdYE8izx7CTcg+/hvVr1YKuljcAt27Wx9X5XJAfAEw3iJpvhPdsPMhQsDb0cJGOYaoW3H7pbPnTMYTlw5JR5ANKyXMa4mmZTKQk4flho6dEIrYn1MXRa9rwd3+fx+4m2mX5dzriAlVrsKY22gg1vbqQiIUobwqEP7mw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.kill refuses threaded cgroups, because killing is a process
directed operation: killing one thread takes down its whole process.
But it accepts a cgroup below a threaded cgroup, which can hold threads
of processes that live outside of it:

  mkdir -p A/B/C
  echo threaded > A/B/C/cgroup.type    B becomes a thread root
  echo threaded > A/cgroup.type        C joins the root's domain, and B
                                       becomes "domain invalid"
  echo <tid> > A/B/C/cgroup.threads    a thread of a process in the root
  echo 1 > A/B/cgroup.kill             succeeds and kills that process

When a cgroup turns threaded, the threaded cgroups below it join its new
domain, also those below a thread root such as B. Every cgroup below a
threaded cgroup is threaded or an invalid domain, so refuse cgroup.kill
for all of them, as it is refused for threaded cgroups.

Reproduced in a VM. A selftest follows later in this series.

Fixes: 661ee6280931 ("cgroup: introduce cgroup.kill")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-241838@kernel.org
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst |  6 +++---
 kernel/cgroup/cgroup.c                  | 19 +++++++++++++++++--
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..9539f3a99a2f 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1059,9 +1059,9 @@ All cgroup core files are prefixed with "cgroup."
 	Killing a cgroup tree will deal with concurrent forks appropriately and
 	is protected against migrations.
 
-	In a threaded cgroup, writing this file fails with EOPNOTSUPP as
-	killing cgroups is a process directed operation, i.e. it affects
-	the whole thread-group.
+	In a threaded cgroup, or a cgroup below one, writing this file fails
+	with EOPNOTSUPP as killing cgroups is a process directed operation,
+	i.e. it affects the whole thread-group.
 
   cgroup.pressure
 	A read-write single value file that allowed values are "0" and "1".
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 0fcd2c1b0da9..f38da8b810f1 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4322,6 +4322,20 @@ static ssize_t cgroup_freeze_write(struct kernfs_open_file *of,
 	return nbytes;
 }
 
+/*
+ * Is @cgrp threaded, or below a threaded cgroup?  When a cgroup turns threaded,
+ * the threaded cgroups below it join its new domain, also those below a thread
+ * root.  So a cgroup below a threaded cgroup can hold threads of processes that
+ * live outside of it.
+ */
+static bool cgroup_in_threaded_subtree(struct cgroup *cgrp)
+{
+	for (; cgrp; cgrp = cgroup_parent(cgrp))
+		if (cgroup_is_threaded(cgrp))
+			return true;
+	return false;
+}
+
 static void __cgroup_kill(struct cgroup *cgrp)
 {
 	struct css_task_iter it;
@@ -4392,9 +4406,10 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 	/*
 	 * Killing is a process directed operation, i.e. the whole thread-group
 	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.
+	 * writable in non-threaded cgroups.  The cgroups below a threaded cgroup
+	 * can hold threads of processes outside of them, so refuse those too.
 	 */
-	if (cgroup_is_threaded(cgrp))
+	if (cgroup_in_threaded_subtree(cgrp))
 		ret = -EOPNOTSUPP;
 	else
 		cgroup_kill(cgrp);
-- 
2.53.1-Meta


