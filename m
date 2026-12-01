Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E82D2606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gqy1fT3p
Received: by kanga.kvack.org (Postfix)
	id 536A76B0653; Tue,  1 Dec 2026 15:19:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50E826B0654; Tue,  1 Dec 2026 15:19:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 423A16B0698; Tue,  1 Dec 2026 15:19:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CF9FE6B0653
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 64AAB8104D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:57 +0000 (UTC)
X-FDA: 85496530434.02.EF7CE82
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2026118000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gqy1fT3p;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156395;
	b=8Tx/vJAKT1koMmBlFv+5TRxRfPn1P5mMwNx5Lhbzgcv9F6+G3I2RG+oqaUstb3nnMjJSw6
	BUYmcT14AW9Ur12jYN56y/IQ4mzl2CTs+tIARYILFpNmCOLxjPlXk9kFfcwcvYB3vSK4m5
	Cur4JChgG0a/Q4rmtD7j7FiF4lDZXdU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156395;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cgbozr/c+1l7uQ01JWUVFcuMuL/XNwtPtfVwC/yVWkg=;
	b=csIYcMUqNdkFIa6a9clMoIkzjVGZYBY3dtWxGiOkMo1LmRmJkLHhpIAAbc/yIabx8C9Uap
	mnf5PXPzrpTUL2YvllYTRMNJT78hiktTPG8fz2i3H9t1FFRJMpViC6nWM1swuIxWOvVwdG
	kaYT2+RqhjD8biOLP6yn18JsHiVy/q8=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gqy1fT3p;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75350455E4;
	Tue,  1 Dec 2026 20:19:54 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156394;
	b=2T0B3CLHn0TL4J8ntJEdqzz/ZH4eX06jSL/sUQwEJRTYajB41HE1cTNXblLHU+yBQmSs
	 8X166TRdlPMhhOwZxkcvDDY3JdT8B46WNXreYs91da2qTgbwKiRf41qWWiLUKQ2NG/2in
	 zgN9e1HiH9cIoa0CoglZ6Xy2R652WwHFDnaJHOZ6sz4yRyMgGbhfW3/siyE3A0QbCpRYk
	 1m09P286IC+sw2hDdL5fbEEg2snjzFaotsT/SbDWvJzpTatvB75ssPWgP/5pfQx8nTq8B
	 7WUHiRUUk76VzxTiF78RAJ/VyPqNF/u//eOUy2vcrys9mbn4eupmlf3Nfy1vpwb+lEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cgbozr/c+1l7uQ01JWUVFcuMuL/XNwtPtfVwC/yVWkg=;
	b=02DppKOB7lXM7zG/eJ6CdlnXzfOY48BrH6IZXFstaOhV9PDkZw0G90ZizqDF3+R9YYVw
	 ltEouPcnYdY7ZE5ItG8ZYWwPJ5625Te8fJY1hIEtCrPGuVonvz3GB6zIjYMcbpemN3w+N
	 ZqMHdGthDQkh8wHQrNisq0uXYx0SxH98gV9s8gDhVrp3hiDR3+bDJilL7yv3AvTfOxWUR
	 LLzFyFrRSl6guS7yUjHE1cH2Mj8jkuewdtxVZNOuIy9KmwsLzE2raKz3HvLd2IrHcYVQ2
	 G3vmd7sjCJIZKW/N96B7JQzbUBb2KqvhKt2Z8Q9BQuZprX2TRiHMKVBt2GgPvMI6DxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 835FF1F00A16;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156394;
	bh=Cgbozr/c+1l7uQ01JWUVFcuMuL/XNwtPtfVwC/yVWkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gqy1fT3pfJ8UP+ZT+wAbSAWKVSCIeEhW8YGRMxbaRqn5nsCTeMlg1EAy/Zpv8rzo3
	 lztBt8UTVLlno5ihDgB7gSL5pL6SJulOqoasrX7jJAErOqwYRupLcAbvindomycCE1
	 sbiMsLTclwk6Ho7B7tED7wcR/xp5ULfgpI1gsHtM/jmbcEBwqN12z28JMxkCBjQfCJ
	 e8LSmuo64mBL+mpZ6sqFN83AIB5JXQUnAXUTkbHt5Ynu7jrLlNkh7/DStHJbLW2yI+
	 8N5xoR32/8JryZGMdkGokSde8vZTm21clVkFuA22ysDyx3dXRPM6rJLiRRTJVv6giF
	 5E+Qkl0rTuvFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B6574F0B3;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:48 +0800
Subject: [PATCH v7 08/19] mm/mglru: make folio lru referenced times count a
 generic API
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-8-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=4890;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ttFmOeEr1izsLZLNvxXWvLR9wQw0aYtQRd/khYmN3v4=;
 b=I/FaXDGjy+Udpb9uwkPQwSl4F3w9JQ2g+MVEzZ/5TmvavZtA1yck/TGnc9rsySxe5pM1xUc1N
 P7tNZ+om7EjD9WZxnhz8lEbfevm4Yz+muzPkBNGmmm5JZn2Y90O6WPy
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2026118000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ipd1be3n6b1h63yyauhx6cefuy4ag7e5
X-HE-Tag: 1796156395-150527
X-HE-Meta: U2FsdGVkX18IG114YNlfysxTohlfXpgwpbERo6HudyHQquNexIB4aM/kaUK3yj19fdhvBRoLJiZR3bdliy/BuOulGrPFWwC13c7Lcu+Ox7eZd7y1QMOja3MK6bxx+WpQwHrYMk8CtgHbmi9lXfnbE9Y9Ca4cSRWDWRILwAUKJ3U67qI//A0XepVgCFApixnlPABQ6g+R2+FLZszYYlcrd4IhoBT0fzxIhOwUZgigVZFb/q9BXCfqcFW+Lrar1d4vITWRLx8TczmcScyHZIuboEefdXlhd7TMVHacWJP/t+RE2JEXvcshbYKeL0kAu1jil5ua6Qa2Hp1Pl5WRy50F7E8ChRl8bapcGPg6Ti89CyFjgUlcX2Ijmc5HtU1nU1KPD+v0DaxOQCTTLfZYBJ3qcmkw3SJg08WIYL+/qphDZ+LIv0UWQjVJ+fHS1ZZ0uXvkj6hY9ON3cwpHRBix0LAafvx40+9bA6xYYRR0VceYXntegKlyANCq9l+PVzqwG69c15AAC2OLJ3ecu205HxlnWQT7nU+z2FxnnShSe6VQfnqqrSiK0ncdSAV32lHphKMCqR7Dd6OnE5Dp7y5ClgtGUYQ37vG9ZUTNlG5NMnhzHiXXER5GxYwTWBTk3WokZ5l0BN0RtlfZPqAASeN52zKlTLORZKr+z9OXLkXlbBNNu2AgFsyEX5iGt1PVhRknh0bMJSSI14RBLQvUckYwN8oIRJ/4fFNzYdhsqzC1/IEyMAgU1/SNX3Kgucp13nzRc/SK1Z6CuxiREWVaG0fjMT0sF+qKmoDrv8t9h8jQmKQqtuWwtuZwNLA5AvsmtCxhwaJqOQ5cNnmkl6L5Q+V9xT6mx0etc8gIrBaIkrP/yiBhKKMb+uvOyj8yvgrtPZnkSEH1iq3yLHv5qPucWyFmpV36SUpTLkTgpxwgpDWnjnf5Wa5vI5qFMCEN2lymhD4Kbg9wJBCp0JlN2UnKcVgUYQC
 pAg8adr5
 xvkkruaS9B0PRY8ljP/C8dekVQU4Pe+hpuvOLPeWDLIe3GvOrIvDvdP9WPVrWJn3evbe/VQquNOC6SIIgbkfwIo0T8GgI/Sh1OaueL+w+ICYNzBqaiompaoxXVH90ESdmeZ9I9xGmGWNkJ94DR2C+KbRLb9q7XUAR4jdVHx3zr3wwPmrbuxTzLE055A2TSxvTkeF/7MhNdKnGSOcgnDBJmSdFkyltCzmuIP0Jo6N+Lxx06lpnxy5NYMtebazSWfBgmmbXcuLehSvBkwhmHO2n1QFWSqgNqeLub6h+nGCsCLdPEBxy4qCZkwM8rc7lGNDAuTOphvEXKhmJn+NAb+BOk5a1qYi5O6DcN0XfcHraMaxBB909rkJY/8w205t7EIS/rI+0amGX5LysQwFnPINkIrI3y/JCluCAdQILO2hEJVCKzkzLSFdfSzPpD3o0awFdHx7m3w/YclOb3ETbvTRh89I821vdwdbzE0zJQ5RrmjEJ8zLNXSmTZf3sl2M/V9C3RyDNczzpCGyocbVInbOyCIJNYJdnXyDIKWBTDHODT85ApTrtqK8zkxWNGAFX21DZoguLJHFRYNqN1nEo5gY/flzsnBiAu8QrgSUqLnerDlnv4SIe1VCdHykJlxo2PhdIY6hsGgiSUX9jVPyVrqutDpFIytQC9iWRxnbNc6Fr69dZl8+b+4GPeVFfpdk9oVyIFVQzErzxjCmjAXOtFV6nddV5QaEfblBU4BrBEH+9bhj4D6GNof1RXn3Gt7RWvqWXhmEhCvZLk/qQd+8GMNKxMK+6ZP9CbrN4OHnf5xOng+ebeV0/rZk9U7dPYTAvI6PmJk6infdsZ+ssRgBn9SnjZ3KtynVPnH5WhBBrZpk5pmYXygThGpAAsoREkZeFEKky8whZSV8pzt1fOndsxbGO/NlehlcBUy6rN/e0+jJAqBmXomk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Pure code shuffle, no behavior change.

Make the folio LRU refs helpers available regardless of CONFIG_LRU_GEN.
Without MGLRU the extra bits are never set, so they are inert. Move the
lru_gen_* helpers into the CONFIG_LRU_GEN section.  This prepares for
unifying the API for checking folio referenced and workingset status.

folio_migrate_lru_refs() now migrates the complete refs count,
including PG_workingset (bit 1 of the encoding), bitwise identical to
the direct copy dropped from folio_migrate_flags().

lru_set_refs_flags() skips the nonexistent mask bits when
LRU_REFS_WIDTH collapses to 0, preserving the two independent flags for
!CONFIG_LRU_GEN builds.

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 55 ++++++++++++++++++++++++-----------------------
 mm/migrate.c              |  2 --
 2 files changed, 28 insertions(+), 29 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 3cdad5765b58..1749cbddf125 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -206,6 +206,12 @@ static inline int lru_get_gen_flags(unsigned long flags)
 	return gen;
 }
 
+static inline int folio_lru_gen(const struct folio *folio)
+{
+	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
+}
+#endif
+
 /**
  * lru_set_refs_flags - Set the LRU referenced count to folio flags.
  * @flags: pointer to the folio flags
@@ -228,7 +234,8 @@ static inline void lru_set_refs_flags(unsigned long *flags, unsigned int refs)
 		*flags |= BIT(PG_referenced);
 	if (refs & BIT(1))
 		*flags |= BIT(PG_workingset);
-	*flags |= ((unsigned long)refs >> 2) << LRU_REFS_PGOFF;
+	if (LRU_REFS_WIDTH)
+		*flags |= ((unsigned long)refs >> 2) << LRU_REFS_PGOFF;
 }
 
 /**
@@ -274,13 +281,31 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
+#ifdef CONFIG_LRU_GEN
 void folio_inc_lru_refs(struct folio *folio, unsigned int flags);
+#else
+static inline void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
+{
+	/* Should not be called with !CONFIG_LRU_GEN */
+	WARN_ON_ONCE(1);
+}
+#endif
 
-static inline int folio_lru_gen(const struct folio *folio)
+/**
+ * folio_migrate_lru_refs - copy the reference state to a new folio
+ * @new: the destination folio
+ * @old: the source folio
+ *
+ * Transfer the reference state to @new during migration: the MGLRU
+ * refs count, or PG_referenced and PG_workingset (bits 0-1 of the
+ * encoding) for the active/inactive LRU.
+ */
+static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
 {
-	return lru_get_gen_flags(READ_ONCE(*const_folio_flags(folio, 0)));
+	folio_set_lru_refs(new, folio_lru_refs(old));
 }
 
+#ifdef CONFIG_LRU_GEN
 static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 {
 	unsigned long min_seq = READ_ONCE(lruvec->lrugen.min_seq[type]);
@@ -438,20 +463,6 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 
 	return true;
 }
-
-/**
- * folio_migrate_lru_refs - copy the reference state to a new folio
- * @new: the destination folio
- * @old: the source folio
- *
- * Transfer the reference state to @new during migration: the MGLRU
- * refs count, including PG_referenced, or just PG_referenced for the
- * active/inactive LRU.
- */
-static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
-{
-	folio_set_lru_refs(new, folio_lru_refs(old));
-}
 #else /* !CONFIG_LRU_GEN */
 
 static inline bool lru_gen_enabled(void)
@@ -480,16 +491,6 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 {
 	return false;
 }
-
-static inline void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
-{
-}
-
-static inline void folio_migrate_lru_refs(struct folio *new, const struct folio *old)
-{
-	if (folio_test_referenced(old))
-		folio_set_referenced(new);
-}
 #endif /* CONFIG_LRU_GEN */
 
 static __always_inline
diff --git a/mm/migrate.c b/mm/migrate.c
index 96b66a272379..f59dd50b3f22 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -807,8 +807,6 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 		folio_set_active(newfolio);
 	} else if (folio_test_clear_unevictable(folio))
 		folio_set_unevictable(newfolio);
-	if (folio_test_workingset(folio))
-		folio_set_workingset(newfolio);
 	if (folio_test_checked(folio))
 		folio_set_checked(newfolio);
 	/*

-- 
2.56.1



