Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B179606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Lntkgbyb
Received: by kanga.kvack.org (Postfix)
	id 22A1E6B05B8; Wed,  2 Dec 2026 20:22:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B4196B05B9; Wed,  2 Dec 2026 20:22:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 005EC6B05BA; Wed,  2 Dec 2026 20:22:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BEAA46B05B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:39 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4C4ACA80A4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:39 +0000 (UTC)
X-FDA: 85500922038.05.77381DE
Received: from mta0.migadu.com (out-37.mta0.migadu.com [91.218.175.37])
	by imf13.hostedemail.com (Postfix) with ESMTP id 671A820004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:37 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lntkgbyb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.37 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260957;
	b=SgsD/mwGIe4BXjVwWk6syXPNTAkn6+SQq01Ihzlb506nJfmGiNngGsyP7Spl1ctUFd/QFQ
	N1NGff1PjDsduxGPqRyOiVwdimMgjlXGJ3u/mnwbqWxf7x5qRODBM003PwI8yg+5TY8SVA
	1uMV+GlogAfYGr3YHCXK8roCSa3zyoc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wEeUtJ0WrH4Lk9YJTtfah9SEWNIyG+J5IiBaLa5xJu0=;
	b=Ip7WZJbjCXZGxXdJyjwI7N5DRwu0jfyRvF5Pkl7L2y/wbxkBSYRVzMThsqttoC/+tHIac4
	U8dDf1RKwMpe+yUwGQ9I6A+mEMwSv0k2oqOFeXSz5XzCc0oIV/aQ4Inbkzdj/ScUN6ahI+
	SVv8HFpg2EyNOnF3tXOTpCGVwwk1+C4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Lntkgbyb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.37 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=iJtgK6BUO9Ffq1AUexHfUOIudQnAWe3DlhVU7szBgy8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260956; v=1; x=1796865756;
 b=LntkgbybHMa2ATlWlbtc8hr2QZN3IPql5UqvZDOeEAaupUVfrY+4EthNGfhDLGt28iiJKkzO
 OK8NyozCRXuBwfn6fkb6Wb2aNB/6CLkLL8LyGo8iKCZeDdJZg5+p2MtzzjPBxEtCkZTv35lGsSq
 zUpc4Ir4uc9menxY2FG/+s7M=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b756100d390ae784;
	Thu, 03 Dec 2026 01:22:36 +0000
X-Mizu-Trace-ID: b756100d390ae784
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:14 +0800
Subject: [PATCH 3/8] mm/vmalloc: fix misleading pr_warn in alloc_vmap_area
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-3-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: hmw78nnyxei9gc41y5p4c69rdraae7hp
X-Rspamd-Queue-Id: 671A820004
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260957-114945
X-HE-Meta: U2FsdGVkX1/tbq7c/xu4XJ8Q1Zi7e9U8QkBqvcJ9nhG6sj0LDd76Cfh8Ako4zHDsvqmpLOU45b8gzU4sY3KWDsv/EpAj7ri/GPOs2yX+ueZ3uMXYAwy71lTub0G0XuLFkIQaEoyI7tH7E2fzUDpZczJpyP8RFVA4P2a7J4sRiHb+qX+7zXwcdrXQHBa4B/WJ1Ho8oV59apFgJKQd4DSbohrcCbkm9/X+k3I+TIxU09AwdlyZgor4ktogpxRERIXKpJicW4fnAJGYW4ALq8nidyIzP26OUvyfXDjC1CKl+m/vrKI7rx6w6nxaBjSQqKkdm9yV2MFDZBOj25/0rUVWeLHviHQ6qCZE8pBPS/51Zm31A/kyk8xabanxfHggQFrY+egnNNlYJPBoCJlvSM6D8yYtIYmbM/JFj5MIRtIMLPQwek7xvtnzJ+q5azxRenUON7PNDA+vu8hOT7YBTP4rZFO/W5yBJrDhBVRGtDngMK+D4VqnF4dzXCCaU0A211amLcUU/oS+pQNFKX9P1A1A3aL+ILezGyv2TRgKLs2KwAd6guAItydrZipbHyFWhybBA6DrDKih0PliwlIiSjQ9/01NWMt68Y1TeXQJMjIENXmE7CORjsGX/F3Ov9KY2ucW/BK5QKnbXKdTaHarutbfTU9CwiNDKdengrjHXIbtTjjWRSU5Bh+0Wp4Gfz0bJ33U9xnygTo5iq3/pBdVUUr+Z3JOHOjp1WCl5ByRu2/0RkFGUCvf/PUJ4mH99HNODFkYOH7O7vzO/eypcPr0a4MkOouqWrXEnWi6pBzQt8pWtga4+eGGd8pdkjYcuV6n/sP43LedbDMGxRphUvXtlMIxOAkqX5LX/dlandnZmi8TgxjRRckyfLVHbZumga+L4Znnsx5UCTp4Du0ypOD+DN0F6okpc5i2WbHxiaMKtOODCgJu897XtrAtZDvBXWxz4Q9MxsPwlJzl0QbNbRbYONO
 pvFmQ8Ih
 a1QPtVB2YfHPqoRR22uDG77xhbd3KqXp5JFLaKZ5+OLxjPGDfZV/AsZMYp/2sk4vbo20Pr+7+OH8rprHOKpxTjMbYoTt10WxVBn9MFdBFsE+m8kwp4yehNyV65uIYq4ucL8VvkzdE+fCDtIb9jKHPhSp8OdVOIPvqv/SoHyTABAGAEiZHlZubowdOiJx2OUHIAvFdbAdaVhpcOoHhVj6DsIbQog4H1RJHOjn+lc7wCM/7Dnk+NlBU/dT57u6awJuJtmebhVvbIhiTp2P6AxiTBcXGJ8IQS/TP+3L2sf2YiQyJYrEBQxj6kzk4zbXv85OgUQ83leHFft4EJTu7KV+MKGGOrN0G9TeNSN/0Q4+J0o2SYezTMJMx80QxbhxQHG9DbeSRMH9fspzkpMWeUamr7uf2OAvnBFhbUXhB6aYt/JZOSqykeRrtar2LhWPxLOF94qYPXkw3f+31cAXTQJ6n19qeVTfdW1Rnr4rw+7aInA44ZDvfZtGXT7F/aGE177qxpVdCeLGLLtjouO4=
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
index 1f6ef2530e9e..ed4c4f7054c3 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2211,8 +2211,8 @@ static struct vmap_area *alloc_vmap_area(unsigned long size,
 	}
 
 	if (!(gfp_mask & __GFP_NOWARN) && printk_ratelimit())
-		pr_warn("vmalloc_node_range for size %lu failed: Address range restricted to %#lx - %#lx\n",
-				size, vstart, vend);
+		pr_warn("%s: size %lu failed, range %#lx - %#lx\n",
+				__func__, size, vstart, vend);
 
 out_free_va:
 	kmem_cache_free(vmap_area_cachep, va);

-- 
2.25.1


