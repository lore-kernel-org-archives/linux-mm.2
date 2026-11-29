Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 308D0606A683
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=amwkxjR6
Received: by kanga.kvack.org (Postfix)
	id 1658C6B05DE; Sun, 29 Nov 2026 13:36:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 116F26B05DF; Sun, 29 Nov 2026 13:36:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02C276B05E0; Sun, 29 Nov 2026 13:36:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D677E6B05DE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:36:01 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 714EC1408BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:36:01 +0000 (UTC)
X-FDA: 85489010922.01.3A001DA
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8B14B4000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:35:59 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=amwkxjR6;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977359;
	b=CQXkv7isEjN4KUYVTzPzGWx8/3tSFyucOnI1AP4xLLa+mrs+uzeFJEx8GpMvOfnp1+trdW
	anfc3/NaE4OxLG7ismTlTHyrnE2y66Ix9hIMcD08XlgFaP6UGw/fzQABl59084cVpncYYd
	4QNu6DC1vA6muSR75P0vMsZwo+nfYO4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977359;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oRpgu0OAlPd9WKCVhxdNzRja5vdk3DOgt8hyzwypjQs=;
	b=bXdTyd2BkBy15MsGp3p8C9GY7x6/GOdtIbguLd3zN+HOloF1+jxPucPJW8nGudv+npL69x
	VB/nB+Oewqv3FF+iZx1rOn0veluMK10Y5S1E4ugVaeDF9k84YYQeasT/4zZc5NybcNpzuV
	G+lho63Ot1JLQI5+jivcO9bDbajw3Ms=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=amwkxjR6;
	spf=pass (imf12.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TsoQr9smTVjVgi2DC3FKp5HxfLzQ7wF/XfnEK4OcXWY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977358; v=1; x=1796582158;
 b=amwkxjR68rxAOSBC15152wVGejHbe63TvhwaEYSMg3RSZqiQR9DaNF4QHBo+w+9f8XLHa8sZ
 U5X01efi4ohdHaneFsVJ1qTkwctoZb5rBJLJy7yITfpIj1wmoqiOsyGhCaRzRuJsrSvvWwdXg/S
 EK9JJ0N76fpDZjtaQqTFc7A4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9717562910eb023a;
	Sun, 29 Nov 2026 18:35:58 +0000
X-Mizu-Trace-ID: 9717562910eb023a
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
Subject: [PATCH 4/9] cgroup/freezer: test the freeze trap bit under siglock
Date: Sun, 29 Nov 2026 10:35:19 -0800
Message-ID: <20261129183524.1052436-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8B14B4000B
X-Stat-Signature: j9c1bqrutkahmyoy7epk616tcfsc1cb5
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795977359-387391
X-HE-Meta: U2FsdGVkX1/uEYjkSthwFztE0Zk8SC4GhUMZldVzqqFcoQuok1okVI/cOg44s4jPzNx2dGusaRaHt5JksFZr32folsxvHx5nqBwnQ3t4jFhBDORLxsghqOSLC8DXJQrf9lCJmEqDK5L7LPtlD1T3+SKK/2lK3JG0TRfN4Yhe8qLiJrQ5dmfDQn0coDkS5iGWdnyNyDSe/jfqJAyZwocke40A+/K3gSmUtMxz+9BPKJ/K5fKLy8Bb8SaiTQgLlkxL1SHmn9xUSBehCTpys99LYfvKzdj8Jv+mlvI7Ikc5nba/GjxsN53xNxXC7YmncPBlBfEiQI8PsfEwyxqyKxNKVU3NhIOrPELcci5Zdeg4wfA5HkDuPDAuUujWUXzLqDFv2FPiLj+xQ9xhNGibTOSqlMef8/ymTYg0eT/xsNmXsSHM7VrTl3yc1Ap9UlmdxNLPZffyR3uW+wv464xMUwHvctIPnqKlsAEYAFr4zchRZtmXvWl+8f35TU6TGTaMtj7b1CE6vtFXanHKu5uPnQBX9lcqp9JQAnt8U1VBVrE37apcUuTjGYbxHw9TfX3nHirRJjNuWv5Uk2sFzIZMY9humN/zTtcZI8mrP2666KIy+mliNXrliOTF0j6yc2l961igycYaHvmiNRPY4qB37fCWdLeJIJlAV8pmdmBw2tnkuEluMC2OJEo6c5preJdzGx1w1r/TssQFPLzTKTemb71rCNEdj9wOPUBCKsllbvU5PG0rktNdZM9RNZVg77BIuO6BdX90JDmxoGzn1b/Sq2FIJ3s5lkDmXKQHDnJaH5SzNqCIBk9ZA7d5nAsYnecZNcvNITa23vxZwtr+916ldcVenXjqnGb9LU4hYdLnJX4MbU8fe0kjEZiyrHRDErmH0FLLMnZMHbOIQpUVj6HbQir5X6HcnNZGRhyDNbv3f9RzTTKbwuuV7twclFqlrxfWORBFu46hZZoJJrkrNmiPF+T
 pN1/kfW7
 mF024KLbJVeS9m8pQ4eI5O2d8q3M1dlDZ523SsX9UK6ulZXgen2iXriXr1/WiFmu9TMycPjaDd+NMMBEKm07tfYWrwj6+NcQDm/cQgHPaxljTCSvPqQqMN0hPoKRo7Q1Bonw46OX8xLrofiYutLuNCeir5SXqE82rTGuzULJEN5MsrBM7hz4SLgaVP1H+ELfd6ctOg1EhwiGpvpDDwEyQE14SrWvPl/1PU0p1nB9q8JrpV8dEn1Mz0RGpy0Q86SIJuGYEVE9ioD8xk//vLUPntTVjTF6CExz04mliP8KBQL04+A0Ws2weGzCVC+QXYCz4rx6+fitLGei39i2U30nbQsJQQCjXJeHm9xJMmOmCY+RaOcgsQOHSRSOyz0aaU9Rc0JOrD5/lQNZVgLasSufcGHbvP7fGIhE5pvJJl4wMMf3WtUQ4RaFMHF3rhFmIr+h8weqm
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


