Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 942DE606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 13:43:11 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id BA18B6B05B5; Mon, 14 Dec 2026 08:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B794C6B05B7; Mon, 14 Dec 2026 08:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A677B6B05B9; Mon, 14 Dec 2026 08:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 786106B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:43:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 483DC1C3B7B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:43:08 +0000 (UTC)
X-FDA: 85542704856.06.F25249D
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf06.hostedemail.com (Postfix) with ESMTP id 58822180009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:43:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf06.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797255786;
	b=0Fy3bdWEqaa+PZcL4Ixko5890NhWJKVuyu3U/9kxT2KgA/AroLCXfJxeS0BrVsJeUpWSa4
	RwM2UsdonrnTdRFg8Nw/Hl6M/LthFjrgAiP1hONJ5dvG4U4GM4ZU7ycd7IL5GC+AYsClUG
	QSe3AZR9qM9QChrtg2/DarSLD3m3m6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797255786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sfm9LHxCXPhhgeL63YgJtxR2MxjWFts1xjgU2112wMg=;
	b=eOYIayy++04cYHw8udGOAInwp+OKKQ+F+/7mPgI6iBhuCZ9O4VtbpVI9R+jtzQ+plUN+OC
	vDNaQcmmHeYU8MO51Y2z4pqahi76VMRr1qgj1TJzJW3/DAanPwEXi0YRXXp+cAcfHTG31w
	g4lJeTxxJzHOyJVslaJ2hVKbkcveRKU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine);
	spf=pass (imf06.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so34474675e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:43:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255785; x=1797860585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sfm9LHxCXPhhgeL63YgJtxR2MxjWFts1xjgU2112wMg=;
        b=HIdIGEyb96bJqdosAor6l780U8xnvnMHcJAuG08lt3sb0YIsdGidTajOdNhlAa2NnE
         36ozDbmbZ65mczmCJzNocmK25qdPFmTdn4HK8rHpQn7yIPrp9oLSQA+cTR4+SyzM/2W5
         ii+AOZ1zilb5UilJ2LEiu3yyDm0p0VFbMVhS5cpSLNDkhph5319XlFQq5Ft0JdCvkoki
         0LLTUgHx6xP86WXCoWOil6HTFXj0jcspUTq88PGBT7BIggvLRonlNIdgDMmy8UAZyAd7
         lWMZLho5XUc1aAyMJKLRfom8ghUeTu2AF04mrEGVJWFcMQ9xNaORnum6pB9gG2/Li96V
         j3xg==
X-Forwarded-Encrypted: i=1; AL+hErFfcWP6Uy7zr5HYJbq3r81XTiExDWJN9OAx88UJj59sDuZA+1wmza4rlnbFVuVw9UCRpxhd3jdFbA==@kvack.org
X-Gm-Message-State: APuU4Z+JWhmo/tt4RPTiIELc/Fy6l+Y4YGHJTVXFHErytK/prI24rlD0
	CsF4kQ3z609BILJwlqT3hHL/8G++df+nmMQuMHQp7xX1eSAKzGW1leYY
X-Gm-Gg: AZFdTZdc41v5TMWnxLRvT0QUzyGpF6hvZXiHb2MHLrCSMEpSVRMdoNMXF4vRrp7emhl
	rStMrKcbsPWVdVmyXmr/IJQbecqZ0PDbnFbPLSc2Up3J26Rhw5wLIepFNxvzr4nshmpsM1WRue8
	v0DbwzQkUFTXpVBI9RUovwbNWVgDZqrEYqZCAjcQznGyfcVBqTlWGzTDzbqUUnLuAUgyFwS+YeV
	tL4iNfdMFIUyyzy0s+NJ484k54XEevP0tZKq0Xhj04ysBdTK9SWLyOEvi7xs3GKBwfXMms3rMeH
	8phIf/AZbzAFCA+GQb3LsOYfXRDsXrTK1RfjwyoWcXYLvTsySnXnHB3nYzC3o+wmNnq4M6foJbF
	Z72vH8ym8Hm6At14+b1CmkYn6GGgWxD4wTZPjvFWkKo0ZTRqq+gtVEbdYlNoxLWynmxBZ/8khVU
	/rdDY5iI0Pye2HxP6M8vjVSvWmvqDS0FYMCMwb7vi7ZaqsBW/cDgnSSlNlOoY0JcyDZ4OV7HOcG
	6F1NQ7A1K2KPruMJhsqoBbeMgai0xNhV37Aw1Ax16H3dtdUIU8mq6Mmadf9xLNYCcokQQabeT3y
	vZmnJyGiOAgB0DxtjTBkjbFhnAnSbcBJK3YVgJDW9+/esQ==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr114615235e9.34.1797255784521;
        Mon, 14 Dec 2026 05:43:04 -0800 (PST)
Received: from tiehlicka (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm258498395e9.5.2026.12.14.05.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:43:04 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	<linux-mm@kvack.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing in exit_mmap
Date: Mon, 14 Dec 2026 14:42:57 +0100
Message-ID: <20261214134257.37706-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: o4yeuw64rcazrgjzsfu87n9kga6g3xsa
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 58822180009
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam: Yes
X-HE-Tag: 1797255786-115280
X-HE-Meta: U2FsdGVkX18v5rs8Adz96cuvuYM6ei9R/MxAb4IB0aOhKigjUQm/Vv4EA/yPBI7UBQ8Vm7J0jy3vUP0iDe12Wy5Hbq2TAlrK8FJRl4lfXnIqtv1oHyT0ve0fM4HUELILkzGvfN/gNN8PP0P1R5+5j3uImNH7O44vLKltXmGtFYx4AS5ozC0wm6WFObJKD8u6/+MzaQcvRZCJAr9CRY/rcF2J6uNXlveg2L6YWO/3hOgbChg+YsrvukKzXND8JJYd6n8xkXp355gPiKXbd412jZF55Ief4ipSKXs1IIfPBUl0cVDTenuSO7sstr2DNrYMf7VqL/CMnJnSalMkqXzPy/lAKrn9DPSidMy2hXfaQCe9aUokhZYNKHbAqyqM+/udsn7nweyQ+bP5SYE65uvtajuZhHtonxUnu4IsKmf5lgLdXeVmxS7cNHmaJg5Gs5j5NfPupdyZj4Cv2AVlodTu7nLZ0Ds8ig4VAJJp94j4QEOKwA/Z70iWA4i0F1ZuARJ3OIXefsUxmfaVF+0rLsYn4ZTQrkvuNJpdkF76KZ2E8l9f6GL1MVHTW7/G00iSht9TOjVOwoajNZcLg3iBUZZoe4/H409lFbk956iWxUyBTRlgkHAWZQAgFOLbT2MDQfS94Oue+0DrMfMhMym4KAl6kVHjj83QePRCsYDFvQzeTjsoho2rFI8cL3hekzn2Ice422AN2onkHwyg2gNkkZwT4oRcf+XQnwBHtgfsazcAYf1FyFNXAtRDIx5H6uAIR//r4zZkZXtDba2ZKa9OrUyP5Idno66qVk1rL3Lj+k0jMO8bwpmQjdcWlxJrk3k1oOmK4lTO2f2POnQ/FiY3ghmZEqbpwayuvHGAX89hDCIl1FXxuUCRDq7anqwdc13mdLX2Yyu4u+wmO8LnUXKyHx3tpLvDg14rNTAyX/UuVD6CPUtOdpP5dEVPGkJWGQBID97Kiq8hnC0k2pS1bh/LmxE
 SdBLS3Ej
 15DeqM68T8FG+kPPmsh+PDW9MOXivPngY6AY514b8E4t0ScU3zLF/wr9C6rUL7IhO1WOhtJCnrqKL6fQx9VV++fqqMGiKLCA0n+jaKnncVnHDQ/GNXtcH3WdcVEtUzOJFqUMwBw6fr5Sldoqrb8XswTiCrl+bYgyebdYf+h237cOAbGvACZ8175iz/p0sRIkQ7hl/ww4K+lnfda2szi8ylhCt+52F7KZW7W35aSEw8poGrCkXreRjMwVd+OMO9Bj6nWi/Jy/Pfw2KBpLx26YHpxxgXdFtF0p08eenfiyWaagtx03D7MPYXBWR3HmH00ypUCrko5mfqOn81FIYitUAk0yiSWUGyaV5c6KnDu5WJdWPRx9kKADWiZo+3sifYeg7jhQsWi0QGmZJ5ut15rsEF70HfW8ymTzsKF6Ryc6WAVZMbTpsuDw3z/3sqXFd6uEen4PBtFoSG9QKyI2NICegGNljtmy0hh32vamnHIJq+XtgKob+HAWeGajUNUI2e3BDUcYdhbKCkA0BTS0wkQGseH1MZO9TLyeWj82U7jURDf9NdlCiEu2hWASrKDytT6isZ++MCZtNUlmNj8MxH1XEgO97i+LvIAuZzXl5TzMx6p8zCQE=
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
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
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
since v3
	- do not rcu_barrier if MMF_OOM_SKIP is already set to prevent
	  pointless barrier (sashiko)

Lorenzo, I have preserved your r-b because the last change is trivial
and my crystal ball tells me you would agree. But please let me know
if you feel otherwise.
I believe this is the last version of the patch. We have concluded with
Paul that rcu_barrier is ok(ish) even if sashiko thinks otherwise[1].

[1] https://lore.kernel.org/all/dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop/T/#u

 mm/mmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/mmap.c b/mm/mmap.c
index 4cb18b217048..982d50690997 100644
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
+	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
+		rcu_barrier();
+	mm_flags_set(MMF_OOM_SKIP, mm);
+
 	/*
 	 * Walk the list again, actually closing and freeing it, with preemption
 	 * enabled, without holding any MM locks besides the unreachable
-- 
2.56.1


