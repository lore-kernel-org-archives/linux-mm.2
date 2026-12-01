Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01B3A606A339
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FiVjrL+f
Received: by kanga.kvack.org (Postfix)
	id DC35B6B05C1; Tue,  1 Dec 2026 01:29:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D73276B05C2; Tue,  1 Dec 2026 01:29:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C899F6B05C3; Tue,  1 Dec 2026 01:29:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ABFD66B05C1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:29:18 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 41102C0DAB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:29:18 +0000 (UTC)
X-FDA: 85494437196.01.349C9DE
Received: from mta1.migadu.com (out-120.mta1.migadu.com [95.215.58.120])
	by imf10.hostedemail.com (Postfix) with ESMTP id DDF45C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:29:13 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FiVjrL+f;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.120 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106555;
	b=laRn/64xQ5YKmuP53bh0MvttWOxMIo/se6R1nnjGSl/hQHmrdROCsa25ElPal08wP5PUMj
	sJkzVCEPRhi7i/sYxg2TWRj8sVHGaa0pYoX0w9lfEEhdmmWBjbhqFhC9VO5/hoqlJgEzhH
	kuOUeSo6D32eQUqdv9c1ey0/KsYwJ3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wwdDcXW3muxUvwtBHgJN6oT/HdhOqU2NzP8qPvJwksw=;
	b=QID1jBoq17g55KVgDAB9p4UhGv45s5kcKkKZjYPH7OlEa79/kUup8tNbZqzyox2f8cExHg
	rJi5npbQf4IzwLmH0/5dwdqCvmM+zpn53C2hyw4eAzp8yKzWjV014T/OgvxkPD8JRrx6iz
	Ize9Y8NgIpN+hGD9vwTS++CE2QaQSDU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=FiVjrL+f;
	spf=pass (imf10.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.120 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TRydBzDW8p+1MKqhbGCg30KLBEbe0NA28kWQAeby2kI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106546; v=1; x=1796711346;
 b=FiVjrL+f9q+uY2g4QFAyZ6F5CqbSXZHTVhw50WrmnJFByjxs5NPV7VI4RpxlLiW9c4oIEjeY
 /GAUT8sbBesaZFdlf9UNt7UGuhGJJ6qrX1rf1l2O7k5gWug5tu3GDyWIULS6TpkJJrFJ9pe2tyo
 n/mcNSkmuxsOs17TXEPTpvE4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4dd9fff2776821d3;
	Tue, 01 Dec 2026 06:29:06 +0000
X-Mizu-Trace-ID: 4dd9fff2776821d3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 5/6] mm/hugetlb_vmemmap: drop obsolete restore refcount
 warning
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261201045725.32602-1-lance.yang@linux.dev>
Date: Tue, 1 Dec 2026 14:28:49 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 songmuchun@bytedance.com,
 osalvador@suse.de,
 rppt@kernel.org,
 david@kernel.org,
 akpm@linux-foundation.org,
 qi.zheng@linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <3BCCFDF3-1DDC-498C-8A89-68FD035F69BE@linux.dev>
References: <20261124110530.3004071-6-songmuchun@bytedance.com>
 <20261201045725.32602-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DDF45C0007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tapqzt7jrjg19ynfydurmpczbojmkwro
X-HE-Tag: 1796106553-887532
X-HE-Meta: U2FsdGVkX1+ukKMuEIepBmPMY9WIuPzmd8X7TNXDwamKuigh3E+RpY/0OSnaGPyRgji+nnOq42CP3IdFIUuSr13MpkZPeXnzEhndh/IE7UQC4zzg1QPHhBOKEvRFOGc+NJAynxKHjOn56l6CMHsykBt4Qkubdc2+hMjSgZYOLfg2Km9fiVoIkwLQTtTeTSMU8YjTd4u055x/XpQPOlcewjPb171VINHTBEdVqe23JHbBniePEIObzahT6VSa65aKyyGHbM3cUXZwUTD9f2iNRbi7yhTlxGGanXSkG6eh7QjLMXFIqEyOqJ+krpE4e8hmddQdmQUHYrx6ucVEqu6F/13Mryo64ZFSlNYluVZ49Awzf5btPoW3HUsSQ6+GXQoojnk1aiUoM6ghnPd7AuGuvNii4Qzy4howceEGwmKv3M9ypE1fj2BCy8TKN0zv0zNIPdEdJ9rfNQo/Wvxgaaj+62KMf2wraCf+4NE1u64wynPODZa83xX37JP/do5hglomFj86TlcJxmLrBYK/yQkDHeXgo0ri7KZMI/hzXjvRligRTECl4kea4fcHySu9KURFUK7gy7twmAW2U1O9HkK3OprcDdcpxX751CbUbD+0MTjYqbKlTa8SY87aeO7jzyD80FcZuEVKnnFoN2/yzx0I8IDYzoLQoGliU1S/ID8zutHYN9QwNI7EU0JPG9OkNutOtHAMu61xXxdnh13a3hA5A1rJMbp3kD5DVTxooO2jdgzk/y2GeUOtdIoTegLipcjQYkTJ9ri4gb5DRQBu8v5OdUSvSxhou723eWNixzD+IfFORLkSMDWjy2+5P2436mGB3iHllW5DjInMn+f+Vu0Dze5gpla2PD2oRwe5d0YkrboGX+8rAe7B6DQlSRwZRqT6QOSwVcM2N9BuY0+kLjfVC9ZPUJLWSD3jA32JnAGAbjGvBnH4G2SO7eQoyJHKHYXXwr1G2SRQb7WYO/uPpdg
 V0SrH1lV
 xceuH0IEja1dgdPQVWI7VaFO8j9RxvMTUPvYOGT/g/6uepySaSg6mIx/f0b53qoV7+zwD8Olx4ENdoI2xqCLMczvoX8+DHaJv+CCCGzllIPOJkUm737D0lbN+NymAqzk1EaQmI96ShUcfl/C8kaXQ3GUwRBOJ0OU2nBHYspGncDoz/H3UduvJ/JRMZliapR8wlZHa0H8VPwC9Xnbhhu0U26MyNCh9g4Ajjr8NXiUoXUtINRL8j0VVKqABp2wfqnlKtpYBxZY8nbVttIa0/0qaO5Xz3wbbbI/Khom8M29MoyFqFt3l6ncXUEgC29F/OF7aNTyIuaavtlsW2Don+Folj1yuk2xRnx1FQn5OImh5jXWj8tkwuWuTsGlzVIxgv6xttVZ82bQZ2BJI15quaBdf7v8iEJHJmM9mQGcsHqzB+tHX+CCs7KvRbi+eEwT/RGThmcS+UBkO3p2K5jz/iSxGD3cCrmJrkP8af2Uvdj3Zikjx/4U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 1, 2026, at 12:57, Lance Yang <lance.yang@linux.dev> wrote:
>=20
>=20
> On Tue, Nov 24, 2026 at 07:05:29PM +0800, Muchun Song wrote:
>> Commit bd225530a4c7 ("mm/hugetlb_vmemmap: fix race with speculative
>> PFN walkers") added this warning alongside RCU protection that
>> serialized page_ref_add_unless() against HVO remapping. The zero head
>> refcount was part of that protocol while the vmemmap was folded or
>> unfolded.
>>=20
>> That RCU protection was later removed by commit 32c440d67e6c ("mm:
>> drop fake head checks") and commit 01b1d0ffb6f7 ("hugetlb: remove
>> VMEMMAP_SYNCHRONIZE_RCU"). Commit 0120a603afad
>> ("mm/hugetlb_vmemmap: map the shared tail page writable") now handles
>> the original race by allowing a late cmpxchg to fail safely against
>> the zero refcount on the shared tail page.
>>=20
>> The head folio refcount no longer participates in this protection.
>> Drop the stale warning from the restore path.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> mm/hugetlb_vmemmap.c | 1 -
>> 1 file changed, 1 deletion(-)
>>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 7ede6b6fb4eb..d52e9d16d102 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>> @@ -408,7 +408,6 @@ static int __hugetlb_vmemmap_restore_folio(struct =
folio *folio, unsigned long fl
>> 	int ret;
>>=20
>> 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
>> -	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
>=20
> Might be worth noting why the matching warning in =
vmemmap_optimize_folio()
> stays.
>=20
> vmemmap_restore_folio() skips the first vmemmap page (containing the
> headstruct page), while vmemmap_optimize_folio() still copies and =
remaps
> it :D

You're paying very close attention. We operate on the assumption that
if a concurrent thread needs to perform any write operations on this
struct page, it must first get its reference. By keeping the reference
count at zero, concurrent threads will fail to do so, thereby blocking
any further writes and ensuring that the copy operation here is safe.

I think some people might not realize this, so it really deserves a =
brief
comment.

>=20
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.


