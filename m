Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 903CD606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AFWHKYE4
Received: by kanga.kvack.org (Postfix)
	id A46956B05B2; Tue,  1 Dec 2026 01:14:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CFD26B05B3; Tue,  1 Dec 2026 01:14:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8981C6B05B4; Tue,  1 Dec 2026 01:14:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 582176B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:14:36 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A5C1380D46
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:14:35 +0000 (UTC)
X-FDA: 85494400110.12.1FCBBF8
Received: from mta1.migadu.com (out-188.mta1.migadu.com [95.215.58.188])
	by imf22.hostedemail.com (Postfix) with ESMTP id 83DBFC0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:14:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AFWHKYE4;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.188 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796105674;
	b=r3EVPBFpDOEZp5FricXz/DnpQ8ILO0JdiEmSQa4c3vdF+o9t/Sz7NAgocU9gRZV93L8Flo
	o3lJHHTGCEZYscCJxsA5ps5kqVEOESwPDkGk2xBHPqJB5EOC1GH5z04x7FYDfL0r2RxKPJ
	dOnkoLAh3VdyPei+i6oELdDUidaAgXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796105674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F2ckE5ql7+cPiZa20G6JRtT2CIBIOC/h9ICIofxHZHI=;
	b=yTYpIos7SC3WBt/73tiuazNabfcomqTiHCoMtdThNgD9P1QOMX0rWBtZVOxDE418YCfI1O
	Kv7AmqCNf2fKKOupjOw/Qzj/3oteUJXh/AD9Xi/i7UDHfm+Rmq1o64MVG/OBpRovfqrbZk
	Hl1i010zh13TjH3se+l9ZxIovL1IjWQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AFWHKYE4;
	spf=pass (imf22.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.188 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=uu784QRQ3wvbPWbqd3emPBh4/O5sHGH9N0gUW7VN1CM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796105670; v=1; x=1796710470;
 b=AFWHKYE4BUh4AX0qvqjc144xxybjmfy02Cu+PskdMC5GEjL+a5zXZ0l0WUA31Yy6WXjN88RJ
 Lft5aXYpEKSJSswxm3sqoytZ0wKKjzg9RCqozW42Pamxcc/0U9HQie9hJwWxZQjpSkOTR9qZ5n4
 maiKdgUf5XEhbytcn+ZDWGHc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 786dd0b487872962;
	Tue, 01 Dec 2026 06:14:30 +0000
X-Mizu-Trace-ID: 786dd0b487872962
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 4/6] mm/hugetlb_vmemmap: open-code free_vmemmap_page()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261201043508.24503-1-lance.yang@linux.dev>
Date: Tue, 1 Dec 2026 14:14:19 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 songmuchun@bytedance.com,
 osalvador@suse.de,
 rppt@kernel.org,
 david@kernel.org,
 akpm@linux-foundation.org,
 qi.zheng@linux.dev,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FBFB20BF-3687-4883-AC6A-29F7DF1B504E@linux.dev>
References: <20261124110530.3004071-5-songmuchun@bytedance.com>
 <20261201043508.24503-1-lance.yang@linux.dev>
To: Lance Yang <lance.yang@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 83DBFC0009
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 58qnio6eu3rw94mwt6eknh3mq7iponnh
X-HE-Tag: 1796105673-774319
X-HE-Meta: U2FsdGVkX1/ujP1yTuaA0o4ZxVkOoWYrtjXD2H1dDuSFI6YYR4cQPlDGa4hRmdGK95KhFDYIsreuCE1EUbb+aVTaj6d1neC7Ax64JgZYyPmxTZJhc3jgWDk+ssP7AL/HWLD36avWGTjYdTw2J5ynVovsKs5NMI3YgLKK0M+SRzFZLCtmu3RMNDUSLkt+VLyqKPM0iX2x7wWxbu2KuPL9p1oUrcdt/R2WBVmAo0J6hl8dCkflsU5fWOl7HLDXpL4FFXHEZ7/jcaKkbC6pHbhTS26O9tN+2HRiUX3xgvjsqN6NiCkZd0kuvXUL+Ux6hrTXb1Cxkur7lMOj3GE3ywMBUtviLrwg1lYq50nOpdh6PVIVFtUxfAoN2QNsYFdMs5u/l+Uf8i1eak9i4hLR4D268A6DgilZjbtTYxN4wBmE+JtrZTdWtQpWDlcss+PD8OaIweKrO83fIKUvciXn4UCbxoty511qavdvd1YTLK7Bjx4PeF3OY40mnLKMzPSbnC0pKxa285J6/N15g2jtYmdDeoA+5c1DC3S1QCPps0LWM0MPcilZ1JVpPvMTI8OA0x6Xw4e8xviI1UC2etqR8wZJlbs9/+qyEG/100pcAL7AL3GKGGIhGEXw4BGzJOYHn57ofUgU3C0j2oGbFAq3z++dqZ1BdDDNsST1Sslpq9tNaWcdnN2Wx2jZJJR2VWEMmb1hViNWqplCIGnxQucWegaih7A2xAGQqvLTskvnkUUibBzVxwocfe3ZlNxXp1iWluGa+NEPwWnjlzjWjByze66uFUVJsfak40FzSNAhF3ZsEnE0V/TnfjNiLiMoHiiazeKcnf2lC+JuSYmdGsYehO6lJENycqxLMnqIlZS6ZpJcthR7GmZgFnGVV9Sv4fXNhpJIpE+MbUamVaEHh5cgxUYFbXoD07OzjEb9wlRvMZO7zlGz8yCVoi8s4xVNqrmrhZhiDhdjMX52GQ+eOnh70Ue
 ftqD0zSW
 zYtzgneixOBBsfAG2kf3obuKzsgfdaqRRc25v6xKrhwbLh+pSq/fbl4M5bXa6w3fN2AJnyptedr9U0d2miV2b7/deUfdV/wayL4MgAEgD66Ayug1y39V6KpJZ3YI5hEkxn4CpCOlQCUPg4aR03GsufcheGx238UWT+xJ6RIku8Jrze66ucmqse4Qc/t/t7KAJlJq/8OJ3HPK+LSeECa2NVpFS79VcudMkxlgrZlTQrfc4xv6HUUketWYiJBWbvL+VDizdccPkHfRQSSD0R1siwIAq/j4IGqQVa4LQKSmyaG8EJMdgoYA7PihwzTiwrx1RfvECRFGikeij7tJ/YyIg0aA2mytWNzqmIJDT+Xll90PC4Oxduk+sNYaSTS8l8OcDIufQCrdCsnFO5cZieZC8sLGBRp/xOzH+T3rmR9LKX8q5qmTc3zm7smOApTrC98kJ655eKCWrM5T/dr2yDNJQJtbdkE92EDAphm2B2I2zD7+U8q3vG0NEXhd9ZNjf3No3ptpyrP7b3eEj2DRVcIu6mGpPRaUhGKj7WLUQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 1, 2026, at 12:35, Lance Yang <lance.yang@linux.dev> wrote:
>=20
>=20
> On Tue, Nov 24, 2026 at 07:05:28PM +0800, Muchun Song wrote:
>> free_vmemmap_page() has a single caller. Open-code it in
>> free_vmemmap_page_list() and remove the helper.
>>=20
>> No functional change.
>>=20
>> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>> ---
>> mm/hugetlb_vmemmap.c | 29 +++++++++--------------------
>> 1 file changed, 9 insertions(+), 20 deletions(-)
>>=20
>> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
>> index 4ed2db189f59..7ede6b6fb4eb 100644
>> --- a/mm/hugetlb_vmemmap.c
>> +++ b/mm/hugetlb_vmemmap.c
>> @@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned long =
start, unsigned long end,
>> 	return 0;
>> }
>>=20
>> -/*
>> - * Free a vmemmap page. A vmemmap page can be allocated from the =
memblock
>> - * allocator or buddy allocator. If the PG_reserved flag is set, it =
means
>> - * that it allocated from the memblock allocator, just free it via =
the
>> - * free_reserved_page(). Otherwise, use __free_page().
>> - */
>> -static inline void free_vmemmap_page(struct page *page)
>> -{
>> - 	if (PageReserved(page)) {
>> - 		memmap_boot_pages_add(-1);
>> - 		free_reserved_page(page);
>> - 	} else {
>> - 		memmap_pages_add(-1);
>> - 		__free_page(page);
>> - 	}
>> -}
>> -
>> -/* Free a list of the vmemmap pages */
>> static void free_vmemmap_page_list(struct list_head *list)
>> {
>> 	struct page *page, *next;
>>=20
>> - 	list_for_each_entry_safe(page, next, list, lru)
>> - 		free_vmemmap_page(page);
>> + 	list_for_each_entry_safe(page, next, list, lru) {
>> + 		if (PageReserved(page)) {
>> + 			memmap_boot_pages_add(-1);
>> + 			free_reserved_page(page);
>=20
> Might be worth keeping a short comment explaining that the reserved
> vmemmap pages here came from muemblock. That's why we free them with
> free_reserved_page() ;)

I dropped the comment since it mostly restates what the code is already
doing. Given that a reserved vmemmap page implicitly comes from a =
memblock
allocation, the intent seemed clear enough from the code itself=E2=80=94ha=
ppy
to keep a brief note if you think it's still helpful for clarity, =
though.

>=20
>> + 		} else {
>> + 			memmap_pages_add(-1);
>> + 			__free_page(page);
>> + 		}
>> + 	}
>> }
>>=20
>> static int alloc_vmemmap_page_list(struct list_head *head,
>> --=20
>=20
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.



