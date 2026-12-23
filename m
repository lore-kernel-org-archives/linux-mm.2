Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07EE8606A682
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PaZGncb/
Received: by kanga.kvack.org (Postfix)
	id BA73D6B00EF; Wed, 23 Dec 2026 08:19:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7F156B05B0; Wed, 23 Dec 2026 08:19:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A95296B05B2; Wed, 23 Dec 2026 08:19:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7BF3D6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:19:03 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 127081419A2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:19:01 +0000 (UTC)
X-FDA: 85575303282.01.8BCCC13
Received: from mail2-smtp-roc.national.inria.fr (mail2-smtp-roc.national.inria.fr [192.134.164.81])
	by imf26.hostedemail.com (Postfix) with ESMTP id 5371D140019
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:18:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="PaZGncb/";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf26.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798031939;
	b=XjN/seixhe93ao23+HAlEPIy+sv6nyYiB2Qc8svgOT3dwGAUyvNcKsGg8w4hKSQbuTShLT
	EZxIEbrLGGMNg946laX7rPWLlKzVtnlgn/aTimDqRDLBBQWZ7Zgu/bqwt4SZkhNUgFAts+
	XnfEXX0t7gdcuhfR2piQ5Q/Enmqwa1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798031939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=hpvN+hh25kC1zVp6DPhwHzxw/x++vArNC5/u1MxABfU=;
	b=fbQVcWNfh6BaFiDbYYrePSVoi1VR4QcUtvhc+0wN7eFBZNpu3KLGaUDXLB1gyOyXa76GGu
	Mz8GVAFiK32tiMKbH5nByZ/mtLWrLeESPeE6jfBSqEqVoJ6VxOSseGlvwbgvzbWqx3BqYn
	Q7NApLezV2MBKC/Yoj2W7DtbobfjTXM=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="PaZGncb/";
	dmarc=pass (policy=none) header.from=inria.fr;
	spf=pass (imf26.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.81 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=hpvN+hh25kC1zVp6DPhwHzxw/x++vArNC5/u1MxABfU=;
  b=PaZGncb//Rmqs5RsUYbyej11w9bYPPXab6KtbKCosa1AvaYi6t38TWtL
   Vp1hb9/zUeoQgLb/SjCfuoYrRPst7aMorbaFFexMazGbkqhGSyUeG6myp
   nLAbiwMDkXeSf2HYXOUovyRYz72609VKVOBSwvwZUdlGr3Z0D4nO98aro
   U=;
X-CSE-ConnectionGUID: 4RHP0TMfTrGbCvK6xG5zCQ==
X-CSE-MsgGUID: rWnTlhB5SKq7gkZvCc9KiQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311753689"
Received: from nr-lil-536.grid5000.fr (HELO gros-76.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:18:52 +0100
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
Subject: [PATCH v2 1/4] sched/cputime: Clear pending vtime at fork
Date: Wed, 23 Dec 2026 14:18:28 +0100
Message-Id: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ro1wb8dup1cr7dyd6kuasn1sscei4m4a
X-Rspamd-Queue-Id: 5371D140019
X-HE-Tag: 1798031937-690679
X-HE-Meta: U2FsdGVkX1+uD++HwgUEdre5vkg+7hqgeN70z77opfgfx4KWJV9frHwPMEQ+pMmNFzxBmOik6wcrNmN5ws6k7g1K61pKJbDZNeuvwL9QleDDVSExqaTtcnIfINvHiEn4sPekaNp8R3sxWyIKN1+/YFpq6p2MRbfPEdqKyUwUg/ZPMG2LAs6qFW5kOdrHEw3zzf02bgUUoAA5ugqiVLQB+Xi3FNDVm5YAkFDzGjBAc8+EKfyU5y/xpkRMm5zkj0BqLREB4qHIV0CXV9bu6zuDXbgVa2puL5+5OOecES2fw/HNj7IDkkqXBbBvniAwlF4PvmPJtW3YcTB8JqqlzANedasvUctY7RMOZrJL9glyCXIq2n2JdHfQXQL8VE+llT6Epw2nDmxVxXouKAqv1zhJsRjd0Cv9t/aRPBJ2el2cfUGhdsijIYiGNfPOkU1qVl+e77mZ3T8mZ/OClCYjlSoY1yKdrKXIOrPKDD8iqbG84x36sM/JICRXZ39nubjtFrqWQevMKSiAjXc8lDX47UBdIbhfHsV3gIjKB1vjtKYgkGq/bf38tdvoCvWkb0y4sA8CCnw/wyE/Rmdrll0cuXvJr9YWzTmpQO9QhU/BvbNHVUacV38DEnYQ67UqoD1oOFJcZ9fqOKIUd0C3/teCwEETBBjt+1INhEOEMMsmhNvWkTWe78Nlr1yR/D74yzkwVyLujWp2o96AYr/V0LIys+500Kic/8qfOlclDxOdxbWb8mbz0zJqP7CV09HgHJc/JG+j0kxln309eTiehFE/84UJHg9uysi2VXE3k9f03ERQfTsueunUfVBKyyu3czn/no7zfM9LSB2+G+lzuSc8tAUWtBze33ahYutGzlpJvZyG/8FPFKBZm89fdkz4nj3wKCBO5etPU4OO67L6X4WBfUJrGOtcQDQYQmIw1ApLolZPo4iAHV/sLE/EoR/KJPVCOzRnYYpKm9JrhXvQ78hOtdG
 8ZTUjTbm
 PTS/rNZWHsncT+TQatfcaTI5L9Su/8+qrjeba94bLMnEJGFIWq6QnW0KhSZ487URuxb4k0QoIo3bFYPp5OuhJlrZ3imUHyIJ6PmoxN7be+dzXnhrLSC/zssi1SmPVjkJs5aBx3POtltzuNMcABwuM6fWFy8FVvPvmSPsIahN7SDFwluKwjaogN00NjBUlXU4PvytczBUyCtmefRBLmnKttVtjNd7zL+iLH4ggyLhoKHSuhdr9EYnGjLSM6+H3inUlaxG5KroEySbuUaJeTiVVUqgOoV14PUm2dCLfxUunvCfG2Vs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With generic vtime, CPU time below TICK_NSEC stays pending in
task_struct->vtime. A forked child inherits the parent's pending vtime,
which can then be accounted twice.

Clear the pending vtime of the new task in copy_process().

This bug was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Split the fork and exit fixes into separate patches (Frederic)
---
 kernel/fork.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index 5efceb8d58a7..ebf5efa58423 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
 	seqcount_init(&p->vtime.seqcount);
 	p->vtime.starttime = 0;
 	p->vtime.state = VTIME_INACTIVE;
+	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
 #endif
 
 #ifdef CONFIG_IO_URING
-- 
2.34.1


