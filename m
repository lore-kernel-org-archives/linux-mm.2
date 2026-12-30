Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEDF3606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DzSChm
Received: by kanga.kvack.org (Postfix)
	id 732086B05B7; Wed, 30 Dec 2026 14:43:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E2BE6B05B8; Wed, 30 Dec 2026 14:43:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D1E06B05B9; Wed, 30 Dec 2026 14:43:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B44456B05B7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:43:57 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 219BB120CC1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:57 +0000 (UTC)
X-FDA: 85601674914.01.843AC58
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 72588120019
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:55 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g+DzSChm;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659835;
	b=Tmmp2Ro+0Uzp+8wZ1Y+1HK6o6HTK6rANIZ1Ixz3z0Me3WToY74/72Yy16brn0VcR4Fb/rj
	cJSpwC2/HrxuuiK15TT6nDfPwE+p7Lw1HHH38/J8Vj5T1nobz/JcmWRexKZo7CM6hc1kyB
	nxX1Oo80x5XjzEq+N4j71jIpmas9xSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659835;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OForhDC0uezubNUNWj7UA3pPhgMZPGPbSVjKiSQ8QJk=;
	b=whFdfx4ilpvbP/KoZCZNMXOOoDh6am8P2qNB/TDBSUvR663D4x9JLa6ZaXdy2XmYLvCAIh
	BC8Ef/T7t0Dye6x8WAGVOG6UZgYpurM099LMc4BQSJSW6S2cA10uCjNf55Y7Du6t+U4nLH
	6865JYIr16gyTaxsl5mKnzWoQklG9Ko=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g+DzSChm;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8A0943F06;
	Wed, 30 Dec 2026 19:43:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA23A1F000DB;
	Wed, 30 Dec 2026 19:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659834;
	bh=OForhDC0uezubNUNWj7UA3pPhgMZPGPbSVjKiSQ8QJk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g+DzSChmltwJTDVB3UlQNW1AC9cDgJmkA+9AAdINFOYQAWrv2sn1a3bWXJdTmWlQ5
	 NoK+QXiFziTGDtCwU8M23a5reEXZUJ1yDTaE9iKNMRXCmsM5yKsxFf4eYF5kyv80/6
	 eUaDdDmRV1GNYXcsLQzyG7ijSpkoStZ5AXaARIBQOu1KvBFBuJqQoVBC4hQEKHqW+Y
	 lodFuS+/7K0a0YPOFzg+TLKXYFVX1gbd6yB7B5IBSokzDSIlLnwE5jVppDgvs73qO9
	 2LUdq60BDCJrFmO9voixoufBB3jG1N+6nFUMeD9fwGpQfzBkg4e44VGbtIZWo+ouzz
	 wvd2Zza0d8ToQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:17 +0200
Subject: [PATCH 03/39] mm/page_alloc: don't export
 alloc_contig_frozen_pages_noprof() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-3-2b0dde337b57@kernel.org>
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
X-Rspam-User:
X-Rspamd-Queue-Id: 72588120019
X-Rspamd-Server: rspam03
X-Stat-Signature: pqoddptj3efa13k9ur9aj17fs8a56sc6
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659835-252986
X-HE-Meta: U2FsdGVkX1/AHCwHP+6WaI+Y7cUmARWN6FxZ3h5O5cngnSG7m6qyrIrQnYS6I2yrFlz7m6vYRRl/SLIQwoeVmkbA1Pt2B52PvAumj24a+AVyq6wFObtC9B16kRd7+y+H4DLFqlP5oLmt9q80GbdwR1AHOGVCewbRtOfyXWSq8n1tjzwclmkVFv2Dm4VjlGzp3mXxr3wsk3CzIEBIudIQ8UJxQ3339RjF4J7mSICQ331MgQkGzR8ETyBp2Go3bGdeMvM6EQk9MX9C7vi37xz1bvRYhPd4a0Qdzld4cFEdiHBwaPMEYmqjk019CH46CwZMds+z8lKtNNnmPBPTpMYETsOXJnEF8hR+41wP0BAHKeUzqF1WMcmyxx2HQ9WKbgCaha1YtDhuEBPBgzn/klhG1WDSuIS3XKNxR+gJjgvcoNkz8Yw2JdF+8IirSB/23IcvmopynmkCpWvPYbZOeTZwdUQ1weXKiFQgiOUBR3K8kae5IHP4fm9T98o8LYN8eyQEROORhGywJ/d30Fn+5QAl+ms6vvSLS2tc58cMWZTMCDnLcrLcFOS4RgTv4Xjj6lltlwWkZlWyyioKQgIeLjv5RWycJvp6kuqJk+d1c4jroL8Ha0xb7cSgS4jN8eeGq8bVNRryvOxhbbIybbJisHjJM6ekHLRGS821GRu2U5rA4bZ+8tHqXFd2SYPGOypQSKAuQReQzGD7fw2uaR8M0J2sZ5s43oajv2Vs4Z6T/29fltAb5LTPmu7/G4MQZFgawLUtwPBpqk7qYodjuycE4l2q4FknSkrfr1LRTNyto4wIbhkcZndxxi/jWRG5sxiA1GIE7uOYa2IV+ly5OfWOnLNPlES5yocKNkK5+eaqxBDGKwyvT0egCa4haqBnsRxCeRWoSEn0wdEeN/4aLKhvUMwhXKlGvWREq1XK7Bp9V6HjwqO3yZQ21dG1NwKYarCNO8iH/Db5OpC0+9WmGjpY3H+
 DRRb4ak/
 zTWoyjYlcPt7dGoQ1oCG6ZIhC6YQkYbgFsl1IxnzTU2SeSBpV+92HuDo4K4jOmVZdj8aGFDkX9YWgebqGHNObwr2mqhcUdNmU16qb6u7sxmHh5ZHbnDCtxBydPpHGxKspDKQGdFt+gAZpfA6KdBWUbe+C/F4DM7UyrpAE2eg+wyvsajHhJtMdL7Aq99xVBLnnke23xLfTyKZISVaYFd4WRdxpxEx0YdBpAN0K9vzzmJhlDZMosILuwCH57zULQVjmBUHTcjAe4J3BWesaO1SeGlC4mdW8gxChQ977sPRX2wZRdp1UaZKjnafRYfEA/DpaZx7fmgrWk2aYq+tL5REFZthf30jgYhFvny2A22W52975E8gqzbx4pp6DVCv3Qy0cWhAaMcSKeoTFC8/KYc6Hm4lUelnT6XZ8Jqv/oWk1JorTmUVHnWGxU0+4kLXDLa1gVPoq/C5NphUFcRJS16+B7tSa0ulHA2O2NWLl0GYFRGkDE5zO5q8QAYYPbQUmAR4cTVPlLUa699ppD1x2aH5R2nrPquM3nAWu90M/qYobJCjyyiCufLVNujyW9mLCKiWS2wYYR0YU4ft1zTH2tsl9o24FLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used alloc_contig_frozen_pages_noprof().

Remove EXPORT_SYMBOL(alloc_contig_frozen_pages_noprof).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/page_alloc.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 12f668e4bb23e..4d2ba75020551 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7773,7 +7773,6 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 	}
 	return NULL;
 }
-EXPORT_SYMBOL(alloc_contig_frozen_pages_noprof);
 
 /**
  * alloc_contig_pages() -- tries to find and allocate contiguous range of pages

-- 
2.53.0


