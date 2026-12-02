Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0A2C606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:22:08 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id D7F976B05B9; Wed,  2 Dec 2026 16:22:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D57A26B05BB; Wed,  2 Dec 2026 16:22:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C94626B05C0; Wed,  2 Dec 2026 16:22:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A6CBC6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:22:07 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1FC281204B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:22:07 +0000 (UTC)
X-FDA: 85500315894.22.D92EA68
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf21.hostedemail.com (Postfix) with ESMTP id 21DB31C0015
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:22:04 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796246525;
	b=ha/G8Az9+IzagPc0xxI2UHZRWvAwJGqarCUwvSxpgGn1OVEtDu0QLXNUMw1tTB1+ZxFTxo
	5qoxaXp87qMmaz668CsWlusR6qP7YAk9+rvKQB63B86Xs5+pHxX3vEGHhBr7Tkl0wp3zal
	5xewx22gYAfGCE6zSQ0luBjzIwSVKNo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796246525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Zrnf6GNBSM/deERw5ax94c8nLmA7Eq+UfINSGju+0Sk=;
	b=5ehA8FAECYNGCZiq2whVrWlaDbnfw8lV7LYVvTyzUL7FpWpd7ukkrF1nMaoip0eCNDbSuI
	lf663WqDRAKx05lEAWZm3/SZob1A3ORs4VJ4wkkKKZDFCCkISQuQbln/7e3KoKzSEhl2yH
	1hzSeaZlS5B1V/J79tG+ya/FQCH6o78=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so89919615e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:22:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246524; x=1796851324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zrnf6GNBSM/deERw5ax94c8nLmA7Eq+UfINSGju+0Sk=;
        b=uvbJWsomS5iGdZ3ZwgvYpMwexQocNSHiWJQ36R6Jz7AQh9EFYYJ5RzR9XD4ZoIfCNw
         D2rrVHDWkRTyyoBUZO3shceAuqaz+MTQ3Dls4SAMOuQNDFwQ4MdMDYbUP67ipoABXPnB
         3axulkY9/kjVNAW8aYd+6v7HLDSNq5ekgMI+GljtU2fIBVGnCFCYNZybE67TMUhnfaXy
         P3vJyYZ0VshxJlhUy3nQ1osvVY9qIlcHJ7NF3gPpk+v3g5BJEqdZNDOWJKLvo+igkBMy
         eSCj2bdzhi369yZIIZRXFx/363+KuCSZu2kR0OQgRZQT6+bNS1LHw0G2+AamvSLtU1+T
         d5KA==
X-Forwarded-Encrypted: i=1; AL+hErFgAbKzclEYe9aQFby2BooX2akuM9xiZ7/PESijZiq4s9ETgvXz7Wchi4zThygIIIKUi5O4k2z9XQ==@kvack.org
X-Gm-Message-State: APuU4Z+jxOPKc6tBVUcDo2keMG3WXXngdOElTLbApwTkozPadSM5dJK1
	eRhLAJ35PHZbd0vH1GEkuuYw40QluJI2WeHSmRCaQvySSWeXyKK/Xi4Hdfo61g==
X-Gm-Gg: AZFdTZeFvLlO53d4zK+xcBkVfclB/P7hgSkWnddvd6aPAIJ70GqXLlVKHQsD3PORP1D
	kD6NqAmYijbvCQAvhZQAbcZTLL6bBZf5kKDjYLnuEnffBmVu2CGPJTNq2XPL9o9AScAM5uqSduO
	GrUudP2fN+YkEvaVrFZ72Q2OpJwsm/UgYYz0jOM6/2P1pIdUWcyibN0+pWlufzFf+zxp600WCtE
	9Wx5+jF/aXJg1bNvKqTBCz4bRKyGqbWcmjwlsWUnuaVisehZtFF94hmhqlpuD6rSjRKYrNY7F9v
	piA0YjiTbpF4uhtwjSUgx261yBTy2iSuDGrY09KFEXKM8QYyO0OYPmRHoMZrqIjbnABfzqk8IKM
	xn6MDzB7MzEUT9U3gBzShG4/6W0jEjwrueqkIhCYu+1PVU5Yo6uzeD94JSOPE3naBxjWbeWBsx8
	C98HbO1oDIMWCImBcVczJdEuZwZDousKYp+LBEzZDN4NqQ5V8tyWv2Xe8npOxXZGkJ0yqK5M/A2
	cSQXCeBiguzaVuy39n52YgdJk1UQOaCL4QgqMYBSAAzS/Fi1XXMRyUmX0I5pd784zc//xm2Kwus
	kAasWN7zhzw/ejeFnUNgjbEX8wZTCCFBSdUE6q8l5EI=
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bb88810b39mr868159385e9.22.1796246523627;
        Wed, 02 Dec 2026 13:22:03 -0800 (PST)
Received: from tiehlicka (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm697611305e9.3.2026.12.02.13.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:22:03 -0800 (PST)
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
Subject: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from the oom killer
Date: Wed,  2 Dec 2026 22:21:47 +0100
Message-ID: <20261202212147.379270-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202095450.296675-10-mhocko@kernel.org>
References: <20261202095450.296675-10-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Stat-Signature: xn6pirz3t5kcayjek9cn93qi7bgxcysd
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspamd-Queue-Id: 21DB31C0015
X-Rspam: Yes
X-HE-Tag: 1796246524-692240
X-HE-Meta: U2FsdGVkX1+U+C01YX57mHomjHBB5Azg9jt1VtVBZu2IPJXikv07r56bIaraje+Hj0M1ZxgOdl+kERLp4nzQ30ZSsLoMf3xr6GrA4blvJ/ATOyS1fbl+yXH+0TVD580t9P+lP3vjY/VGYAUnCM5wpEPegPCFmo1BvvNoIMmCx1btyYB+8Mp18Me2A+DZZSWEJcUTpT+R4ey3m1CWZO525pMqJ+nRJitB7hNecERi5TsF6v7esF1QZ/fIlMaNA1X3UZTNVS29YYCw558nIL7QmYWY7JJ/rkbgaowcS/Qir51vP9jeCxY9Tkz/B0VUZQTTvBSf1KaGgARqc9QqTuFERwdQlxJqr6sv+uhaM7sKpucczYEkTLlCFW4GWQMnXrSRtuKguNDCAzyp8GKIWsYOKqVTu66b6PjDKpAkGna/76lOLjcQLgFzNBAcUJLFxNJTF/n86WMRfp0gYD+B2CmHQd65m5xrq+FiOYpTEocnHvOVgGPTSxjegNTieD5OiBcWlrXBg3hFiRZlWAAsbOsquvU1kzcZ41jrrqzhyi4O6i1CPB0i+Anhte3A0qSggxHgGHGU4iATXX2n9jVcQWULD+V0epqOMstyznFrh0RwDutI6CVcBsZVt94XwF495Iha2hmRy4hpbpV8QYSjgHVy/njRHexhHO2h2UgK8FMyefCx5AayNi6cInfVo8BEcVpjdr1a/hkPhKj3HOmeEQbhVMejZj9KTQppvF0HQQB8FfQls+U8K3qfRdBkC4ROdF3p1UpUYM10bTY5voyri3NbB6b2Qsf1DRZIcr/ViCl9QMu4KJM6bpdhjUqq7eLDYrhe/sOj+EXawgNsC4EMEH3oLmzDnAIIqxeQ5ADoWRgphQ05Gyp5NTw56YgHPCp0V6PSB7Y6HBvkP+Vqs8VfXHdBgOr5lCW2wp+zRNmcrltgh3MO5A9vj/kxJqPYNjRvoCTSxd8l0DAXcvHgU63+EW4
 itntIxf5
 yHqypDJbMu6liG1mvWRILH4GWlJH1fWgHIIT6TN0Hld6X4tuT0xWXqK1u6XWhYgFv8eiTGCCqQ24illQf4EecPcf30Qw27hckPbFMnF5kaMtB8WZvvlqNCpnlFuEunXs2hIrStsdKzF9+Qpr4UaZvOiljh8C+9ng9s4x1+ij+SO93Y5ypCrnh1DRvWFjGvlzOKdHoXVmgaeDLiwQKI1E5ayExpKiwzoKizdmY1N+qSZ1QndvRs5KKFyoYB6qTNdzrsTd48AFOnvtnzRQNG/F6d2xXk+uk2maKTEgNGR/IMWsELHvW+aWGVUVE8yCgNTSIiIypbrAZkUndYIAPyhhlgvHPO+wxkscsV4oIGMWK2ulCBp0JEU2hOppeuftq54Q/nX03xsGFTyvnS/E88C6MRCfIizc02jD8kVNUp3F2NYCk9kokncIjXwjrpRz+BsEyx6ahClRH/mXNAx0INKkD0cMckkuhzJ9Priycwtxcx7mgyVpJ5fmIwNLdox5vKN/JipORHhhDM+1eZs5y9nekCztnsZNTYxpHkbCwRRsxO2IeeS6Qo/14JiSMwMYGjT6oOlMqYQYNxbRsERE2Hqju8rKOnlZZxK3lQKWjZR+XrM4Py4E=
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
 mm/mmap.c     | 19 ++++++++++---------
 mm/oom_kill.c |  7 +++++++
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 4cb18b217048..0b19c720473a 100644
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
@@ -1334,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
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


