Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 513D6606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 00:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNwfhltl
Received: by kanga.kvack.org (Postfix)
	id 6B22F6B00EF; Thu,  3 Dec 2026 19:23:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 642616B05B1; Thu,  3 Dec 2026 19:23:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 504836B05B2; Thu,  3 Dec 2026 19:23:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2A1E86B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:23:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E2AB0A01DD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:23:06 +0000 (UTC)
X-FDA: 85504400772.10.A77DA6D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id DE2ED140002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 00:23:04 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZNwfhltl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796343785;
	b=lVtwRFDsITNYcV/oM6juXz4sg1L1kXn69BMl1rTrlO1yCVnedz1LdSWKYdGGoMW/Elgr/H
	WC7qox1+klA7TnT+mtiiJ4rE8s/MqQErINBArSawn6ofRtgS/TJzuz6dEMbCx+vfP8wSBt
	sgH/WdGXVv9fU7knDIVj9/EyFBLkMgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796343785;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7uzK0jRNos2bph9a8D/CnOztjtp94FaUlL1BiWXxnf4=;
	b=uydip/fVhV8ZiiDEw2aMDgJZLQCgUhzi8lBXCAoAKoCtrsdcZ2vyt0YqhrGntP+oO2058F
	piY6w7NCehPDatDU1sHV5+wB8oqt5mhgVEAP+H2qyUqv/20bZddx/TfF0moX7LLLqVCyjU
	xztriyJ0tKyzumWJ5H4iyMRu5k4eorg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZNwfhltl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4DE7B60137;
	Fri,  4 Dec 2026 00:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72991F000C2;
	Fri,  4 Dec 2026 00:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343784;
	bh=7uzK0jRNos2bph9a8D/CnOztjtp94FaUlL1BiWXxnf4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ZNwfhltlXzx7zXpnqkQSDkB7F6/Yh/zdf7xfBhWvUkSbveIkYUT7264dNvhclQxwf
	 IB3GshAOYkzSw2vIii/OIebaLOMN0ATuvbCpBqzc10/3uGP8rNyjrw3ByeTQQOa7jr
	 lddpqBHQrwLOCc36Y6iEiql9nRN8g+XdAe/ux0oHCQR/pEyTkJQ92QBm8x01WTBsXZ
	 C7CEQAdCzrC98/WuEnKgmiW4ZWJaAyJv3cPDC1JqgF+xD0bbv/tW5q9JYZpEIOYdwP
	 Avp2+M0xDRN4UywGboGHP8hIoZtFTQqaeE1uARZnxwHocVpJvTGa3+WRInTWnX9QxU
	 WSKUS/yXpqsRw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 253E7780043;
	Thu,  3 Dec 2026 19:23:03 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 19:23:03 -0500
X-ME-Sender: <xms:5gcSa2pDmnHb9pS-Y_8Eec6GX1Y7J7omr5GybU2iRod_8Avt3BfkfQ>
    <xme:5gcSa_fDhuT1MyyPnyBw1da_1KFSt919bTjsEX-p7KaO50fJv3J2dsguJ8k98kg3B
    Fq2IFCiG0_SxDegfsOmkHsDwqtEgF-YmSDn8msyn6MICi0q9ki5VM2Y>
X-ME-Proxy-Cause: dmFkZTGQ+vHtzDaBWeuBdgQY2lWcl/3C/FrpGmZgNSghM7f9dtClFnU83AMhqy5XzEdRhb
    BtgqR1pngAUB4cBvpGbi08x5tMX4ZYJNOjBrac6HNaT70uc/2cG0pyEvdR0u2N2YdT8bhH
    CE/QoQceFEwOUnhO0GPX9Ymk+fa+tfAS0PywglTZynUwyVIALRLtKFhiar/LAa+wEjHI4R
    9J56Mcs36ZyTbhelkFuC1YqgcGL1bAofnn26hRd6yIR+WOZ0GDbzqhl6LR4EARfeXDpjUx
    uCAQ9n4zGk4TX3fV9vWZ8BUXbjWVioNgD/BQGSBEucVqBQ9vtlK61o8ipW302+bucNHDn2
    pSWiUKagvXzrKe0687yeKtJmnUXZn5Fsz8AIRhFtjMLzZxQKR9DSlQrYw3Ur08vsnseXYU
    0nmdJwyH+UBcOnLE0UUzcogFPcIj3UWJWhAg7xR5M9ed1YTInP8wIKEaPhmut/4JPvnS6t
    83qGT7GAkmcJHnI9hNp0reHNlRaOdlE7Mvkr5ezUw66XK9OU+09JsjPauLFTUBjw/oI4AJ
    5np4QUs1ch3q5a7Gs6ouRVh+Pz3pq2jalvf5OMFgF5PACNDlt69i+OsWXgrmgZt/xFMQDz
    zcFFIlZGPjpUZT8rIcnAafU2b0K1ltyJp8prElqoGg4mxLy73OV0jRaoI9YQ
X-ME-Proxy: <xmx:5wcSa6_lkkFxboh_49maMQ7UHxfS3_8S7DCwo866DR6bm2BBbGXmOA>
    <xmx:5wcSa0sjJNqIlesNqZ_hvQ-XauU1UwU33cNLt50C18uXlUfwdleiPg>
    <xmx:5wcSa2r3ehRtQCQWaqXAOF0DOyEBLZLxmpOiSZJAuDpdZ5huOCrvZw>
    <xmx:5wcSawqSFBWja23kWURBp87bQSYPxLUjnIoMkNhKaiDmijRB00f2kQ>
    <xmx:5wcSa9Z68kRDwL1nNmVJP-HVGL6QZLvveq2UBRFFk1JNiaJQ5O7qQjNn>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id BD556F6008B; Thu,  3 Dec 2026 19:23:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AQxvcQjYGZiB
Date: Thu, 03 Dec 2026 19:22:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, "Muchun Song" <muchun.song@linux.dev>,
 "Oscar Salvador" <osalvador@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Hongfu Li" <lihongfu@kylinos.cn>,
 "Naoya Horiguchi" <nao.horiguchi@gmail.com>, linux-mm@kvack.org
Message-Id: <1796337278.1.9.35@kernel.org>
In-Reply-To: <sashiko-outbox-247732@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247732@kernel.org>
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes on free
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: pqhrm1gjm9d36nue4bxnszi1xufdkyoy
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DE2ED140002
X-HE-Tag: 1796343784-641992
X-HE-Meta: U2FsdGVkX1/mXhxPK8ZY+NF8suUXbeappJkxKRE1lFx1hMt4XUJnYloCRatnGFUWWa1xEpZUCTO0PTKMU1HlNXOOkc0iYHrly7ahGiS3h8lV7CTdUJUl+5VuTIc6JD//zVqR/D52/svy5wJZzq4uP0HpiSNHg0NSAAGOWnfwwT8Av2Uj4RlSfZH3sDDqs2TUAzwlkEoE2RA5jSWFhBRvFe7QHFr7vLmgWFU9cDjEBGsGV6b7YnZl9lgvUJwEdK12FHXsMkTfV2K5NG/4WTEROC4zK3Bcf1tcPT8PEk/cpQhz2qguiCF/OHe+KFOM+3wL0YYI4b9o7zbUZ/Z3JgRaurAJs23GrNC/1I26/r+L4hlNR9i+xHgc51aE26TjH4b8srDXHLM+w9En2clnEQEvewTWoit/gKjF3PAWrID2WknGYdi9lon8IDIaEGT+EC5r/XNH1Q5/1lmyI+t6MC1zoVeaiQfLHy3QX+Y48cDYQ5BTMEgjqTP2wJkKMaup16XnkM1CcPREmsXPua63MO+7NuUV1wenMet0LXcHVCuQvG8gGxoj5IvQ/1tC90V0E6vjEHPBFEAQQnnLPkIclZjJdyYzzBoY7Y/o1u/EFcygCgQtm3Bi1Y1X8cExXxKcP46FwuKSeMA0VeYXEZtMzSccE3i+eHGpkfSLe/Wn+bzpDNg/kl+9LmaegSAte9eqxDvs1zY2lBuvr9qvm7LTTIzxn4Om92aVgQSSIfD4TLM62G8zpDXYPPB5mJweHWbur52YBB/Hx4wGRfpdEYiwEmRArj+j2zKfc4X098+cPg//xmU9MR4Tt90GLctTemlJAI0E4TZZ00/hkKVCLnIZK/uyUC6U9zNcNKeZQYU6Z67s+1SlJlWYpKAHuCjjyR7gd20Zg2+UNdxKVFCpnY9Er6fdw5Y+uT9AIHNb2g/6fDSZySCckKN8YeKyMkI+BY+cqZ/6H/YRYL7Ey3j/LGBeY8G
 fGlFMwgy
 v6IbL3aTN5xpCCrcMQvDIPy6Xizt+0w9CmIlzc5cxJQcwXzo0LxCxxlJOrz6s44+lP24E5dqs5VdLZ/DE17ky+5UHe/acP/0BYpipGrU1ewr8k6CYySXFKiIHz8qiQfaQS5sMciv3qG3LJlmqs+g2YrkpAF7w9BOUAuBU0Qi5C9EWAk2JehOpSto68Lztp8TLNYivvTQ9IC1wNEMHERW1/JnjOXmvucb96c111bHjEppfSfmdzL3xt2qY+hbAtvVFrC2LCg70r1c2tBhXT7uamq6n2Bu0S/aCT8hR+4FH0O4gFjIBfrQgbA3+W6KeprRWJViuJgj+yVTE7mL33wLNvMG6fqlZbXlEtXVZLUMYjrM0WDyECBxMlwcwAQRfrx80RAJCClLCc17oxvTT6OZj4+/G7I4z9bHB+IREH8OViPaBYicwOKHmB5JwgSXFSS9XaiK9jv9gBK4Hih4QyJN3yGxXf/3pIOYonY46F0IAU/9m56M4Y/0RZHx1uNuuv3jPu5SccqgXAGKhjfxvxWC1sP+3f7CAYTHSlsUEAeMBtr8Lo77Ken8zBSogxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 12:29:20 +0000, sashiko-bot@kernel.org wrote:
> Can this free a healthy surplus folio on another node when folio is
> hwpoisoned?

With this patch, memory_failure() no longer recovers from the error in
the program below.  One more check fixes that:

-	if (h->surplus_huge_pages &&
+	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
 	    h->free_huge_pages > h->resv_huge_pages)

-chris

// Is the healthy part of a broken huge page still saved while another page is
// reserved?  Needs root, two NUMA nodes (numa=fake=2), nr_hugepages=1 on node 0,
// and nr_overcommit_hugepages=1.
#define _GNU_SOURCE
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <unistd.h>
#ifndef MADV_HWPOISON
#define MADV_HWPOISON 100
#endif
#define SZ (2UL << 20)
static void bus(int s) { }
static void bind_to(int node)
{
	unsigned long mask = 1UL << node;

	if (syscall(SYS_set_mempolicy, 2 /* MPOL_BIND */, &mask, 8 * sizeof(mask)))
		perror("set_mempolicy");
}
static void pool(const char *when)
{
	char l[200]; FILE *f = fopen("/proc/meminfo", "r");

	printf("%s", when);
	while (fgets(l, sizeof(l), f))
		if (!strncmp(l, "HugePages_", 10)) { l[strcspn(l, "\n")] = 0; printf(" %s", l + 10); }
	printf("\n"); fclose(f);
}
int main(void)
{
	char *a, *b; int fd, r;

	signal(SIGBUS, bus);
	bind_to(0);	/* a uses the page of the pool */
	a = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
	if (a == MAP_FAILED) { perror("a"); return 2; }
	a[0] = 1;
	bind_to(1);	/* b reserves a page, which adds a surplus page on node 1 */
	fd = memfd_create("b", MFD_HUGETLB);
	if (fd < 0 || ftruncate(fd, SZ)) { perror("memfd"); return 2; }
	b = mmap(NULL, SZ, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	if (b == MAP_FAILED) { perror("b"); return 2; }
	pool("before:");
	r = madvise(a, SZ, MADV_HWPOISON);
	printf("memory error in a: %s\n", r ? strerror(errno) : "recovered");
	pool("after: ");
	return r != 0;
}

