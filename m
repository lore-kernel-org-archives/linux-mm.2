Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C6A5606A6A2
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CI7iT5iH
Received: by kanga.kvack.org (Postfix)
	id D62AA6B05B6; Wed,  9 Dec 2026 11:55:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3A3B6B05B7; Wed,  9 Dec 2026 11:55:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C76836B05B8; Wed,  9 Dec 2026 11:55:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9D01B6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:55:50 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 12429160474
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:50 +0000 (UTC)
X-FDA: 85525046460.20.12F2E37
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	by imf15.hostedemail.com (Postfix) with ESMTP id 16FC3A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:55:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CI7iT5iH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796835348;
	b=8PfkRT+kXTXdGkE4sVwvrP7jq7pPnKRAaQIFyN5VKlVog54W8lEFGv9iFTQPUePcr5VuLG
	MzKmYssTbOC6WGX3F1RPqWHMmvdoTn+hnV+8lAkJEqGAVVsa3G44ZgrlEbWSA58vc8ZAiL
	YElCbQL/pRWpT4i1xFb/bmt0rQCVKJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5BPdv6sNeqtxWSVwNN4nZFLsYUgZwh7Xr+Fb/8qVLII=;
	b=HMeYkKdzcEtjL2i0kZLsm0nWJ3D9dvpmqORbl+hrNmkjCEMe/8Em8Jrbf1FuRQKkMcBkr7
	tdj2Z9D9MhJFnh8qXF5+e+2bMdxiITE+9cKNQjE6e5OVADsd4zk2L9Q/9VS/8B39Wu+b20
	RWVsDQsVnsso0T/w60CuMeGx7h5aXyk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=CI7iT5iH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.96 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=b8+QXSgKoGjIhHLwI3gt4z1quKHkuAM0EUu3TTZ4Irc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835346; v=1; x=1797440146;
 b=CI7iT5iHRZ3kppYhpDF0KBKIeD/WDa2CsblfmgjB0olXZp0suki40NhHu2tUnVtJuGUXhO1P
 /YYGOzHykQle/d+ofrw9hlCG4RIPDN93YgSxYxUNUDatwvDkYCd30miGZ7RQYdaa6hpzpTXE28X
 oU/AIbx20+F+AaZNkeK8srrs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b6c3d19fc0526de4;
	Wed, 09 Dec 2026 16:55:46 +0000
X-Mizu-Trace-ID: b6c3d19fc0526de4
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
Subject: [PATCH v4 2/8] cgroup: refuse cgroup.kill in invalid domain cgroups
Date: Wed,  9 Dec 2026 08:55:19 -0800
Message-ID: <20261209165525.3433580-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: e13ggkoq8kzphmf3ja76xe8swm9a4yht
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 16FC3A000B
X-HE-Tag: 1796835347-888500
X-HE-Meta: U2FsdGVkX1/+IqH3P3Z5Mb08Z0qKqBAH/L9/GlVfPlEXeEtcTtbeNFvA9tLJ3L8D+yAxI389r8uObEQebDO6/NHaTAeLlw0ol/OewQGEXs1tc3tDN6/+Z+uW4QCb2A+VHwsa6VSZI4bO3DjM1gFVGlBH/E6iEUg8t7GN4O5tJAxi2zVVGduqmQn7jTZFnYKoIjlK5A9/jCLj8KdzKAD8sGMZYSyngJ3I5GkptZ9rLfUd2PqxQhcytcD6XmjffPPiLPRDfLpUkYMLNcj7WF6kEfJxbUbAP9nJcWfi/LmCFQPwec7vNifa+8V5LV8hzReweuu6mf/mDnwgq3MdqhfA2Aww6Py/r58EZHrtzxQ0JlSOCHDcG+gKbLmtBZxFCfa4+Etab7TIyZZIkjEnHP5jN6yF0dpuamSd6b1QGG6FLCdi0243gf/Bsrzd2oQj0htBVG4ZwnZ/X8y0PRPA5ET/2C4G/7OFtv+NeWRnNRs6GZUls4OuKWxhLosvjOP1hDjo/UTkpz1YgZ4i7yRBetSDxMwHxdoXaFff2oeusWa1W8mGw3yTixuFWuJtnTJ2iVAMi2abzZrPlIPyBQnxLnHZq/KFW5zG8PxkMTm3JyI1jO1zoLBW2QOjE7mbzoNGNiNmC0UPpzOo+RC5CCvh5hk+CloFgkFjtm5vOiC1Q07JwANyatguxeVh5WYrCY1/O0BwuLaYyEJryqmGjUAQlgcL54tiMUW7zrk99mAiNOYUDF6+kCgT6EZiQU4PYJpN2UormamELx8/cA0Q4PITHmm97qWqR20jaxszM3B6QOdplZN4YPsh23nZ1ekhQabbWXs4buuED4sRwtbxDyREISByU3HmyUlG0DAXOPn+sbVIF7uu5LdsKF2NysQnkU13G8i0XJP+X6KfcVVavNMBawd3SwsbtnJURAaVwE9KNytH9vtiFLv9Qndg8RVGSnCwwCtnBZbZpvSMtCzyekSl5nE
 8DARX2hN
 b2Yh++WI5T6rS+HpksjMeaPqesSffG7AFlKYtWSHd14rpyoOMHmFXgcXR5rBzuEjwNkyeuZ1pMIS2OQEJmXBPmRYn31c5X9PazANNAY+CC/0pbxWPaM0R9RM/9Nn5eD2zwjIxPtiIuew/7Rru/Xtep/xKRq6bB+arLz7xNnU55Z/dmJUheLR9MtksMAgzgT7ltZtwvgrskow/tsAFoI9GCg2NuDuBKyWAiJ07yVDyMjR/HMIJirZaN175I3tSYGRAJfixEJC/xFSu70f+XgqAdZL28Gvj0lZv/x5FUZUtt0o0R1dyKfhzedJVem2U10Peo6v8zwOXW0hLiSNWTfXtmKjTZip7VMR9sP1oeP+U/wgufG9h674JLsKGtXab8Amz0RYnW7Ek6AK4enwRCOqv/bdZkqBlXoeZ2mvX5F+7rXbr+ObX2aMxqWKEl83d7R3+lQYk5J0S499yUdj+1TlijRK7uA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cgroup.kill refuses threaded cgroups, because killing is a process
directed operation: killing one thread takes down its whole process.
But it accepts an invalid domain below a threaded cgroup, which can hold
threads of processes that live outside of it:

  mkdir -p A/B/C
  echo threaded > A/B/C/cgroup.type    B becomes a thread root
  echo threaded > A/cgroup.type        C joins the root's domain, and B
                                       becomes "domain invalid"
  echo <tid> > A/B/C/cgroup.threads    a thread of a process in the root
  echo 1 > A/B/cgroup.kill             succeeds and kills that process

When a cgroup turns threaded, the threaded cgroups below it join its new
domain, also those below a thread root such as B. Only a valid domain,
whose cgroup.type is "domain" or "domain threaded", contains whole
processes. Allow cgroup.kill only there, with the same test that
cgroup.type uses. This also refuses the domains below a thread root,
which can't have tasks, so they had nothing to kill.

Reproduced in a VM. A selftest follows later in this series.

Fixes: 661ee6280931 ("cgroup: introduce cgroup.kill")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-241838@kernel.org
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst | 6 +++---
 kernel/cgroup/cgroup.c                  | 8 +++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..0a2b6459c184 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1059,9 +1059,9 @@ All cgroup core files are prefixed with "cgroup."
 	Killing a cgroup tree will deal with concurrent forks appropriately and
 	is protected against migrations.
 
-	In a threaded cgroup, writing this file fails with EOPNOTSUPP as
-	killing cgroups is a process directed operation, i.e. it affects
-	the whole thread-group.
+	Writing this file fails with EOPNOTSUPP unless cgroup.type is
+	"domain" or "domain threaded", as killing cgroups is a process
+	directed operation, i.e. it affects the whole thread-group.
 
   cgroup.pressure
 	A read-write single value file that allowed values are "0" and "1".
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 02f4f57b41f7..7dc1a51fc45c 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4390,10 +4390,12 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 
 	/*
 	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.
+	 * is taken down.  Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes.  The subtree of a threaded
+	 * cgroup or of an invalid domain can hold threads of processes outside
+	 * of it, so refuse those.
 	 */
-	if (cgroup_is_threaded(cgrp))
+	if (!cgroup_is_valid_domain(cgrp))
 		ret = -EOPNOTSUPP;
 	else
 		cgroup_kill(cgrp);
-- 
2.53.1-Meta


