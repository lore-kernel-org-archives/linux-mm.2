Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73FB5606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPmotXZf
Received: by kanga.kvack.org (Postfix)
	id 781966B05BC; Wed, 30 Dec 2026 14:44:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 731CA6B05BD; Wed, 30 Dec 2026 14:44:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622DF6B05BE; Wed, 30 Dec 2026 14:44:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 323376B05BC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:44:22 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AAAF31C4337
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:21 +0000 (UTC)
X-FDA: 85601675922.06.EF192B2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 046ACA0004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fPmotXZf;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659860;
	b=dFExgr9wylYwLBVYFG+izuCbtfoE7/Ye1ne0ku4detL/JXbfTv5Wl9pfFG/4UKYeo2WOW3
	Xkwu6LufP82rURexb3tmbCm3Hy3SBBXC4GGklfoWXygYH1psYQesGNl35HfyGOe/t/Z44y
	ZI9vOmb0jfzvkN/kd/CZH7VlrmyePlo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659860;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wp5DTzfumVmMgoPC2Vxa3uZ7IRjs8uXfuKbzTH2T8Eg=;
	b=x4pL5VIc2O5ta8S0+TmFGylFv5ukMKfVHxQKmQfoOWzHWuo2SdRcc4vxpurbsXct0ZdrCe
	7Pjv/jEVOlZdY7G3Y3J1owP673jD5NQqw3TWJ6Ru3f+s1lSyJCZMOoCpMXyj24wqH84Pqi
	rCVszBskj03M6noKLeR0TzdA4LLuako=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fPmotXZf;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C7BE612DA;
	Wed, 30 Dec 2026 19:44:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936901F000DB;
	Wed, 30 Dec 2026 19:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659859;
	bh=Wp5DTzfumVmMgoPC2Vxa3uZ7IRjs8uXfuKbzTH2T8Eg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fPmotXZfMPvOGlVWaHPNn7c/AsmX+C3h5r1t8+/diLK7SzC+EqThrFZ1vucGuf94n
	 PoH9/hlrS8bw7mgzragmmv9ZqIWfv5eDKiy26sjBPTKhRc5QxG2aMCOfn44+nTNEuP
	 34haVP/EGNMZY7O2FV3zkGonT+Ow6PNidbCTq3XNOx0iudsGWpWGt1PcIHZMSOqXqJ
	 aHtwoakSMPtYIYhQYRXkdktdM2W8QWim5uM5v8weN4ILk+OlugYAnQtAMf0PetPi7o
	 Oi8dTKDqPRX5LWQ8HF2ht56eOoRZn0Lq1JIFWkVPXZWqMoL2G0kc8F7gmxj+SiVioM
	 Pd6nr3aNQTLeQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:20 +0200
Subject: [PATCH 06/39] mm/page_alloc: make free_contig_frozen_range()
 private to mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-6-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 046ACA0004
X-Rspam-User:
X-Stat-Signature: tw64zgn7rx7wajwpekdy43tgsc63oz8n
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659859-797621
X-HE-Meta: U2FsdGVkX1/saXNvmJSndaSfJ7CLogC3wJ5FJB0F/bItzW7n5lujgzLnqx4Pb67FXr655YuChsjhY6vWb0LTmhhqaa8Cyr1SXFb6Y8jYIdEXQx+ayxQ8L3dYkHX7QUV8BhiqaFiEKuB8/mr7Roqc73jw/PpZe9Bf/MS048Be4bFXLm55OQrclFNgLsAfvujd9tDkS4RcufJcuaiS0EH4daqBF2xtWod9WLPoZXPkZnLatq9ig7myfV3V4NmugfLNwMfV9WehQ8GjFgWQU71vtKEnddUowMgYJ3+ZrgTXmV3iI2bPfOUceCQnwBHwJb8jNrQxqFgXTg5+RE7G4nbt6EAzXJmt0ELzpe+IlDxW4uErX9NkkgqF81DV5sIe4TijbbwjTYNzh9skOW36XPkhN2WqLE7FS4WZiQiLKakpeJeHufKuOB2zbJFhKnISN8qCwkAaowLyYvCQj1rzC7oKqb+AfxzbGxQgyWfowc25PmmBI1AwrRJ2vifib5frpZmVr1v+jf3rdxbpU/tEPDP9iV5cWdBQmyiVgpk5R/JwVEmusdhRoW7K7m27EOADmqLArWsBXpOuM0sEOIQ43lvpLDnMxcjJEOlEXItLT9nBxP8PQe4OIC3OQ70YEhVBjmISbbl0dalgfMthZjEoOKJE+/dkSlyeqiTtsm52qXMSzsSE/1JR+MphFZH2I8f/YWFGHco0n6FRC8iQxDTwGeQqm5rJHLUNjskQqMLttN69SdeBCxhpkswa3j8rlLVpGqxo1/UhPonU9bv6xFTUjbgkxFf8KbiBR+3wF613ubyCbUoLGD5q4VpXRmfXLCIUdg/JBlrT+q14uhtO2BX+gH5Km3gtBayD1L8nBET9hErM9D2AuE7V3vrojj69191qA43hYkrs2JNkCmU6q9HbMFxOKMYNVNhbBlMm25nIIvy5tIsl0osdeuKHGsKGEifDUTiAsZ/YHl7PCIxGpFliP5n
 QcomOs6/
 0VSGctA9deSH3iGlbVjiAMfIB3kUcF1YRv4QxzEe0H93736xR6IbKt8ens36Y32ti6WXT0Zfk777fwh4DK7av584dzzAsyio6L8l5Pwluq+bIhZjptUsIi4jENhpmneDOLKSq/1HR3OnAe3l7lomH9kd1suWmjNWBBkW5F3JryvHz+c6xr2WLOQWSyIR5pXn7iE/Cu2Unjkc1u0+XNia+LJfTwZtAMPw0ZVSuemhxL52TOcAQ922A6GvAfCAZ0ABAdfqy3ZN6omQ3vy0OMq1FIWavf2QiFd9Nndbxcc1w85c6F0YV8+zv/Nbtsvr+1IW8ZRxlDxK519yiaUoXEFn453iAbcLn64AylUEeS5pnJyS+lzfZUs/D9ONA/r963QpR3t/nc82wa8k/fViMlKXVo7KkGYZc07R5HVU+7vdkz7QQCMkxjOoFoSvcsfmcVFtqxbyweEME5C/OCFgeH6ixAJ3bbHPPq9FOJ2spCFru132l/ZkeY1d8vuYcq80kozdXhdV7IuuakgsKNq1D8pX+/d5i1uqmCqv5KoogaomLHIleDx4hv3LnC9tovSMzlfIVb+pITMYOnwTyvlh8FASG8LDf5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only CMA calls free_contig_frozen_range(). Declare it in mm/page_alloc.h
with the other frozen contiguous page helpers under CONFIG_CONTIG_ALLOC.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 1 -
 mm/page_alloc.h     | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 0863b502a692e..5c36aaec28718 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -398,7 +398,6 @@ struct page *alloc_contig_pages_noprof(unsigned long nr_pages, gfp_t gfp_mask,
 #define alloc_contig_pages(...)	\
 	alloc_hooks(alloc_contig_pages_noprof(__VA_ARGS__))
 
-void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages);
 void free_contig_range(unsigned long pfn, unsigned long nr_pages);
 #endif
 
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 9cbec14c1e5b1..f5df1bebac5c8 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -273,6 +273,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 					      nodemask_t *nodemask);
 #define alloc_contig_frozen_pages(...) \
 	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
+
+void free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages);
 #endif
 
 #ifdef CONFIG_NUMA

-- 
2.53.0


