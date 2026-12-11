Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 498CB606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j4oKXpsZ
Received: by kanga.kvack.org (Postfix)
	id 46B236B05B3; Thu, 10 Dec 2026 21:37:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F4BF6B05BB; Thu, 10 Dec 2026 21:37:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BC316B05BC; Thu, 10 Dec 2026 21:37:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0827A6B05B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:37:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 963DCA807B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:37:16 +0000 (UTC)
X-FDA: 85530140472.07.6E50434
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	by imf20.hostedemail.com (Postfix) with ESMTP id 074F01C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:37:12 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=j4oKXpsZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956634;
	b=tWMYYbW8WMGuPyNy1vXxi1c1oJVWkt58GfpL1c5V+aCl5RwVtBvd6yqkjyiCR5xmgtSXXZ
	RChOPNRw0gG9E21H32zgedtQIg+GsOuYs6TWMCJSq4zxIxHYrI+79gkYNhCTJm335hJ8mV
	a3VqexZPLDaZsrqcl9QPPSVLt8mcm40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E56gMZr2tp716LlHSaF3yBLzsT5pRUQWjDOQd9KgrWw=;
	b=g/Pmr1XDin3NqedoD17FgTY70Dy6JO+d1RDrgkgZCZQ3VTG9dFJECH52vVbueJcxAaqWGp
	0w3tu9jkow9ab9oPM4HRjPtyKXX7+SnkrFi7YSOR4JlSqHieL4MHZsTfANP556nFrOXRRd
	LlCjJDHrHf3YvHFb2oQ/L4f7WvgV3YA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=j4oKXpsZ;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.116 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ZV1LAVi0A5ki4MEhkUEKhrE8kOD70eGF9GNtTjW1SNY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956625; v=1; x=1797561425;
 b=j4oKXpsZ6PhBb8VY3OwdpgKBW/SMLHY6NT8X9gtIHHgtdg8P1bapiKTRmX4KAxvHJbLDN8OW
 N/OgCXq7qTFTm5OrQc4a+Xm5Sgfc7GHAQ1St9Izk9I1JWV6X0iXmALLoE8wlRLgOdRcQkHvSMUM
 Jrt3sGGq+xTdnrZgcWbcfJvA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0368920ae24b5afc;
	Fri, 11 Dec 2026 02:37:05 +0000
X-Mizu-Trace-ID: 0368920ae24b5afc
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 7/7] s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210124226.101196B24-hca@linux.ibm.com>
Date: Fri, 11 Dec 2026 10:36:50 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 sashiko-reviews@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5514D74A-10A5-4827-BC52-6D4B43F2DD57@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-8-hca@linux.ibm.com>
 <sashiko-outbox-261060@kernel.org>
 <20261210124226.101196B24-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Queue-Id: 074F01C0004
X-Stat-Signature: 8iq9yxbxeombf1xuhmfieo49jby1inhr
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796956632-417856
X-HE-Meta: U2FsdGVkX1/tLDGuD5du9SYyQgQn07MlmBwMaZLL7JVK8KiTWCbg1GrsaobriqGk31oPzGgprMgMSybCMWLsNLdjR//VDUzbxEeR1L3Oi7sI2Ze9zVSRtctu9l9TOAk6YI9+BOtR1CpSZTDmH9gKOxxVfG9FDKZtDNvIZ5eHZG3fhVdtcJQlayN+nwh+ciK5GbGo3aUe1pWCpbO7dmJNxItEQUyVVlkaZnDxiohQGFD5mGgpI5zMQLjMu9ogmbo+YYvZ+t0RXoN/xQVV3cK1hNWZLPaBbZpzUMJWzF3+Z1VwQJaflMeL1zB0dpiVwwzwPX2NLKZPdz1Wmdd1GLH/l9ymyRUn2JoMOcZktvFo7GePj9G7Gm5bITvmnjhVs31KpuC8lzHmgSJlp5EIz2lhaFwm3dWVfHykgVuSs9BhbGLAnNy9dfv4A99YEijGa8tehlfokHgobMa0+KOUvaGrFf8Jn2RxCSZ3qTD7wKlIhpKFLn5N5I7ZTRk+mnD/l8mbn6Ug9tdIERKoCyBycIv345LjrLKPzYYHlWGB/6QEWkpI28eXMgHyFfMTVQss+mhIO+ITOQJkAMt5o+z8MtRHX3SrByd2yKtZ3y6jnoHlDs9KWLIlIFz3UOcn5A06ZxSLefiFsG66nWrQyHddgSsbqHrvHJboEnKcKbwqoMWJfQMJt/k84l9x9xW7Q17j/aV5VWcDmLXYfG42LTUhhpxdxHyxNtDs/P+Bkk3ecaX2K6BSacKydCzf6oxSFqLn7NuuIApofwsnUZmq9cywggbBLQdE5xZxGAqwFxLqbkawff5gsaksVNbTydY99kFClH1ZyUu3YWyHU0+sxXot3pbV3AXV5I3RECN+FGII0cOLDoAY+EyqLKsWcFz+dTiEU9hs3HL4M0W/wzmVgA9LulksJEHaclcCA1GeSudhJXTlpyPkt/TUokCXCDuyWVw7bjX0OW01GKDO1bdXw7Ehsf9
 qt2j0TDB
 9ZZ0aK8i7bvmZfDIoNcjD6uCjmFKBpPN+ia5m6admXhlmoc/KfzrmukA3+i1UeaiIPyOUBoUNKB+OBa8f6Xhwa5SSWynvAmkn7RGenSqg+AMJnnX1KUmQocdUL9jVNkIJqsFRn+Ly7MKkgeHQ79Lo9sRiI5xarNp+3CHBoCVs/f9JzpB0qAE4sABcd3F+eT01Q1pk5Pe4xhBPKmZRqTnlSm3ZwDlMDPeaA+lrpPQx0vwybmErqILSB0AIeKPovLh+2gpq4iGG4OYTApjCHVcZhBjMnqrSVsbqZUEbc0+J4FFtb85segmL2skwhL3X53xlUZm42blu3zjTrdbgmj276jLIqrFFbmP7EiGJtvk1k/H3W+LMw/yvMhkR3USju17cU4UwxNRYm06OdhAVFqxJP0xKauX9iORWzgyP7eKRAU3zYS2aLAC0KCNWuSsNIqsdznEpdS4Zg+StsLHa0kYPDWDeEmy52p/3U2rusxqZ7/Tl4LQtfN7u0V45q/Py7rD5qnqh14/60KdjUshaGrbaklzq9if2maMt1vgWl7IVg0BNcUzbpBy6xBBka+csuTNwMdve
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 20:42, Heiko Carstens <hca@linux.ibm.com> wrote:
> 
> On Thu, Dec 10, 2026 at 12:36:50PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] s390/mm: redundant flush_tlb_kernel_range() calls in HVO
>>  after crdte/cspg
>> --
>> 
>> commit c91886297d70d1f258d3938885b0f8c74d74a0f5
>> Author: Heiko Carstens <hca@linux.ibm.com>
>> 
>> s390: Re-enable ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>> 
>> This commit re-enables ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP on s390 and
>> implements vmemmap_update_pte() and vmemmap_update_pmd() using
>> ptep_replace_kernel() and pmdp_replace_kernel().
> ...
>> [Severity: Medium]
>> Does this leave redundant flush_tlb_kernel_range() calls in generic HVO?
> 
> It does, but this is accepted in order to keep the code clean.

Make sense.




