Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 422EB606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:49 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5A2C66B05B4; Wed,  2 Dec 2026 04:55:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 554136B05B8; Wed,  2 Dec 2026 04:55:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4416E6B05B8; Wed,  2 Dec 2026 04:55:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C068F6B065C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E36448022A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:05 +0000 (UTC)
X-FDA: 85498584570.13.84BA1C6
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0C16240011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:03 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf27.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205304;
	b=0IkVkAc40Ap5n6avf+3GRnwaXVaARdnm4CS4FAFVpGdMseioTvAnwhb45ykoT0TkMXeirD
	RohLObiLJKthvNGiQ5JvaD7BqJ05KFz0bBpYPIQu80/r4YX3+lsjuWMtZIgg/uGGBbpLof
	RE8QfQu7LWyqYPoYOgVCxSAmOET51wc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205304;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aO/xVQmVRfTGeyNcbeAXuWcDLP0cUqga2KQq8EpcAKQ=;
	b=EruhzPk7cyo8n3jvMCCWkB1kyKIS+foJRMtwRgDMT4vnAlqF/jGAZLR79t3NvdFlul032m
	239PlCQBO3pyfnwngal1M7G+UySknluDCxH5UdqRPxSNxzvyDHDkfKmlYdDYqs1KyfKkD1
	lmYTX0tXwupdyp9qVLh1GMaOu/4WBLY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf27.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso99612395e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:55:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205303; x=1796810103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aO/xVQmVRfTGeyNcbeAXuWcDLP0cUqga2KQq8EpcAKQ=;
        b=u7+gOpHBuGGRkEyYT4dp1ivAtHAZsizVcCI6hF+bjEmbk1RRJGQ/s9qPAwYMlU+PjC
         eC4UZu+v6r5DnR3hhWhMpHHbOtfjqkDMPirIkhP0A/ZEgovZvq7nkxqQoqxWZtFqgJh1
         aI6iTI54HrOO2oFWgo3yyI3WFq+yMMf0TpJ6KUqZDgShlHN6KyfYQO3Lq2wkTja5NuSi
         JQZCal7XccBuoULehpsp/F8v6xlR6arM1BnXlu+6fx9WO5MLs6U3FMIa+ltBQEyTvSkW
         p8T3sY9Nlhg8m6c6x6ekr5F76IBxfD9dEAGlD9wMd1cQWUaNpUNXe8hxNALq8FnPE72F
         I+GQ==
X-Forwarded-Encrypted: i=1; AL+hErHipBl4ZDZ+L+rTDyfDD01U9Mj1o6Ys+gAD9FaLsTHL54n6ExI1kSoqkNvO8rO+2dUNkx2LFVcHLQ==@kvack.org
X-Gm-Message-State: APuU4Z/2fswm/jyvm9JO37Bvd+mio81kRNZ8WQvUNgqmi0nJRZ9ux9db
	cUo3r7/2XY12H2vOmijKZIQ9uCxPbpDMS/EMPwLB4/72ImiWquQGSrUu
X-Gm-Gg: AZFdTZdjf+1IlAAcAIhze9LiSQ7269Aa5ne1W0T0IXnvpLlQ5tNr20LE1U9rRM0G8HR
	CNA5sKhpMGR7LHcgbOOuzKZXdKzVrHijIzO1snYhHS3WNd18KRLIYspz1LIECbFiEhx77Tff0UQ
	TL8kzI47TIMfgIJjD0tMEVYoMoEYLVdxnZxWcTyDSNueyA8s8ADyhGKAYcwUAkHIOSbGxl6gVlp
	jmUZJpC/t2/HZDfM/E2ADpQKmzSJkz4Kr+lrxOxWcFkizo0GB8Z0sC/poiGdL4ZkpOsagqzZL+8
	gPusQn6FO6Yig22PukkV0x08IxcMhzXAKTs6iuGDIklXM6eznSiiCqnZp/WmsKopGR632pd2ToR
	7atwQfcVkRX6GkTFnA42THpEX7jPJlHjmTfXN70xSSMjKjiaZ0tKx+hMSm2+Eo1lZ2fHKJ/k1NX
	uIafRHZQ7AqnkHoQ2x+rydeJ9g4MSWsrDTSa4M2oWyZYqZ1OKQJag/mBZLeTkxdLJrfbflMPhjh
	rL4ZjLtp4kXllu8yFt4pTwHFn61UeJ4CF+4ymeHAyXzhPqiivYrSn3Rv2OIYt4FEsx9bn2thhYL
	NkRJOYhJCXyI6eZG/MfOOWJH9e016Gpuc3uSZ34=
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr186841805e9.1.1796205302642;
        Wed, 02 Dec 2026 01:55:02 -0800 (PST)
Received: from tiehlicka (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1148433885e9.12.2026.12.02.01.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:55:02 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	mhocko@suse.com,
	Andrew Morton <akpm@linux-foundation.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH 09/10] mm, oom: add rcu_barrier before hiding victim from the oom killer
Date: Wed,  2 Dec 2026 10:54:02 +0100
Message-ID: <20261202095450.296675-10-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-1-mhocko@kernel.org>
References: <20261202095450.296675-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qnf1c84wqc8dcxattu7twpo8q6y8qqp7
X-Rspamd-Server: rspam03
X-Rspamd-Queue-Id: 0C16240011
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1796205303-819564
X-HE-Meta: U2FsdGVkX1+Gomsjf/HXNvh+oA40R1Fuu2kVicY6mPtE3GF3lUD2hih1sXIwxJfHvs8IC8piGxYtz5yu2OvB/tO2kFT1xT2323AUt8xmui1yla6DvrAnezq4bbqIaBMKdr19CyL2OXMvBiGu62IP24HJfw4Gx19KtfCU5A1HvD8vntpaoLrkAxfCy1CxR3zU1btBU/fkv0j4S0TdHYW2lur5MQekdxc7VDHUD+1g4XtKd6u2fwglE0UeWrLlpizgd7czdmUUF6RF45VwwbuMPXqwjLRrfLLF4a+VFpOPQEmbUjTcagUAZ2HdEBjvvFiDP0g99NX9B7m3N3xpWGLyqrlBs8yfcX3INCPdBDF97sTQyBmBkhyr+cIExxuxyepTpRx25mmqIz4/NtP0guHthYjPt6hVnyChvxTXJ3VqeCTl2dm48bBAnmAAay9tdtO0RUCvEYb+EZvwK8OK33cTHtqt+Iv7olswvqQFM14Btkd617U2lAZ5rxLmcfaG7EMLX5KOawKNwxstrhYts583jbPdKmb5MjQCusPE1nNTcTcVS7rL+B0bvwmA/Z3rv80IXgRO7AZ4k7IQRTHdzu3XlZ36nCoKSW4g21kV7yb2Z+sKJVrjwmfn/ryKhKCE9EFZdQKtFoXGOP27Ac9g/6sHiG9A1zNfHmpY6ZF1DnmGF+XnbFVmqJjHRKqg9xZFuMHLs032e39GWs9tTQkP0PP8NNBnpTAlHgqkIo+SseaIuPcHXK4R07/pVoHkQrk9xUebybT4z82RGEEOOOtSbFZVupJ/NxpbpczQiYePk/foMyLG9vBZYOeMNzo+QJigLQ2X7ICg5Qed7c5ZFcWIsnuffKEQI4/hrjJIWd6zuJG4cbj6MkzQRbaikh4x2iq1xMvPzDiRmsUzdC6due83EbEI/qphcAqmrvJ2/oDymHNUrL4+bXTT2C4MFB5XCf8CwNFXb1waW/Kf1KukSB1auI4
 vwetA1J3
 KutgopQBzYkSshAQAJhwgZIi0MO/25RnbDWvUj3OuOLt+6rkmSbITaVdl0sWhNkel+LjF7Jv5h1x++LsPSKVLQZKzVlxh84fh3kmnEzZegSA88QlFw4+KzGVvXQ9BQspm8tKkrRr2rcYWcmwZHv9jbrWsB3KtkRhAZAG9+T6FX+WJ3WGSWZaFoj8wh1jWLH9BjmVaEPKoOvDuLTYvUOzLETKgMWnT5if8ckqDukXp0nZhJzVUUBZWpowqWFVVAFGhPwOFUTTQRVdEpL3Y2Gj8mEaosbjW0fkeZploQWoM8Rmuo/y81y/I5ZV2BwGiIr3mbrgnfT6A+IMo4F8wAvILy4eprKxuWK2fBglzZ/BMwv2AoZNfi1RhiNqarE/0wJ+g7nJ70GHbe8yxX6SaicFmoHqlpqbQJ4LwvJC7AkNipqiTvzqTs4wD/eJ3JO/ASXpOBEWIxK9byfHdnkUc2Ed6m96s68L9OcWPkNktjKykg4z+PRHv9sjG6Vy3najncq6CqPuz2iqmbJUkUH2mtQAu2c6hnGTHeBrZE8hxVVw3eM++L8Wzl3m13xuwuvLksWXNlWSkOF0gZLQXa3q26AMXLRYusmcdxacRp0zseYyJChj4Oks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

OOM victim could have released quite a lot of memory through rcu_call
path (e.g. page tables). Call rcu_barrier before setting MMF_OOM_SKIP
on the victim to wait for those to execute before the oom killer is
allowed to pick another victim.

Also move MMF_OOM_SKIP in exit_mmap path after page tables are freed
to capture as much memory as possible to be freed. This is safe from
the forward progress POV because oom_reaper will run concurrently in
case the exit path gets stuck. We are going to see less memory freed
by the oom reaper because it cannot tear down page tables directly
but that should be acceptable.

Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 mm/mmap.c     | 21 +++++++++------------
 mm/oom_kill.c |  7 +++++++
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 4cb18b217048..87b081f85370 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1313,20 +1313,8 @@ void exit_mmap(struct mm_struct *mm)
 	/* update_hiwater_rss(mm) here? but nobody should be looking */
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
-
-	/*
-	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
-	 * killer will only skip this mm if it's already freed all it can.
-	 */
-	if (mm_is_oom_victim(mm))
-		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
-	/*
-	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
-	 * because the memory has been already unmapped.
-	 */
-	mm_flags_set(MMF_OOM_SKIP, mm);
 	mmap_write_lock(mm);
 	unmap.mm_wr_locked = true;
 	mt_clear_in_rcu(&mm->mm_mt);
@@ -1334,6 +1322,15 @@ void exit_mmap(struct mm_struct *mm)
 	free_pgtables(&tlb, &unmap);
 	tlb_finish_mmu(&tlb);
 
+	/*
+	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
+	 * killer will only skip this mm if it's already freed all it can.
+	 */
+	if (mm_is_oom_victim(mm)) {
+		rcu_barrier();
+		mm_flags_set(MMF_OOM_SKIP, mm);
+	}
+
 	/*
 	 * Walk the list again, actually closing and freeing it, with preemption
 	 * enabled, without holding any MM locks besides the unreachable
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 6ff1e93ec6e3..e0c2e3e647aa 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -628,6 +628,13 @@ static void oom_reap_task(struct task_struct *tsk)
 done:
 	tsk->oom_reaper_list = NULL;
 
+	/*
+	 * Make sure that pre-exising call_rcu users will get a chance to
+	 * free up memory. This might have been exiting task itself as well
+	 * so call this before we hide the current victim from the oom killer.
+	 */
+	rcu_barrier();
+
 	/*
 	 * Hide this mm from OOM killer because it has been either reaped or
 	 * somebody can't call mmap_write_unlock(mm).
-- 
2.56.1


