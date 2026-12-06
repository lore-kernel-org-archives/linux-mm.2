Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8947B606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nJMlnknw
Received: by kanga.kvack.org (Postfix)
	id 551536B00EF; Sun,  6 Dec 2026 00:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DA556B05B1; Sun,  6 Dec 2026 00:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A23E6B05B2; Sun,  6 Dec 2026 00:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0617C6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:19:58 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7BC02A83D0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:19:58 +0000 (UTC)
X-FDA: 85512406476.27.2A00766
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	by imf19.hostedemail.com (Postfix) with ESMTP id 411C61A0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:19:56 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nJMlnknw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534396;
	b=V0bojyGJz8pPmtzeQDpyvLgSUjCRuTXDBnHuZobQyevPyCUbQtGZJsLM8faZu43hHAkjwn
	wxQPw2aOjarK5a3pIldIW15QtyiVQB+h/s1AvneSlQF2gtheFwB3h1Ny4XMsLGJJ1rt8+4
	zVu3gBYlw5p+ZysV0imDOQ0ikb3GZJA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z2n8bisgUHpbE07sJiM4cSEvDstxhCkwM0pC0+2/IzY=;
	b=gSHmEcWweKFLWWJDR89qOp0Rz1rXWD07xbk9hshOcw/BzRGxGzT2EZ0noSP4ff7g16psjp
	0stn6hT1FE2Ii8Jk02ZOpXmMeQx/Tziw5dpUwT1BENrprAwSEkFIayQSRYEmU8lTK1JRE+
	cxxZ2aYZpVIFlpm+akomp1S9bV67cao=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nJMlnknw;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf19.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.39 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1NAwP1qrqlPkx8jMlAvAm3yuu86n2mYtE69rDssvJ0o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796534391; v=1; x=1797139191;
 b=nJMlnknwg6acYa4R1hOBwby2ydS4z3d2wtALyY0nm3exarBkxRiM5x5fmAqwhgBt4rcO4fQn
 0yVo2zOR5tOt69lN+kPYb9RPnPZUnD5s6F1MhiPmkK2Gaoe/N1Rs7iCAh2DMRkfDdw+5Ym1loaF
 bFfdzdBnnA5Kml2NUnlKS/XY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 79b1d70ccccfb465;
	Sun, 06 Dec 2026 05:19:51 +0000
X-Mizu-Trace-ID: 79b1d70ccccfb465
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
Date: Sun, 6 Dec 2026 13:19:35 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>,
 linux-mm@kvack.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <689A1C20-5A59-43B2-97AD-3A66226A30F6@linux.dev>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
 <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
 <E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
 <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: idsh3i4a7esm5nxmqb6bsijdbh7e9n6x
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 411C61A0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796534396-184145
X-HE-Meta: U2FsdGVkX195LjBLiEOoZK1RNs1VMCSmp0/7B+kVoEz7jRwm+DoX045YWU9+Exd6Jli4vqmeye6AKljr2Kmpq+dspXA8m5nkR7/ELsaDmhBKtCxOLPNECOLETSilcm6g3Nj8J5m3+cu0+KplAQtOS+3CAPRNsHVclsz7maoYaOoU6+U6AguIkAHxrIId1ND9qXH/k8u160zzcv6NU2eMjJ1VxNco9MpOc2ZI2l9n0V7aZPQF5fn16bLAGmX/U0q6Hje6/BiSlPjISfrRO6DCrlH6ZseoQPG/HEebYAcIsqZYnSFc5j2RaqRAqwOVS+F7Tj3xosgu3Fe1SftZ4e8aFpS0k66ysFxlY8hA+URT3HXcuqsFmFGTqjmMiP77s4KLE55/VRyD+inLz4UW9dlTnuHzzl4TnJatG5bdWQyKg0fMH4ZnNoMXu20ZfpHhUCyDHhceWMYkVnLfKzlR7SwQ/yh02DzytHW+MvUru9He4A3yusik2qMYI+8W4H+3UO+9cMN1XhwVYexVyFTHAeFS3s1/du9uuh4HCKqeOIXtBShaIZHT74f8hsR6UjciGak3Rcg19Df/Qt9aiMGL3P5dbMVqTR8IMsWhqjdFDnsppqIbqps858jdqDTMrgvcKw0IZbLKMOM6EFnkFAvbPOGsbB5axsyIDlqhGy5HjDpCnWBgZtN2A3IavdfM+mdNVRM5wphSSw9EPOmMq6m6L8PchMtFl8TmHb8hrwKXhY5wfk8HuMb7GPkgPVAr+DorM4d1RVqbb7l7H8MhBTpd8+PeTmTf3b7X0y52H14BvmonuGaw25ThYejbubAZ3pdQ+xs60TlQNcOpIekA49lMw7gHWpBwdFgxps4sDVbMOf6ijZWuEihmhWnUqkTyyON8IitiMdieViv98HVMqXjhuvBaZ1cLaFauEqfraXvedw6h/grrzN12EKDN7G5z43PV5gIteLtg/g0FYwWOhb/J7v6
 5P2gjg2T
 RFk5UHQByTcNucDCsrZfene9qtrVKd/oxv2Kfpspz5C9tYlXoNpUso3ZIwd7eiAWU2syZWIRqqpmsmHsb3BTpbOtAYvYDTWFhITgbJDdbSJhJN+bGfuPaT1ZsefDaKw6pvEky0i4syGQl3IRLeiBgZhK0XYXImQGOS7oq7ouC4K2nvdhG7FS+0U69+MALWUIDkZ8AeMP/9X3jU1LacDtQTnAYdCRjQ6/54Skaef+1zGUHoOVQSxqAv1hT0W9v2VZhTPmb+mLquy1oT8u+/76HJw+QnpNVsWMfusEksvOzzSwnjtHsqEUf38wHae4ucdxHmbXXCNByZzg2pLONVqHevoSUoLg6oG5esNerc0uHdWdoP4Ntm/Xhfxq9mWTf4o+cmb+NWsm59tvuSHQBnEkP7OlubrX/3cwk4taNS8Z3mXvO7P3wp5t4kwCBh5C5m+JkrJuo26dFMlPORNVXO/p6GWpU3gIYYQTFdODDcpcOtTe3e8iML9uUrk7TcD9AjBjtJWHQa7JtQwtyAuuCpTlBagV4ORvi+19pv6x4VNSpC/unlEB4uf9XTabLyyvcF0DSBjC6Wpz+YICCCumCsVkjCUXIdEfFceRgfxLB2MFKMSmdkVjLQgOBAtLiGOkqEIoqc7wsHHekhgfcznVXUVG66GRf4GjV61Buc83CsDVgj9CFc+4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 6, 2026, at 11:12, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Sun, 6 Dec 2026 10:26:05 +0800 Muchun Song <muchun.song@linux.dev> =
wrote:
>=20
>>=20
>>=20
>> LGTM. But some nits bellow.
>>=20
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
>=20
> Thanks.
>=20
>>=20
>> I think these comments were generated by AI, so they're not very =
concise. I feel
>> we should rewrite them.
>>=20
>> This information is suitable for commit message, but it seems a bit =
too clunky
>> to put directly in the code.
>=20
> ok.
>=20
>>> + * Context: The caller holds mf_mutex, and either a reference on =
@folio or
>>> + * hugetlb_lock.
>>=20
>> We usually use lock-assert. We only use comments when the code can't =
express it.
>=20
> yup.
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memory-failure: don't leave a filtered HugeTLB page =
poisoned
> Date: Sat, 05 Dec 2026 14:50:00 -0800
>=20
> When hwpoison_filter() rejects an error in a HugeTLB page,
> memory_failure() returns -EOPNOTSUPP but leaves the page marked as
> poisoned.
>=20
> The filter rejects a page when a tester has used the hwpoison-inject
> module's corrupt-filter-* debugfs files to limit a memory failure test =
to
> one filesystem, one memcg or pages with certain flags, and the page is =
not
> one of those.  Nothing else registers a filter, so only such tests are
> affected.  Found by reading the code.
>=20
> Depending on where the error was, the folio stays poisoned, or a tail =
page
> still has PG_hwpoison set when the folio is later freed to the page
> allocator.  free_pages_prepare() only refuses a PG_hwpoison page at =
order
> 0, so that page goes onto the free lists.  When it is later allocated, =
a
> kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
> init_on_free) quietly discards the allocated block and retries, so the
> memory is lost.  Other kernels hand the page out with PG_hwpoison set.
>=20
> The filter paths undo hugetlb_update_hwpoison() with
> folio_clear_hugetlb_hwpoison().  That function is for a folio which is
> being freed to the page allocator: it moves PG_hwpoison to the raw =
error
> pages, and it does nothing if the folio's vmemmap is optimized or
> HPG_raw_hwp_unreliable is set.  Add hugetlb_undo_hwpoison(), which =
removes
> what hugetlb_update_hwpoison() added, and use it at both places.
>=20
> A/B testing result: the same hwpoison filter rejected injections into =
four
> distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
> into the head of both a free and a mapped folio left KPF_HWPOISON set. =
 On
> B, the head flag was clear after those injections.  Tail injections =
did
> not leave the head flag set on A, so the observed A failure concerns =
the
> head cases.
>=20
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism =
of raw error pages")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Cc: Miaohe Lin <linmiaohe@huawei.com>
> Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: David Hildenbrand <david@kernel.org>

LGTM. Thanks.


