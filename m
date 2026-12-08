Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E694606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyXgDDXS
Received: by kanga.kvack.org (Postfix)
	id 3A7366B05B7; Tue,  8 Dec 2026 15:24:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 357BE6B05B8; Tue,  8 Dec 2026 15:24:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1AC426B05B9; Tue,  8 Dec 2026 15:24:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DAE856B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 00B4A1C2328
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:42 +0000 (UTC)
X-FDA: 85521944046.13.0299682
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id D7744180013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyXgDDXS;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761481;
	b=x1A52+3Gdd4I5SMnia8RVHp2lP2QIyXfIdJWn0X04FywfEfrNmp1CEHZ/yqA1++FnKkYZ+
	NT/dTIH2fLWbwnjRJvtNcPABq/u5+tqcoHyHZ7kWohu8NOHleS6ct8Nsy8AAmgGeZPGoLs
	bYRkp2UzOd2UowaFdGs6J93oc8OumNo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761481;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=xZ349vxAZ2mHuC4P3iTppihmjyVtZJrHEjx9IfAT5im07WM9Hx+MvYMO5W/I8v+0u1Hm7p
	1Xvt18wfitDIOLvHRIoole+Y33xGZM9pCk9/rM6CHsGLbHU3xyEwxxXBdhRO9d8aYl7YQ2
	CEanIyvLeh+lSplfn57CUA2e8Jr+qkY=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hyXgDDXS;
	spf=pass (imf16.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5EFF16245B;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761480;
	b=yKy36z+9F5irFXsznqqNrezTZycGbSfu+dh18QswJnJHDfftHZEIKIeZnfugn+Pn1lIw
	 +wbOOUvPJ2jVaJXppsPZyafb4dKYFuezptRCkGvhYVJlPiVLy1kUUKFKNh/YYjuQgGCAo
	 jv0wTHCdg7QRkxVGv65wJ5wuaLBag0w5pa92TS4y6it3bNzC5L7XX9EofSNzdL868/J+r
	 IL0gw/3sq4IWNru74x/DFfjKNOEb3/vKwXeXaZbThO+tUxgizGPTRVpj6vYo16MBpx9ZY
	 jlxJj0zIB++lk1zsJLBc6AOlM7nH4rv6XMEXszsG46xK0z161O6EHVsGG+/2WSyeI5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=eO3pj9aD3r2Fdl+s9sUze6OEq7lq/1JxhLUnxNsr7ufLYLNY6YL4cPMYSJzAVcYdKDil
	 mRPwtjaGMS5N5WHLZ8Vyu8zoh1cBXodcd1I/l16l+Txt6vRldoWQ8MC7jSUSM+PkYoEmL
	 8jUr7u98Dr+6Oiv2vtvcp54dmf6wrzMhs/4npbDgA7AqhMaXNVI+dS29qIeWreUKVnuTT
	 CQdLXCxrhzBHt4MuKHwsbIOKoZLeL4UsyrkS2Eepn3fbA7K3f5etCMm4+oD+aBgQpQ7PH
	 +2A/wfIBBkBgQhInXSA+T33P3mR/yMM9CAfntx6LblBZvlZV5fY3cCfRvai81Yk6VAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8FC1F00A06;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761480;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hyXgDDXS0bYQ196J2EkJkGDGSrr1kXzMo/07PB412OhPeMTWKmiqi8r2JgiukAX3f
	 j2S7KBALIx7//oOr/nwWm/LcbSG6UNMNepszLnXjZ9lwlUErhTFLBDY0Im65/QLDVv
	 IpVyxeHs5umj1tC0wjjcwGfcOa2XC0pFitsQhNYmxeS8RNWXg95YHsaqFDl7j0lU1S
	 muiu0c9vaVIY6uSYc0rYfN/iOK3BWrLt4l5bID173kjJXkZDo/hPMwEOR//yG5cLwT
	 Jr6JyaPiLvkCDeKZ1lW01+IqSHPiQAhQGVbZC5WabsgQO4q+5lyuue/VbZTusZqEU0
	 N4D5wlz+EtN6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C9FC5154F;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:31 +0800
Subject: [PATCH v9 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-1-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=QynBJfdaa/sFwF+BQ1CMao8O32YlJ/FMth5MT4ifFyE=;
 b=eBP8GkWrwqt+qDP/FZHRT/doOPMABDeMbC6HX1PIQcjhCsBamFz7+HuSRegVSZvuFvSXc3bCw
 jVvgwAdIUQHDXYZX7ZTriX0ZIeGYmYlAiDz/UqTT942MCr3fyVRY1Zq
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D7744180013
X-Stat-Signature: nrxhix9owghww4uaerq9w7s7nqrrub1t
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761480-763743
X-HE-Meta: U2FsdGVkX181lAq8VV16Uw5D58+7JMsmO3U7aqi6c1DQ17PTp+yv4VOlqrzC7PZ35D4d9S7rGiOEc4L3IC2qfqrLrn4GXC3oQn8/g9p8T4OFsJ3SNVX/vkG291R88gJhAxQsB3HCFpoqnDUw4PDD8c8Kkb3hsjxZg3CN5Cdg+3Ic8GAdntd649q4nedFTvbdJBiqIhHX6TtY927UbhcAf+6enXZDx5vSoCBZ1Weselumflkgt7wtPWZpCN6GFbLsOPPLhzjLxvXFR/2yQaoNQ1BSZ/M4hmvrSf3g7dD926sGbh5fLXsxRMmm33ga583M4aLDZl0j5pVnuB7VfmGUfe9Rsz+UwiCYAilR86slJ+TLBj94Udwtvw3szZh5V+XjondkaY9W9MKC4IcWBPQ+FP5400/kbRCEctUR8CGPyF0I2uTTUpspI9236zlB3ed1G9iX1gJa3QMifso3Qx8dhpO2HoyO1/5fjkuoUYI84rwbFyYgdEQnvV7khDe2NGmfgKGhnwG30d5ZCvGd+bNaO+nngI/ZJnZDUWuXgNBRRXaEqXPdewBiqVqBqps+xhrJPzt45yMdn9KSoUzdSFlbK8+G0JVYs7oqnmD33sNRhZbzfkO/thqGOUj2pkHE9RvpgttZqduT9PSOSA1Nz/eX0Lwj0684GZQGV3RhKzKejV6VLIVlDNbslrpJYZ+CDcwda1MV1jbAbcTU2e1dCcAjvQ5asRxBdp5dDvQRXXQ+bv3XohE7MT9IaigWbm5sAntzSJZvPj7qhxcd6zXYk7ltaky6OluuMNcQUaqe9nVy6g61NkvIOc2mA3OBfOA+kDHx14EYKqASRy4zjA+i4ZfiX3dTujw+nYgJLLNiMptfnUEsK13QiB2Wi4p1N9XP6NhGK4VrFBKBOxuBF5U5AzM0fxxYMWNNamQ/6xEpX2VIuva1qf4b3zZ4u9G9ZJ3pvKf19rt9+JrlBVFLkYLPYPy
 mjhxSrGf
 WHCj0x37KVnzXS37ESvi4BXEtDo5e/Xq4I6Ova9S5y9pZ3tXIvVHAc3s7mLi3iJoyQRvZayJAPkj4GD3KeZC7l3M9B7wEJnc+5ny2FhIRpYZnc5hP0UeC+wPHlk6eU5iYv2xjLXmaf3hVD+Ge3lmHa84O63MYOG9E0QSai3pwtTuzXzlEqC2SLJDxU4V39XGkB7swbMeKNamfyrM2TzKok0LH2DKXhtm82FQbooKgO7Xmo1Bez9Ah1/2ikECgbgVrjaEDNW1Cck+ePKPo8IaxEzG/d/ekoLOMQStb6tqyOrbN4KZ51CV5ygnaYhTylwmsN+H79N7bVQR9YeTxrQs9rErZ1RWlY9+SD14/ZF4Eq/tqhZ4Zu9gBQ25kMz1z24qbN1mLyVU4VQejTlV9XkJen7RtJPOhY+3ugcq8IfcOm4qIJHiI8E2rNPdFWa6pC8ExCeJIYAG2e270xAC92K04WsQIH2imG/BlkXQM4a9G/89a8GkIZTM5coxAKv6mddwWkeqfln4+csfYjxMQcS0e8/JNk1usivtE/R2uNn7eQv5HnDCIRCFMWLx41RESNdzyCgPeXEs6kQdsjScL3ecrHz8bJn48s3GOozbf1r+dAo6panYwVWK1QY7z0TtTn9ScRV4KQo3n8npJhcKf1OprLDlUMKbSuvM5SmC6PE1svAsNhoq+vNDoM/G0S1RHDWqdkiK/u/TbgpFk4SDh5d/9iQDapZH+iLRkE0u9MCsLRpEEqWRuyH7iebp/JFhGc4GPP/S3xRRI26TBUYVJIyzEmFWUmmx+QBWeaBNeeUAuqdr+YIgQOqJQi2qBZoGQETN6lSQK96voEUCkuIuqkecik9yBVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

To enable moving file pages in folio_mark_accessed directly and lazily
for MGLRU, allow updating the LRU statistic atomically without holding a
lock. It may cause temporary counter underflow, which should be fine as
the counter is eventually consistent and only serves as an estimate.

Use a standalone helper and leaves __update_lru_size() with its lockdep
assertion to the lock holders, which may batch the updates [1].

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.com [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2@linux.dev/
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 27c7bba542bc..02a09a2aaf6c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct lruvec *lruvec,
 				NR_ZONE_LRU_BASE + lru, nr_pages);
 }
 
+/*
+ * __update_lru_size() for callers that don't hold lru_lock, so can't rely
+ * on it disabling IRQs.
+ */
+static __always_inline void __update_lru_size_lockless(struct lruvec *lruvec,
+				enum lru_list lru, enum zone_type zid,
+				long nr_pages)
+{
+	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
+
+	WARN_ON_ONCE(nr_pages != (int)nr_pages);
+
+	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
+	mod_zone_page_state(&pgdat->node_zones[zid],
+			    NR_ZONE_LRU_BASE + lru, nr_pages);
+}
+
 static __always_inline void update_lru_size(struct lruvec *lruvec,
 				enum lru_list lru, enum zone_type zid,
 				long nr_pages)

-- 
2.56.1



