Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51740606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYMIeaW+
Received: by kanga.kvack.org (Postfix)
	id B6F1E6B05C1; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFA906B05BF; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C1416B05C0; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 64BF76B05BD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:53 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ACBF51601F6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:52 +0000 (UTC)
X-FDA: 85521944424.12.5F156C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 925F0180016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aYMIeaW+;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761490;
	b=SutUG8/+PEzVkvmZtfFwLzEPk23jsiYU7fTBEKw1aXKzeHuy3eu8hUxPcBfVSUzN3QOckR
	YeFG+a4xgPrDeBVGM9ZdZmaJtE2aLUDw64J7qQOAeU2q5hy7G2SCBMoD8urPu94zjZSmro
	oHVzOqMKjeHfo0Rhf/KqfqTvMrnGWKc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761490;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	b=C6YrkdeBwMptV0FVYjeaxfMHNviNmMi+ETlR1p8AgJDbNoQTReV0fawZJ26Gzq6idgj0Bm
	JewYrwbuIMwSiq5/uWEmRd6s08P5H+m2yWttwm7AsfUO/3uxyxLLGq/7v48llqvpEZ3ctJ
	YnC9TUu//4Gxn60jR3dA63v2KVptnGI=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aYMIeaW+;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDFF6627A0;
	Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761489;
	b=wLhBt7hHq1gIslNK99Cm6yoKo087N2VmdRYPRsSDJRo3ERrs9eW0aZ9efUl1ZEg+Chxc
	 moDEEpEoKUnJepIiw7AqJ2QWeeOsCJTlK7TezaanqB+hcctSvhj+9MLhuexrOMvw+b2sM
	 e72ONHO4vIxGlodTjLxUPqvHLO221S793Ql/86utLJlxxtzEyFPzc5umiQUzit/W94rL2
	 VcUuMvOCzKiei+MCLiCn6doOozpD9SkEPgZXPnWWSO18k9EAZam27RM2Xgy1se3qAOv+w
	 3iC+d3ZxJ9RktbZew0mc4VlqeIjc9Qky/IYMHkMei89hwraGA+xQ1Hu/2CdchyR95Iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761489;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	b=VeIgjSejcccvBs8pmaqbVrr6r/r+ke+BqJasCjUwtdsupHt8rPeLys6dl6HT1VYKFJMB
	 PD60a98bAGGPhQBvuOpSShcnibAkG9MzKMwVkk/qizOYwWdOwZNmphSpIszAYJW/pOpUb
	 dlFFSxSbpvpPeV9U0WbbjvhwuNmTbhugL6sjyMhN701QmEc5zEHGsBRLnW0owAZD1auOm
	 aoEnkRuWm2k+VbQz24NeFvZgrcy3z5bCUnGr85I7MqQSU12zt9I/ic99hjJNA/l6gdc0s
	 W1/lAlRuSZovn4Pxx6sgI/p6aLIc2WG+Pp5xBrUR3fsCl46/eX7D0ONTN8We1yDWH8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 067EB1F00A11;
	Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761489;
	bh=bxPJNfMjxX8GOMVHQ7znfV98fFPi0/mHQZevP0YhmiA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aYMIeaW+/Yd4BzptqlKLjSMXB9abVf8YKRDU52vLVxQ+9+EqY+7civfDYubfn5/4q
	 SGPQP5CaJnHXnHnpCiPVabus+ESpHa56b7lgbkwnuUgWO7NnH2g5gkjAdNjOeDJqQb
	 7XuYgmGtVv/686wSMuP942YiXm9aIqMiZQv8K+ZcoUU+vS7ALZvW0MBkQ+5W1zRDMj
	 EGA8GmXb6+Fdv/KWqJlb53bP7YNWctKXhiquesaKi+o6kDl0WJn8PZgPOu+T86qDrQ
	 frgrpOclMBdNyGPDXQOhdw3KRbUnw//ekz7S9Ph83FGREujhnF6wXdcxK+2VzZNAgy
	 fVkDbvUuVLWzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A975051567;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:38 +0800
Subject: [PATCH v9 08/19] mm/mglru: make folio lru referenced times count a
 generic API
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-8-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=5437;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=0hvw/JLi6kHLuPu1gkXdHkhCb4A30MnuZEmUCpg1w4A=;
 b=EBo1MmuPYPWit396AX5eRVDRZ/xZ7Xrs45B3P6UMChMJyN3hipvHxC80qzq7jPWnRImHlv2Ex
 C3InNKyyZFwA1LPXsWb6mguHUcKswx38mvPdJ1yipJZnIVPdY/iEDdL
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 925F0180016
X-Rspam-User:
X-Stat-Signature: k9ooajejind81ho6pwffuw6z9qkr6wuq
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761490-324194
X-HE-Meta: U2FsdGVkX19XmEXrVkTQ5EUy4JpdMeQwjiRd3hwVgym9UFOT5SOMQmCRnfKzLJQUsYxEuZRYymeGisZuO/QwQYO6wCuVhQ0ddkiYrvhqidRFvn+aLjjKEYMb21OULOrG/PbGiz9ZcdjGjnVE6VHL56CMdnbG4dYofn2RZcZaiK5YRHGcth+K+TKF2WBK0WRi1ICITsaDhD6+c/3rtcOK2pw3Xv3u0DwTI9F5+Xhyy3VddTC25FppPbMPaOpXjBu7JjrFr+FIMSsPRQ8gF4nWDVbzdWTQIC+pqXdJfAxk/jjUkY07eqKLj9N8wdaxh6SekLUAWI4FM52JH+C+4pBdFAXhEV9vUHhco/pTjzeMZH/LLxpXwt1xcP0kverUOKRHc9O6QqYQTYFYfJur5/67iakCBRAXnYTMPThmVeLmwuhEqRC9kt2ldlr1CG8wNAxPw+LCbQzeUhYU408MgKU/cUBeB+E53Sj0V9eFFwJSdGRUAOo+7IHyHXZCw0BkCZ8O3ZfapsXnUXWHW8LHEpl4jsSAhxJMvkxoWFNo6J8R8Ym0nwaDt9KaVoL6pydwqfHlkI6TtUxYqUF6Xzz/PJCycjZTNSPyLb6KxZBuelay6XsDLAyw0yYrEqCvNt9sKOv+Lovd5M8C1CIv7ZvCuNj2Yo5he3pmXnq7gE+5RKP7kvNvmMU47+TfN3UjxVACv7ry9Yaz47K4MQSiOgNQo2F9OXlqPlsZQaH+uQIeBNiAtE51Yy3KEp55Duwh49+lMcl/1S6gXMADBxYxKRv2rVF5tmzkfEzUAFvVTf4/vMEBF2qlMeI/N5fnJe0oFAOv2why42gNJZtDfB9esDElECz4/GDmnIMEajBlwF8nTUcwvXGHCjxYYF2awlRunMzXVhOlmngSc/J2Rf9cic8yFW1HAYXYD87aRDSPIcozUA/2tvmciwdUYviosqkrS61XMJEcvYGQRBS31QjoOQVLNRj
 D36/OMoD
 lbDwfAliSAgx/fWenPuWvFBZFooj8HfZrd/Y3NqUQg3dgyETwHrN6BwHlR5UMYo6zG64G7iMuKRhtE9XTOZ7wi2G/dhIvoc6SJwY3DZWP41aY38t/PZTe4qpQJDbmpIIgEljfJZL8HoHdRVspNC/+OBCfQRFQvQgtxt5xem2y60nXmk850+KTChK3KgBAS0wDym7TZYZMJYQffXIAzmvGsV+z9OipK6IibailhyBmTh0mFIb7kx2gvEylQv6nnm/JOMW27+4LeO1DkSvOhvrjJwAB5ZaKjkukE6ADUCbp8uMFFSO/g+zo/ILAyZRznmmOxeNoa9avM37IT9Ze32DXV9ZtOlxl9VxKqZQH58+bliXLsa+w+MBpuiAN5o4LLqa3jzUv1h9Uz91ga8FXtTTPChRzvhvzAeVFuc4kTyBYhDtBc4TN1dBN79yBUkEUdTquCX7wHH+40cuKbGnt0FYeOEcUOmX5MPOnFUdvx/HRSKuDdpiwGXO20QuBsf4PNh0b8Rnw33tCEiwi573UblkWjvjyAMAgvpe6Eu0dXNgzJRBGuK3w9NHdrWtFRmQgwrSNScWlkfzq+071EqyKfjnZrKwdFCI3niyUwotxu4YAy+2sGL2cjlmQVWqSo9NeHVSYC49kysqC+1/w2VqvznQ4aB6Zm7ZY7LKFab1dYi7gN0V6st0thBCq8yUvZm9pmDZLkFpMBFZmvvOgjEvIqLZ3K1fGyjy6Ls+684EYMcfZ+setSRO2YrAQWL87gWp1qMhVfVoRcCVbNzI4SFdLQS5t1HagEgQe100tn9nAh3rzUKT2SuCOvvsviAj/MbC/rt5plVrD1uRfZwi/thcpL8ne/pGGUK+Fn4MS5N9Bjkl1o45gpFJtY6KwxFuJmg==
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
 mm/migrate.c              | 10 ++++-----
 2 files changed, 33 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 484e821dff29..0f43507fa6d0 100644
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
index 96b66a272379..d033f149d696 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -797,9 +797,6 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 {
 	int cpupid;
 
-	/* Copy the reference state, including PG_referenced */
-	folio_migrate_lru_refs(newfolio, folio);
-
 	if (folio_test_uptodate(folio))
 		folio_mark_uptodate(newfolio);
 	if (folio_test_clear_active(folio)) {
@@ -807,8 +804,11 @@ void folio_migrate_flags(struct folio *newfolio, struct folio *folio)
 		folio_set_active(newfolio);
 	} else if (folio_test_clear_unevictable(folio))
 		folio_set_unevictable(newfolio);
-	if (folio_test_workingset(folio))
-		folio_set_workingset(newfolio);
+	/*
+	 * Copy the reference state, including PG_referenced and PG_workingset,
+	 * after folio_mark_uptodate() to reduce false stall workingset reading.
+	 */
+	folio_migrate_lru_refs(newfolio, folio);
 	if (folio_test_checked(folio))
 		folio_set_checked(newfolio);
 	/*

-- 
2.56.1



