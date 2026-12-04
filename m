Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16FF0606A6A8
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pElNsIx5
Received: by kanga.kvack.org (Postfix)
	id 507E46B05B8; Fri,  4 Dec 2026 13:41:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DFFD6B05B9; Fri,  4 Dec 2026 13:41:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41C176B05BA; Fri,  4 Dec 2026 13:41:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 16E846B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:41:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8EAFFA0580
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:12 +0000 (UTC)
X-FDA: 85507167984.18.486E7C8
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	by imf06.hostedemail.com (Postfix) with ESMTP id A1E8A18000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:41:10 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pElNsIx5;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796409670;
	b=SSYblAvCS2bXJW8YaxfQ7ONo46qptd/geOOvT4hS4rTQQEG2SiS7oD9xmaeouwfUnX3Ut1
	ebZbQbWvuduTS/vzXfJd2Rh/KKJn17P9BSI1K8tEEOT3yK9EqKD4y7zK3T4n0F+AZJGiYI
	pDgYJqFeeH3d3mC/p4M2tMZQ+x11AgM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRpgu0OAlPd9WKCVhxdNzRja5vdk3DOgt8hyzwypjQs=;
	b=xpNfg1lLWlk+tQogXevoNYs611Ik5FUb2kWRU6QjbtJZupRtF3ncZNp7UhyFJr8znE3PjQ
	kQR8zWx0m4wteQJy9k2wlk6G03goqhpfdde88tmzOe1NPn1DeKtkTGli/dhuXrzQdVD1iP
	0LSrp7Cq3k6zeRfATGY5r8gPnkUbL64=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=pElNsIx5;
	spf=pass (imf06.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.36 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TsoQr9smTVjVgi2DC3FKp5HxfLzQ7wF/XfnEK4OcXWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796409669; v=1; x=1797014469;
 b=pElNsIx5xMkn6iYfwgJLy04ZqN/0ZmuQIAjk8ubvT9EurO9c97qecQpY3CqyAk5cr/2dBPJL
 SZARQ533BKGRVuRe7qgx1pUFYNa3onSMrVXMQUeeGqXXtp7B8zn81ZzMGwZoGe2DDmbfzRZkkdw
 w2DE8NSqDXa/51Q89T7YzZ2s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3b10adad407ca4f7;
	Fri, 04 Dec 2026 18:41:08 +0000
X-Mizu-Trace-ID: 3b10adad407ca4f7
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
Subject: [PATCH v3 06/12] cgroup/freezer: test the freeze trap bit under siglock
Date: Fri,  4 Dec 2026 10:40:35 -0800
Message-ID: <20261204184041.1489976-7-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204184041.1489976-1-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A1E8A18000F
X-Stat-Signature: wug5kfm9fmu8pjns7rdzz9r9xtniudta
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796409670-155109
X-HE-Meta: U2FsdGVkX1/lbzv3OyrNnjRDcGFJ8BYDE7gnJjHcgA4mWDiE49fBAuw+f726wFYj5xvFYfU+AfqsGJJIKiJTN/pXOTlgrYQGVnDAt3t7nKFal4hwpmVwDWLpkRl2GmDDdyK+txAWJt0MuXz+tvnFXWdhx0/zHzFrZtQEjp7eEj3OXjnLp0tkhud3MyUo36og7E2lew2ia7eb96UjoZHKYsdFPnAEaBPx65JvMxzN57/zoKl/s+jxXO9AE3vk3gT5k5rj1zIRwMOyYgAmSdsTcLr26PhuRkwI1gh4FG3Z6E7JFXJWZtL8DjvMbWaaMPaKvdyY0JleVxQJEt8cNob33iTJqvYPRE/9wC54QY3FE4sfRgN7fzl4YEeltjY4rtcN/U6cd+SHdGYtWuN9to36gOvttKc8bTdnwRRDG7LzZGXvUJ8tTxJuzNoR9EZgGvW9FucIVKV0j66K7ji0wEgFIP4Upz2ZKbdsm0GvXgEqVprd8G+EY8DB+/a4nAmQpfdTJHwpQlzsHK8xOJ9ibvB/88YBvr2nbl8Hf6rLmFHXiWihWOhOcsrlDLJhqwspXZ/7m29CxOwx7o1BXL4VWDEC4ySHqfjzdQA1T2U+GBEysWtN1LqhQd9qTrbeKZRCeNJOBq31NwcWqqLSUTKiCKrr5EadEj1yPWAWWwzCSR+gXwx+VciNaC5lzHoY9XT2VLXIXhe0Q/QyKzU8LOTFKsmBRxRnyGmdpeypoNWPTv1wWFcGATWnBDwIRVZiB9M7pLQIl12WpXf6h7NB7wM+KCSKpppcjJReE7FaebcmseteOfuTigQJG1m0jEMQUhBZNYtw3QM20DkiSRiXDXE/wjitsOKAiAP4B2xDDpbwoDt6kuBwTmXLhxzdYhQURN5jUJPm+fh2m0+DaHuRN/v3HBKc2fq1h/kyQ7VWr1+F3w+mqXjSih5UqceAilUF/Nbev6gktr5tFQRyVz5K7JcFO6X
 D1NpaJBT
 y3RgnOTj4p49hLuKpZdoZpw3dsJPEFBjGKnh67zI38OKpoJFvrXRH7jG4ux98R4oO5497CnMcsE7I/PLwZdWQdtxQ61Y/AjhLm8LAuuWHNUhrTsmFntyqAEQ6u/Lu+VwU6dNzIoVcjztEodeWkZeJf6753HbKcdb0C6twnuzez6Me+9Dip+InuxjqAgu9ouuK097YxmZs7JSKcTMWgtlm/nJ6vBFFTw+ZgkVr1Z1nxifGEXnIzSdvUWt/SuUPJNiK4gl58kVedU7eIp/6uIuP58FlYV5eJV+0ktthGxrYB6D9/ox88eNfIowOGU3O+JeuOYxMnww5ZaBlFlG+YjkgHFaUU9EsBxRQ9ObNyRdyShX7TV5gRuhvHB+aeuf6XI0t1l2UKVLDNNELPvlB94+OIZ/k0u//xG194lJt3+jdTvtxcYC8bSQBK8qHKI97VygHrIBP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a task leaves the frozen state while its cgroup is still freezing,
for example a vfork parent, cgroup_leave_frozen() sets JOBCTL_TRAP_FREEZE
and TIF_SIGPENDING so that the task traps again. It tests
JOBCTL_TRAP_FREEZE without siglock.

cgroup_freeze_task() sets that bit and then TIF_SIGPENDING, both under
siglock. If the task sees only the first store, it can return to user
space while it is counted as frozen, until the wakeup kick arrives. Take
siglock before the test. The window is a few instructions wide, and this
was not reproduced.

Fixes: cb2c4cd87874 ("cgroup: prevent spurious transition into non-frozen state")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 kernel/cgroup/freezer.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index a85f8897ffa2..b905df5e416b 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -127,10 +127,17 @@ void cgroup_leave_frozen(bool always_leave)
 		cgroup_update_frozen(cgrp);
 		WARN_ON_ONCE(!current->frozen);
 		current->frozen = false;
-	} else if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+	} else {
+		/*
+		 * Test the trap bit under siglock: cgroup_freeze_task() sets it
+		 * before signal_wake_up() sets TIF_SIGPENDING, and a vfork
+		 * parent returns to user space right after this.
+		 */
 		spin_lock(&current->sighand->siglock);
-		current->jobctl |= JOBCTL_TRAP_FREEZE;
-		set_thread_flag(TIF_SIGPENDING);
+		if (!(current->jobctl & JOBCTL_TRAP_FREEZE)) {
+			current->jobctl |= JOBCTL_TRAP_FREEZE;
+			set_thread_flag(TIF_SIGPENDING);
+		}
 		spin_unlock(&current->sighand->siglock);
 	}
 	spin_unlock_irq(&css_set_lock);
-- 
2.53.1-Meta


