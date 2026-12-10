Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E750606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oM5hVd5W
Received: by kanga.kvack.org (Postfix)
	id 1E1FB6B0817; Thu, 10 Dec 2026 07:47:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BA0D6B0819; Thu, 10 Dec 2026 07:47:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CFF36B081A; Thu, 10 Dec 2026 07:47:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DC89D6B0817
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:47:50 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6D6321C40A5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:50 +0000 (UTC)
X-FDA: 85528050300.20.6CCC7F2
Received: from mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	by imf19.hostedemail.com (Postfix) with ESMTP id 86AD41A0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:47:48 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oM5hVd5W;
	spf=pass (imf19.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906868;
	b=kNd5lgjM2r9Xi2t3GuIGI88lDdt/aC6YGFwiI3YpGYSb5vMuu3v+BEa8G0gEjsRVD1xm7p
	mRXMnwPj5GPibEPVxHgrFae6T0q3RQWWCO4RoaDT6TQOOX2FjoLCUCmhgAWrlOuzzfD9ga
	UUG7aMKk/UBGNYh0oA21kIeQ0mYp5pg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906868;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o+hyvxtYmfQBtQ1g/fjjXD9goJpqb840wP9rKEWrfEw=;
	b=JFgh42obT6ien2k2OHeSF85I/jw3moDj1ndwI6t/ciTc2xjbZ151IDzsm7x8F7LUxz3/26
	e3t1BRqMQxhzEVKrJEPumagfLYKP+QQvMK3oJXNT8Sj5tU/S8xlLYXE/b69YSl5SZGefRW
	/xRtRd+xhPDQikRCVYjHQ1ESby0vQ70=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oM5hVd5W;
	spf=pass (imf19.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=nVf/DhfeqsgYivYCnobtRuIMrSIwB4hTcxsQzQC3Za4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796906867; v=1; x=1797511667;
 b=oM5hVd5WGVFJx23ShKRWfsgvzwVC8KLA4L5cmdjNKdZE4RcwxYols9S6W/JaKP9uMHMl/XEC
 gUwvu99sMA0IgR95jXL+M3Hu9U3xuiO/ZMChWVYPTBv348w80Vljm3mOaUpOWpszsc1u9E3Mn4i
 1ERC9Vo0w3xW9Ol0WkNWYnCw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id bc66c05712e130ad;
	Thu, 10 Dec 2026 12:47:46 +0000
X-Mizu-Trace-ID: bc66c05712e130ad
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT for kmalloc cache copies
Date: Thu, 10 Dec 2026 12:47:05 +0000
Message-ID: <20261210124722.154275-2-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124722.154275-1-hao.li@linux.dev>
References: <20261210124722.154275-1-hao.li@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 86AD41A0012
X-Rspam-User:
X-Stat-Signature: fdw1hqgjbjc649ik8ga53yncnegz7dk4
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796906868-519760
X-HE-Meta: U2FsdGVkX19+hSHCuj2tbWsPZ8LN/shGnaUBecYwbcPCdCq6H+T/WEqbJWewf57pgG5BXOjW0AAv+ZghVzlOG2o1dU1eeAxpzregRbWmmZZBZdth3/f1teT92Ohpd/VjVazgMd5MHynkSROdkZC/oTGcYx/bHetwUb/I9UH51nMSQztgk4G7oKA3kFkTB3kN+94p+/pWF/TruktSWeuI/v573Bqfp9n5VUiG1e1ZcIDEM0TEXkTnZKqPemWO1cIQbh3yOqewvvnlKRj/F3nNyj7btWYCangFm3WTJsMLyq5a2OFqWCZZ2MPicsjkjOxWq1k37/pq46zwgcOKrfYiYOg75c9DNcl711T7KLszJoYvfcMfcH+w3O0FgsuokKxpl0S1G4wUeLP9s8pPqP+9E0eoAEKm4oE35aZFrr8uzT6P7FDLoW82L7KSqCJkWuTIuBEJ9fBDMS+Nbk0ANwGfv2b0VgZqgrAYngGmmGTsiZkBfXQ3edOlMpJPKkT/SC2x+gczd0TjB/HH7WNbWaQyQU40NmyrhpL0xmYbm9kbn1xsDQ6JX8TGDihEhLKPU4ydDdn0kwCc7zdjayWFuePPekkB0e/m2FJf5HPnppgyCz9eGOQ6wp9iLQhw/eE36fzwKIWCjUIghbXm/Af6CPVBxYNbgkV0C8apq7dYNoQZ/cALHU3QgZ1V1aROcQ8l1nutl8o3sEMwemrKNC0NH5cjvLvCeh16JBu4Vu+AaJta3TvFfhe6gv2IZuAElijtyI7oN6Mbufj+WPdQNyY9I7XBqFglncKaUDD4B7Abnq5C4EliWyX8xYz1hJivdGer/5UptDxVroac0wF2+PmmpGr6OryXRZw5H3/zs5R9wK3Z0mzdnyMZvx4EeT+yZql3GnKGWWABipIn7y3jU/heUHIJZzZIhb9PtH7ybUASyv4bYLTvx00yz6mWJUajXnnFpWwYsU60hRfic3CIX8v5C49
 gGaKbWNl
 64Dr42st0chJGBngQXnFJhMZekq3Iz7c+/MzP7g2qJi+Lg08XzBXXvCb6Ibrlp3KFpFo9UaAMPMi7xBU9Zmj0Oa6iqBF1hJoqphfjLExBQBdF/1eH8ZaLqfQAxwGSHp7Zj5hhApIR2L8wSSb8glsTjTV12TZaJfPi2Ykq0jG0W0FFiNCJ9FrfbiveHYIdmL81IGMlfx8z7o51yIEH6zKQIeSvqqMyH0Kl36jJH7X5u/vmVaDFhoCLj3FRHB7yU8A/ZFpEvr6WGbp3nPnpZjGkxAvqayM4Iw9Pu85q0rvN/o84v7+ba/izMzPtcum18h2m9vEzVl8w88MbfCSn9cKx9kmmif7+e01n2WZygetg6uJgCBPhqEWjrKAgo1Sl9svASvGMMvz8+MY1pUL4Rnq3hX8Ynrynt2BgCYaFrWC+igIC54iBpjspEolyiI8jozMum3EBd0hC+tknpdpouE/Y5jAnnzXHegZFoRLglKqz9fqk9Nk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.

However, the current code also sets SLAB_MAY_ACCOUNT for
KMALLOC_PARTITION_START+1..15. This is unnecessary because no
__GFP_ACCOUNT allocations can reach them, so we should exclude this
case.

Signed-off-by: Hao Li <hao.li@linux.dev>
---
The Fixes: tag is omitted because, although the initial logic came
from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
08c78a6d33af have changed the code structure, and these two commits
are not in mainline yet. Mainline is not affected either, since
slab_tiny can't be enabled together with partition caches there.
Therefore, a Fixes: tag does not seem necessary here.
---
 mm/slab_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 464695504248..2c36aa74787f 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
 	if (!mem_cgroup_kmem_disabled()) {
 		if (type >= KMALLOC_PARTITION_START &&
 		    type <= KMALLOC_PARTITION_END &&
-		    !slab_tiny_enabled)
+		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
 			flags |= SLAB_NO_MERGE;
 		else if (!(flags & SLAB_NO_OBJ_EXT))
 			flags |= SLAB_MAY_ACCOUNT;
-- 
2.56.1


