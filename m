Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61C3E606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GUVwWhit
Received: by kanga.kvack.org (Postfix)
	id 3A66D6B05B4; Fri,  4 Dec 2026 23:47:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 356FC6B05B5; Fri,  4 Dec 2026 23:47:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 26D876B05B6; Fri,  4 Dec 2026 23:47:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B57816B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:47:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AD7631A058D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:47:47 +0000 (UTC)
X-FDA: 85508696574.22.B3D8904
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9C9F380007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:47:45 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GUVwWhit;
	spf=pass (imf30.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.97 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796446066;
	b=jlVtmmGkTQSS6k2V8WA4af68ogz2iFOO0I3owdVmrYenNqNj9qsTcFKbkpI8RcO3euwOgt
	9VN6kuI9p+3kG09HBPclyyhgKcfoC4r7k3/SASw8un6S0pQHO7FJqfGX/NUibK6WsdfiAz
	U79DVcPOpSPq43qftoxOIEmTlRO9IL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796446066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4PaQuSZnE+42tj2yjB6bC+bUCHWGLCQ4ADztVYX6XSk=;
	b=g8X6//YV8g92w/4y6hw7G50ovN1aaZchqvBLEMTTaTf8q+lDS6Zu7GwnIq4eqHDmfSnDgn
	eQvB8dQMy2AjIVHXnoDtsD5GUpdYKaTSeIT4sjLAh++Sg3txpwiyexuZejlem51QJgOo71
	f2fxJxgTow+p3bWHHsk63pBaZFQsZ0o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GUVwWhit;
	spf=pass (imf30.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.97 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BKICsEHMzChydgQDoP3iDniT4oGisoRFzVJ+i3X5FBY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796446064; v=1; x=1797050864;
 b=GUVwWhitT4NUsQgwCmjjSseIU8JRyYSbJFDFojpSf5BIQRDh+wrvx23C2zya3KjBCQEvUTv1
 EvawjsSwgOqIvzI2Tua+0m6NewMbALfOSjSTNOVO/BXZDiItPxNot00YFIuIT60pGAoFvsTK/yp
 mRq5QLsRs77s4jlsBpUb5gMo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 56c307d52ceba04b;
	Sat, 05 Dec 2026 04:47:44 +0000
X-Mizu-Trace-ID: 56c307d52ceba04b
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning
 sections
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-251033@kernel.org>
Date: Sat, 5 Dec 2026 12:47:24 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 Chris Down <chris@chrisdown.name>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0E9804EE-AFDB-4FA0-8107-1348A4A0FEC0@linux.dev>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-5-songmuchun@bytedance.com>
 <sashiko-outbox-251033@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: jsc7a9smf3mp4tgywp8oao6yssnwhsb7
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9C9F380007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796446065-855624
X-HE-Meta: U2FsdGVkX1+d9PRSkyCB0KAZ2kWJsmrn3+FfFEyAPmgh+SLLBX1cSZQrdMTe4wGSRX2LEoVnjj5rQKVKOH375JGcyx6448EwcfkfE0LsXdZtc8FM5EM2XErJbKtQ0VdAA65/nBgLkk04e5o3G1dbn+BUwEuU+KJs6keO4GCXB3061K+wEcTma3/anuY82dzF6qtC7DDDIfr/kq1O6QkOcEuzNFQft5QYp4aWmOX8nbWkswYjT9rxjTNEWh7N04k9r0/KyNMuKElgaGuzlzMBa3iSw78x3UXvSNxY3PRFj1U2m9LHyIJ2CTsekpe1Cq0wl2juzg64Sjbcmn/A8iUUjHXc6lngy4PjaZC2LWDBZ2e7Za+3Hcf8mdZB3fP556KNGKASiVbZoIckB8SHrG7z3qGXoyIYjyrj7oV1yJYqLKpk6lp3VxhtiYIYfHkdOLXDOqBMeSbGqXsEj/Z5xrRCKn0/MH34OdlkpjGvdKW/+qivzwR+rgRlLLMsQrx/LStvpX3Vl8kBJF1nKbeEsqvJRll1TPVZ4LvHOwPNM3h2LGYa4g/OcH8D1DgGjmclgwnkd1dzc5c+ltHexIzlxAa7EZiPLYbYG7rUuxUWxjENB+Pex4oxEacHkjVpsY0qoEEmHHm05vakd7X7ycSIjFPOW/NQTBATqZYlkoEezIk74MJRgw3L3H5aFlDhrws3SFzm2U379RZveNbdxcKY0mYSSmeAah7X8TTeuz45tBnXMwUe9WzmKA5GQNhgjVy+dwQ781mLJgJdE8XJjlmHsRxXJy37j3EBUZwzpL3+O5MlgR0gGGTwvsBYlsvMw2kE6zpT/iIx/A/AMlz/SXF2I83K/aFGW9kRfXUh9ksJpO54b5bpbWjsIp4n13rTatSbQ/mqnRwuD4UDhY4eF1Fpkjz84C0iwmfagpUN+PKbAERtIgXp4jbaQxq019qpVDPPdeINzTIxxlSlRmO2k+MwB2g
 WYMCb0+e
 peZvnXOIbsdDnOiAEZCwveoGdKpXaMO4Fv0iUe+qKQ9zt+a1Lw6OErgTqGtu+aUyGQSeBWX8pIfRGFXbcVAv4C0Tv6Pv9gnjOd/r2NyCfPt6aiWSigT2JXA++CNXtzI3bIl71YdxIzG7O2Jt51mnhMwg33LGZBGQn9E3kuN+VDuqsbqolH3weWO98h+Q9NS7/Z1Jt2cw2EGdMj74qmA5F9hjNRH9DY3T3EF1kLFJRaNTL8maUy7N8k6rElIOJoazhvFtHvzVlXTrqf+PnSv2bugCQrzzgHorGNnQzGcPDDUJ4txzbTymBuJnVo7RmvRm3kk5G1Wg4jNvincdfd97HexbQsBGC5HX83DhsbzQGn+ViZEfhPXFVrP5G5Z217U+JFotvwoZLO6gdYoSAmIk0LXKhxGHb9HeeGyhPUX4IcyW8OoeD9vddnXhSUykDUfAJwSlJ5OSabE4s+7ErT1lk6n58Fzr6TybUjZ7pgsfXaSD6HSqham19Gp02RrAuhETE4x+x4UilwTpqunOkbgSW4dm0PUkPtPEooUK0W8SMbxGugSb+cYOtJYuhz7H/1uIjsnny+QCvmUWx3e6NaN4tszGG0J0EkqBEckR7wRIzro6WKY1nTTUGfxt5kyh4HfBukyIGQo19nAicDA3dc9+Sgt5IxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 5, 2026, at 12:01, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: vmemmap_populate_hugepages() omits section size in
>  existing-PMD guard
> --
>=20
> commit 55f747691766c81eafac3af7d218b9f6c570e480
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/sparse-vmemmap: support PMD mappings spanning sections
>=20
> This commit updates vmemmap_populate_hugepages() to reuse an existing
> PMD vmemmap mapping for an HVO-capable section and disable HVO on that
> section, warning and returning -EOPNOTSUPP only when the section's
> compound page size is at least PMD_SIZE / sizeof(struct page).
>=20
>> diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>> index 9bcde4f695232..2dc0b3533c3e6 100644
>> --- a/mm/sparse-vmemmap.c
>> +++ b/mm/sparse-vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -492,8 +492,23 @@ int __meminit =
vmemmap_populate_hugepages(unsigned long start, unsigned long end,
>> 				return -ENOMEM;
>> 			}
>> 		} else if (vmemmap_check_pmd(pmd, node, addr, next)) {
>> -			if =
(WARN_ON_ONCE(section_vmemmap_optimizable(ms)))
>> +			unsigned long nr_pages =3D 1UL << =
section_compound_order(ms);
>> +
>> +			/*
>> +			 * A naturally aligned HVO compound page =
covering a full
>> +			 * PMD-sized vmemmap range cannot share that =
range with
>> +			 * a neighboring section. An existing PMD =
mapping is
>> +			 * therefore unexpected.
>> +			 */
>> +			if (WARN_ON_ONCE(nr_pages >=3D PMD_SIZE / =
sizeof(struct page)))
>> 				return -EOPNOTSUPP;
>> +
>> +			/*
>> +			 * A PMD mapping from a neighboring section may =
also cover
>> +			 * this section. Reuse its ordinary vmemmap =
backing and
>> +			 * disable HVO.
>> +			 */
>> +			section_set_compound_order(ms, 0);
>> 			continue;
>> 		}
>=20
> [Severity: Medium]
> Should this check also reject an existing PMD mapping when the section
> itself is at least PMD-sized?
>=20
> An HVO-capable section is always section-aligned, so when
> PAGES_PER_SECTION >=3D PMD_SIZE / sizeof(struct page) it owns one or =
more
> complete PMDs and cannot share one with a neighboring section.
>=20
> On x86-64 (SECTION_SIZE_BITS =3D 27), a 2 MiB device-dax mapping has
> nr_pages =3D 512, which is smaller than PMD_SIZE / sizeof(struct =
page).
> An unexpected leftover PMD therefore bypasses WARN_ON_ONCE() and
> -EOPNOTSUPP and silently disables HVO instead.

This is expected behavior. Because continuing won't introduce any =
issues.
Why not keep going?

>=20
> On a multi-PMD section (such as 128-byte struct page on x86-64), an
> earlier PMD can already be populated via
> vmemmap_optimizable_pte_populate() with PAGE_KERNEL_RO shared tail =
PTEs.

False positive. Struct page cannot be 128-byte.

>=20
> If a later PMD in the same section hits section_set_compound_order(ms, =
0),
> sparse_add_section() and memmap_init_compound_page() treat the whole
> section as non-HVO and write to those read-only tail pages, causing a
> kernel write fault.
>=20
> Checking section_vmemmap_optimizable(ms) together with
> max(nr_pages, PAGES_PER_SECTION) >=3D PMD_SIZE / sizeof(struct page) =
would
> reject unexpected PMDs on full-PMD and multi-PMD sections while =
keeping
> non-HVO subsection reuse working.

So I don't need to do anything.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261205032627.4745-1-songmuchun@bytedance.=
com?part=3D4


