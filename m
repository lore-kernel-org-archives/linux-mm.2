Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8688B606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 09:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LwzNPwPB
Received: by kanga.kvack.org (Postfix)
	id 59BC96B00EF; Sat,  5 Dec 2026 04:04:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 573926B05B3; Sat,  5 Dec 2026 04:04:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43CB76B05B6; Sat,  5 Dec 2026 04:04:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1A0A96B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:04:30 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 81161120179
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:04:29 +0000 (UTC)
X-FDA: 85509343458.15.72581B6
Received: from mta1.migadu.com (out-184.mta1.migadu.com [95.215.58.184])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5C3E1160014
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 09:04:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LwzNPwPB;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796461467;
	b=aZVEXkVxNUICaxneu84ftH6kAWfNTuLwzGKICSDdK0MMZooIfGxNSFh6vZC7+f2Fk2QzmN
	jJ7H8V3pahymbF2HMltav7Wr9W3aQ9LhW8nhoBseR1iaRiyL5welrytAPoZPe9wuaILEAF
	jXasF0Ekw5SQoQFQsI+q5snbRp4Qk24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796461467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mPu4b6AxSSJ22ryXY0fQq++68mASZpbsA4iy7ZWUGzA=;
	b=fFi6aJcFfg+xj+OV/C8pYmOqq0/9OidDoueLbvG8JAVDOnj89+mMsbdlVtpX4KaFYeZ8hu
	p/6JsSjmyXVo1CPHYk0nbEmRwU7FrUs5zn2g+UUORKEc2WYQMPR/n9pLaco2Ke+z9/OurC
	4MIsSSKPoaRsjE6wi7Cej8RNhmDJZc8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LwzNPwPB;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=ptrTWwugKV8edcvjkMy7AR9Z/rN9a6emZ36ADLO0MVs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796461465; v=1; x=1797066265;
 b=LwzNPwPBtfpH8zj/j1yOQOV57TQSM1DW4HDUljWeQ67iLGwsqqIp9L0y8kjJe+9pSqaUeNCQ
 Lt/2vLVapl5JQbNBU4t5RWs0lS3j27p8cnbj9Uq9trTL2X0p2tmA/l0BNvBKDYqk3CyGjycS60V
 kfRRDOtDQF2fg69yRD1Tk20k=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b92a49507e0e2cb9;
	Sat, 05 Dec 2026 09:04:25 +0000
X-Mizu-Trace-ID: b92a49507e0e2cb9
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] mm/hugetlb_vmemmap: fix HWPoison race during vmemmap
 restore
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-250917@kernel.org>
Date: Sat, 5 Dec 2026 17:04:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2A2A1CDF-952F-4129-8F99-83534E172D35@linux.dev>
References: <20261205013246.18791-1-songmuchun@bytedance.com>
 <sashiko-outbox-250917@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5C3E1160014
X-Stat-Signature: twprywigm5xkcjqbichqmsgs6jnkgwww
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796461467-624173
X-HE-Meta: U2FsdGVkX1+wi57OJWLqwzmzAkP3xFF+15PJAJL1/xLYwK6wo78A+rElJukWUT3PU5xZCqphlOM1knXg5qQfpZfcylM8Cw1opiT1YytAv3ZlmYyEEA89V6nbZ3xTKs24sqvJppX0w17F2bCbAh0Uo8KBGX17ftmtSTzdgZzDfGseUBdXyrOqfCze3jfkSZyiy2Lxj4T8iby+4dUvMVAPHIRquN7yNryZlFrWaIVY+3OcYLjUDEFpj75UrNNGiudshqq5I5JBGM7UKHHXy+EE8hHctqnLlR47D561lj9JFSO0MAyYhg5N8+7fkMjXgp1xCoA7QqykweKKC+h+1HLalpL4fmvrfo1jkSahn0GoS3JuFkjpakKzgHQMaCshVtRNYgk5IUW5gvBMmx8+AsSaY8L3GRAIowJ2OlXP3rGrHtVBSo12DFKTX90U3JhL8j7DrVnNrmxGawUR+Q3Kh5bmbFyf7RfdlK9KZKbUZKfpFPfICxfw+RUCZD+/AUcf1smz0YNjNYKCPvDfcgPO29DYwdWQpeof41fLDwswXsHmY8VrgfT5CBWy4xBPiTXVkgmxCWvm+oZyvp7guu7ATBQr/EIeu8mM/PjEDSQB+H4waiw/d9rpsHaOXp/u1lIlrhBByJUrBNl57dpTGbfY0Yab7GZeaJwInkOEVjLjO3Sdkl5OEhrGgVGRGezi/HHE3zfC0DHv3s8j3Z3VQPLcZ/VvRtUn3sxWOJB+y03H43mjHxR8y+gzmG7DiByxs5Nw+ZwZKaTzbMygxN1yvtIYwOuTuF+Zq39L+wVvQ6Kj/CkSv115ccJg0jDEP0oCat/bjcLHrz7CDVwi6ygG3xfNkE9tWfC+yc0fuOtrjC4ptTaWH8z4npCPaB0sxZCXcM2+L3sBcBN7wSDiyb4Puf5zFz5BW4OWBVlbKSF+n3jrLtFGyXv2PVgGMNfedVuM+H/gf3lriRxfuIH5KNe8ccznP91
 TOvaogvb
 /MXN/P/iqN8CPq5MjrTP6BSwZwsh9pXLm7+w6MtjOS4zaheCwCnJ62AEaJdujtgD6vEq5ghUOye6HJe5z17ORdVr5cimBXv1q7NG6SBipfxXFFWuZzyYQu2QtBgKLXDkDbMsA439p25/R2DMG/vOlqw8gGi1A3USLYJzjKZGLCHlKe2YykrsXvyruxFNuw1FzN63CHeqTBLL7TF5/5QUTv84X8JN0bWkG5JtRsIXTROKVZFn8lFqQcKUm5kXMO8NFtSzRG8iuWKPLZ6R59J6e1XTq00qAH/sa3TXL2r3ZvxK5DIJeccw7luvCsoeDahS/Hfo2LOo07Cs/EiZyOHGldnXDmWLCkyAXlhXZThu68xCDPsZixs2wderSaQNPOzYR4nNSFmllRiXkcqntyFMdScKwiSbcgYMuaBHNoVGl3dTqJagorb2cz3KBFrm/5/ihtZxaTPe3Cz8uuSVHspKiWb8pWEdol1005Mr4GgOmw7D2oPpVmO9eHiHOKd2JvESgXEO/U2SCdOVotF7u7ieDDbNrP3xzS71Rpnz1LCiok8hCyNhed4bGyQ1uGeyeW2L8x4wSbXwS5Kjnb4kSglUJ6zzbARfM+k8gJWJMgQQRRkBFsIxeB36K0KW0ud+YCvyymXwgpvc95Ck2qEFlZjqKCHxz9FS7JrOz8HOLYmcLJ75WGUxvXaAXmgVRye/qQ/hZTGwe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 5, 2026, at 09:56, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/hugetlb_vmemmap: vmemmap_remap_rwsem held across restore
>  allocs
> - [Low] mm/hugetlb_vmemmap: commit message reverses race ordering vs.
>  code and diagram
> --
>=20
> commit 8481ae594b618f95f12ceb1cd57476e303d9ea76
> Author: Muchun Song <muchun.song@linux.dev>
>=20
> mm/hugetlb_vmemmap: fix HWPoison race during vmemmap restore
>=20
> This commit moves vmemmap_remap_rwsem read locking from
> vmemmap_restore_folio() into hugetlb_vmemmap_restore_folio() and
> hugetlb_vmemmap_restore_folios() so it stays held through the final =
TLB
> flush, and takes vmemmap_remap_rwsem for write around
> folio_clear_hugetlb_hwpoison() in try_memory_failure_hugetlb().
>=20
>> A free folio can be selected for the batch before memory failure =
marks it
>> HWPoison.  If hwpoison_filter() later rejects the event after restore =
has
>> cleared HPG_vmemmap_optimized but before the final TLB flush, the =
cleanup
>> path can write a raw tail page through a stale shared mapping:
>=20
> [Severity: Low]
> Does this sentence reverse the race ordering relative to the code and =
the
> diagram below it?
>=20
> Once remove_pool_hugetlb_folio() selects a free folio for a restore =
batch,
> remove_hugetlb_folio() clears HPG_freed under hugetlb_lock.  A =
subsequent
> get_huge_page_for_hwpoison() then sees both HPG_freed and =
HPG_migratable
> clear, returns MF_HUGETLB_RETRY, and never reaches hwpoison_filter().
>=20
> To hit the race, memory failure must run first while HPG_freed is =
still set
> and mark the folio HWPoison, before the folio is selected for the =
restore
> batch.
>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 336b1405cd6a3..18b9ad149347b 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>=20
> [ ... ]
>=20
>> @@ -391,13 +394,14 @@ static int vmemmap_restore_folio(const struct =
folio *folio, unsigned long flags)
>> 	int ret, nid =3D folio_nid(folio);
>> 	LIST_HEAD(vmemmap_pages);
>>=20
>> +	rwsem_assert_held(&vmemmap_remap_rwsem);
>> +
>> 	start +=3D VMEMMAP_OPTIMIZATION_SIZE;
>> 	ret =3D alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / =
PAGE_SIZE,
>> 				      nid, GFP_KERNEL);
>> 	if (ret)
>> 		return ret;
>>=20
>> -	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
>> }
>>=20
>> @@ -435,6 +439,7 @@ static int __hugetlb_vmemmap_restore_folio(struct =
folio *folio, unsigned long fl
>>  */
>> int hugetlb_vmemmap_restore_folio(struct folio *folio)
>> {
>> +	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	return __hugetlb_vmemmap_restore_folio(folio, 0);
>> }
>>=20
>> @@ -458,6 +463,10 @@ long hugetlb_vmemmap_restore_folios(struct =
list_head *folio_list,
>> 	long ret =3D 0;
>> 	unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
>>=20
>> +	if (list_empty(folio_list))
>> +		return 0;
>> +
>> +	guard(rwsem_read)(&vmemmap_remap_rwsem);
>> 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
>> 		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
>> 			ret =3D __hugetlb_vmemmap_restore_folio(folio, =
flags);
>=20
> [Severity: Medium]
> Can holding vmemmap_remap_rwsem across alloc_vmemmap_page_list() stall
> concurrent writers and block freed HVO hugepages from returning to the =
buddy
> allocator under memory pressure?


Although I don't think there are any major problems with the current =
approach,
it seems that the approach holding vmemmap_remap_rwsem is also not very =
ideal.
Therefore, I will propose a completely new approach to solve this =
problem. So
everyone can ignore this version for now and wait for the V3 version.

Thanks.

>=20
> Previously vmemmap_restore_folio() allocated vmemmap pages before =
taking the
> rwsem.  Hoisting the lock into hugetlb_vmemmap_restore_folios() holds =
the
> global rwsem across an entire batch of GFP_KERNEL | =
__GFP_RETRY_MAYFAIL
> allocations (up to 4,095 pages per 1GB folio), which can stall in =
reclaim.
>=20
> If hugetlb_vmemmap_optimize_folios() (e.g. from set_max_huge_pages()) =
queues
> on down_write(&vmemmap_remap_rwsem) during that stall, rwsem fairness =
blocks
> subsequent readers including free_hpage_workfn(), preventing freed HVO
> hugepages from returning to the buddy allocator to relieve that =
pressure.
>=20
> Also, single-folio hugetlb_vmemmap_restore_folio() passes flags =3D=3D =
0 and
> flushes the TLB synchronously before =
folio_clear_hugetlb_vmemmap_optimized(),
> so it does not need the rwsem across alloc_vmemmap_page_list().
>=20
> Deferring folio_clear_hugetlb_vmemmap_optimized() until after =
flush_tlb_all()
> in hugetlb_vmemmap_restore_folios(), or pre-allocating vmemmap pages =
outside
> vmemmap_remap_rwsem, would avoid holding the rwsem across reclaiming
> allocations.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261205013246.18791-1-songmuchun@bytedance=
.com?part=3D1


