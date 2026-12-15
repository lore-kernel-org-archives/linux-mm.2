Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0F05606A68C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/zdxuoX
Received: by kanga.kvack.org (Postfix)
	id 10F0B6B05BC; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09C776B05BD; Tue, 15 Dec 2026 15:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEFF86B05BE; Tue, 15 Dec 2026 15:53:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B7EEB6B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:53:55 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A486E160E44
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:54 +0000 (UTC)
X-FDA: 85547419188.13.8A9EF67
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 182C916000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y/zdxuoX";
	spf=pass (imf08.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368033;
	b=jxk15p84pXPOp6WsLrSSCiZlqJT3r0m8iXkbmeQSGb0XMEiSnRkWws4pR2bVxHIa0YbcWa
	m2aS261ZAwMTgPiZyYq49usrnW6Eh1q8OpxQqnqs1yrt+jNfit7gtiXS7qQkPaXQsKb8hE
	WKKEeo+QL90Xt2lZcSoeN+EdwV9DImY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368033;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gH6UsmHIL1onBLz7oc3UYw+O5QfXFow6u+ZKe95R6Ww=;
	b=zSpeOw5XELDdnPYrjfyDvCTyz7m4es8WHjeaJAGVBR1ovaggBVO32myKz/+JMnUgrM2jpf
	HD8ngXnIxaW0lOaH9/CGqPfMtNBNoFssWLsJtlfSE5uN9u5uAeXMydAhjSxVwMOyOIlf0X
	8thE4RdJZoNPrTquRqxjXZqpB8lW/qc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Y/zdxuoX";
	spf=pass (imf08.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7425623E6;
	Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F3B1F01574;
	Tue, 15 Dec 2026 20:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368032;
	bh=gH6UsmHIL1onBLz7oc3UYw+O5QfXFow6u+ZKe95R6Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y/zdxuoXQ/B7SbmMgAq4vwGZZZDaC7IRIf2MweJfOt2ERXBSz/BymU3hDdRrWpMzS
	 jxMY06Isu3I0aNTsPS8XKtDAZ2XW2CPIjoH3gwZqhlm+lUKAO6a4zt3mINJvTQl8dm
	 zx7/bypZ7fA5SMyF4wzPnq4bgWy5o/Ij9DaiNtndVlz3YkDXAZ4Tg2wrwIApD+b2n/
	 BtRaKK57srCwBDlhBDVB2AW/rek9g2XvFQRka4iHl6EL2VBD//CBPeTl8g1TR6zrZz
	 7BV429CMElDhXRzQ2xdiZl8l63E2kuHhYuckdSCNCA74FlDzVMF6ilKJtZZ+gQsaic
	 xOheqYOqXTCVQ==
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
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 09/13] cgroup: Check cgroup.procs write permission against the process's cgroup
Date: Tue, 15 Dec 2026 10:53:38 -1000
Message-ID: <20261215205342.1042564-10-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 182C916000E
X-Stat-Signature: ukaidfmj68jibb6cge591jxpogbfd1ww
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797368032-543120
X-HE-Meta: U2FsdGVkX1+PfiiKIAdrieJFuLdb/gsz5P15Meraoa8dOL2Y8GF5wlQZ6lA+iwSam6K0hNUyQYOs4ayQJOGCSBJxPfBhf0aHKigyQvOlZobFg2rGhOeNnffD6ynoa1JrteFxNcQl/3NuVLavuUxr4TCsQXPVDn39zuA3kIZnuUk+LHgV/xSqKHbPM6lzglzKlRwUHnvq2ZSDdmUGoYlBN2xpCfhbnzsDZTsZp2pHW7onaRJwqLm+u1SBTf7l8owag7NoLOfRtS53jcsGInD5H1c+Ll8GyHoSEUdJjNZEjT1/FvDUTWe6TYGszX9lXUBRyE7d9zLePUC6rh4tfIQ09tWW22pbAUCqDZcRH6ai1bRAH5i6FvFDNbaLoS7pBoFsdhhSIs8hOxpBadKMwPm2JozFJ/Boni6lr5iWP6lgS9X+xohubM2nzJduAEBUXRM1ITWmkXpknyzZulhfWcY7lbNeBQOANwC3g0tTa5BYnDNwX5Q9xKjx0DKfeWIAr+bxPBt+riCDEdvnmxvgq3L4wO6VbSBd9buV0N5xgXqMJGI04brhblsfsDuYyvr+h30tXR8BZlVDHEm/nLSgDAMQMuMfLHvcRy3Wbz6jroyr6HiiOnqikzngAdMPIlkFA4L4Yct1vFvb86w0LsYxnt8/D7UW+csfCnyzf9EDyHzUBmZNNP4AauZQ3cSYuvhSzVGuF0svGUgrrlKCv3FAtr6cHBrq5aqbQgIdgnVdp+SBBFVCWUt3QS1j/Obvd3EIGK7fGTOmsp0IbFCDD3141pM1yxu1piDNU549Pr8Ryzz6jeT8/YdffJnnZF91F1lI7kCFmO3ZPuUZZhUc2OwSHe0soIJYvs8YVIDlLCkk7A1mtsX/6YmKTDpmugJG8lpzHleDgWkfMB6sc7JmRZQriFpFThrQWOrK0u1/wy0KIW3PCfKc8aGHTm/M0qDkal1Jkw2Ue4NTYhQjfql2BjPwIT/
 3oVjpT9N
 NLfvp6ACaAAp0oSNK4TEt7l1kqwzYJIOiPFdBcwrASZbUPHJUsVvVgH9k24YinZcwRBS/Z1pwMKtigQ6Lt6vLeSj83SKoE+gd7Pe6/qlneTbwTs4e+jRdY9tbgi6HjBqfZkkQ1++0euMckx4YnpZ1txUozNEz/wHE9XITc1u1fh2HuP27EPE8mPXLPnPw3ZaH+q9DmzN2EPsNUT03k4lTggiVLtATsrmxIMSzET3WX+8WRFEgF+pWQuhDwNwJ7jmNn6HJjqzU1B3oa1xxlVhGbbA5cHlWWjmNYUP6SNVQCHSuN6Gp/mV2KCufg/0FvEtmSv95NMsvrDTsPqyZ8XckQWkdN78NR6lLGBl4v/kg1LPdhJYdbq/+4P2l9AX4WYhtzugcfJWIKbJDh0ftnnYfIStzc4xUBqwro1jdkEGoMPrviGgG8lpRsTCmUsjMJWfi5N1go8X1K5vetm4NlLA846hQVf/HAlWwXCWW/Bgo9fcOV2c=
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
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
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


