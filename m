Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D45B606A334
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxvBanbU
Received: by kanga.kvack.org (Postfix)
	id 4BA286B05C2; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F3A86B05C5; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 182B16B05C3; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C2F6A6B05C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:55 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4AD821201D3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:55 +0000 (UTC)
X-FDA: 85521944550.11.684411C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 24A534000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZxvBanbU;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761493;
	b=iRKs2RBoDa7u6z4EQI2l5HpFSr7+NcCaCfzi0L5tErSR0ajGMYtnRMTOj2jmU/sW/uIwYu
	WtcNm9vpCWAigVhoKUWAcXc8UhkLk4a5jfPox47I54yiP7FbEsqJJYrgwXj/EhvKlNqlUC
	CGCRcWxTjBAyDAsa7VnWx7HDq+YzJa8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761493;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	b=4BVNbQFv2+JwvIIPfYwMGI6TY5yMcD6vE4nI9UsTKv9/9NqKRzeA9yc/S1JvZBasklj6le
	Ep+t2w7XH9miuGVDwH5B+3SAP7Roh1UUYGcawegE14enh3mUyhVX6RNVOZ58AjMCDlSZhX
	GRejZuXVWW3n23PXp+Ttl/mUlwGjEY4=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZxvBanbU;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf27.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A13A40FE9;
	Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761492;
	b=BQSbCsb8Sv4Z8htW/pMgI2qqUTJ8+KyLeDeeIJci0i++GL3YYtsTmqI6KDJnvnUXP0au
	 fniocNv1dSYMfgaO1Kc7jtQALzuLDzuijL0z049rYQqxzqiSCWmzHXEng/1ABWEsDlHU3
	 yKDUHB6rYM8wvemX1qG1vIFx+BR//k8rhaEYClsTUUP/qHD1374z19ck3MlaGuvK0fIgs
	 qroHH7aQMps3o3UdplHP1zK5Fznc/NkCu3JFKpymODwvH+dHhG10AbM8CdK3yfu4AoReV
	 rmiz0eKBgqGnmhxp41OkdduSiFoeAr11w2aAfVAnUXCLL3xO35l2UpOgAIxHzfAo5mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	b=3X6t3ZM17TjBioyApRccIKAlCyEdX3Ccts2Qm5/sA0xOu9JG5NhE62SSCuffaS0oEAfp
	 O99+vyNOrm7HnUyVexPC5S3cDEVLQfDLKBaJGl1MfmEYR1MJ1CHOzDix5GIgP5I42b0C/
	 JMt3dFBEIkgx7LvpnHcAuMwQKev3RsZgCwtp4rFpOdHZn52clC8XOMiL2f+gtaaonnNoP
	 BqFsPHF0DZYM1oUL4ojLCpbhK5H3UAelG+gLAkdo7Q7mpn2xNBy96uJ5uqM6h7BwOz0U/
	 0kMn7hUNuCaRhK0Y573jpq/yz8Yo1qo1knISxxqqHj9w57cD3e3lXPXmUzuEhF0PbOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFCE81F00AD8;
	Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761492;
	bh=jecVieOH05KFkIvaDmlmsPj1fSmKcNXE3ukimx4w6LQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZxvBanbUSKeIqPzJNV7qiFqLsuCi8UWLezPJ/PJ/L7VaUt81MXftkNPmFAIDZDURP
	 Pg2bu4qwdPUuvVXEPJ/eC88GglTtCFcKSMBc3m9S/eJcpoLl1nGxRQm8z7rYywibK7
	 NPPqZ+egdwsmQvZ2icGG2J4js8rMuDwhnKELk1pEWPjRWN5cD89pmU0tQyX6/1c93R
	 iZnkrJY8S00tcrrfXrFtwDkHr+xSeLN1xMPldcYL7/JLCFYnH3ZR1a6TGdLJzLz8Hx
	 7J5r31nxhi7LwkEeH2ymHTIINkYwsGWolQhbwqpK1X9Yz81CwBLH1FlrRQ9qc6KmVb
	 XvqbGin5P047Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 32ED751586;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:46 +0800
Subject: [PATCH v9 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-16-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2344;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=O3VTrEJseifLWLTvL10VQeMlG5mRRK+CZD6rKh20cHs=;
 b=nEUEv0YzUJKyhzS567hziGlfuTE1K88sEtkb2Yt5sm9Zi7SFAJRTznSxIy5HAzDBMpb4S1Ut0
 nTX9KtovU1jChCrMVSPZNSczruTFFo3pSyZ0x39r1zEmSZk/gZz4Erf
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 24A534000E
X-Rspamd-Server: rspam03
X-Stat-Signature: etsi1tayeujp7ueetgjwb619wkq7y7oh
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761492-516849
X-HE-Meta: U2FsdGVkX1/yRZEBYg3fEEUWr4w9Fx5iKSArW2cIkHF/hZcgKLvMu/tgSjpqv56jDkbeCWQXDem8eEL5Clpo154+dK7Ifk4aH8c7MhH1sf8CJh8lIjG0/rslco7EUg36WXvnEB/qoQ8nYvM+dqZlWCiVpaidJP88zCHn3TK2f2/Zy288+U01HxjfIh4fI/V7daxhb3D8bbE5M4isorZ1mGz5B7RxmW2BU3BmUbXURXtUjF5MsHNtB0zNxBgaezdelopRgZVjBPCIWLx4U93qh95nzvSroUUHwfNZG8R4/J77wtlSJEm97JBt1IiRYTYBc8HlpLOlK9qWE1zpG1sdcpSJM89dKVutC1qWT3ONktKKoiWqO3dJmbTSNz76MVq9zpuYYVe67dAKQpyMJPjmIaNtwOc6CtIyjuO3BTgJWnwaknuBHkMomSQI6pu3AuzC+6IAyCH9AUsan3dAUL3btc7wtoMp0ipuZT5oqI05k21Q+L7GXCjyUVsgQOdzyWXfdjuBvEsatp1us0vKz1KNoQbtYwpYQYP/wijXiihz2JyC/9ZEC6xnxQp0biKgGoP4widp3HLnX3gk6sRHO8J8oBzO+ZT7EVhC5ucr5Ix9o6vyi+ShOI2KvYPDueH69Vt2gtlBnih4YYlMsjgQHX1ngx4TaDL2qz1wQZTqASpQ/U/kc2zlFsWUPjRZown4DL2OyVz55cuPTH6GCRg4QtZRMu7kyh3ALu+omLg2LZ/Sf6zO6I6YXApX0+ErZluZjrOoqgi9MOkDlWpHoBCh3koWP5TtOPVJsNq2u8QUl6LjXINV9EHOu9Hf+OIWQ97fVWRI67IEAAfsQBSMC8KqR/NJbwj74TtogIl82N3rAIe3roPxT7nrIr5enYtaziTFq/C3NCIlBJwQT11BOc05yJOIwE2dhmEnJtGl5rWx4cC9Fm3cOj/BUuerdV3IlTBp2nnRY/A5D9ou9advT0V/8Wc
 L68A42eR
 BRu9RCzdQILqHRBEcOGY3H6M5Udae/QrWXVhCmfurdpXddwR0f6/UZYirUcPNF9azpjkWEAnNq512BPSvn8PTlugZVnhzOhne9PBwixswDkmu+edCcxRivrqw/IepGdRpjVqkf30oBARjG/KSWBm4eFEQRV9HP+WKf2foAE79CnT/5ZX/Z1fKtZrl6cRdsDATWPei4UrQmKR5lnNo0rF4A3xdvR7dKEuiFZvinkTzaxgwAwSSZywfWURDskczKeS3uiNHQsoam8YK7hOoOsOojq96PvCO3Pd0lwiahj0ULlkeAEnPjhT5wYk+NpaO1j1XylhmKPqPNvpuAi26wk+9ZWwyqSVfOnL6LgXC5uaxJFcvONLpf2Wd/nrkqaNwrxlkLrksnzwhlBgblmmB6evfXoDcg444Iuh/xtnvbSTPTL6ojhdsra4z7n4FGRKefRb5I01H2hgB+4GJ224v5iiVvZOZMmS9FoBlt0y8lKYQ7YSMEebn+jSP5VKEKKZYXFItlOB/ls1F8T911PJcHTsGbZ5HfGJZlHfP9cTJGptbMSfiYemcatUF/VySt7B/LFZjnPT22mwdjAwfTzKpr6fzjK4a/Pbsckhgbcy7GlitTreABZMGHhQt72asyBAOZ+6/GVkVmkIuIWoqNkYXVOFsHUjz2yXrlr8pUSrCpgmUYxugsvOiXVdDkA1bGUMc79gi97v8OQWBD3Stk2vNwGABxjkoQNJjMZjG1aaBmA43iI9YuGAW2W+0u1cxK+eL/pl8grcFvTLpBFYebGzrHm6kIN0C4LCPP2xnQYmiI/YTxxRhvvyaVfYGV1QHOfxlKTj5yDa0L8ZvMFY4cSJeEpVsMEC1HESqfdWNmKrZfwp4AOntnn3AYfFgxIW+Y+N3jPAoOAfrhuGYCcXx6g91oR5UXOnjhYGqhM2KiNlTN7hEeUkX+dRDZvwdE0w+70pVrbQM57BV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/huge_memory.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 3ecd9cf4b666..975e04121ea2 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3109,8 +3109,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3232,8 +3232,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);

-- 
2.56.1



