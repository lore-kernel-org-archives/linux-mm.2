Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95457606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOXusngN
Received: by kanga.kvack.org (Postfix)
	id 0329C6B05BD; Fri, 11 Dec 2026 20:30:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFDF66B05BF; Fri, 11 Dec 2026 20:30:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC5DC6B05BE; Fri, 11 Dec 2026 20:30:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A729A6B05BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:30:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EF9BAA0C50
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
X-FDA: 85533601440.27.22CB142
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6577380012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kOXusngN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797039039;
	b=nrUWF1AiARgsQzoVgz3unvyU0sRF4TmipgGSCisi1N+FcGhPFbh3f8OV293B0/0MDq7eFl
	zBBYmTIyyt4qeIzXr57bctXdbk32+uX4eNUxeNZT/Nx/WBKK9b5SIgyG2S4319HyRVMo7g
	Qxsr8GDhj3tt7r9uOoGdn9bQv3eaQoo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797039039;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uTOzzFFYiOD2dJ+8rdsrHxrYZQHqbw3aVB4H/NxZ2pQ=;
	b=gSsSbRCY//rzQCAv0612mU5ao3qUnvxng13aXMTWR4BfvgpzluNxjqoEh2dzCK0I1ihxu2
	m1LwUtXfp7jXtVuI0mYreTuoHiGjxY8E63/AICAwncLm8aB5B3AqQGIhXvXR1KM4u1IsJW
	NC/3tV+gZ57Q2+9Q/GBR4pUDZx0CBQw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kOXusngN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 03A6C61B1F;
	Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8B71F01566;
	Sat, 12 Dec 2026 01:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039038;
	bh=uTOzzFFYiOD2dJ+8rdsrHxrYZQHqbw3aVB4H/NxZ2pQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kOXusngNcS9slSfg6LW+IBai1sq2ory9WcQdjl4CGC7lGaTsvtdv2NzBqT+IcSXyQ
	 e83sIKP2jarE54vVHLupV9YZZzwyIIlXJH3LU/b7e6xP2NXSXq5Td0+xsWaTRXS3/n
	 aXUO080z9ZHfMo68tQSzyQMUKPRacuH2Jwi2jAq9A3TK9JiKTg4ivXxYfM/PnE6ZwU
	 sfpBvQ7mBerR7+gAihS/6AO9tzia1SRMWcxd6McdUWN9XAU2zo2WC8Wqi3klou93Cd
	 BFlx50HRkZ/0X9ww0AaRvLM+wyXCojH8Srp4fZWcDaOQfRi03TII5IU+IlktiOKdDC
	 jmGiXXLx/S/xA==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 09/13] cgroup: Check cgroup.procs write permission against the process's cgroup
Date: Fri, 11 Dec 2026 15:30:24 -1000
Message-ID: <20261212013028.2105011-10-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fbcaqrgsbjemn4so4rj3eif3qhrccgot
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6577380012
X-HE-Tag: 1797039039-871496
X-HE-Meta: U2FsdGVkX184gWgkQz+J2oRh4bP4rXfgz1L87QN+1QNrK9jVFTj2bFKD4XXOoK96cUxCV1YoY33MxnR+torGb3uYV41HNw2LBObJ6CbbBF5sIPucgLAq2d7M3erMtts+ovwrAEa8fvHTk2UaUkYccnPr4gp7uObvQ6yrEjNV/GwTlGjIFQQjU2nQAWMGfqIcD2RU6FMe/d3gQ7xFKhIcw4/SIe91PWcSHFVGrlI1oCK6OkohrBbjxhH1IEgnZWXIIy9r+BlXcXax6Cx2KAW6WVrBqdtJUUnlSyZlvx1gS12e2zsOA+sEou0n64WxB5Ok56L7UUUbxs4r/xo83cG4webhzMLDsRgdPOFzs8D9jM8TTiU5wsX1KWS5uC+kWXz1+cBv9yWnzryWFt8G6E05jFkDR9z28MuDV7It4JV09F+rr26RKrKwtCSpFzJ6e4J7om0Ob4/rBOx6zJ1yikKwD9MGB+dHyhRykb7fdce6wWmEtM+aE0FqfMztjGBd5DC9huF4urJJ8AsXUawTZjwGSikufD5qjX9yNLpF8ESHMSWM/NScNnorlni54DbTslBUsRwtOjutGeLn9XoilvXx4p9KYhpoCKdIgpaXjVESGJRrOq4xwhPuZ0vNtkRBQI0jZON5ROU0NqjMOCjMiD+fWlCjW1ore8I4t2APajqQB0Ics9PO8TsvB79uGcnZfsRknpkgMiHrp01RMNZuPvF1MnMD1wANLFWqLRcc6LeyX3msRvOLyDro8FcQKW9jd4HHZvTsytgpt9g/CTgeBy5q3KDAMADD0aWdwI3IW1DkXk4PncUiX9MZlOHMZtKkeroOhnOIqD5pX+VjDdvEf9dIajLsrOw5QyULHuvG6spScfMTA+uYo0a2mCS71S9BS/8/FRAfZM2DVgfyPGueJNCNLQo2BtybPISXXM5VbBw8nISZPN65fFvoE00Xgdh2Rsk1Jk3D64wYARzyqz6AMwj
 EWpokKoW
 Bt4UuqV2KOUHopX5ww0l4VaViHUIrCW975dSUDMVOx/E3AkllD99poo7sMMmMfMP/5W7h/5eDTKeG5zUWgpVkUvHVCiAInR2mG3wdmgcOODZc2avGh1A+7rYlOx7MmqFfqCEhX/V4AWLROqpxhixbQFHW8hFff4oL8r10Jwjql3+zRrucIJm8+g1Vfk1crVgPX+tck3WMUMwniE0zmE7Y8p7fd3kPl9xG6Yb5r5L64cA+YVKdZmAvQTFEQz468GlvK23LA8WmK66R6oz6nv29QsWd8VmqBIn9NA9hz7vm9GTHqM3xZ0FkvBvwzxr7fproYCZZuEfUC17sS8ylSOzWes4HSVk7/8rO/m8gL9jOHR4eSSQjJqs6WcpfzVj8IRZ3gk84Z07YiVFOEL27i2ii9t6f+dY6gATE/E577vJl27XkZdXshRyU1mI9xJ3IX8PrG/v+2kgPQXNglDc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A cgroup.procs write checks that the writer may migrate out of the source
cgroup, and it takes the source from the leader. For a process whose leader
was left behind exiting by an earlier migration, that is the cgroup the
process left and not the one it is being moved out of. Use the cgroup the
process belongs to. cgroup.threads writes keep checking against the task's
own cgroup.

In a threaded subtree, the process belongs to the thread root, so that is
now the source of a cgroup.procs write there and the writer needs access to
the thread root. Threads can still be moved inside a delegated part of a
threaded subtree through cgroup.threads. Document it.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 Documentation/admin-guide/cgroup-v2.rst | 5 +++++
 kernel/cgroup/cgroup.c                  | 7 +++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..0c4f50e19aed 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -395,6 +395,11 @@ all the processes are considered to be in the threaded domain cgroup.
 processes in the subtree and is not readable in the subtree proper.
 However, "cgroup.procs" can be written to from anywhere in the subtree
 to migrate all threads of the matching process to the cgroup.
+As the process is in the threaded domain cgroup, that is the source
+cgroup of the migration no matter where its threads are in the subtree,
+and the writer needs write access to "cgroup.procs" of the threaded
+domain cgroup. Threads can be moved inside a delegated part of a
+threaded subtree through "cgroup.threads".
 
 Only threaded controllers can be enabled in a threaded subtree.  When
 a threaded controller is enabled inside a threaded subtree, it only
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 5e9bbde6c093..b17fd0dd13dd 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5953,9 +5953,12 @@ static ssize_t __cgroup_procs_write(struct kernfs_open_file *of, char *buf,
 	if (ret)
 		goto out_unlock;
 
-	/* find the source cgroup */
+	/* find the source cgroup, which is the process's for cgroup.procs */
 	spin_lock_irq(&css_set_lock);
-	src_cgrp = task_cgroup_from_root(task, &cgrp_dfl_root);
+	if (threadgroup)
+		src_cgrp = signal_css_set(task->signal)->dfl_cgrp;
+	else
+		src_cgrp = task_cgroup_from_root(task, &cgrp_dfl_root);
 	spin_unlock_irq(&css_set_lock);
 
 	/*
-- 
2.56.1


