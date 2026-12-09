Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23D03606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q8zWqX3a
Received: by kanga.kvack.org (Postfix)
	id D69276B05D2; Wed,  9 Dec 2026 04:27:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D40726B05D3; Wed,  9 Dec 2026 04:27:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C56846B05D4; Wed,  9 Dec 2026 04:27:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A11876B05D2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:27:03 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 355201A034D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:27:03 +0000 (UTC)
X-FDA: 85523915526.19.718C5A1
Received: from mta1.migadu.com (out-26.mta1.migadu.com [95.215.58.26])
	by imf31.hostedemail.com (Postfix) with ESMTP id 45DE92000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:27:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Q8zWqX3a;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.26 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808421;
	b=dC6WhCpw/vQitngDfNjSV2+1ztp9x4NtfM37ttKnSs1dXd6Jk+LrstKbbVtczyAMp7OCri
	GFC9CJMdrx3AnHse9xLlSeYYetmMWkG9gEj3ekfJmOdyjO67cqG85Hsq6SPqJ6XqsZTE+U
	uycCzzYADsLunnU4l1wsEDi3ciLzNSs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iGDtjkxxrhSKIrP2/eMnUYtImufJN9I4hcw8PRBwpNw=;
	b=y1aweRsboqr1dAXxWs9rYlB6ilHqb+CmgQyl0by4NX5yVmWHT9670aT63g5ayXfFoLu2JF
	/oc0AqcFPjbnI20nfrJ+fwkHqOG1hjka1R0FE9CdlcjxBEcL8gSLC349HNr5mxRZCPqxKj
	Ppm40cd8aQKzGhZi4g+zW5jWe+3o3EM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Q8zWqX3a;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.26 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=EaQwDQupCJ/ngsaChaZRPlqRWrPwnNZPfli+xGJW9kM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808420; v=1; x=1797413220;
 b=Q8zWqX3aix2rSUTIU8yzEbX6/Cyk9dBc4w3+t5tkk+i/E4uUg2u16TWKPcOG2YX2KCQYQoOw
 BckypQLbwG/Ar5uf6fgXPC3YQ1ZqEOWALcvMCvatymZrws3ImbwJrWWrWRmQlCAD5fKFRmK6XzH
 OcNAsQ29W14AT6dAF9Cds+/A=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c201a7b882f89a2f;
	Wed, 09 Dec 2026 09:26:59 +0000
X-Mizu-Trace-ID: c201a7b882f89a2f
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:47 +0800
Subject: [PATCH v2 7/8] mm/vmalloc: drop the double negation in
 vmap_insert_free_area()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-7-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: im1apqzahgicatusi7p1jgrxrf469bsm
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 45DE92000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796808421-281086
X-HE-Meta: U2FsdGVkX1/wv01MzBAQecPSdTn6NK8id5xw4U3FLbQk3NxrRbTbJXtHymyHKkJry3uhuvalK+t/YhSXNA0tVuEyP2vPGlyysevOxXMnd01JWjW/zk4SfBT+tsareUMxrX+XscjmVptxrwny2RRxtOjU5UktOXdF07bm75Kv60dBjQOnU5G9xi0eIy9xpajqFC7bz/bGM1sf9hNLP4omT+FKUu25VXhtHad0jeVTpupLsDWb5LYijAi2nBBT4gyl9H5sCPkuWv7whS6l4vcsOqFDtikCsZao3zf5/XMMr3oEMXH+XzQZJn05TufeQb/SC8TXeWkWRmpqm+Q2ngbcBiuhs7e77jnhRaoQh1Fy1U/NGmGTC5mBBvUl/7vnSjWlb/5bsJjVjfbsM+BcWzzwFCTiqvq8gIsI4xBlBMLBazcEYHHX/ONsiLuIZAr+1VmfekVWTX5tef8aNfaMxTRxOCIfYZDFGevutiBGrKwzdPJCWmod8ZorqgSEzx9fyskyla5DPZ/T8u3iiWAsfOtNKcLz4EYxqcTlJBZHwVGNc5/wrNZxiMIh6DT8IHCFdnhyvkXK7l1PGnPYxYhslrVFucTzYCCQXAxaBpi6cDQHVOjiOm2/fdaNPMy5tqWpmdzDyVoZmHHst12N0shsSJ+UiQ83HU+AKj5rqNmHmxF+LJC8kiZjGhnjPZ5BqEuy8rxaNvq0HpcEKaEgvt2tmwpIs1dMVHQZ476l0oXzu+6C6NSiWQ1kOEqPoiHC7K/mFE4KH42JgPQkyPS4Uqw/1LUz1EXO7E+1luIKAUZ8MxqIC870mUtBGWmi1SReWCDpfMNm2PEOghcqcTBcYhuBZjIH4iQa8m12XxT4IQzWbjZo1JleXH3J2eMjcWBv8FJQoz4WAhLzNMvq37PdHtiLZ4feps6cIYNVBn+6h6pX0eEqMbUKGaZXkApDBSBNvUfxqqztds/PW4SSpCs1X9sPllc
 UL4w4CrF
 1xg2xq7IiR4aNYQkd3deApiFn50xWA+hzaS0+XK6uvlv34swLqkjNaPxbiLIKGkskbFpT+OxanXzpZRoBOhGiayQ7jZqtfs4k2BmE+nQGAZhDygSlt21EsADOFjtEQqbeXPxpLAXbHHFt9cHebWMS0iYxVIbE5XxkBYP7I2l2kUPV/rSVxVnFyZEbQjXFQL32tj/C8evyoR73tgqY2I2PfUQmcINQWCMFOj5pwtbc6u1Ntj4XY0nIiR0n3HdTmYn6cQi6hsFzFYJQZBdPSlqrZyV3nufMwvEyww7RJVSlFtiI7XYypaWBWXUcltoMXqDFi2Z4L5iErTKiX9sth89qqF96Tcu4lcnxf9JP4/VzKuA9EoVnNpT5Iw2DjZDGQA0Wh3kqKLytMVWFxd2nDOoNfUrUd80OU4PDw1UxYiJjEyqUKg42UvzH+fdUPY9ECnG4fAZsD2FNcN8b2IR7ZFayun/sjclyalSG6fqdf+nhZsKz5CqaIkWP1EpIvg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Invert the WARN_ON_ONCE() check and return early to avoid the double
negation.  No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 3d20f7907650..48b0395ba890 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5640,13 +5640,14 @@ static void __init vmap_insert_free_area(unsigned long start, unsigned long end)
 {
 	struct vmap_area *free = kmem_cache_zalloc(vmap_area_cachep, GFP_NOWAIT);
 
-	if (!WARN_ON_ONCE(!free)) {
-		free->va_start = start;
-		free->va_end = end;
-		insert_vmap_area_augment(free, NULL,
-					 &free_vmap_area_root,
-					 &free_vmap_area_list);
-	}
+	if (WARN_ON_ONCE(!free))
+		return;
+
+	free->va_start = start;
+	free->va_end = end;
+	insert_vmap_area_augment(free, NULL,
+				 &free_vmap_area_root,
+				 &free_vmap_area_list);
 }
 
 static void __init vmap_init_free_space(void)

-- 
2.25.1


