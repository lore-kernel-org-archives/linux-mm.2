Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3869D606A685
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hh5eXM4W
Received: by kanga.kvack.org (Postfix)
	id 016796B05C8; Mon, 30 Nov 2026 12:35:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F307B6B05C9; Mon, 30 Nov 2026 12:35:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF86E6B05CA; Mon, 30 Nov 2026 12:35:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B45216B05C8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:35:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3118BC0AAC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:19 +0000 (UTC)
X-FDA: 85492486758.14.83CDEF4
Received: from mta1.migadu.com (out-158.mta1.migadu.com [95.215.58.158])
	by imf03.hostedemail.com (Postfix) with ESMTP id 218332000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:35:16 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hh5eXM4W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796060117;
	b=zG4Vgil6HhERSD8KjktkJjdhh7nqPccoUKcYWS6qFr96wKzOLrQ+WD0T759r+kKuOrAM9p
	QPsg7E5CBNi+Dti8QkaU44DuyDybRDJKfpIxtBo8KllGGxn43qDk8knXxxmc6T/L0HwpCF
	9ucHWwFzsxXgO1PewDX9KuySLvXoEJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796060117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRpgu0OAlPd9WKCVhxdNzRja5vdk3DOgt8hyzwypjQs=;
	b=ihFzgGznKGKVqIbuRzGSyh4xAAs5rxolQbHxp4NSW/Z8BRc/KyzuPiktRXfC3j6mZulOCf
	38Fi/m8o87r6+sQ0Uf4bHlzEhus+Qp/GUaG+5IyzbkCpDVFXOHfSPJ+KPX95xcNGyl9nEX
	fWzzGpluz1HT2qfac9es8iTGQVNyhT4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hh5eXM4W;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.158 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TsoQr9smTVjVgi2DC3FKp5HxfLzQ7wF/XfnEK4OcXWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060115; v=1; x=1796664915;
 b=hh5eXM4Wntm1LGxOZHNzABcwcHpndmG1Q2jaq3HKKU9rTIjlW9sXig2Hfe1x6BOxuAFv/+x2
 e9+wfe3BooaKDTcZknP4AqD4yIdobuMTkm9nGO4Dlp21Ol/3SdPYF3QG3Ula7tYCn2tz3ki4aIw
 dyVDBkEXL9qZtTLmhh3tnMyo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d9aa66a63954938a;
	Mon, 30 Nov 2026 17:35:13 +0000
X-Mizu-Trace-ID: d9aa66a63954938a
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
Subject: [PATCH v2 05/11] cgroup/freezer: test the freeze trap bit under siglock
Date: Mon, 30 Nov 2026 09:34:19 -0800
Message-ID: <20261130173425.4117363-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 218332000B
X-Stat-Signature: r5mfkhnohdq34nu33ytfpweotewgkd99
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796060116-13302
X-HE-Meta: U2FsdGVkX1+Y5f6dtuaAKUG85WekVFuunw6/aeX02lf4F54ajyts6JyzWE+ZYm9ftMdibpYGOl9fPWJZvNsVMv+9KYkmEBNtkcrial2b3b0FQMPU7PnLNOjV9RRTxzPMdswqz6Od1nx6Jlwrt4T+8pNWMUOveivK7uOEbiVXtTKEXs+uzXY0pcyQcIYXHtbDk3PVqiQJXg9kfOijXPCQPiQB8yN/wr13+A5GPoshgcP7hY6btQkN/B/bxF6KnIplG16RNSSwq9UBHIMa3EWLxRG+ltBZk9TtLkXZFEOXs1FzufZ5jJUgvTLCSq6H4C5QDJTcXeg5E2dTmNtPw4vwQcIpIX/Ps8Oqa3zwbcxZWYEo6lZ/Ctlwnw01xKRpQ5hHhjS8+jtAvNrhP5kfk4Oi4a0Hq+EW95lOCfIq3Y8+1CRyVhlGLEi1sjwX04Qt0al34N+9mMWhd3rQyJuswKxS3cBxeEGvndg/40j/1Pl5Kzn4eCXm0v/IZOxQEmeTFdGPnr8JbpYcmWjLcDjOq9lJVI3UakQ6hz0l3AStza1WugieydKx4ghV/0jPjDPWEFPj2kgIosipyeKqMXVDu4rywxyHBmIzM3RcVrgACi4DmUxGlfYkX+FtAW9JpO4xxmwzO/jctQ2EFFUnLv6fo5D8EkTFG5rjl85NwM0StGhvlPTlLcFK/ZaCjXn1YmB1v9kQfonHzXPSOt0De2VU/dFSt3BzHwDzhjCEBXdV1rPsYyvt2eLwCni7QQrHpkYRz/APNdkGx6G0hGeHTRpJ9Ie/X89g0dGLLsj8h4cjJXzDcVJnyUINR4a65FXqmBZjD6AvJ0LdTUwAu6r3LGmiSy+ShsELoPydpA+p9hOZaNWVwA5D4SYDvZbpgSXus/+dNUrv+hr6ANgXAHHSpRVrCzrIUPVsJqW10mYkd4Kl3Kyswh/VB5NU3yNIC86/oMVBTVKWlWp4t9qB+EPL29Xr5z1
 oJPa5iKG
 EupZe47C7szjBBHXdfRjpzVjf2QOUW8sVhyFt6bJhl795te8EGholYOY1XpM/3ZVZFVlzeCoowdnfyOXOXxzP+F03V57Q9Pe7+AuFsL3A5rXXKLbV04mo0I6bT8E/dHL2bykpQCQGnUu0uj2VWdkIsvpJxrR3KPx9KknApYfQNZ22ovu4RZCVh0I0IjxxmBTDJT9Zgn5RajB3S/aWKC3OkmIRwzEBfZvYdSShl5jndi/MkJqj0XX/XytJdh0sHBo6ml9lf6/PcXQ2ZxRuJMmwfwiPG4Yw2JsnASCntzjOIPRp0QdUSGdRBvHdpZqU7XoQKVSIxsztHxwIuxP1iXECIaHC2+CRkLpKQrjovT51K7y6JzRUhCMVyRo6A7Zpqhe94l+ffYzormsBDqfz09HL0Wqfg60OO95JHbj0wFWr7fauX41DMejcqlaQMXmzAY12AFRC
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


