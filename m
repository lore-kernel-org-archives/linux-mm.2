Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE792606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 02:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=feYNVKXC
Received: by kanga.kvack.org (Postfix)
	id 729E46B05B6; Sat, 19 Dec 2026 21:03:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B3E76B05B7; Sat, 19 Dec 2026 21:03:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C9636B05B9; Sat, 19 Dec 2026 21:03:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2FF5C6B05B6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 21:03:05 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9922CC1005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:04 +0000 (UTC)
X-FDA: 85562713488.10.FA212CB
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	by imf07.hostedemail.com (Postfix) with ESMTP id 8A5084000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 02:03:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=feYNVKXC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797732182;
	b=G1u6Gv4QLE+xobHTexr3j4ZyTqOf5K54qqcyMUcVUeMf87b3Ow8QDzdzF478qdSv3Wvbq6
	GxEtkDvZ1qb8PkIwLMxaPx3wQ+f0foE58HeNcC8+fjZeDyNgdTyXRrJ2ObR2KDk/+JP1br
	QtuEtjLAaFp+usRL7FIuuTAkT2rUOs0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797732182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oCOMiZC7hPS2ZnBkNI0acsKE43EEVRMKNfjAV9oGgI4=;
	b=Kxb9dqkL8CQHdnVh6M3Ej50IhbgU79ydFo8hH0A9drHexHNKlt8pCDpmcfeCduHIcrb486
	gjzKVdC4WRgfmgKmOko7MgoVY1DVaUVxaA5ocHUPHB7c0Z0rcu/vZUgUcdt1+T0oiMURNG
	2uxpOiVWrxvsxaquNv71d12MVguAOwI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=feYNVKXC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3JucCelhbjA/ItKVrZP7iiuTNl7XAEUWBOYo8VlRKds=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732181; v=1; x=1798336981;
 b=feYNVKXCtWxcLpnN/UuGLDMpG7CZ02QuvN10tjgXPIQATFo5iRvsn2eLbFsHso+8X6YxoUhJ
 5dsxSCXQqym+MpTiqO6diPnZKbBQv+orOYXaASF58lqILN/RRo9GiOhLpLJ9uZ+XhkIuJtjnWgf
 w+U0SNrDQZfxT6s/v+/xkQXk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3cb835b2e510cea6;
	Sun, 20 Dec 2026 02:03:00 +0000
X-Mizu-Trace-ID: 3cb835b2e510cea6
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
	stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 2/8] cgroup: refuse cgroup.kill in invalid domain cgroups
Date: Sat, 19 Dec 2026 18:02:34 -0800
Message-ID: <20261220020240.1706607-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8A5084000E
X-Stat-Signature: r4dnnrfuxyoik47n9y176ttnc8rotbow
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797732182-745908
X-HE-Meta: U2FsdGVkX18YZftB/pddkHL5sYgYkCIuQzrI002suPzkgYwStOTfCFROV6muIrn5cvZlFaC6XOZk1FWZ/FUz7WPMrjpl45wSQeeoLqRFeZhW1wtGklqCH/Orslyft7l5Yj2i969UVk0ssFUkl2NwbCCfxv6SZcr++Yz4kyX464nSeUBzfVJj48DxYYG1Wm3YeBBzsPDXfiFCSak+rv20czhhabpnzJcXJlI42I+7OgyCRX/0wvDeEIonbsjqJp/zr9JJLH5acieUxppvKoHy5+FzPhBqORaJzw7qVZ+gecO4nlAR7g5Sjo+G1eWmEQqdsyexUZxWVsmzft4VBoDoza5W+3GQMw6Zk22cX68fojRlqGAWHLeAXkNxRyhjTdDMrhlAjrpbeeMcdj3oaQ/ROLeXEL5+gp1KQHyINMogrhr/g0IerINKPAM/IF1/0izB98zCIuCc/wXEKDnyVQccducNxEq0iVP7pcN8Znzf5Ny+2KiKjUP/WPX/sLQo1gs12FFg7J9nVAkuo1rWDA9Y3+vkWOU6elXAFisAVcS5WmOgchKed5vQ5PwiZW3qd4DVCSUCg/m1quqB2UWrloCnZzgQE0l03ZIScyZnnyWAbm412PUioShtNozzCvwadzHalMeNzMGmlHp1qNWEBpi0L4Gqcb+Cmvkqcu7rMTq8potSmIiTxVatQoaQYp3yPD61bGW9vi6FB1Jdqy0UmwSD5E7O3dLgWQvjoTTfWhdRFi2PdN9iGukQs9901N6vAF2QHOuExxrrX9XkEDFfh0Vp7ajomet40glr+HcABI6RPrLTfAmUcQmq4akjHFT7E2Xt4ebM50SHRvCPOPGnISEH+fB1RC+YETjAFZK8+jdZbdHzSZ5ILb0VXicP8+PsA8M55jBfpTQC8AlAzhedifXWaglENy1zTf/JvTjM4rIOukDFqa8nTWAnEss6udc8AFti6JDm2nrtNeZjVdFOuOq
 /LSomz6/
 XiMSs1hgBmyp9CNkM62CeF/Rmr688mgFzLUK428hoBKR0QcsL+XKTCc6QH2E0X5Sncz1dKmd0QVbsLYFGmG+FGEF8VHPIWNI8ldxzPqhP9QB4rYrkXIMpkX1Rq8BgF+Y41AVXnIibkDjd4+H4yivNQEer3AP41G8dIg+okyyVxIVRnF+wVIDX2wO0FRBN9M6pOTK5tV0zoT2Kn1nuJMYsJ9z9VVv8+BmYcswWw6gUVazksuFLfIKs+SiuqLvGGHkz1n52Jxqp+6kxEdlOYRkkRVHzSb3tBq57aBOvkfzkUo0159zEuySYHTBz1asTbrRYQL+RqL/YdgAlrClBlKwwRQ/Q/jqTDwSgeTnwNxzqf8nezv3BPCa8fozkwOTUWPW2cDhKMShu1a9zowHyy1gihvX1ubko+f3soNcNWWcBpMCrl6MmGYqGhphm/YFdQnbrR7VuDGMor6RSzv+lSZItRTu/yWEz5lpAiirj2mwBWsQXNrmtgWW38oRibQ==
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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
index a5b2e418663b..3a5a7b8c4631 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4571,10 +4571,12 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 
 	/*
 	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.
+	 * is taken down. Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes. The subtree of a threaded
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


