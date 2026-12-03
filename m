Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 186EB606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJVk8tAE
Received: by kanga.kvack.org (Postfix)
	id EC3E46B05D4; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9AB96B05D6; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3BA26B05D7; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A2AA26B05D4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3D3A3A7FBD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:51 +0000 (UTC)
X-FDA: 85503293862.10.0A1A9BD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 236DF10000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aJVk8tAE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317429;
	b=X2OKp+xrX2b6KQRpoPgVXogDMoggBH3xdH3xGjl6OESRoYyyiW93wTHoQHX3IXFwOUO0Fl
	UMHKyQDYufA+KgVWlvclS/U1qiUM6nBfErBFGzlc/RzjQTTPWQiNitLD3nT2ek+qY9M8iX
	9hb6bGAKWpK8V9MiN2Yb+52VcblqLOQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317429;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	b=32rgV6MT6+jZMojwnIXPHcr3m/1xsPV7H7oh+KYR3vcS9JhEclfVzbaw8RvXgaMINmneQD
	szbT8xM7G5N2PAAkS6BjgIieISb0tYn/wdTDqwwxWV2YLgzN7DB/Z/cjaflEEKYxr7bU7n
	6/xiC+3e2sHeSlcrVGIPalNlk1/q/JY=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aJVk8tAE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8AFD562BF9;
	Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317428;
	b=xm0obRLTuniUF8ldXFUzPX2ea2zZWe9IIuPhkFhwhDPzFJNdJ2R3NSUIrnttyuyYfEzM
	 cRhsd/PgZ0M937u1VH8oDOqIq9/WCu6+I5nNnT/xO7XU813DbRED7kN+xy+A8jUmxwHEr
	 FH50/sRGWlMJ1NUSxqq4+xbfbvMmwjfZjBK1eytKI6e7xkZUQ6tH5VTUhTPjaSvFPMnnA
	 KkP77AI4T0bhUDEleGrDpQrgvd0p2HBg/stVqZ/a4qZJgOrq9SkSnWbdcUP5fRag9+Yvp
	 sruRz4DZkP97mPnE5pqPqW7eNuYduEC6qiOqGHJO7A4QJnhBKyxH4R5ZwyHxYc6wXsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317428;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	b=vJdDcPOj5NyzEVu9gymac3QxMZK8kSUlPEyIFQwjBFouhy3K8xf4F/bVWYWLdQ9XHs1Q
	 zwrbVT1/XFfL8M9wpMaqWp6kndDIHW9wLG5bh+5rTwN3SLD7rmmIogMb7g+SeWCULCVEu
	 gF7aM5MzvevmfNoOSU2KkWJRf9jxT7ypsZdM9s+qjUwQXU49b+MBn5SJE4txEcnEG8gds
	 lsQuCawXey2zY/Uj6T1Edz2btGLkzlJkyeCJk283TuOoj89vU3vjMFjgGB0/xbu6HSPry
	 Kz5yi0NTDuGuOL6tirKO8/KLx/PCTYom3h11ezvRXCm1Y0XpQWFOUAOybV0dKHo+q/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B28931F0089C;
	Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317428;
	bh=nM3zXJQmWtP9snIaNZz1SrsJNRT1EnLrjizW3r0Gd1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aJVk8tAEqogE6Y/Lf6uAeFZp5S1wQj9xVz4U+3bLpnH+zIL9g0iiAmAeCNuPRrLdK
	 HEl7KURdYtHkEB1BE2ZJwykDvvZspUB2ZDymkY7OU4NZcfzMiMpoeGSctKKU5HXNXX
	 9M0UgBE7LOa0q1jNvgPmjAU/br1pJM3F5udma08LsT8pY4Cc2J/T3JsEs3ivnxLxcc
	 AmykTh60P/aloONwAuLR9ZDkvWsAeV2ocPEEl68JfBeNXHKX7Yq/maqQqY2vI61GqW
	 ukbCzkKjIAvtEWAW4/LJrM1+M8yDya02ZQnJcXE9FEqnykqOHI8KVNjNhbZgdb3FDD
	 29asqmg6MJCuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 942534FA73;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:46 +0800
Subject: [PATCH v8 15/19] mm: factor out folio_mark_accessed_vma()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=2672;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=Dk6IwJTgw4jZHeNJh1d5I2ZEUvXpKD4gvUU+B+ZplcE=;
 b=SCWVClF4CphlBefXny52T/IDzNgjVS8weYUb+pQxckvQCfG1oMeq+sF9iWYFn2+Hgb2BcOq2i
 4849tSoX6PoCJedNkPeqEh6eHcVGK5hxTYSw0fa1FhlLtW7lys+FEyD
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Rspamd-Queue-Id: 236DF10000D
X-Stat-Signature: 6zk9texzhwymzojx7868mt3mn3dq3ejp
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317428-106577
X-HE-Meta: U2FsdGVkX18EXx9gNpOpEjRhIrUyjySzZlI3Gd5gBiQwKv/npLz/ClXtq4gd0XKhTvM3GkoMntez9VLqR/LnAaV2Ol5XrwFVYBnU7pSO/FaL8rJLutmxOthwUT+JRxF7nl36hiG1dpMYoQASF0Cj1jZJsjFp1eiPWXlNC0aKU7ifJjL1VSx/myh7SUfBesfLVkpeS5913szUqTM8smdQINcO9ZES3SEWI9TB0OwH+/OrDbNpW0MXy89xrpFbGnZHAn3fcdZCs0mhx3pasYhYp3c9fczEweVx3W6XJQVMSQ0IMVqmIvVSGl8v3hDTJP8gSB9F8tdOyHjLyZP0uBEGXx2ruYtiqYDWzqXKERzLoOXE/vQVpjUNBDj2FTPoigdU8f5806u7xDlOi+Uw4z1ZyLfcNKdbiAUZwRUYVhi6oZ8IuWcO4ZlTk0twlxyhQ+8Fq5RiZBWKG70ke9oqtq5tgICSVRrjOaV1Of4qv/Hl2AWVv1cW2UvMJQiUb0FsUdK1+Dspd0rb7ATmV+9535gD5gT2Kds/O6diJJAFsdY6Iir9POiuZUrUan4UWFEOu589fVlppheAW7ZcEaToFMgztRNDPQUgwX+1HxF3/JjOweycOcoN5kdLoexoO6qnt/2FUVWf8bn7mjxuoDHURZnPI8HJ4MpnTlPf0TMnHuHOj9NI8m9GzodfnjOF/4gIV5+n66l07/0DMsvPLQ6PTkEunfxVKbXramGeJqyqNihrr2Bn3QjImh8cdPINl8LbfqZNLYu7it65Cv/t964fCPAeoQbZxyTmvHRk0RnItXYtvYaBjM+7jCRIWyOQRLRMIpcbqBbL2pxYWveKdh5w8C/Fw/nnkYw+J7mbrj9ZGFKzi8JA9lZqSNfYtLQRVM+zOjtRSMkx+3p0LCwljJcKBaejI6PKXwcQpeUGcOWHhXlNQ/Z0TLD7nrA3cTOqud2SKO8rSu8zGNOK0heeN06P7oH
 CZtbTOsB
 GQUl0ntTJVNAidzlC1J+YTHHDbCyISsh6eCnZIsC3JdQzCICMzwQgUz0JjzYTnAFzOEACtcir0yzOz3dhfwu3k46FbaoyAgM/0g7wZmHSA8vIdnmD3Ynn6inOPsi92BKzuC0V+hzXB0RD4ajVz+UuiaqsOuwSF3f7gt/Fl6Eg1BhUgkWAdPDMCMkiZJB43y+mCkdZcgRjjotAjOhPm4pqwIO7HuaBYWD9l7C5sjaz775hGULBEplQ2Q+IBzzUyuC85xSM+wjmlqDISHF0nzFB6mrf7utaq6yOiue1I/9DUWiUicGNZEm7fudpw88aV7iVBGBQMuGoZbh43tVhfqDjmxS3Y79aXCLMPfUr26BmWlwzYiOY3PTCE6Na5HiDjGs3p5c2wMIoBu1L3b3DIZImSEFuLy7pD2Va+2I7akU4QE+Zumuzpuo3DVAtlVbjbqdzezkhZlxTZRC1VeLhEuD5VlUNCPcANfKx1VXomnKb1ikitwKLuezKFQbUBlnk8YAGdal1PgmC9dDIC4e1Kg7WWPFpmOwN+FNlMc7K+1/TIVXStTsjkD3ZemssTcqxcDaUH+MyYK8kXUAzyYiafJ8ClwCI4Nyem6g7wBfQgE75632pza0XBIQ1vJYu3Zs1lHaJE1e74YNWE5Tt0q1Zv6Odjrh5iXImI0GwH/6wV5AgPq1EbzoTzFJoQzCKylvIPllf0CiEe/LZGDWnNDCOnCX5ssTU4chyo7Cr3DnaC/mEVXxEn/YSDPLPuuXBzvb2PUcAd131kd0U+pvDWrBU+vhtOkRW9x97+FcF/0Zevgj4l4eJO2iRsajw7lkWqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://lore.kernel.org/linux-mm/awXABa3dYhEN0YEt@KASONG-MC4/ [1]
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++++++++++
 mm/huge_memory.c          |  5 ++---
 mm/memory.c               |  4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 799082111e8a..11fb6001d795 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -792,6 +792,18 @@ static inline bool vma_has_recency(const struct vm_area_struct *vma)
 
 	return true;
 }
+
+/*
+ * Mark a folio accessed if the VMA has recency: accesses to a VM_SEQ_READ,
+ * VM_RAND_READ or FMODE_NOREUSE mapping do not predict reuse, so bumping
+ * the folio's LRU refs for them may even hurt the performance.
+ */
+static inline void folio_mark_accessed_vma(struct folio *folio,
+					   const struct vm_area_struct *vma)
+{
+	if (likely(vma_has_recency(vma)))
+		folio_mark_accessed(folio);
+}
 #endif
 
 /**
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 129e37e2db3e..415df65c14bd 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2525,9 +2525,8 @@ static void zap_huge_pmd_folio(struct mmu_gather *tlb, struct vm_area_struct *vm
 			    mapping_can_writeback(vma->vm_file->f_mapping))
 				delay_rmap = tlb_can_delay_rmap();
 		}
-		if (is_present && pmd_young(pmdval) &&
-		    likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (is_present && pmd_young(pmdval))
+			folio_mark_accessed_vma(folio, vma);
 	}
 
 	if (!is_present && !is_device_private)
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..94b0b1921f54 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1762,8 +1762,8 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 				*force_flush = true;
 			}
 		}
-		if (pte_young(ptent) && likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (pte_young(ptent))
+			folio_mark_accessed_vma(folio, vma);
 		rss[mm_counter(folio)] -= nr;
 	} else {
 		/* We don't need up-to-date accessed/dirty bits. */

-- 
2.56.1



