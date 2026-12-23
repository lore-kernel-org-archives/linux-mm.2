Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E6A606A336
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YR6lsCtU
Received: by kanga.kvack.org (Postfix)
	id DF8DD6B05B0; Wed, 23 Dec 2026 08:19:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA1D36B05B2; Wed, 23 Dec 2026 08:19:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB7CB6B05B3; Wed, 23 Dec 2026 08:19:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C2106B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:19:09 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D47C1A924C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:08 +0000 (UTC)
X-FDA: 85575303576.01.6EAF374
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf26.hostedemail.com (Postfix) with ESMTP id 90743140018
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:05 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=YR6lsCtU;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf26.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798031947;
	b=sxc5AJHGK2Ud5PHPUzQsh2TYrhuyT5GxEmX/KZGR4g+0xAsEl90eJZuBm6u88Patz14fRS
	XbrsVhnYZh8laRP+oBoLdilUGFzfWgItFL/8/cjgZAbcpCgtuUANUgTBf3S3EIZ/sqItC7
	Z5DygxrtW9EysJWcTcGNGp77yCLLLPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798031947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tqlbCcgY4OU0kaWQ+Uzm6DEfjI73eCq45c6PA2OSKbw=;
	b=XBcKt/8H9m2UISd+oZfcSqb8NkEuC1GB87ZEYL3TBr33Z0Wu8aHZrbNCqr1Qv/3CCU0C4K
	DbDJQOxHGex3Tw2PaIRUYk/3824+BsSF37xyE4uKrSXFezunu4cW5sNero47J6ZPVMF7id
	9SVSn8KfTfzRqWBBxaOZ24gT3MsBeW0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b=YR6lsCtU;
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf26.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tqlbCcgY4OU0kaWQ+Uzm6DEfjI73eCq45c6PA2OSKbw=;
  b=YR6lsCtU9JzNvOclv5thoedeBiFIKCw4Zzg5uIv9KWjHVgfYRz/rjppb
   22zlDCTkXb4SsARS4NdHOYY2vVeHb0qzgnq8Isrn3cj8kvwCG1+Fd/hos
   JmmX4IjvXOc8vDsGXAlvagfySCrpPGdSYiM4mrwk5Dldixg6Z8JAXi8ci
   8=;
X-CSE-ConnectionGUID: 3YrPHmivS2qNEjxgIIXALg==
X-CSE-MsgGUID: jfnzCVp4QRuskmCNliZBXw==
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753714"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:19:05 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Frederic Weisbecker <frederic@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Date: Wed, 23 Dec 2026 14:18:30 +0100
Message-Id: <20261223131830.478701-2-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: crqryrzuitcxag1q8n7ekmtz8yapsp3n
X-Rspamd-Queue-Id: 90743140018
X-HE-Tag: 1798031945-971066
X-HE-Meta: U2FsdGVkX1+wUyPKV6T5NFzCQeqHo6GSYmv0hUON7tB8Le50k7+Pkc/Zahp5mL3VPdvHzWcJyquSNIZRUn1IhmK+IJQGNmU4q7jVm6zzivmDYtxFGAT/xXsezCD7gBGDxnbEB0QCmP1UDyIya3kWr32GBAhLSBUWtBPWFPUjfu7khcMpt4ZwaLIpCEfM6DFA4yGh/PD0ylVK7MNgdSZNkB22QizXVHJkLw+rXlyEYOsOUH2eG9pmKoTaK45QQXV/wCwZngjSQ56WL7Bnfa1/P9pyM7YKPNejxotYBxUcTLL/eE4yWYNb+bSc0/T7NXA+hbbOKSxuKnyIk4NMUiVZunfY2pa3q1ygfKPNtQMif0FZbRhA24PzQt1J5OcSYuxXQVzntmZfJk/ajl2ipZbB7fX6KWgh8ILajwFIwAaNin8IN/Vbt/XT45/KY8Ogb1UYWNcS7imeZnEEk1rvjtcUeeGrN74F4sMIMeYTs9iF877JBpk9Qx4BN8igohDF95RuFhzpegHzfWfyDM1JUfH+KOqxGb/10vdqJi/zG1VORLH0sNIisNmpVOC9a0FupnVXCUneyGlNUa4hJ+P3PTK4dgxM+OtmyGpkK0XPUxbdpBKcahD7vTpkk8uN8q0N6qS0yIqNAJbokd/pJKZugOMDbJ4QFahU2WiYb2rxrQjOo3lEbU22Jchi/pjyXBVcbOzHS8tK8hUWjjbrB5h/qoVkA4q2EmB+dUlkZJgbFiJg3zDXVETVOHtJP2eIAlpLhVAH+/XSh2o3e1DFeMudq9lPDzic+Rdp5/1lXOOw6uyJicULZ11M8jvAWaAKeCllpP0vI6zUefWCR724cAlCr6/D94U2nMuu0bwpPvyqceqwg0hrhKQM+DYV3sWjka6EfEGM8pBCqZu2Xfv62HAVZK4QNrIfybrm1eAaczssE9Su6UUIsLSVluLpMHjZL8V1zWeiz3EBmcQPP+E7npazIcp
 bseIu4SP
 Ojjcb/GOjyQtR9yAqQml6o34FCqlb9wlbZBCfNfvjogSSqhOAyuBEzv5Hkwg41DYv0i+H8hTHPP88kjKtJmXeZCylAsHog1uPhR21KCGU+ZvAyVLbEQTBvlqBmXp4hI78D2K+0B+wtMRqZjbv7NvJt1gBKn+abFJLqdpq66x23w3PQFqYO9HGBRhxUGLHQt174i4Hf4ts94Zi//x5h69twvorrD9KTyupYdXldAxS5hAHiCRXITbpyI5X/jpv/dPl66owfmgUz8QLuwmBWYDVfCXr/kVBh/wOxAQgEfe3PZUmJiUz8h8WMj+tlsftUMy1qGcj7iH2O8P5rDY2FSJcy1NaJimCusaiVHEo/5udXTlLzOyBnUo0d8zWgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With generic vtime, CPU time below TICK_NSEC stays pending in
task_struct->vtime when a task is switched out. If the task exits, the
time is lost.

Flush pending user, system, and guest vtime when the task is dead.

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Suggested-by: Frederic Weisbecker <frederic@kernel.org>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Split the fork and exit fixes into separate patches (Frederic)
- Flush pending vtime only when prev is TASK_DEAD (Frederic)
---
 kernel/sched/cputime.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..822c55a5e4a0 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1001,6 +1001,23 @@ void vtime_task_switch_generic(struct task_struct *prev)
 		__vtime_account_idle(vtime);
 	else
 		__vtime_account_kernel(prev, vtime);
+
+	if (unlikely(READ_ONCE(prev->__state) == TASK_DEAD)) {
+		if (vtime->utime) {
+			account_user_time(prev, vtime->utime);
+			vtime->utime = 0;
+		}
+		if (vtime->stime) {
+			account_system_index_time(prev, vtime->stime,
+						  CPUTIME_SYSTEM);
+			vtime->stime = 0;
+		}
+		if (vtime->gtime) {
+			account_guest_time(prev, vtime->gtime);
+			vtime->gtime = 0;
+		}
+	}
+
 	vtime->state = VTIME_INACTIVE;
 	vtime->cpu = -1;
 	write_seqcount_end(&vtime->seqcount);
-- 
2.34.1


