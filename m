Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50CB4606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icdH7AuE
Received: by kanga.kvack.org (Postfix)
	id A2EC06B05CD; Thu,  3 Dec 2026 12:03:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A06FD6B05CE; Thu,  3 Dec 2026 12:03:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8353B6B05CF; Thu,  3 Dec 2026 12:03:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 534C16B05CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0D3761207D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:32 +0000 (UTC)
X-FDA: 85503293064.09.BE648DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id B983D1C0010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=icdH7AuE;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317410;
	b=SlXvCnNjhU+bGmZu9r9KUBS6nDmhb4oav3W1T9LiizSc4oyIwvQS8JfogTdiBrs7k7iw96
	QixsOZN8n72/wPVKB6bdkkNjZRJ38iiqtuf/fEC+CN0pGtf9Ik66DKpDt43iHR6DfNzOL0
	X9LZ3NYdrHhDdWVQtiKMbGEQHxeGu+Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317409;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VvKhkwThNIQmPbefrhYn7JcJA2SNNd0JfPYvHyZTspc=;
	b=TNEhNpi9Sg6JDOC/Q509uGAlyiVVqVsNziMFuYJmgbe7pcaLJoZ4Y7Vd9GXU+IwQINhjza
	H9j8VkniIagpuHuHWAfsKAM4OM8Uyo2anABBZ15NGL8oI/Cgafb5ih0cM0dq7jK5UF/NjD
	4V/xISro1AB/YjQ6WftgBLMDtoqGs8Q=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=icdH7AuE;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf20.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FB7541950;
	Thu,  3 Dec 2026 17:03:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317408;
	b=2gtkc1varXPb4qRdS/f1yDK2Vzq22e7vHgRd8/Ot9I4erTQpymrfksnco/g0GAhBybr/
	 8Pl/8UGlmWxm1+3NO7vZbH3XPnwAsGzDEOINgUBSaDfXndkKtuYcC4i/GvS6gtp5M2Ii/
	 6UEZCMbSbHthwEe9DvWtaiD8p3x8lURGixeNDPrifAq1vi8u+Yg/PlK8Rzirb6gRMGNzW
	 TckcJZ7jJJdm2zqOXsudC6M3RFkasvh8rbCG2UGOAzV5l1rlPinvddvBoFHyCdePUj7dO
	 59kV6SflmPJqBQGYEhCE1EIg0UQxUeHMbPob63586Ln36lC3Kn9YX2GuNzqZCQ99nOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317408;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VvKhkwThNIQmPbefrhYn7JcJA2SNNd0JfPYvHyZTspc=;
	b=niCvi+mDu06+jHaQokjNc7ry9pCgENIjVzvVXcSTj0IKkqWFIbRixQRyI/c4UqS9i5MW
	 cytecNogbrHYTcQHk5GaFqH1Eq/yK4CtFfmLReViNVfprOj6Xrd2jYIkyyBnK/fUYqZK6
	 VMhpakYsZOfBYhsQjs5cgroDvK0oAGaW7r5PNBLERE9Io2I9SFllYHBNyPZC/EKlQBXoT
	 NhQdg5dj4T03pq/RVihxDsTgx9XoAPFzpKhPdicVQBx9HHpWtwbACA+tX+t6ixTwbPp56
	 gDad/KFRK+gUxpA9cZvvlFacHbpO0B5G4FJgghYUpKg9OhCoIpUHGMZ8H3R67Xlf/3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E97AC1F00939;
	Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317408;
	bh=VvKhkwThNIQmPbefrhYn7JcJA2SNNd0JfPYvHyZTspc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=icdH7AuEZHrfA9lX2N3IyzzQr3v8CC2t1y7H+VPqLtnntKhPYtARBAUdcqSGfkXtV
	 yR3O1OpL7VsTAo8IOmG7r1djN1UQl6fWrnydvyUiaIz7UOANdwsobh6lo0KnnF+Wk6
	 n95YedE2W7jP/QVCoUuT9bX3dwnni8WZA2K0YzNJfC5DIlKijdCHfo5nn6BJcE+X3v
	 k41AF8cbE2pijEafEBWoWu3HRjyyJTxW9RmQcbs12AoOnG7DBKQSg12lUtoikPR1ng
	 UvvnuBKLJfZiwuARh08TBaMv0xu29pKV3HDfAK6tjRiFwkJ/OiANjK9/h0lktmbtdA
	 aZZgZGGTrQOGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E3364FA57;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:39 +0800
Subject: [PATCH v8 08/19] mm/mglru: make folio lru referenced times count a
 generic API
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-8-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=4891;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=V6t52G4V/1cbnWbdWFBtRHfNjAb2pp3dsj2eCcCCAIE=;
 b=r6zAm3tIsG6w9C/ELV7Qn0OpaQjl0eABgvJTqBiTwo7XZBGXLAhQvk78zZJmP+xJ1oxhkP11b
 bZHDocQZTa1C0vgnzv/KVwtH61JvR1AdY6nXFaTJgcwRMDZTTaTG23h
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B983D1C0010
X-Stat-Signature: 161pp3g6cnhb89yjqq5k7cmurz67w4aq
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796317409-801197
X-HE-Meta: U2FsdGVkX181E+XX8kHmtJbTRgiB68GxvFTY96sf+oHY13tgNcVqNVZ73LNOxco6xHz7KE3QiNAsKbJR5x7X0KQZmuxJ/6pmOiGO9CW+DALQQ8/SPp5P1RawItiu8Aw1p8+0jmkAAUu6JDc6R91iAwOyXvX8QEwGqkliiRALS3jLlogTpvMaKmOQPvtGiCEI7H/GFEIyh3TT14+n7r0uBHgzyH2UTJSxiPmyQi6wBxaGDDMye1q+M24iEGlCr6yMXMNodPOSavFjTnX5gQlfALj9vRCujViG59xAqJD9JDVA+wrnpmoh+CdbMeA3gQd+0tgVIgZB8b4zzjcLmup4O3O/DxQcNJAMbqxdlqXKHelbcXJH0jcPz2BvGtDx+KXqWGwiAYe/WHis+bPmRHifNJQ+i16wXH6MZnrsd8NxWDsWHDKzVJy6e/Lo6fOZs+SU1mgCbVfQSY9ErUiBXhToNv70hcCZJHFgdzTkqErJoV4gRMTEkMMTcqKNhk5JvEOeZfq8mLe+bdGLxjfN1CUXnhRlIWiNUq7zu/VetWWE5MMx3rS3eEHwCnVbhEf+ka9S6/giP8e20sY+5XpTrnh74TlwamctDf4rCBIIS8daZXXjgiXEgtZoJaTvcU0MKlz7mJClLmv5j1rv/pgkTgbsLVpVRzlLK82CGNXE0jmrwWY5He9wzUOeCaTl63zPtIKVb+kTBxhUERYuxqGr1ZW0+2lgpVodKZgIdpRpYFOl5ejZ7tou6AbmtzTzjuanOB2xJCJTiXVIFlBQ3LNncpEHRJolhl9lue3w9Gps7W7KbMQamQ1Z91SPnhkKPlPB3VZwzEOwbVOYZSzlf+lG2QVPWP+Nnk54t1QzrWagR6+XZDnLDErC52ypsfAtgF4GOovSf4dixSkUABxRTvpLCB/HO69Gjut/IWciBBMXH3EXd7rFRUWmLqveH2BJ83X88MRPW6MwX4bOr8hfhRd+Mo5
 DqcCk9qi
 mE0QHEkcKTH2nOMd7B3igE6tsZzdrhzwnR0WkOpx+JGHdNwCOcpU3suRDrAIe2s+YE0YTZbDHm0FOT/mjkxHDkKveeiohVvzcRmdrZqca4iWI4wP8faLgyz/A8QLoQyr7DMnmn5mqQOkcfaD5jolRsm+5q0UWluHFZqSSCxOssTBCx/Yo4HD2jvb0zQFpSAvpfjVzCa6LPUF0STkQ5MctfwSZ03c7r0Q8bZ1ynXaHuL3QTXZ/vJ648t0LNobqPDs7rhDG8sNhiKt3NxEZ6mrgggM9mvHVNHYcYnMNSE7o1gusWHAFd19AXVtP3u6W0Z3ZmrS5mxkzdGHkbemWEdNGuG9ucucP45UeJJ8r2bvLi7HV1iDJNdTDQ4vSQLyoXHYOz0atFPhEg9GSJUrT4LjlzbF7Db/wYSSv3ENwJOoCtUniUxseC9ScpjS0FYkM4A2P6bvcWL7XCHRmTHO7LV4FCk1PEGNjbBKI5tXWxXDeauG71G45wvNR2TubIGTcj2FVAQxe2h/spILH1xA/mCTwz0GJMJdXdRb/n9tMTwDcCayxS4R0CY9U3jjF1VJSGKkHrBklJ/UFARVZuYIb2lahCU9zReXFD14tut9MCdY6CDd/aT2Dpmyb78CDkCKHw7Boi2Blk24RISnPpZfFTvk9tdmaj9zNZrEymQ1HBWnSxUZFuSuhPhBbW18wp5B/bKhh7PERBIuFNiCY9lwG6HbDn+1ml8W3TbzM0OXCi2kP9PYpY8dtqPE6WL0GHZo3aDQXHGWhd21xiHw7/AygcJ1hbc5EJvLD2fh3Zt09jNmpghOLLG5Htz1zdmJpMDcDovIX+dLK0kZB4iMk8+dR7dQVWT3PUAw8bAxemcMyfmi0wxahtywSwdFoHmckWHpkDdrGScoJg1xcySNBc4+wNu+6dNztN6ULk/Y4ZI/VqtINOB4Ox6s=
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

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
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



