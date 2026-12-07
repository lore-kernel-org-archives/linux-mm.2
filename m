Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C874606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=alORpdSX
Received: by kanga.kvack.org (Postfix)
	id B93A86B05B0; Mon,  7 Dec 2026 03:33:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B43F66B05B1; Mon,  7 Dec 2026 03:33:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A59E26B05B2; Mon,  7 Dec 2026 03:33:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 881AC6B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:33:43 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 054B0120923
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:33:42 +0000 (UTC)
X-FDA: 85516523526.26.841B400
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	by imf22.hostedemail.com (Postfix) with ESMTP id BB5D7C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:33:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=alORpdSX;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796632421;
	b=Y4VrmKrBcRh5VLw/WvKGFwp9Z6YGhyIeVb1psr1ak9E0A7bxSipGBTnqypGFASPscO5HaF
	AhkPafTXNnEv+8gqwiYMq9H/ul1GMqzcs5fJ9WZpslh289TJ1E4rg4Ktv7IJFmQJZ9Rh7q
	cmpumoRFeQqkWS1MBrxX1SYFJqjwXB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796632421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aMMrTONcYI12Z44B4QyhQbohezyAYUMIAbu6HAfhH+E=;
	b=mgpj0qnS5tAmdVGdoOKIoD474qFr0Wq/b13OS39VZVYzbXx0LDHCDU1/HP/M15mWkwXC0Y
	FRr4KgsZEhUHjyeXtLCjKBa1CM0X0eOcjKSDMICNMgotJXWQCypxlqSDf5t3tgLwA7WHjO
	GexXKdb78XJI+lip0yT/KUtSo+Abi6E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=alORpdSX;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.130 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xIvHzQwBfLDWsxJ7rs3I0FA2q/BVsvCgq4+GflXZv/E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632419; v=1; x=1797237219;
 b=alORpdSXpmDNarMUd0q7jzXAXO7/RAShtN7SVfrJyjli4IXsCLARiWrO+Lf65L2vqb/yP6qj
 6DNcyxMqzb6HhyPtjyfHNITSggicJ4uBu1a0vxfjazzDBOD6JaFDmV9mQlRrPIX6tlpUgalhAP7
 VVt26Cr42kELYdyTAdNK1NCA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d75bc218079fac46;
	Mon, 07 Dec 2026 08:33:39 +0000
X-Mizu-Trace-ID: d75bc218079fac46
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/3] mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-253412@kernel.org>
Date: Mon, 7 Dec 2026 16:33:17 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <3F4BFC40-077B-471D-909B-E10EECE2C637@linux.dev>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-4-songmuchun@bytedance.com>
 <sashiko-outbox-253412@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BB5D7C0002
X-Stat-Signature: d5rsx55zqp1brf6kgfhkht6jr5cqs56p
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796632420-60094
X-HE-Meta: U2FsdGVkX18RyOBIVu/553HU/PuaYys5Y1gOwATB85dClHPcJ2+dDNkZOOcHAt+V1u+nnMj6AqQS8CSs6lK+OTJ1DXD5wLDZ3ylEJpNHYOs/zZN2cgRrnZ8I+kS+zoB/IrN/4+8KPWOSQ4guKVJW/UwZ5rfum3Lv3DR8qU7wEVMyEQfTRPcSfkd7Rm37+rPn73WXZsE8ozBjU/bgc1DHsTZ4hFk3YpOhsWoN1Sjs03qjRO5mgbOC71wmoQ7LQ6Uy06QhyIeTJC07r1UeopGq+MPa+WcJPx2XCo7XImBdpdQFttHsqlvFCPtqRrhgFsiSEi33/uyMYCooibfBqo64V4bQ9lx0SddnJE0Sv/57wmwvJBdTdCvEEQTW1TGXcpAb6Vbh17Ndz45fzQSYSwzC8Gi5jFZIZKqMvRyZGHRRQ9y+9QEHggzmTsfPIvwr+kszaYxF121znq86O4Ow9thjs8rqs02eEd+1RZHATmVMjCyB+ZXff90yWh0zkbDwQ2v8M0bc2GwoggVzIZDnWQYyeu2Zlzcktqu85vB3jF6MmolWGHwNH+7mUEP6v+/R6XBOjXOZdt2NTNx0EsEO87AiYtYYB56LlTlL0jHtVJhqDbVp8is5iq44Z9oLQTWwaTA4DqhltvLbETG5NWKmjM+lJyDDyRD86NoqC4ZJL06IH1Cdm79Tb5hlSZ26P8635iMhob2FHns1XHCcUmBQJWymmeaTHjuXViyvg9hh0fAem2Pe9KfYTfmhzSPYHb+DmCHI0nujHQpUYlmspsNnlralpC9l3o4r0tLceKswkNCDhuHIGZJ6/L2LJ33kYII9b9Mb6kWbNk6r5YmyTY4122uY6qshVAPutiXJKBLDzVS7DA2lAQoNh3IwePAPxwPCzyrvPRD+SfgrHNb84OGwi8r22USZiRTSzBW0ZVNeinAjt3E5c9DMTEj+P7X+sou6YR4BLTSmxANtyAWm7Jt1ooX
 R9W6enP+
 x/ynrfcVUh7dytFAVCoUQzXmQdP1MO9x8cA1LMgR4OtgSPNueQE7s+aCJkAYCaRFPzamKh9DbL8u5SWsEs5epH5MKwoxvALMFbudvepJoppvkRYPPxEffzJzoaYjMSqJaerGb8YeIMqDDXqi121lUZhvYeC9KnAbvPJWBuvp9aaAa69/Yc8P1x1f6OEgCXpkSh85NRoVMtVo5PzAAcTnrVvtfLnFgtN0FRGbu0Q7Qpq18j6PXXujeoYxU87y0O7RpVxCgjwWKOubT6qO6BRXkze3dSFncUI09vMAhDYCIf7phLd1JJ6NjYId3kYRJ7OmDM9Uobl+/EfL0DNVXORN+jl9M+t611s40M8G88Z4uoB+7nvY3rRTSzZckPQ1kMo1NUHUfEX/dr7X/xvSKGlMPFfkZHo3LG19QUeS5gRftg71GXJdz6XNPFxdR8sW+SD/12Li3jqWTVvl+JF+FdngCEWA83FzvejC+oEcOPhB/fbUh4zcMA6khLQOZnenp4JvhYkYGWg9xed+oGbG+PAdeofJL48wfq+e506XJhMWNo+ARVlI6SNnfBYS3ZGx847plkc4hJKmx/7xP1lSExdS2Az6BufoiUAZozOf22WTpC4wWvhhvkeM6j4BSB0YgQYgwXxmu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 7, 2026, at 14:39, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: cross-page vmemmap reads in remove_hugetlb_folio() =
under
>  hugetlb_lock
> --
>=20
> commit 9cfff416383af41ac15dd07bf3323510634916db
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
>=20
> This commit removes the HPG_vmemmap_optimized hugetlb page flag and
> switches callers to derive the vmemmap optimization state via
> folio_test_vmemmap_optimized().
>=20
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index a0f25fbb1a74a..e5c1f2a7e586c 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate *h, =
struct folio *folio,
>> 	 * pages.  Otherwise, someone (memory error handling) may try to =
write
>> 	 * to tail struct pages.
>> 	 */
>> -	if (!folio_test_hugetlb_vmemmap_optimized(folio))
>> +	if (!folio_test_vmemmap_optimized(folio))
>> 		__folio_clear_hugetlb(folio);
>>=20
>> 	h->nr_huge_pages--;
>=20
> [Severity: Medium]
> Can replacing the cacheline-0 bit test here with
> folio_test_vmemmap_optimized() add cold cross-page vmemmap reads under =
the
> global IRQ-disabled hugetlb_lock?

It looks like Sashiko recently added a performance review feature. Since =
HVO
uses a globally shared physical page, and that physical page might be =
accessed
by many folios, from a cache perspective, it is really hard to say =
whether it
is cold or not.

>=20
> Previously, remove_hugetlb_folio() only touched cacheline 0 of each =
folio on
> !CONFIG_DEBUG_VM kernels.  folio_test_vmemmap_optimized() instead =
reads
> folio->_flags_1 (cacheline 1, via folio_order()) and performs a =
volatile
> test_bit() on the tail struct page at +PAGE_SIZE in a separate 4KB =
page.
>=20
> remove_hugetlb_folio() runs in unbounded O(N) loops under hugetlb_lock =
with
> IRQs disabled, such as set_max_huge_pages().  When HVO is disabled at =
runtime
> (the default), that +PAGE_SIZE tail page is cold, adding DRAM misses =
and dTLB
> pressure per folio that extend IRQ-off latency and global lock =
contention.
>=20
> Similarly, update_and_free_hugetlb_folio() evaluates
> !folio_test_vmemmap_optimized(folio) before !atomic, so the volatile
> cross-page read cannot be elided for atomic=3Dfalse callers right =
before
> __update_and_free_hugetlb_folio() checks it again.
>=20
> Gating the hugetlb check on CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP and a =
static
> key when HVO is disabled, and checking !atomic first in
> update_and_free_hugetlb_folio(), would avoid this overhead.

Just complicate the code.

I don't care about this report, so I won't make any changes to =
subsequent
versions.

Thanks.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261207060713.11094-1-songmuchun@bytedance=
.com?part=3D3


