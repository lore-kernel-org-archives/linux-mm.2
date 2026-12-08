Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3821606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qaz6vETw
Received: by kanga.kvack.org (Postfix)
	id 10A3E6B05B5; Tue,  8 Dec 2026 14:25:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0DA556B05B9; Tue,  8 Dec 2026 14:25:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E473B6B05B8; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A49196B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E5EEF801FB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:42 +0000 (UTC)
X-FDA: 85521795324.03.ED0DD29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id CF04C80017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qaz6vETw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796757941;
	b=qJMZ4yuKdgCKdISpy3KrGxvMJQTqANnT7p++Ac5d/5FVSHFHO+HR5FsgQIwLKWJIg31RMa
	PolGHl3sqjSOUFVmBxfMhtZ00ij7hTJKoI8aLMDG7IjFbYQu8jBiBZUJbSunyot8FauvqO
	+AosGcvkuRdM7zT3POuD4XwavWNhYCE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796757941;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	b=iaUKXdWgzYiPduFdWcEupvjK5ymfnl3qAWafrsBkQvtxOMBh+reJ/oOXc0KqwnlesqQHmy
	L9DA5DIiCWZ7FH1yz36844L8wDYWQWEVMlpr+axxK7lGWJoB4xCh4bbeQeW2q4R+JAOwEt
	QVaEwDndsV2jkU7J/mCq4dkM8EMC1/4=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qaz6vETw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA58C449E4;
	Tue,  8 Dec 2026 19:25:39 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757939;
	b=1aDSnJf04aQuetPOQ76Hb6MUz+/liAHtk3+azngAo6crAa6Lcyrdqt+39cFy4uvM0IvD
	 Sf5zxKxdZIWjAe1oOi/282Aa9905edg6mag6ABVaOElc+wutUD08OvTPeu/wkU7GQy/Ua
	 zlnfWmwlLYzOxVzElLdzJaXkh4S/ADJrI2ZA7WFedwJdqW64C5mn6OhMTy0CwKm1pHEEk
	 sRDqxH1uftOwN/Yuh7mTyd9TDAQFkKjEsEKcHs0+F7nQfy9E12FrIm/ZwmTRJRWtUxrWT
	 glB5L9z79cNiotg93TDile0X13UwWL1BQ4MHLOs5RT3nAMrsNrPS+N9yZEYvH8tPmhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757939;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	b=eyqpz+02TGhxafAf74kLAWE3tZWHIrOTMMA7BkeY2xdzXVuQ4ENoIr/l3pguQzeRDx67
	 hPkxD1fU/fCghxAREZX47sIidIF3arMpQh4PGMc6rCLgFPk6dFBjsybfMB5Rki28bEw37
	 kmEgkC6OhJ+sL5Bp6rcKJ/MjguXp3tjoqOpfF9ZHJ9fTw/9GI/9QRJ06SwKS5qTJylcqw
	 oXn2HaWxvlVIsUe7Jlg/Q+7QKhLVSD18QV8CPDlS7FI0fiaoBO7hmtyLcxZvYq8HUqt8h
	 rS7d4C6cTekGyJczR0y0tYWhq1rhMZ7i59+rc5/4Hzxfa76g2TcbhtKgg9mzTD3mujw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E7A31F00A06;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757939;
	bh=7TJMYQpbcGmDl+4G1wywDSRIZLFVtYMwLpVAa9+8OUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qaz6vETwy9SroCIy2EwmET41SMpC+AonaEFHoycUnqYCPTEPm6BYMotSsC4q69sMN
	 xPBcu//HukmGgWxTHGfvNeNV1jlFSrczDnHgvLqudJwT63TbDbncSsGwAGZ0JAlPxZ
	 M4frCYa59qTbHKX/k/Mn49lgwyLnWT0blxwN+3G2Fk4drAXu+wwl44WYvQWOCoNFpk
	 yRXu2sy5rooWUqBHqaB4NvW4Cub3e8+bOvtPToeGKlWCNv3Rvihf9rMNzoiNOyQEoQ
	 T+reTG1Is0bFa5vUpk6PMEZxxsBKZsGMPuLoPM7n7D/PXsUI47/ZE3wh9ZRcr7z138
	 eT6CwnDj658KA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B08251501;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:20 +0800
Subject: [PATCH RFC 3/9] lib/xarray: track per-slot objcg owners
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-b4-objcg-map-v1-3-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=9321;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=zGX9DGUInmGpJDVrEFdnFXlwaczq7MS+o2exeRibcBs=;
 b=a8z8buU+oW0HCZNdvj1jyCYdY574CIbD+afa1P4Qb7CZsPxXC/oHZDidbIinA+Em4N0ClwcMf
 BVS7eOIKkrwBWs8CAfD+5rRdLjsG6sfQFDjZrrkP02H0L37KcfNkLi9
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wm6o5s3b6188tjdom1bgbqxfxu6sitm6
X-Rspamd-Queue-Id: CF04C80017
X-HE-Tag: 1796757940-980792
X-HE-Meta: U2FsdGVkX1+gvCxkVrg0jizjMFh3Umww7zzaUxMOw78nagCxbrYpKDNxG7f4Nh9KFj9nvkoTGg/bueOSChOdI3ifVUKEFi8T06wY7W9cnt8Jt1Qu6VJO0mSbki0jFDAt9hVh8sK1IEf68VdJrDuuJ/y+FW9VsInWMvm5vjEB8UJ/WfNBFsw5G5hBPZeXxu0T/yVKH04h8rwGG60bSvOH7s9KOjzxKpTdZPjwVKzGcNzkZt3YbD83hNO+/TMdew0ANRFa/DrBj9Qdm7YnVSd0yS+FYSGLojJIVTHHqKcZ0prM4gy1nmlYD6fwyrpDxAO+ZnoHuF3v/KAqvZrvfK/9NFTNJh6tgi9hUtfIqWwl8uhs+LeRFRDpzESdnsX78r+Yd/CYUZidaSm+CFsUUJX7HzLFBJZsOvk39mBu3/tKIjtJqHxJeZdc3rhEfc1DBF4q+J5pNpvt8jHsN1z/BPBnFmtOCqFFsezn5ye8HXU/Tw7RpwTuGC/7mgoH3NeTjqkiSxNHQVNYcYcJRBRHHILavL0LSKev7FhpT9OZ9Bo+pKoGCpLlCgXJU1ZvRiQci5pMrGJOGmqBjI7124acm9Bk82Y0hFv212VltaCXb9Gh0qMaMgQs2mgos9xjI+k8N2DKW69TDF+Qe38JZhK+wrqfslcE02hRXi3kPEcnNbrHZOu4RLP4R+GnyUYyFg6Ucz5GcczLyIpxl3NE1HA23Kms8yTCA5CmK3IoFTeBSoschx+LYR8gVX6Z8gXSmPAPFZ1jK4hdUFXnuXQTvK6RhQ2a/AYZ1QAe9wOF0mDZPLNNQ3pOGzAJ3QX6oUvR7od22g51wbnBACwOme4KIS2KfFB+1y6JeLwasqSgcnHz8S458ivj/+4XyuvoiNSsVl0SRHsfSnEYIJ+K+F0lECUmokQdEcQbP9hqrrsTVfd79ys4f2x/TkPT0Z+7nAkTWUtu/DygImz53wFBh/dDjEqkM++
 nxo68aVW
 uOQolgWQ1E+3Tt8hGCRAD0LRSzEerVSFR+Bqeb8ax9zjGnIFH5GBLY7MH/jbIKHyAreWoVZ1OTZXzXRg72jI9XDQ2A1qA/JGXpvpCDF5y1eIrzeQYdjzj5bx+qiOYl7ZN5Ir3/qBQ8Rd8H9NxmTKiQniiKqCBcpEhpJ4PKZeBSO+tpW8JaNT8wUPXt3qSM3JtE5hV6cWqQKpjWgvFu0EBdXn4AT2BJs/5mYX795F7M5ujMUhWAD8oatQCz69zNVSjGQIka76M80xHxhu4cpavygzQ11KvaYlCsBysqusiXs1yd5jSBB/WrFITUuSfY0KGDuIUEgdg0aVFEs9seSjEUaA5klCMFLbkS4rCYkWlNW98V1avG0shIXeSiQhoaKTQ4Yp9GAnsJmSiv3Uy2TMRARNJtouNyMAAgdBugLmzbDY9r0/FqYinBsJfedZhkG1eIaj1lHJImI+b/K4coUPcHO+1CDrJk+m3RFnmjAPsb7WVm2CHVDVZrm2ssrZpoha7EewvKSU8EWZOBRClslzFznKTelmE8ctFvJdpDqMXBSnPY8CsscAo+zkWvPZ95OeEja/d/M4E+gIMc9OvAqV5nVXqJ8tiGO+LFCw44dBXl5InNoL+LPJ/7wNvgOIN5TKBHiSKUfz5DYAoxb52JjF1KUq4rRTKrpdMAUPYsHWvj9BmF3IAqYycgh3qYnEy7OwHT7my
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

In preparation for dropping memcg and node IDs from page cache shadow
entries, embed struct objcg_map in struct xa_node (576 to 584 bytes under
CONFIG_MEMCG), with the following routines:

- xas_set_objcg() sets or clears the owner across the cursor range
  (using caller-supplied gfp flags and returning -ENOMEM on allocation
  failure so callers decide how to handle OOM), and xas_get_objcg() reads
  the owner under xa_lock or RCU. Root entries without an xa_node
  currently always stay unowned.
- xa_node_clear_objcg() clears the node's objcg map (needed to drop an
  inline default owner once a node no longer holds value entries, e.g.
  mapping->i_pages via xa_update).
- xas_store() clears overwritten non-node slots after publishing the new
  entry, xas_split()/xas_try_split() propagate owners to child nodes and
  clear replaced parent ranges, xas_shrink() retains a node whose lone
  slot 0 entry still has a non-empty objcg_map, and xa_node_free()
  destroys the map on teardown.

Tools headers are also adjusted due to build dependencies.

No behaviour change yet. Users are converted in the following patches.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 MAINTAINERS                            |  1 +
 include/linux/xarray.h                 | 66 ++++++++++++++++++++++++++++++++++
 lib/xarray.c                           | 31 ++++++++++++++++
 tools/testing/shared/linux/objcg_map.h |  2 ++
 tools/testing/shared/shared.mk         |  1 +
 5 files changed, 101 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9bdd35494ada..2f68046b7a98 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6887,6 +6887,7 @@ F:	tools/testing/selftests/cgroup/memcg_protection.m
 F:	tools/testing/selftests/cgroup/test_hugetlb_memcg.c
 F:	tools/testing/selftests/cgroup/test_kmem.c
 F:	tools/testing/selftests/cgroup/test_memcontrol.c
+F:	tools/testing/shared/linux/objcg_map.h
 
 COREBOOT CFR FIRMWARE ATTRIBUTES DRIVER
 M:	Sean Rhodes <sean@starlabs.systems>
diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..96800c128afa 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -17,6 +17,7 @@
 #include <linux/kconfig.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
+#include <linux/objcg_map.h>
 #include <linux/rcupdate.h>
 #include <linux/sched/mm.h>
 #include <linux/spinlock.h>
@@ -1181,6 +1182,7 @@ struct xa_node {
 		unsigned long	tags[XA_MAX_MARKS][XA_MARK_LONGS];
 		unsigned long	marks[XA_MAX_MARKS][XA_MARK_LONGS];
 	};
+	struct objcg_map	objcg_map;	/* Slot owners */
 };
 
 void xa_dump(const struct xarray *);
@@ -1541,6 +1543,70 @@ static inline bool xas_retry(struct xa_state *xas, const void *entry)
 
 void *xas_load(struct xa_state *);
 void *xas_store(struct xa_state *, void *entry);
+
+/**
+ * xas_set_objcg() - Set the objcg owning the slot at @xas.
+ * @xas: XArray operation state (positioned at the target slot).
+ * @objcg: Owning object cgroup, or NULL to clear.
+ * @gfp: Allocation flags if a chain node must be allocated.
+ *
+ * May store @objcg as an inline node-wide default, which callers tracking
+ * value entries clear via xa_node_clear_objcg() once nr_values hits zero.
+ * A root entry without an xa_node stays unowned.
+ *
+ * Context: Caller must hold the xa_lock.
+ * Return: 0 on success, or -ENOMEM on allocation failure.
+ */
+static inline int xas_set_objcg(const struct xa_state *xas,
+				struct obj_cgroup *objcg, gfp_t gfp)
+{
+	struct xa_node *node = xas->xa_node;
+	struct objcg_map *map;
+	unsigned int nr;
+
+	if (!IS_ENABLED(CONFIG_MEMCG) || !xas_is_node(xas))
+		return 0;
+
+	map = &node->objcg_map;
+	nr = xas->xa_sibs + 1;
+	if (objcg && objcg_map_empty(map) && node->nr_values == nr &&
+	    xa_is_value(xa_entry_locked(xas->xa, node, xas->xa_offset))) {
+		objcg_map_set_default(map, objcg);
+		return 0;
+	}
+	objcg_map_clear(map, xas->xa_offset, nr, XA_CHUNK_SIZE);
+	if (!objcg)
+		return 0;
+	return objcg_map_set(map, xas->xa_offset, nr, objcg, XA_CHUNK_SIZE, gfp);
+}
+
+/**
+ * xa_node_clear_objcg() - Destroy the objcg map on an xa_node.
+ * @node: XArray node.
+ *
+ * Context: Caller must hold the xa_lock.
+ */
+static inline void xa_node_clear_objcg(struct xa_node *node)
+{
+	objcg_map_destroy(&node->objcg_map, XA_CHUNK_SIZE);
+}
+
+/**
+ * xas_get_objcg() - Get the cgroup owning the slot at the current cursor.
+ * @xas: XArray operation state.
+ *
+ * Context: Any context. The caller must hold xa_lock or rcu_read_lock(),
+ * and the returned pointer is valid only while that lock is held.
+ * Return: The owning object cgroup, or NULL if none is recorded. If a
+ * default owner is set on the node, unset slots return that default.
+ */
+static inline struct obj_cgroup *xas_get_objcg(const struct xa_state *xas)
+{
+	if (IS_ENABLED(CONFIG_MEMCG) && xas_is_node(xas))
+		return objcg_map_get(&xas->xa_node->objcg_map, xas->xa_offset);
+	return NULL;
+}
+
 void *xas_find(struct xa_state *, unsigned long max);
 void *xas_find_conflict(struct xa_state *);
 
diff --git a/lib/xarray.c b/lib/xarray.c
index 8c09f6c6cd8f..58a1a4d32b89 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -253,9 +253,20 @@ EXPORT_SYMBOL_GPL(xas_load);
 
 #define XA_RCU_FREE	((struct xarray *)1)
 
+/* Populate a split child node's objcg_map with the parent slot's owner. */
+static inline void node_copy_objcg(struct xa_node *node, unsigned int offset,
+				   struct xa_node *child)
+{
+	struct obj_cgroup *objcg = objcg_map_get(&node->objcg_map, offset);
+
+	if (objcg)
+		objcg_map_set_default(&child->objcg_map, objcg);
+}
+
 static void xa_node_free(struct xa_node *node)
 {
 	XA_NODE_BUG_ON(node, !list_empty(&node->private_list));
+	objcg_map_destroy(&node->objcg_map, XA_CHUNK_SIZE);
 	node->array = XA_RCU_FREE;
 	call_rcu(&node->rcu_head, radix_tree_node_rcu_free);
 }
@@ -460,6 +471,9 @@ static void xas_shrink(struct xa_state *xas)
 			break;
 		if (!xa_is_node(entry) && node->shift)
 			break;
+		/* Keep the node so slot 0 does not lose its owner. */
+		if (!xa_is_node(entry) && !objcg_map_empty(&node->objcg_map))
+			break;
 		if (xa_zero_busy(xa))
 			entry = xa_zero_to_null(entry);
 		xas->xa_node = XAS_BOUNDS;
@@ -835,6 +849,9 @@ void *xas_store(struct xa_state *xas, void *entry)
 			xas_free_nodes(xas, xa_to_node(next));
 		if (!node)
 			break;
+		/* Clear ownership of replaced entry and its siblings. */
+		if (first && !xa_is_node(first))
+			objcg_map_clear(&node->objcg_map, offset, 1, XA_CHUNK_SIZE);
 		count += !next - !entry;
 		values += !xa_is_value(first) - !value;
 		if (entry) {
@@ -1120,6 +1137,9 @@ void xas_split(struct xa_state *xas, void *entry, unsigned int order)
 			RCU_INIT_POINTER(child->parent, node);
 			node_set_marks(node, offset, child, xas->xa_sibs,
 					marks);
+			/* Inherit parent owner before publishing child. */
+			if (curr && entry)
+				node_copy_objcg(node, offset, child);
 			rcu_assign_pointer(node->slots[offset],
 					xa_mk_node(child));
 			if (xa_is_value(curr))
@@ -1139,6 +1159,10 @@ void xas_split(struct xa_state *xas, void *entry, unsigned int order)
 	} while (offset-- > xas->xa_offset);
 
 	node->nr_values += values;
+	/* Drop parent owners moved to child nodes or cleared to NULL. */
+	if (curr && (xas->xa_shift < node->shift || !entry))
+		objcg_map_clear(&node->objcg_map, xas->xa_offset, sibs + 1,
+				XA_CHUNK_SIZE);
 	xas_update(xas, node);
 }
 EXPORT_SYMBOL_GPL(xas_split);
@@ -1240,6 +1264,9 @@ void xas_try_split(struct xa_state *xas, void *entry, unsigned int order)
 		RCU_INIT_POINTER(child->parent, node);
 		node_set_marks(node, offset, child, xas->xa_sibs,
 				marks);
+		/* Inherit parent owner before publishing child. */
+		if (curr && entry)
+			node_copy_objcg(node, offset, child);
 		rcu_assign_pointer(node->slots[offset],
 				xa_mk_node(child));
 		if (xa_is_value(curr))
@@ -1261,6 +1288,10 @@ void xas_try_split(struct xa_state *xas, void *entry, unsigned int order)
 	}
 
 	node->nr_values += values;
+	/* Drop parent owners moved to child nodes or cleared to NULL. */
+	if (curr && (xas->xa_shift < node->shift || !entry))
+		objcg_map_clear(&node->objcg_map, xas->xa_offset, sibs + 1,
+				XA_CHUNK_SIZE);
 	xas_update(xas, node);
 }
 EXPORT_SYMBOL_GPL(xas_try_split);
diff --git a/tools/testing/shared/linux/objcg_map.h b/tools/testing/shared/linux/objcg_map.h
new file mode 100644
index 000000000000..9c3c9c8d7451
--- /dev/null
+++ b/tools/testing/shared/linux/objcg_map.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#include "../../../../include/linux/objcg_map.h"
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 5bcdf26c8a9d..9f76d9bbc217 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -15,6 +15,7 @@ SHARED_DEPS = Makefile ../shared/shared.mk ../shared/*.h generated/map-shift.h \
 	../../include/linux/*.h \
 	../../include/asm/*.h \
 	../../arch/$(SRCARCH)/include/asm/*.h \
+	../../../include/linux/objcg_map.h \
 	../../../include/linux/xarray.h \
 	../../../include/linux/maple_tree.h \
 	../../../include/linux/radix-tree.h \

-- 
2.56.1



