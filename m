Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF0C8606A680
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iTxy+vB9
Received: by kanga.kvack.org (Postfix)
	id 9E6CB6B05CD; Wed,  9 Dec 2026 04:26:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BDE06B05CE; Wed,  9 Dec 2026 04:26:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FC236B05CF; Wed,  9 Dec 2026 04:26:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A43306B05CD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:56 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 29FC114035E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:56 +0000 (UTC)
X-FDA: 85523915232.17.DC75DEE
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2CDF420006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:53 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iTxy+vB9;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808414;
	b=xBRrWRgqUq/TfO3B8940Q2BohU2AcDn5IE0wN0Hsxd9WnigWRuuQpaKJsz7vy7OTK91Jzj
	9Ur9SLftP7cuR9rVPqr/i/NyZpWG0UiJzuM0GAevh3EUUj2lzcIWAbOAFOZDMKBwqR4FhI
	5JL/5OrC86g3Gf873FmYwld6vk/mO4A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KO1P/yumupM8HflbTZBr+CMSsKUFG8+Bq/ip2EcA9sA=;
	b=C7yY5kJ17DWKFTDqa2VwjEXfCg4IoXlMQKOjr/3EZpcgdEfa52fbzbyGw2csoyK5iwZZDv
	ByEGjKJ4n0h9kT/jagdPkp3Mlru1LIHE6iERtwp7QJrflojoEAHzbCMMeqm6h7Gn4ghMpi
	XwRCgw7DSiQTYyQwC/9zWGDTEm29uCs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iTxy+vB9;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MCqnDABGlYv01QfXr3CITez403b+Lr4u9aRvAvkQ8hM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808412; v=1; x=1797413212;
 b=iTxy+vB9T4fZkacMIjSG+K6icRB7gMGRg7dTFAC3kJe80Aa1oFbVqDKuzxEGHJ2nM6I7BW/5
 1s7y+6fWjLvKvNxwaRwvEw+fitQRYjJ0j7Gj8EyhhJajlpDNAWaXruIaK9fdm3caQOVsX8oZsV9
 MOUVmrQLAbuv15cHfR6vyfOs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 72d22b12a9ed9e53;
	Wed, 09 Dec 2026 09:26:52 +0000
X-Mizu-Trace-ID: 72d22b12a9ed9e53
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:43 +0800
Subject: [PATCH v2 3/8] mm/vmalloc: fix misleading pr_warn in
 alloc_vmap_area
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-3-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2CDF420006
X-Rspam-User:
X-Stat-Signature: s5bsxrmidixkzo3q5z4b559xwhge9io9
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808413-205864
X-HE-Meta: U2FsdGVkX192DT4yBmbO38gSSxrnWqZ7wB47TkmiTSnyHOltOkcc8UXnDgKX0jdMgV+/a2S2K4Xi0SBNMagbuOpjitJWCnQzGmZKZJQy7SYjoQsiFz6we5TWkaW/7InVv9kdIBLIDjrHt0kMuNL0hmgft+hcExk/ynn+z5mvUgMPfQqApBfQpR7TKyuHLTHDy+iPoaJExT/DzG7lVqBF7BvfSGnixYnYhrQ3zMVgU+KIYrX6RrT4C6La7PVu5TXPttCGs1Gcjd5MpOvAZTdIoHoRkiNeCEytKJB3A5qI6Nfkk5Udmx84nXOeyAU43gfpY3CsnzpyhrTwG55adyW7Y0NoRLtBjYa5ukJHjTToLqO+yDQjb5m8Clt3G1bziAziXSjCbDrWqLJEjRUxf5/VTp8gXWG87kn4mDyOD8Qdc9Zsn/jvOPnpEbN6AmGBBbf79YRGapks5J9hxvJPQWCa2iMRb0rUzA3elVvNqQDccbe07xz67hwBeSnMei5oHwggs+UIjQM+s8io/OHDHJGRcOJrHv8uqtOBgXTZrWVyYt2QLyA60N/uI/g+CHLIIpQRQPZUuaNj/LMwAk9kRjsgm2z9S2cQbKBWSC69KWpxJmG3TqHhI5szudSSBog6UoC7s8t0gS3C41y5b7ni0YXiuk7XYaaAoaPBZk2KaQVgElu+xQAwnoF5sqbhEQV6wWJfZx+RQJvuDZIVIiOAunmEu/XLOLlmrqyZKPbEQany0x7oPGpI2UjQUrrWLUNqdRVhUNeDjQMn7ad7+rpiu7+NTdBEoy5+QxcwQ6p+8u7cydcUEwu6QuGlk8GGaj0kfB4T+CpJor5//9Na0dkIe8HU2q+jy4S2YR5NeZU/2nsvL5O7I9aUFWfT7FHBkcw++46wQkOYLjmpa1TlvX4XHuGu6FB2HqCHM8DrryPtAX5eCAxoOyQmwcYBU52zAS90mLzGgl+8ntXF7bE+bhS7DHF
 8wAWuQfi
 xd9RdHUnekX+RhIEY++a08mq+PGFUeS8948az84cuX2+ZHBeJXoTqvbGt9zCcmAcoS6bIjfTlMg/XUwYSixvKbV99jRNIvFgTrv6FDNjbs/KO9tBH+SnGQhyTZNS3FaxzYjCOjTxmKJMXuJKXXH6hL1xSdN13HxqGgiTVM+frRiu9Fm0X+2+5rY4IA7vShuG6cObkLRgeeo0QeoARmr/+80VwsKOf/wGlqN9lwxZmGL4T1OKOApgC8xvI6PAYGLRp7CaAKkylkXtRjnaUmdboGqJh6ABhL3NTFplduX3Sj9q4ZECx4pd8xhwk18qSYDkzroOpYOPl1ciZ/cvky0TD3qhNAtBKD9KuA1KFEfcOUSU2eQDcN8om/Q82EorTx1acghOkP60NmebE/hLlBsYPdcpl0hJFl1+R6E/wyICr2s4h/MZVwGBIWX8aIA++Neq96DLHNQTMbgcmZ9A8VXN5oII4eiwKck5eotKck0G1jJ+PSdDwBt6A+DWc5xc537imteyCbzI8UuyoB0E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

The warning message referenced vmalloc_node_range but alloc_vmap_area
is a generic allocator called from multiple paths, not just
__vmalloc_node_range. Use __func__ and drop the inaccurate "Address
range restricted" phrasing.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 2af533734ac3..715752f051bf 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2211,8 +2211,8 @@ static struct vmap_area *alloc_vmap_area(unsigned long size,
 	}
 
 	if (!(gfp_mask & __GFP_NOWARN) && printk_ratelimit())
-		pr_warn("vmalloc_node_range for size %lu failed: Address range restricted to %#lx - %#lx\n",
-				size, vstart, vend);
+		pr_warn("%s: size %lu failed, range: [%#lx, %#lx)\n",
+				__func__, size, vstart, vend);
 
 out_free_va:
 	kmem_cache_free(vmap_area_cachep, va);

-- 
2.25.1


