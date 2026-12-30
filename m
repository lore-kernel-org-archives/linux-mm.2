Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F3D6606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baa2+pes
Received: by kanga.kvack.org (Postfix)
	id 6C6576B05E2; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 64E3A6B05E4; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53DC86B05E5; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 225AF6B05E2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 09618A8808
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:50 +0000 (UTC)
X-FDA: 85601682180.27.9DE2B6C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 57903100003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Baa2+pes;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660008;
	b=bbq3GAazimGB+KTll37bZ5Q+jDBGbzjS7Chl3uBgwJd5rwMtxRL/QFbh02yYbg8/LapnWV
	6uSps7DlVhEPRirvHsLrSbQ22L6mtgIeEsgO79r1AvMoWKfEdNWLWZrhHo1qLmmyAW4bcI
	ExDuvxoVhz8SJ5Q791/ZNb5gC5E+leo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4r464x7A57sK+gfynzubQvZO5CjKgrkWPSOgBiYXzcY=;
	b=JNjhqUxJJpZmYZ+vi0R3v+MLbhJwfuFZuA3faCfcZqmefzcdaefONrZlqpDCHIY6dYYdQF
	lmcz36TNg5gVDGlTYdAIvrAYA/F53LAmCsutIsxlD2rOeL2xbGr1RX5QE3ONBngSKPpNKz
	i8g/EYmXWV4Kf5aMJEGvOMI1IcjCJ8k=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Baa2+pes;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A354B4024D;
	Wed, 30 Dec 2026 19:46:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C472C1F000DA;
	Wed, 30 Dec 2026 19:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660007;
	bh=4r464x7A57sK+gfynzubQvZO5CjKgrkWPSOgBiYXzcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Baa2+pes3jHwyYALFXGE0MBCifvS6mX+HdzNLtsjMWHunX47qh3INLXxP/Nm2tA75
	 x3tTXCi1+1LJ0vjEqB9LtaAcgzxZKZ1KpPsXtdT6SlYkLqbYPcWs9J3G5WvAqOmhHo
	 E5mWt4pT18eBRmlbY7U1z/Sexxla9jmjfCEK3vAQ3Aft0bFYkOJY+Nwhs5ENHAyziI
	 L6B2lFWDSlu0io4ECKO0dQbfIc5ZD8DXzg6aVCczWjrN+ahA4KjosY4XRgzu6hhhqp
	 rPjht2YQxTuGbw37ce/ZkFtR7kURSvqMvH0G2UpbApknn5tb30Lr4b8xVcVaWcVlMo
	 u3ft1gTtXvg/Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:38 +0200
Subject: [PATCH 24/39] mm/memory-tiers: make alloc_memory_type() static
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-24-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: wkks5kk691wrmd4tyqgcz3tym1cz4b5t
X-Rspamd-Queue-Id: 57903100003
X-HE-Tag: 1798660008-47323
X-HE-Meta: U2FsdGVkX1+P/yh3h3t20cgqvWyb/MJYw0uaiVqBRzsbhkLk3nYzA4fAPFz6s0T8LPSK1pCEuayVk+LvBlumE5NgXgEVBZfp2i/e1MCjv4D3bZ+CXPdBYY/7lg79XlJD4Siju16lkAeT095IfHPusSMNgNg358fKJWhez/HHU9zELrlr5cFnMmmuabCj+DmEJCzG0KKpNSQ0n1PMzxv4U/2kD2YEwNHW7qZGgUDRkTTAtrMAiWRGA19lqVTITpHjQcSaRjA2nvAnM+CKxHQXqtqRHp7lnm7//+Q8oskVSKUWfb3yRbYyctKeAZOJSnPtTFZnslp4LBeXHoW4RSCIBoFqjoYiUEDUa0YbGK1QcORTN16UCxDYgnxuCveBLkqJPHisaGGQhiM3/Fv5Dm0/eEuOXeVTqfBLcTQNykvhk4sjiTCLADaM6VJh2v3pZtZFFgU2UkfPbeSUK9oKBssZriS3I6UV/PrmY14W6hHOk6hlaQCJ+HW4tj30BL/Oba+M6Xt51izi10ekOLnXGbp8WVPvtIVHmWsTH3NKXKyA6WKSCrvtHnRp/BKDseXcc8GssGbJrO2fzOCC2a4C6AZbWRm1Yli/x7kXdo/yRHZsjzpM0PG0G1WiiugE3tmFdWFf+Ys1G4vpvkex2zVMTTSGc1rkXsQ/8zLBvHvMaePrKsnVcyMDQJIM6zs/xFocg0gcc1qGVZ+qiIkFWMyRUEuT6HcCidDQkTYQ6WjrkquzIcNlDbzzKEJZjdvv8MkwcbpIm38BJskJh4gtJnkHbT8AeIobHbdR+urcexObuxpDSdW0EEWQqbXlucHn6DhrrHw5EcROSjN9ZKRL5os3J/QrKhBsnsqbVBzghHeSgeEJLwJ4CY9op1qr8EeD+iBJqcnnrHjc2QlJqeGhBeSpiUA+NYL0Dt/RRVIIl7zpz1jpilainO0XX6Ffuk4qtal4iX3GYsAvCfLvPr6FclSojqY
 hQy8sBME
 e8hzLUYgol6crSRdQuYG/PAUU2mX+Eejy/7K5AoRFtquMnRfyzzclGTgQHrMt7/RLW1HwNrDdxLLYh/Jq269Rv52KZ9xHnYRHEyi6A5WC2XIFt757ql5n6vX3C68OZGL1qR2t+hfzitUz3MkDvTfNssM0w0nnItNTiGgFRh3utQq+tDnjTDd3e+n0CnFCiTDg07GoFiq/VDWKg0/wMYn+nLXj3HK03safb8GrXKq7vjXRbQJ/4WyUwqIv2xoHfaXxud+vsLSOqFvdo7kD1RpwJvZkf6ZkUsIeuerX7IVgjC6gpuKlm9QSxdS75fLewkkxe+Gq1Ri7E29M+kKDNdBArfLfdCuPns87+r7jKWkGCqakM2Daxdi6zDlPFFEZF4febp4TFZWB/Yuo3/o3aTQL0iEPqGzayjqEZvSZKd0B4znktau+RNErV4RQnrc/61ZocDqv48RnxKKaIX5BrGsc+UZ6PrycwpasB3RQv7FBxBTAHnON7FPqYR6D48yBl203TnDi3g2lAAmCPJcg+AimY5pgt4yo/c7oTufSgCGHW+ThCUX8JGE1WGUF+dW57FB8cZ9DqbXFq/3mvoOVPIUf7LGNKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a72a30af550c0 ("memory tier: dax/kmem: introduce an abstract layer
for finding, allocating, and putting memory types") switched the DAX
kmem driver, the last modular user, to mt_find_alloc_memory_type().

The only caller now is in mm/memory-tiers.c.

Make alloc_memory_type() static and remove its export, public
declaration and !NUMA stub.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memory-tiers.h | 8 --------
 mm/memory-tiers.c            | 3 +--
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/include/linux/memory-tiers.h b/include/linux/memory-tiers.h
index 7999c58629eeb..a9c3507ff0ad6 100644
--- a/include/linux/memory-tiers.h
+++ b/include/linux/memory-tiers.h
@@ -39,7 +39,6 @@ struct access_coordinate;
 extern bool numa_demotion_enabled;
 extern struct memory_dev_type *default_dram_type;
 extern nodemask_t default_dram_nodes;
-struct memory_dev_type *alloc_memory_type(int adistance);
 void put_memory_type(struct memory_dev_type *memtype);
 void init_node_memory_type(int node, struct memory_dev_type *default_type);
 void clear_node_memory_type(int node, struct memory_dev_type *memtype);
@@ -78,13 +77,6 @@ static inline bool node_is_toptier(int node)
 #define numa_demotion_enabled	false
 #define default_dram_type	NULL
 #define default_dram_nodes	NODE_MASK_NONE
-/*
- * CONFIG_NUMA implementation returns non NULL error.
- */
-static inline struct memory_dev_type *alloc_memory_type(int adistance)
-{
-	return NULL;
-}
 
 static inline void put_memory_type(struct memory_dev_type *memtype)
 {
diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 7fc56a8c66518..409fa4505cfbe 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -615,7 +615,7 @@ static void release_memtype(struct kref *kref)
 	kfree(memtype);
 }
 
-struct memory_dev_type *alloc_memory_type(int adistance)
+static struct memory_dev_type *alloc_memory_type(int adistance)
 {
 	struct memory_dev_type *memtype;
 
@@ -629,7 +629,6 @@ struct memory_dev_type *alloc_memory_type(int adistance)
 	kref_init(&memtype->kref);
 	return memtype;
 }
-EXPORT_SYMBOL_GPL(alloc_memory_type);
 
 void put_memory_type(struct memory_dev_type *memtype)
 {

-- 
2.53.0


