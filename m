Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34F96606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JkmhTX5F
Received: by kanga.kvack.org (Postfix)
	id 4E7D46B05BF; Tue,  1 Dec 2026 06:58:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 497C56B05C0; Tue,  1 Dec 2026 06:58:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 387106B05C1; Tue,  1 Dec 2026 06:58:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 193146B05BF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:58:10 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A63DEA8D8B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:09 +0000 (UTC)
X-FDA: 85495265898.22.EC750D6
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	by imf16.hostedemail.com (Postfix) with ESMTP id 49B1C180011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JkmhTX5F;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126287;
	b=AxnCoZyR3IhPoEld9bug3PkM4wS1lSfj5wcgqggPv0AUh6ElvIR1LfVkw17HAnhJZQ5Wkf
	jsXIuGNE+bSY0/Rrnan3Lnw7QPtgRANsd4/Bfn/h3ve4MRgmpbf5zGlX65+4+ELWwAmu/x
	PEIAexsYtyc40C9mYByjq8djqrJ9JGw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126287;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
	b=zzUSQRgX+3cC4BA+go8e8cIaee9sDjGqu6G6BtPMSgwdjwAZomcRFuuvfr8/GmTBKsOz51
	j6Oy7+BRG8LbuHi/3ufyipxyStK87VS7wfdJLtHL9RMdGuuwjmEZedQeFfBKhVGzlToz1b
	dcr9Uw8kSCI5xJVQc29ym0ystui55zk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=JkmhTX5F;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf16.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.177 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so63241755ad.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:58:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796126286; x=1796731086; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
        b=JkmhTX5Ffeje2luVNwch7buK+RuQGxx8kOanNvX7lzfn0123EwFn0jBht/thleM0JV
         kYnL+YItOf/1mtCJKx+CKAD5pgcc3YblC2sEt6WD9hm8kvDUbTRRNEVCyeVrjVgm+mOb
         TEOOzWvFxpWs5QFWDxaBK9uOU7bMVz0eJZVZNvr5Rr2dK0bfYRy85+I0UkJ5Igqp6HpB
         xCAVaMYTI0PWPv6mZml5EzVnwLDvHvPAFOVLDxPXFcJ8AOnCqdOMvMARry0EQEl5xVb3
         4KNNqEBf7cATVFgug75YaXQiI08aA64CA1rq8bueKQCN7yj9M98Zd9jEXaEwP1y/E6eI
         y3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126286; x=1796731086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I3CMpn3687PodNqJlcQjoQF9j31NpjU/Xc19RWnv6l0=;
        b=fPHdmDEkdphX05WinewiTz/Xk42jqhT4aqr4nJwOZ0AjI+90NikWGuW8nQOnYc1d3C
         ROcQmD9JoGxzi5YUAV5USNP9GsU3Y1eK8wjBeH2jbQWAzZm15zmqtmCURCs5/4LRLaD+
         uhn4j6zIU1SamxhWLoMNMSusLh1AA+5u9RUd5DDXwo9y7HSa+D4oYVvUBOa13XFymNjw
         tFxy6oMnmVww2MINGrFVvsCz10WHHGZHCp9Dnyw6bLSy0M1NfUFw3vchJOConTWrnqXw
         +z1GOfZ9I8DpHo87CRfGAdZ810kFrdnbMFDhPLiHi1NSMNz5fZWAWhbwD/DBefIMkMxx
         pcjw==
X-Forwarded-Encrypted: i=1; AL+hErGCnyyfFfiCmUfsAFXPoBAl91GxbQ7VbYk09ItYX0L7fpmuRHOkOOg1zqEPjCJss8mz5j7TnYp5jw==@kvack.org
X-Gm-Message-State: APuU4Z8JYAxEAlkugFlPAlGLYU4OmrAgOeribnVuHOMBCw9vFVwuqnrt
	Twzhbz701PmSNZemfRq1kuyL6rRX9zeZyFO34lmO3/GACW3yYaQ03nMmYMifj4ItKvI=
X-Gm-Gg: AZFdTZfQD1zrdzXtxXQErKZQcAVT1e5SbqF5LeIKvrh0DK05gK3DSchUFmBY48HqXXF
	diymrcP8TRrSw28xmnJUkd87VjBIqNdsROJAGCep0cmwqgTd5wk8n7EqYM2Z5x3YYDtq8t4cqGn
	QiYjxhEYC3N0k+0FSMt6VQh45Eq6x7FLibu1tMbNsryPDbtpyJnS9fcQ1XvaECzkF1K9hbRXpC/
	RVTfOaFT5JDBX3E+X2YnFLcw7888gpF4Q6k8pEyodMPcyn7OpeYi5mxgI/0vo90IBase3ge5JRn
	Av4cjldPN9iem89ox/f1TzIU/mWCIeTWO/1jP2rONUhtmH3fNGMSC7BuF/HdNTOqIwoMAK1DzOS
	qjJECJy06BYPYrXkLwJzBkacQDfGTGa7S9TyGIMOltxqmQaWfs+KqOa7TM93M7Q25B3dg9jc5xW
	KCjf0QJfRqNNDn31ZzfmoumOctrMK1AJNtV+AQaLZqa57IZheSPajZvCuQrg1QciBI0S9FRUQT1
	DSFguaJ7abnS7x8xdlrY3dzta+Kq14nEq6b0E2SAj4ZbYeOzT0z1YPgPwbpMe9bwMdUoxHSoxYL
	16q/8OFKgT2sBia+jWZ6m8NWO8zFAuxPROaXWK1sBB5LN2dvnBg=
X-Received: by 2002:a17:902:e5c1:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f044b26739mr382267065ad.2.1796126285996;
        Tue, 01 Dec 2026 03:58:05 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm145746915ad.69.2026.12.01.03.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:58:05 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Tue,  1 Dec 2026 19:56:48 +0800
Message-ID: <20261201115651.3400202-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 49B1C180011
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: s351zaryoheoieqo3o5xshybwb3x5bua
X-HE-Tag: 1796126287-838954
X-HE-Meta: U2FsdGVkX1/yBoRQsxz9AyyWs9ejZw8bUN5atmJT3wSkAB7W6bfuoc6QrU+t8mlMh548X1sjJcL8piJLtQRfs4bdGQmQueJhuFeCSfEcd0qHSPnNGJ7gz07Eq36+fZmYT8G/tQcScwFUEG0sPA43u2Z7jBXhPp0T8Bn5t0tRSM09RUOGYzBUPyiJRjaROvxXzC42PmlTyMWzz4Vi1d/4kgL/Y8NLpymVSRv2KEO0idfXfOgQT8ZNu9lbnZLEkM9Xwruwl6gdaF2syW4KV9hzwMIdX7bbg/Hp8IVYzhmk1aUgOPFXvgVKeum4qkIRrbf/80+q64jIgYZaO/YLx+PEBRc7PI2QnXz266bPn00FgbEmzjKtK4hoiAmO7NYHnrfm2x+AVaSYvMhehR2L2sto1Jt7j0tP3Svhib88vEDyzPKVliBHO7d6I6fqshhvooUpkflXJX+9y9nT3SFvrmUMhgdfmiGgRa6x35noouPJJAHkVXezcS7TqDvkQYazAbFs9t6Mz8RXALbOvnexX4jNNLtSiSaBL/3l0IGSVd18TXnULVw51YbeYblCvmGAx9BdncQX4wNBn/lM4SHXpTv4kn9cywYl3nHnlVBm9AhY8RHcQLMAvbWmj0P3H8mGLrYbZrOBeh7CyC+R6hwZgzyzsdZA5THdBB0pSZvtYj3goFSmB1cGPMGigaS93F28uu8Qpy8HokQyBJQ1/gIpoJAvBClFBnwr2pH8YcduxjsgETfL97Z8ifBbp8AjX8emgaEZlb8DN2uSvdUY9lED3Lx4MlM7KA5J3Z1kyc9H0qw891Hp1GG7E5k9b1laSvxaGJWBXMDO6pS0Gg9g3nqwtm3LA/aej7t4S1lV0Hr2B1i4cF+dZTNA7vIG9ctHloPuVvEKu4tVDOgdnofiZSpPw1jGP6eIXi/tqrPbmXGkqtf9HB9WbPwOOLjoO54RukFzsB1Kds835ZrIlGqS1xmzlpE
 7As1pXv4
 83wDcgz4s1f0bhm0QMLhVO6MRxZwZ1MgLy2m5m1iDgtcopVi2en2HfmM904yUIlhiVHf44joBAECo8fyUrk6IdQ5WWyP/uXRNsKmQL44oCbbEQK1y0pitegHr14npu2J6t+mjmmmhu5NbNBHGQEyFs3YlFVFG0VfEPn5DLhXR6BmkGUhhyjpd5Ju7txZ2PORQaWQtkSmLMX4T5S3ahd9AiNB/hhU0kTRKsqGF85qTCLDgLM/mdSvS8K25CR3Wf0iagjceJODVDccjVFTfARZ0JGkFOQyEppepdDyOulncNp4L9xCg/IJJ2bHJlgXPx8l78lNreHQYD9IaKq2/DQX9/B1Y5ANLn1c8xgmbnqZRQqfe0Oh8BurpbIKA0sXVK1B2dIEESNvMRUj+nL3HsW5+vj3hoi6lqAQML+WPyIQnWtIrTceM+bIWrFTcgxbNJl3A5nLxz/xhMES+NjXGtqCmD3bIUyWBrZJxJQgj14FuOzDIZIV08sDv+WpXuKHEyDj1XhuqrDwZuCxwbefGgWYCTECJrzEjUUPEoUOgPUNCM6nl2ugASNTau2CrDRP2tPaD7mZneo0IrzLMzOh0bLio6lzveWkr2Gj10mU2apUaV3Sa6mE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some architectures can use a PMD-sized vmemmap mapping that covers the
vmemmap space for more than one sparsemem section.  When such a mapping
is created for one section, a later HVO-capable section covered by the
same PMD can find the PMD mapping already populated.

That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
for this section.  So mark the section as not HVO-enabled.

An existing PMD mapping can be reused only if it came from ordinary
vmemmap population for a neighboring section in the same PMD-sized
vmemmap range.  If the naturally aligned HVO-capable compound page spans
that whole range, the mapping must have been left behind by an earlier
removal path, so warn and fail instead.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 6ec0cac8eab6..6aeb55c38525 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -460,7 +460,7 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 
 	for (addr = start; addr < end; addr = next) {
 		unsigned long pfn = page_to_pfn((struct page *)addr);
-		const struct mem_section *ms = __pfn_to_section(pfn);
+		struct mem_section *ms = __pfn_to_section(pfn);
 
 		pgd = pgd_offset_k(addr);
 		p4d = vmemmap_pgd_populate(pgd, addr, node);
@@ -493,8 +493,23 @@ int __meminit vmemmap_populate_hugepages(unsigned long start, unsigned long end,
 				return -ENOMEM;
 			}
 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
-			if (WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
+			unsigned long nr_pages = 1UL << section_compound_order(ms);
+
+			/*
+			 * A naturally aligned HVO compound page covering a full
+			 * PMD-sized vmemmap range cannot share that range with
+			 * a neighboring section. An existing PMD mapping is
+			 * therefore unexpected.
+			 */
+			if (WARN_ON_ONCE(nr_pages >= PMD_SIZE / sizeof(struct page)))
 				return -EOPNOTSUPP;
+
+			/*
+			 * A PMD mapping from a neighboring section may also cover
+			 * this section. Reuse its ordinary vmemmap backing and
+			 * disable HVO.
+			 */
+			section_set_compound_order(ms, 0);
 			continue;
 		}
 		if (vmemmap_populate_basepages(addr, next, node, altmap))
-- 
2.54.0


