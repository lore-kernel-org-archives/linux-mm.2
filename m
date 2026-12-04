Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82EB2606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:08:38 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 473DC6B05B5; Fri,  4 Dec 2026 04:08:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44C066B05B6; Fri,  4 Dec 2026 04:08:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 388576B05B7; Fri,  4 Dec 2026 04:08:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 13A3C6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:08:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5751FC02CE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:08:36 +0000 (UTC)
X-FDA: 85505725032.02.9248773
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7D27040008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:08:34 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf11.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796375314;
	b=FTTdOcSnW5AjpoENOZOP3aA34/xc0la3kI9oIrRj/boviCmE/sRL+T4Q5nbtuGwEmUcJ3b
	F1t9UimN/ZpYYQ4uoOh7yTphRAUBIITZgUHDrbWZd10i1aWoDlhmZ24YULcbDdYYNjLSEI
	ntI1KlKsb+Tfnd5A8BPrmj5W699FkeM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796375314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rlBzcLOp7FHeMbTymY91qEjEE4TcEz443FB7G8FGsq0=;
	b=my7PBJVVdeTNtnihS74CLgt5rsI8OtH35stbRLRWEBO2PFfc5mNPbwj14Tiib7q7aG64Zu
	JXohN2yPBOw9GKQ4vjGsd8WjWx6UeuaTIk+O3foDz5JVz7baFLW2wjfmYZvcbyI5xO7d+E
	ZFYzJoojmjeEIu3nnnbWitmmi1l9kHo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf11.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so4641575e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:08:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375313; x=1796980113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlBzcLOp7FHeMbTymY91qEjEE4TcEz443FB7G8FGsq0=;
        b=XAY4jpN/VJMgBVE4NVPHN/LysKWduFutRsXTkhkLeIBdnEP4KBIvU8QutIgdY72m+6
         02m7F5hRucHMQqKP4jCUWdJC7+OrV+SIVW02eE1Fq6F2mhS8j+m+i876jH7Ak/498NGV
         FIo6e482/upIBRUi4mLvs7GWx+mMB8ZGC/r3Ps1611tt8TaahMNcGYerjfwBmWd9K3rm
         NNURoIj+xyb1700xPOf0oYL/n60z5frFnIIcz2jsyjLkmLbynPgB1X++KZ+5L038eRIb
         JtxvcW70pwIsV7aQLEbvHyRTPBBp9n1oif9zv7cUBJHHlqIb5trVOKpqZH4yBWrkoZXN
         EdmQ==
X-Forwarded-Encrypted: i=1; AL+hErG6+7YKol4blId3NwGUK5TI+a/tQTlyn3/GzRYh9/jOzFgIuTda6gRDgI3/b5wgAgDkjTiWhPB2yA==@kvack.org
X-Gm-Message-State: APuU4Z+ADGKp2EgNswW5onWbN2DsvtBPvkAa7grdD+klNG0ot6om5ZoH
	FS11aYCvu3m7EjOLrjvJS93KT5ixD/U8vh5s0davKqsFXOSG9tflOV1GykpWRQ==
X-Gm-Gg: AZFdTZdd4GhjvA6ahJOAaNQBAo3uqJ5XR6cVgDhn+xcNXx5XbOr2cOiaM4Hkt6E007P
	ymv1qSxHnNFcwsDYuX2tX2p9rl8ttfTmX7QTJBLZ/m175iHHFKCJWbtLKwLSYiHw7zSxJNOQzSJ
	L1rzeotdHsRJ5ZMw3xYAZuXHc7PhEIzlosfmm7F7XdGLEnVUbmQl/TaBZHXBQ35J4DeUChEy8Yq
	ppyskWeivB/W4y/I4eXvmTrySqah+YLPNlX+5d/FP+UK9nB2SAjMM1JhCJSNY5CJiedZZHXd5xH
	GLLsDMGjL7qbM0l1/ySahvScE+gokeyftirKvvGl87KDAmbsgWhOmhnN63pHRxJiq3RCQ4eOt+S
	hQud0np8uYddFm6sgjn4jKpPdDY3OCl1IRZP/huK2V+hJRBn0AjtKmSe35ku8hlsU9Y3XAstNB8
	pMBx1FB97k5rN3nS/gb61xBLho/W38HnUXd7K2z5fFk1gmCt1QMBlzxRUPCqG+R8Y/kHiKeaoaT
	OSguYt4JFmoEkCOfo5yc9iu5EoYW1IwtFeui6RmFr9+r719OSBajdPUOzUosP3S8NMPtCzj2LIV
	BtICAGQ4wrGbiU687mEz42rfViLlC2Yoq1TqS3slr6/vSw==
X-Received: by 2002:a05:600c:19d0:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bbeb6fce55mr22139025e9.3.1796375312872;
        Fri, 04 Dec 2026 01:08:32 -0800 (PST)
Received: from tiehlicka (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm4260573f8f.39.2026.12.04.01.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:08:32 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v3] mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
Date: Fri,  4 Dec 2026 10:08:27 +0100
Message-ID: <20261204090827.568530-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202212147.379270-1-mhocko@kernel.org>
References: <20261202212147.379270-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: osduwmbpbcxie4aus8c49b9zm3cmqw8d
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7D27040008
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796375314-81087
X-HE-Meta: U2FsdGVkX19S1i+E+gn9/Pg0anNwFcmh68OB9fVAwzcGntP+ejqU9DVeaQ9tpx2GPypvV0MXB/0w24a9TrV4iitZaRTwqAHmcY4cLdU1IRFx1cWnCIKGkbqYnHxtFZsL+Itp2oRmRzLKg6KGwNDUdb8jcG6Y2t3KzMjDQa249n9D02BbFR3aAsjJL2PiLZwnpxRKozwYkDWr9z4LULDhK15mX16r2g2tizQ4XBxcB23q3oQsoI/DWh+HkxgDsstQrfiMIuJpMFAJ59AEzpCKEHfbbqOHH2XeMeOoJ7B38MyzKHwxdKzXUg3lpHD/wLzsNiFcJrVhUlyvu6Mxycs8verC1auwp+5Q4KBFUQzQf3+5HpNNXgIcRDaM7Ywaw+HBAJVekhzBiClLor+fg7MrlX3FUB93vYz7STnlGPidMc0NxlY3aEZh8Eph6O3/Ly/U04VmUTXBx1nBSPf3KdRE305jfbr/5I8vGaSsWb05kKk1xudLrxxAh6LWHlJIJipVnYZHV92jYp3OcBbITDOIkSqd7VoFpFM90uXs8QV+bL73Bm8bzUK43RG0+4DHon5mOJKwYLF4uML29ELjkb4uFow57LCLdeD8sjShGr42WFiyZBsiszu3iAwfgR1oCTAixU6cNTN+UReiRZLeb8+wVYpdZH770ywa/X0XzWo0OlO/6qFTqIf15J23VjkdvZ4WVcsEH03e0EPwhE9I0Dy1QGqwbmsLgs/+d+/h+Yeub35a950ttperlg+soXYkJ4t0ldnY1rZCoVHV186x/C0zxewyd75+ssAyYDqQfGcRR789ZsXVB27A6Gp/ZwVz5MXGaUUN3nYzhKnFZfJrOZSJm3bngr5X1nDPbSZNGx/8W1g16y2H7ZEHoRJgNXKlHVNQGU60YUqqGAWvZ8SfXK8e48/KQ02TmYWwMA3qMscQPo/hkpha3Tayj31njiIJ3SfYQYwMwuv9Oi7cJOEfBda
 NuxvVZjs
 bVEZ+hUyJ52Bnf+4F4QBBu9olaOi9F3aD0LymNG9FKLNoBb5oV1q2SOkFfo0mQpdhojEyLT9o6xSn+WwggQi/qfHWe1aLs+WqeOQJfPeHeV9zy/gsLMkg3ZWK/0fsTCD0TGEPvgcmN6hBYNGhDwF2RleTtWqkcArWlE7SQaFwK8mLAjBt3zHPV4oxLCq/MFB2TO5whDHIIylZz21PgZxtKyN8nf389frUB3nzjX1eDluY2TmAMgDWwnk3x/vTPWueRbNEDgcs8fagGgUkX4BZYB/LP5AUoqEjsgGMffpk20gzNPV20ec0M5r2Sn0n316c+7YRLCS0SJ9NCLK1QSjbgQrJIREer1qNqdFQeXQ8A1dQH14AydjXmPB7hf/0GNMabq6YchZEdxEjDlkKjdM/mHjyZgZncUMbn+QtJuZFag9d0QS9jK58+Kbjy4xUCc+a3kHJG5fx6GL1em764raWq1Ss/ZJtI/uaV7F6NfofTdhaIIVgyktxWic66ezOyqLREwPEeirOePQSjeIe47/pDxzMpvsgMhc5bLrvfZ3O6GvUzX1CnyVTW/W/zugrgtk3CdQIoxo3lNod9gr6esSc7uYZGlNTBFgXLnQz6QydVybLr88=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

OOM victim could have consumed quite a lot of memory through page tables
and those are currently released after we set MMF_OOM_SKIP in the
exit_mmap path. If the memory consumed through the address space is not
sufficient to recover from the OOM (e.g. most of it is shared memory
etc.) then we could go after another oom victim even though page tables
could have released enough memory to prevent from that.

Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
as much memory as possible to be released. We need to wait for RCU
callbacks to see that memory freed.

In order to prevent oom reaper or process_mrelease to stumble over freed
page tables they are checking MMF_OOM_SKIP under mmap_lock for read
which is synchronized with MMF_OOM_SKIP set under exclusive lock after
page tables are freed.

The move is safe from the forward progress POV too because oom_reaper
will run concurrently in case the exit path gets stuck and also if RCU
callbacks are not making forward progress for whatever reason and it
will bail out by setting MMF_OOM_SKIP. Up until exit_mmap takes the
exclusive mmap_lock they will cooperate in releasing the address space.
We are going to see less memory freed by the oom reaper because it
cannot tear down page tables directly but that should be acceptable.
Please note that the reaper execution is delayed so the freeing should
be typically done the exit path.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/mmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

Changes
since v1
	- restore tlb_flush_mmu after unmap_vmas
since v2
	- dropped rcu_barrier from the oom_reaper path as there might be
	  an obscure case when RCU grace period might allocate
	  https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u
	- set MMF_OOM_SKIP unconditionally in exit_mmap path
	- reworded the changelog to better describe the actual problem
	  and explain the coordination and synchronization between exit,
	  process_mrelease and oom_reaper

diff --git a/mm/mmap.c b/mm/mmap.c
index 4cb18b217048..eeb39eaeb23a 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
 
-	/*
-	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
-	 * killer will only skip this mm if it's already freed all it can.
-	 */
+	/* Free batched pages during unmap_vmas ASAP for oom victims */
 	if (mm_is_oom_victim(mm))
 		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
-	/*
-	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
-	 * because the memory has been already unmapped.
-	 */
-	mm_flags_set(MMF_OOM_SKIP, mm);
 	mmap_write_lock(mm);
 	unmap.mm_wr_locked = true;
 	mt_clear_in_rcu(&mm->mm_mt);
@@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
 	free_pgtables(&tlb, &unmap);
 	tlb_finish_mmu(&tlb);
 
+	/*
+	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
+	 * killer will only skip this mm if it's already freed all it can.
+	 */
+	if (mm_is_oom_victim(mm))
+		rcu_barrier();
+	mm_flags_set(MMF_OOM_SKIP, mm);
+
 	/*
 	 * Walk the list again, actually closing and freeing it, with preemption
 	 * enabled, without holding any MM locks besides the unreachable
-- 
2.56.1


