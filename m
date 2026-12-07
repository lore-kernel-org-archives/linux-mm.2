Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35228606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Fa46BTrp
Received: by kanga.kvack.org (Postfix)
	id 10D976B00EF; Mon,  7 Dec 2026 02:58:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BEAE6B05B0; Mon,  7 Dec 2026 02:58:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F16A26B05B1; Mon,  7 Dec 2026 02:58:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C97F66B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:58:25 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 60D0C405B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:58:25 +0000 (UTC)
X-FDA: 85516434570.24.08295FF
Received: from mta0.migadu.com (out-159.mta0.migadu.com [91.218.175.159])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4857E100010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:58:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Fa46BTrp;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796630303;
	b=uwiwJBHVcN/IMHdqC6leSCPdFgmpVGb1sTjYvduosPoAfM3h0JqExo/XLaOt9+OaB9UOVo
	sRpe6g1sEgfcjYYu944JxM65xA5f/zNiguMnEz8iiRKeB7VPsz2i9w1vXMgAKkLaFWflI9
	CIsE1wrvgdVfBHEgMYXUeENuIYpjZCk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796630303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AMEFK0wnJtGQDbHYkrZuUDQTq6KoDL4Ahnt9mDv6Fkg=;
	b=I2s1QfeYvafYblJx5DplnljQ8L2ISKXfoOi9sWbMQf52H6CA7vliCVCukS9OWd6LFzhbrf
	8eXNoDX5U/hVDEOh5lfP8G4bRWZlZA9iu0QMlqxb2/pG/PMT5CotYmfFWh/PkgFScW963Q
	CO9P0aOZBc0yZouRmIFrM7DoJKgmSc0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Fa46BTrp;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.159 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=J9gcz4CGHYr+AEEgp+faBx2ZBFkwtmoZC4fUZJV9XLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796630301; v=1; x=1797235101;
 b=Fa46BTrpV6hpnz9E3yyNinwMLwmAxwFrsX1B6TzNmKAb6GQVeTVe9/qiBlLbD+XnUu4lGDnQ
 n+IRPzRfk8Y34g8kQf95s7EigVntBBNyz1SgIuYenb631PWkVCqltCZ0rOeC3/og/ryIl3TZsiE
 Y9swuLnJVXuNLALMowOkApDE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 63760dbb1c1338c6;
	Mon, 07 Dec 2026 07:58:21 +0000
X-Mizu-Trace-ID: 63760dbb1c1338c6
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 2/3] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-253411@kernel.org>
Date: Mon, 7 Dec 2026 15:58:02 +0800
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
Message-Id: <8C0CAB11-65CD-4D0A-A9DC-67007A60346E@linux.dev>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-3-songmuchun@bytedance.com>
 <sashiko-outbox-253411@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: 5y47nk1oapkugzow198aqa1p96e4yhm6
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4857E100010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796630303-718930
X-HE-Meta: U2FsdGVkX1/MhmJ+nRZlgKiynK89GxxbQKGbG+2s5iaDpU7TE/GPT4XVVmuOa4+rvNENp/7l2TpUziW26M1cd5XAoH9H/WoNfeteoPYc+64i09bNFYrrpUD4LND2qwDxMmKWi1BA0z5nLAqCdRVrFbQqJRPEnrKMeeegTi81ejYDsb5KVEw89dRvsZ79HNrBnAEumINfrAAy3hI0lGEhXZ15zR+gSbmnJbIxCZWSnAd2GNMedLPhDSbqBHaLNCQ/O+0Hq6CqnqTR9LNAUuXd91mrDIt1N6vqOelM6x8lzXi0JLVhXA0Ihgkxi+TaaRXDZTSOM5oCHG9BSGLUarXtE3Ac6lG9DvoQh7qTFvydi2KrNOFycNkIXfVDF4BFURbx7W5lDVbG85jsoWvhU0dJYjbO4xRc2Q7ELatl1piuvNh/LrmABWXT59CxXiKWRxf6z6WySeTadDDHDBsaIlAYIBVLYOJ33fQPQZdk2uwyTdlwFrI+9Ow65ag8w7/YWlaT5Wr/5kEaObsbYeYBLL/gR8W9lUa0KwSqm6FmoXbNhc6KctX96rV3WV9Eh739XBAtDVziSXdkOkXWG5D3FqzcBWzcYsyA1QU//lmcSDJApQrDgPQxIU0SdZdHmH3an+qWmk93PSY9P3N1jOMcnGM4GKWOrcLGx4CCCxASwMEFHEhoBK1NfzQYsAuAvDAG5/hEMu+uJIIKnPQQe8nOsjVmbGOOvbziP7MS/p7GI3h01/VnMgyzYm7JklIu9FBp6rtc5n3SMJVWv/FecasremjLYRwXczcJmSYDwmFhEHt35zWlrcQuL1PJlDP9GC7gnFAonFLedIt6eIy0mq9ze4c6Ifd9lNVmuglfG68LkNimDq6mO5F7eLBUajAnKyuylLOdETsyn6mHdx4eJj8gLe6eu3A4bJ4U5yshKYJMd632m3JIONTAGauZh7xLaBr2abeUk2ebH38gy4kzK5XuqWy
 cAgsrHTx
 r5wg/T/jX/FckN9XcAewePMeLzKpgbxdkgkqTNF2Mmiz3aZpACQVEb75MVU2xMwyJR58hux9rL8LU3j8aUCvbtf8CsaY5QUhnK2u0sB8FzEkKc75pBvvGYniKx4p3qYufIxnU4bxIqpbFFYdfD+NeM5oWbabMJU+5mag+BC/C65l7GQ2LpUqR2vB9Avl4dtyLhKJ2a/trB475LNS6xfKsxZWGCqUnmiVuUND/WTP/YFBb11A1Z7kccqsOqERh09zMscUFKXVptFcXosLxbHWun8HkQVibxhmxo43zTRmWpRY5oypXNeOkRhlnaYOLeGqbR45slOMcCCDflF4ia42ctx4xEBTnUlG6jizhsjfKYFUFherP7NapBqmQrt8RX0/34u0sbRuR/1jaEwJe3gRML/uWWJzxdDw+QeEdttbR+wJ0MVxUz3GXB1uKkFp40rTDRjtEk54CIdFHKr68zYPesaHMbIZJuUUz3u15kH6CvW5mG0r4rSIVZXaZSfV6oCeOY8AdMpRY+fWTsr7RJz3uIDZXijcTT7SohwRNUlZ2aAN8e2aH8rLGvMnYb52ogGBLd7XYzQM+SqMTBvE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 7, 2026, at 14:39, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm: PG_vmemmap_optimized aliases PG_foreign on compound tail
>  pages
> - [Low] mm: vmemmap_restore_folio() omits deferred TLB flush note in
>  kernel-doc

Sigh, it is genuinely difficult to get Sashiko to shut up.

> --
>=20
> commit f8c819f467bea29a91eb2001da26e5b122b8de1a
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/vmemmap-optimization: track optimization state in shared vmemmap =
pages
>=20
> This commit records the vmemmap optimization state in PG_owner_priv_1 =
on
> the first struct page of each shared tail vmemmap backing page, and =
adds
> folio_test_vmemmap_optimized() to query it.
>=20
>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>> index 2b8582838a4e2..0da1f1ec2e230 100644
>> --- a/include/linux/page-flags.h
>> +++ b/include/linux/page-flags.h
>> @@ -132,6 +132,9 @@ enum pageflags {
>> 	/* Some filesystems */
>> 	PG_checked =3D PG_owner_priv_1,
>>=20
>> +	/* Set on the first struct page in a shared vmemmap backing =
page. */
>> +	PG_vmemmap_optimized =3D PG_owner_priv_1,
>> +
>=20
> [Severity: High]
> Can aliasing PG_vmemmap_optimized to PG_owner_priv_1 cause xen-netback
> to misclassify vmemmap-optimized tail pages as Xen foreign pages?

Yep.

>=20
> PG_foreign also aliases PG_owner_priv_1 via PF_NO_COMPOUND, and
> PageForeign() passes enforce=3D0 so it tests the bit directly on =
compound
> tail pages.  Since vmemmap_shared_tail_page() sets it on slot 0 with
> page->private zero, those tail pages now test true for PageForeign().
>=20
> When HugeTLB or DAX memory is sent over xenvif with MSG_ZEROCOPY,
> xenvif_rx_copy_add() calls xen_page_foreign() on each fragment page.  =
At
> those tail pages it returns &page->private (domid 0, gref 0), causing
> netback to request GNTCOPY_source_gref instead of copying from =
DOMID_SELF.
>=20
> On Dom0 netback, Xen rejects gref 0 and the guest drops the packet,
> stalling the stream.  In a driver domain where Dom0 has granted gref =
0,
> Xen copies Dom0's granted page into the guest RX buffer instead.
>=20
> Rejecting compound pages in xen_page_foreign(), or avoiding an alias =
with
> a PF_NO_COMPOUND flag, would prevent this collision.

I will add a separate prerequisite patch to make xen_page_foreign()
reject compound pages.

PG_foreign is defined with PF_NO_COMPOUND, so foreign grant pages and
the compound-tail pages carrying PG_vmemmap_optimized belong to
disjoint page-type domains. The collision occurs because PageForeign()
tests the aliased bit without enforcing that constraint.

Checking PageCompound() in xen_page_foreign() enforces the existing
PG_foreign contract where the bit is interpreted. This does not affect
valid foreign grant pages, which are base pages.

>=20
> [ ... ]
>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 336b1405cd6a3..c8247a3d7bb8b 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const struct =
folio *folio, unsigned long flags)
>>  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is =
deferred,
>>  * the lock must remain held until the final TLB flush.
>>  *
>> - * Return: %0 on success, negative error code otherwise.
>> + * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) =
returning
>> + * true once the TLB flush has completed, or a negative error code =
otherwise.
>>  */
>> static int vmemmap_optimize_folio(const struct folio *folio,
>> 		struct list_head *vmemmap_pages, unsigned long flags)
>=20
> [Severity: Low]
> Should vmemmap_restore_folio() carry the symmetric note in its Return
> kernel-doc?  It also accepts VMEMMAP_DEFER_TLB_FLUSH (used by
> hugetlb_vmemmap_restore_folios()), so folio_test_vmemmap_optimized() =
is
> not guaranteed to return false until the deferred TLB flush completes.

It's not a major issue, but since I have to respin anyway, I'll include =
the
fix in next version.

Thanks.

>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261207060713.11094-1-songmuchun@bytedance=
.com?part=3D2


