Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5FB2606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K+LL28t
Received: by kanga.kvack.org (Postfix)
	id DF2AB6B05BD; Tue,  1 Dec 2026 08:13:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCA716B05BE; Tue,  1 Dec 2026 08:13:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE1456B05BF; Tue,  1 Dec 2026 08:13:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C66A6B05BD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:13:47 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 31B6D1C3A6F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:41 +0000 (UTC)
X-FDA: 85495456242.05.D93CE41
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 4F3A0180011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:13:39 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0K+LL28t;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796130819;
	b=PMGMenAgy88KqLvUoDZZ9wmyxN59DRbn0+ImJ7jH455IPFPLT2mn5cjxUhNYi4MzUAJnhs
	Q6jXRKupBmZHy9f05dFBubQc9oZK+gJTuLdqOIufFdXXg+HNUXUKhDp/sBdPO64v1cm3Zb
	J/CqemaqarbxEhB+NSU9b4wJcfdW+HQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796130819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
	b=y6RMYI2IneFxseB1au/5MSMTkqF/IhFIodkn93K+uK5nNVs4ZBDLkJu8aeqmr0Rmuio2V5
	ajsS3lJGaibGymNw0JDw4wq5oo51XVAhRiLdJE3MHjNISoaxnYQcP6dHheCLDqhEhpSqXB
	N2F2NFPxSllYm5+zJtcdgDluExuNYEY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0K+LL28t;
	spf=pass (imf16.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1713db53aso143725ad.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 05:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796130818; x=1796735618; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
        b=0K+LL28tMlrPaTcXv3QY3LZgsL/0fCAkqF4Q9x4ldC8NDkyGx8u350fPY9JK3pdPjb
         1PtLqmW85uS23neODvxNIJc0BOSFV2rcubmbEf7M0JTeKbTZeLc1gGaLwkRR5U3wpmTp
         TCAeoyinrFerosuNd4D2tJeDUzXHLqrArKW3GGAmyfRIhG2u7HAjxcXeg97f8vVuttkR
         C7th6n7ahhKxzgBT8OYfoSytps980a4c8cxHoBFKqZjMVE6KuUjbRq20S2b7PDvI39sI
         G6vo5jJ/3eM6LZZMnjPNcSlVm6x87wruIJiOEW0aB0llfl0CiBg+WITpPONJPMliiaMg
         cQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130818; x=1796735618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2b+r4U0F9VXUGY+X+XFeC9ej2DIUz8PL3pS5Rc16ue8=;
        b=H4ve6Cn1SHPmvt71uIpl5YogCkNdZrSYmivJz5mOWMeTkwN1qTaKotMYNUymAWcCUv
         Gg7WrCv9rtDJ0y4ShxsWSYXNFlYEfqgBJYQpaTHeK9HhXhoRlT9iuvd+x8bFlaMSeVT2
         BLmQU8fNxGn+Qtlk//AyFdRG6Xdmz/8cKgjPJBER35hdma4AYOM1JYY4qwTrMtlcmuui
         muySstHlGatiu6oUgPYiv70A1Ck3CMC3M7czdCMTRwUtX4Sdf1V0w3mXspzTQd3IR6mn
         DMiVvUio+yEo/1GEBbcyrjn24HEK27CkYrEzYClGUeq6l685qY58jux8oh8U8v/vLsgW
         WI5g==
X-Forwarded-Encrypted: i=1; AL+hErHrudw25q3w9ULjGcICo1ZkopQ0IlG05vJdbN0jALZ3t3Lhh4So2vw9ce5lflCs+oHbYrAwNp6u3w==@kvack.org
X-Gm-Message-State: APuU4Z8HTMXPvCcmiww05ptfn+z9t33G+3KUy0G9FG6DcSL150MSXpju
	gS8p71fRnOsPvgNeNvq7aZURlj2mxamj/dHMimCFRQCedTqwi/UAPd2L
X-Gm-Gg: AZFdTZegfzmw2qWlwSq1uwhhriy1oSWy8+QARRWJhsxnUBqvplH/2UfHD1ZmTOzVPeB
	mJOXBIl5G6TWNT4E9CYrb46InKlk7pu8Npdd4P9HqVPGB5vRn3F8Zk5ARYwaY7zWIQ277kn5cJq
	AGCtrmj3HxiuRwbYUrQtYp8pSTyfh4vkP86fLXUmDofXbOauA3RYpV935ZFiGfhWO6hg3FLdK/L
	wDMepSaBGM5Y06sajkMU/34NdnW6A0WGmdXeH23JuwudtJFdX6/fhFl/Hd9jmxn6JD7bYKIrs23
	A0WZJqbQ6IWYp0cn5HdoPbHBJ7Mzd8TIMx813BTUmjcdR22EuhHUgln+YFrjPKb+kAUwIsQbwFs
	p/Ds5IBcS5Jv4mMA/dEQxVLHbG+bCD+dTU96udHwHaiY0gx8zZ0vDnhdbcHEpZLoQwH9JdjaeA3
	0/CAL7IaRbZ99ncYfVvxlJS82KCiLaW1h9Lm0CqRu+CT453AJo3nBtPndNu9LnPRetEXh6TM8tj
	DfK7vC7we3Zn+W5wcSuJ4hlmLrwb/qGlxvsq4HlX642827iM6IWOtLsF6Gt48nrhVOUCDTXm75Q
	ojJsDGczkPwyoop80sFsvoL9A+WuZRzCTSpfwzhQ4mCES+U=
X-Received: by 2002:a17:902:d2cf:b0:2ef:da10:beaa with SMTP id d9443c01a7336-2f03ef6f937mr567104585ad.1.1796130817686;
        Tue, 01 Dec 2026 05:13:37 -0800 (PST)
Received: from localhost.localdomain ([129.126.148.243])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm84313995ad.54.2026.12.01.05.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:13:37 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
X-Google-Original-From: Chuanhua Han <hanchuanhua@xiaomi.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Michal Hocko <mhocko@kernel.org>,
	Matthew Wilcox <willy@infradead.org>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	linux-kernel@vger.kernel.org,
	Chuanhua Han <hanchuanhua802@gmail.com>,
	Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: [RFC PATCH 5/5] mm/mglru: update the docs for the per-VMA lock walk
Date: Tue,  1 Dec 2026 21:11:35 +0800
Message-Id: <20261201131135.2914944-6-hanchuanhua@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4F3A0180011
X-Stat-Signature: qouwue1pcmm9pa1hrhzosrjb5fb9ondy
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796130819-502991
X-HE-Meta: U2FsdGVkX18trldAOq9scOLFP7onZbXkrCl9MlJD6LamUer7fgBa0qjJrX8GX1JDKeER6sFXJ0N4nzdFliT/8jRvO3OSVurVkwWgJUFgneUOd4LNGlJL9CEuo4vLj3f3AC0si40GdAGfwo0Yne6zI9yTak1HbsmNbkupNU4oB0r0reY9hovMSHgocKyXiNqA+LRX5qel9uunznHV8AO0XxSVlN6oNe9gSVQ/iFIx3CKV50CtaL6su8S5in97QnL6GkzASAAKneZFhN5+yWUa1hvrRznlWZFuYlsu9B3JAz/Fp+yYqnpL1Bi+LZ/tTQ4FXwb2Z1/rrfF0Uen1EWmseeVgMDe9XAv4jLA8caaHk+ipwt24g8zPE7Sh7W0iP+U3WFLqeigL6RgwC0GxUCEpcUGTbWvT2uyevFxPrr14iMH7cAaVwD5lZeT5y+KcZA8OYNe18iOOcgFuW9MpAUjBe9HzQje1WcyZAeOVDNVLSAXHMnuZl9gUMpQIbBi7lMPw9WptVMVDKXui/QzCFbzfbqhj2GV0qUDxpJyvY5r/ahaAcEMnQiPxqLM3W9cX+X3zmOLVDpR41d1G4mYuapbNtoCnnda2Qs6cWVLMQkY7tfw2M8YMfyEfQNf4F1flIl5vnWcZU89v+wsd13XWW16vT/5xEdHF9+rHR0mSy7Q3yZ8Gib75g/77d9ZiwdbP69Bb8IREhbzXXKYTp2SHbWOHYkbKFDKg59HklALs74cHQ61z5A4raC9XlZbux+lL2V8U8co0I6Mx+bC2PuDEycmcZYwjMMqXWAP2/OqCBewIl4hH2xN9lZrz6oS/tBUnpLLFYL54EUR2c24jVueXjbdHJ1QpVlBMCOvA+wNkncslZ7bZ/TRMi22M+OClmZIgdRnoAvYPWu5jrKNhFQfzgY/4sPxTzg86ffmDg1TlLhSe0j87YCrWAIHsVmzS9BKNz+lN3Nosy0UUC3PUO6LqAn0
 ZySLcXij
 hCLMsXWioEnvQqJEzTWyqkhdrCTHFNE5znPR15hMePMENuJYeWcJMDg6bN9pcHoCeyrblvl8PLcAab7BH1YFp7sdpU/RbYXdkB9np/HF+lXxDP+1S2DPe2WpgJXS5SRgzZ8tCHx+3/jiTdjYRvyMmO8cVJ3xOOnX3lLPJwq6cs5ACR9JkgoxKkRzf5A8TsGbYsL1BptKGEYv9MWFiYTaCf5CJ+M7HGVdCjvAEEl4UIkw5Vo7chzqHiNboU0xcOi7vzPErMSXtKOkbzU8xsW4vKDxUOJJ3nx11tD1v0N6RSz0Pc5CEXQ3QkXcyEsSDj6+TuUln3QOZ2yFEcu3s2rSJkS55NUhRCLikD+6WplkynDkmCOiAp/qPhiFrV9hSaPvovvDiXwkgVB13S4xGIFeoIBO3oEn2Uc4qdlLB0cBRrfqW+FLrdDCzvMkTXhsShPRvX9yE/bexUgBxCsMgSBlTEHIqzf8wvED/rQsASf+D8hI51qnGD1veO6XnaUp6um1SpdQmL/vNmJ3s2i3n4l1qoSIL/6U4liiSEKUi69RxM3eMHqdXwUWEpOCHimaF48l4+ADQQS35Al0S0ylL12/KEmE8OOEsxOgTOXFPFdbYmlhdoIDkPA5LRdIyAw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The aging walk no longer takes mmap_lock, and walks each VMA under
its per-VMA read lock instead.

Update the design doc, which says the walk calls walk_page_range()
with each mm_struct, and describe the VMA lock handoff. Drop the
warning in the admin guide that the page table walk can worsen
mmap_lock contention, which no longer applies.

Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 Documentation/admin-guide/mm/multigen_lru.rst |  3 +--
 Documentation/mm/multigen_lru.rst             | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentation/admin-guide/mm/multigen_lru.rst
index 9cb54b4ff5d9..5bab313284ed 100644
--- a/Documentation/admin-guide/mm/multigen_lru.rst
+++ b/Documentation/admin-guide/mm/multigen_lru.rst
@@ -37,8 +37,7 @@ Values Components
 ====== ===============================================================
 0x0001 The main switch for the multi-gen LRU.
 0x0002 Clearing the accessed bit in leaf page table entries in large
-       batches, when MMU sets it (e.g., on x86). This behavior can
-       theoretically worsen lock contention (mmap_lock). If it is
+       batches, when MMU sets it (e.g., on x86). If this feature is
        disabled, the multi-gen LRU will suffer a minor performance
        degradation for workloads that contiguously map hot pages,
        whose accessed bits can be otherwise cleared by fewer larger
diff --git a/Documentation/mm/multigen_lru.rst b/Documentation/mm/multigen_lru.rst
index b532ce961371..f7d01ca152fc 100644
--- a/Documentation/mm/multigen_lru.rst
+++ b/Documentation/mm/multigen_lru.rst
@@ -118,8 +118,8 @@ generation when it finds them accessed through page tables; the
 demotion of cold pages happens consequently when it increments
 ``max_seq``. The aging uses page table walks and rmap walks to find
 young PTEs. For the former, it iterates ``lruvec_memcg()->mm_list``
-and calls ``walk_page_range()`` with each ``mm_struct`` on this list
-to scan PTEs, and after each iteration, it increments ``max_seq``. For
+and walks the page tables of each ``mm_struct`` on this list to scan
+PTEs, and after each iteration, it increments ``max_seq``. For
 the latter, when the eviction walks the rmap and finds a young PTE,
 the aging scans the adjacent PTEs. For both, on finding a young PTE,
 the aging clears the accessed bit and updates the gen counter of the
@@ -163,11 +163,19 @@ An ``mm_struct`` list is maintained for each memcg, and an
 ``mm_struct`` follows its owner task to the new memcg when this task
 is migrated.
 
-A page table walker iterates ``lruvec_memcg()->mm_list`` and calls
-``walk_page_range()`` with each ``mm_struct`` on this list to scan
-PTEs. When multiple page table walkers iterate the same list, each of
-them gets a unique ``mm_struct``, and therefore they can run in
-parallel.
+A page table walker iterates ``lruvec_memcg()->mm_list`` and walks
+each ``mm_struct`` on this list one VMA at a time, calling
+``walk_page_range_vma()`` on each VMA it locks to scan PTEs. When
+multiple page table walkers iterate the same list, each of them gets a
+unique ``mm_struct``, and therefore they can run in parallel.
+
+A page table walker holds the per-VMA read lock of the VMA it walks,
+not ``mmap_lock``, so a writer to an ``mm_struct`` only waits for the
+walk of the VMA it modifies. It skips a VMA that it cannot lock
+instead of waiting for it, and a later walk ages its pages. Within a
+page table, it hands the VMA lock off to the next VMA in that table:
+it locks the next VMA before it releases the current one, so the
+page table stays valid.
 
 Page table walkers ignore any misplaced pages, e.g., if an
 ``mm_struct`` was migrated, pages left in the previous memcg will be
-- 
2.34.1


