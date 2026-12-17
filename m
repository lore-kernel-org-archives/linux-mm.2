Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EB0E606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=aoyMuN8d
Received: by kanga.kvack.org (Postfix)
	id A16E26B05C6; Thu, 17 Dec 2026 08:37:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EC7D6B05C7; Thu, 17 Dec 2026 08:37:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9024F6B05C8; Thu, 17 Dec 2026 08:37:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7083F6B05C6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:37:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E8EBC1401AA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:10 +0000 (UTC)
X-FDA: 85553576220.16.17DE1A2
Received: from mta21.hihonor.com (mta21.honor.com [81.70.160.142])
	by imf25.hostedemail.com (Postfix) with ESMTP id 2CA1DA0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:37:08 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=aoyMuN8d;
	spf=pass (imf25.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514629;
	b=8NoDUKyADdLqy0R5dgmWqAJUu29bYnAIZYUMcJFnHplyxdrFul9p3jM6meRblD0mjI8sr3
	cx+o35es75bom0iywfLYVBOnjk4dZ3r4jWTIJDuhPWFPscmZA9jOUaqvVbsvafsNeZEWEG
	RXJDmCj0dVCfo1KmJBcOHi2JGeIyP+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514629;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6FBn1ovz/vWjseqT4HlJmoX5agaF9k3gaHS5MaG+FIE=;
	b=Lm9Fns7E+eZ0uzUlsKfD+DlZM6IBwa4j9AAy4S8LlI738iKF9rO3TDmh8bzuo38s0clcMa
	VRVJR6IKqKb2BIwhoQicNQKCbePA7PM0H9tKElqpKfPV6cnfHskpIqnhf3C/dQY7QTa3jR
	Del9gR6nMWLQy37kkLMvDY42k3rilco=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=aoyMuN8d;
	spf=pass (imf25.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=6FBn1ovz/vWjseqT4HlJmoX5agaF9k3gaHS5MaG+FIE=;
	b=aoyMuN8dzeicVCw2yQEMTX7j2ZUmhVk1tySWtSJqV8Z7PxQjhFOeWFyx6J+2B9vOIYTccBGl6
	J+PA1WefpXhtx+EU2PqZaP1r42d+l7sfvr2U6F+968GlqXFUnDTtfptmpaaG3WPv+NBp+oJoyZj
	hHdNVQx67gPDT8BR2ZqmrDE=
Received: from TW001.hihonor.com (unknown [10.77.229.151])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jqsJx6Tl5zYky7M;
	Thu, 17 Dec 2026 21:37:05 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW001.hihonor.com
 (10.77.229.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:37:05 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 21:36:54 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Hugh Dickins <hughd@google.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>, Kunli Lin <linkunli@honor.com>, <linux-mm@kvack.org>
Subject: [PATCH v2 0/2] mm: remove the raw PG_referenced setters
Date: Thu, 17 Dec 2026 21:36:58 +0800
Message-ID: <20261217133700.659986-1-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215094233.2328761-1-wangzicheng@honor.com>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW001.hihonor.com (10.77.229.151) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2CA1DA0010
X-Rspam-User:
X-Stat-Signature: tgb3ohn3sb6gncde7aa6pwwi1d7agyjg
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797514628-299083
X-HE-Meta: U2FsdGVkX19tyWyC4BrptnUXdA9wKFAP1g9lMvT/8t/nXfnbwU1lOCveY3GEQ+0na+laFMC/jjDd5pmuD63QAfn3v5pgSyrNADPPrYd0SaHaLsaynvDqi2Rg5u3qZQn9i4evnMJyawcHBnXtjfafveoJOz0/RfPaKOMiwlQXiio8PjAnFKVDxXkO9jYHA4XC7bga1wtCtZ3rGMC8MXfxd8dtpC3Ao4+BbfrOigtu7U7lTcxeTDcNO1oWyt3wdw8gyjaT65q4EPJUgV/jHdlPZ752vz3kxpd0LHHb1djavD6Ih8xTghtDoePXSkN0UgCXYL5w7LEbllEPzBH0Cmhf/3v6S7nPhFNN6qiKMz6n0BuzK0rKbMydMOkE9NFpeVjyWivCY1k70P1wec6nFu7WQQ051wE0v/onWECg8p2sOWEWMqELgrDcLz4sEveeDNaHEDktrgTgeodvxmpy549LpBWAuaMaWaEFU0DaixnfROKI9tlq2z/OcV97TyOtxkQwxXzoYgfVroRAbfzlyqNm72/GU0ShUDuIAsEcHbOy4UlPcO9Hc40/dIN/OFAspwYSpQUoTlYDMKTM73ty5GQsgs95XHbLi2kUf1SLWkAhsF+6/yJJ2HiM3sK6mGjsb2HqqOgSpfD1SmDHk3AVwDAkMlxQh8Fmd/4nMDC+JS3hWSxgg54+gNAnqDAk2ko1W4Wt+SDYxWiSBUigj7DxT+7cFJtAvcUSfJghjfOtHyxs6GDfXDXft8JG8THxGoH57gTeFaqIlTKXwFHlCdL48kYc4sIgAQSRWdYdEsGQtQcqilGknWFCRjgG7N/N6XSg6og+ZKYVEiZDeO7CtNt+DFVWMielHnGoBSLgoKsUCclPv6YoMjCiwGuORCoDaJIQkBGFEkklZVZrqvS22jFJJ+gY1lAeV95FJvvUpz2VEuthtCpUf+JqREj6Lm+y9HcC4pSTz6/btJ+b3UUCJOzNedl
 hFPwfW0p
 sgBPEOliA42hmjLsXXCcj2t2DAVelhG7zIloe3Bp9N8LpsrAAt2ZfEqxgak6OD3eH1xzlWbWx7RyXyzluD919aD86wuwguez5e+xq4Lq9vcUK7pV0VUTFRyfstYmPtROhJHIahjo3OY+4ajZEcQMGbCZck6l2G3tti428gF69+Dv5BhSbtUs4Iz/x6+taToOufIWkJjGhBxmbp7M1dn5BbDCQpscXO2witv9xNKjDNfxsFbNxQxrS6AgmQ/vJgCVk6kEZzUZ2rdVQlasPeV4RblFiADn+Tvw/e5ELV3pKT/9q1r9Yo1T37oLf20DjI5gWV677vMmRkIbPx6QNw7wLfAC9fSC+1irEY2h9bXs+XMEYZgPwW6RfeL/L5KL6viDVcTpjiZ2XzkNdP2N6ZoOYBF8vF2ygQKTyYO7Cxajs000A/nqJqVejdKxtRX8lmsqDCaLov+GBLby8DmzcZZcrTM9G2zkt9KpucwbI6x2TmIGJtuwi+P8rHaVUSX+jViZrSP5ith+IXBuGmikbF69uwYobBvFfUdS5k9dA3HElDw2tRSY+5Lu/KYkxOeTNHY1hQRphYAs2BLsZnaRYeFNcJWu1eRsJ7n7fy3ayD9S5cTO28W6CoiNeOQrzTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under MGLRU, PG_referenced and PG_workingset are the low two bits of
the per-folio LRU refs count, so both bits clear does not mean the
folio was not accessed: refs 4 is 0b100.  Treating them as independent
flags has already bitten twice [1][2].

folio_set_referenced() and __folio_set_referenced() are the last two
helpers that write that bit without going through the refs count.  This
series removes both: patch 1 converts the shmem.c caller, patch 2
converts the other two and splits FOLIO_FLAG(referenced) into
FOLIO_TEST_FLAG + FOLIO_CLEAR_FLAG, so the other three stay
macro-generated in page-flags.h and mm_inline.h keeps its size.

Changes since v1 [3]:

- Drop the VM_WARN_ON_ONCE() guards and the move into mm_inline.h
  (Barry).  Once the setters are gone there is nothing left to guard.
- Split the shmem.c conversion into its own patch (Barry, David).
- Retitle from mm/mglru to mm (David).
- Update the two comments that still referenced the removed helpers.

Tested on x86_64 with CONFIG_LRU_GEN=y and =n (both DEBUG_VM=y), and in
qemu with 16 MGLRU enable/disable cycles under reclaim pressure, no
splat.

[1] https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com
[2] https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com
[3] https://lore.kernel.org/r/20261215094233.2328761-1-wangzicheng@honor.com

Zicheng Wang (2):
  mm/shmem: use folio_inc_lru_refs_fast() for SGP_WRITE folios
  mm: remove folio_set_referenced() and __folio_set_referenced()

 include/linux/mm_inline.h  |  4 ++--
 include/linux/page-flags.h | 11 ++++++++---
 mm/filemap.c               |  4 ++--
 mm/folio.c                 |  2 +-
 mm/shmem.c                 |  3 ++-
 mm/vmscan.c                |  2 +-
 6 files changed, 16 insertions(+), 10 deletions(-)

-- 
2.43.0


