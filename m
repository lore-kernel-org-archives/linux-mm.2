Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D3E6606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SpIqvIyB
Received: by kanga.kvack.org (Postfix)
	id 1DFB26B00EF; Fri, 11 Dec 2026 20:27:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 188C16B05B1; Fri, 11 Dec 2026 20:27:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C5D36B05B2; Fri, 11 Dec 2026 20:27:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE4F76B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:27:23 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 04A4040C29
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:27:22 +0000 (UTC)
X-FDA: 85533593166.10.1F0BE09
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	by imf06.hostedemail.com (Postfix) with ESMTP id DB857180006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:27:20 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SpIqvIyB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.133 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797038841;
	b=CkjLasbz8QWaHvn5hEgGSbl6ANypNjogEqEydGAUGeY972qvdK6XqcjpUHHcYXw9U488fr
	rATXQV7zupn8Xe3w8WKykS/QBbKBjPUDwE9QefxtTBvmNlMyL94bpn/2m/bECAaEB6GdWS
	vYAiWh+EKUcb/Kw0N/WU31QYrtIH/X0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797038841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=210b8lwIhjm5o/sZqUcuOGHXLlUZafwzwh18aNFMFEs=;
	b=lBzNrCb8z0asgy4iXGmtfdbdYaOyhlmgCG9eUmMaGXwf40v1ZufGA8va3AIKT+ivG+VTPm
	oCb0RTKr67a8RDdCL5jwbkNaIDzn1LXyWB4W6QeekOHtem7lyc4CizUaExCaia+zkz57mP
	k7CpTLf+LPNPAMPIjtMoaLyLovtM/OY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SpIqvIyB;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.133 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=usxL5kn6ChBJ+I4grOVMZYUQXVPOx3RMwWQSAZ/sJgg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797038837; v=1; x=1797643637;
 b=SpIqvIyB++IavuWR9TnzCJw+KF6y0CuuJ6Wau6JIE8htIY4wXc+4C1ogKg3BOzNEhUiPakN8
 o8IwY562Wi4QJXH3K8HW5UwNNQ7S4TmBQvHLhXt1iMdxwNJqu168P1lfPF0J76TLIHtyyhx0FfU
 yDOBB9VFW4e3yFaOxKgOJ5aI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ec185f5ea7ac4b5c;
	Sat, 12 Dec 2026 01:27:17 +0000
X-Mizu-Trace-ID: ec185f5ea7ac4b5c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/7] mm: Centralize vmemmap optimization code
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261211144116.13a516f87b026440fd0c08a0@linux-foundation.org>
Date: Sat, 12 Dec 2026 09:26:59 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <418F528A-91FD-45C8-B84C-3270F5766E8C@linux.dev>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
 <20261211144116.13a516f87b026440fd0c08a0@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: rsihcidstinh1fqrkrynzyossfzqtwy4
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DB857180006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797038840-237611
X-HE-Meta: U2FsdGVkX1/IQRCE8iaUOpDljgTNePgI4eM9ILaKNm8CG70Uvjz3hyLXhGDX7QwZkLWLdFD9FxOuH6ofiIYy6qDRjVKpb46RqRXh11dvNSB3ylkA9pYkNHRk5DmZXIZz4KaeThRa5drdkoLLmoLxMBDIrl49ft+GXxT6CWbCfGK/YyzRMQDbPWDJiXidFyqLlUzxWb1WdnDwTueZKgwiLJ0beU71JSMH64c+VZM5ysilA4rOuRZRBd2L4M5QCJWDfo3EcLgcRQNfx8Z9+LicEAC9ddye72wdU0vI9djQEymUD4bsgyM/F8kQXPXSK3zdUq3449cHXYOztSUtDM8d9OUVVb3jynBnO00/708g1LBQI62sMhzGe8bMRUKhAe8sVq/vQWkQ9R0dCMHJ6qgjkjaGPXJOb+znajz/gRe4Kq9GiwgzSiB3+naQgXh4t01x9IjFIgLX81g1mJRecWd9pZmy8cloWrIMKRYxfkmFK97EBVG6krHtZEL5fKLlXQQX+kM5f9WQ9R7TNtw8hkuMINowvKQO/3H9B+gUjmuoqtacHVhB8QXIlX0mpUXZCG3zLI7q2d+nyHFdj7R2osFVZmzKRwWzrHZdPMJCgk0tffk1exXkWRPP4tFm3/o0X4jJGKs3JVQ70Tk1ZoFMRHylIEh/2AXVUIxFw9L6ioI9Hta5ZguCodm9+3zobQh9Sit4O7CSWsygk5Jt8Sh/W/hyqoj42GW/Zm+LR0wuvxWdYmHiw9NdxXfiYktXLH3K0pIGOkmOfSi7LZrh3CgksCvfWy3zEal06hxcHjcqrEd0mdyHf8Mitt11d974RDxVzWMfTEOYHx1KeXgPOADrGvIMahCERPtOWDZmE+aFVq0aTAUIRytTiHoo/BFWsSGORu93S6kpJ5c01QDp7WWaEmvq7NEfwiztm1i0cyNh7QEwKHtoGggXK6jMDqd91xF/s5jU36Ac2OcMMViva0E7RUT
 NmJD/PsW
 0R/HW33SoINLxOh6BeIwH06vAkMPq73fC5qYsTNElfGLsU+ITPOOt881o3mOi5iHAKjE/GAZh+wFznAE9nbjxkJeTugDeknKfEIvWY2aT3jEdU4Vhe52X018r7LgNZqCCnd2zxdmpBMZMYp+Jf0Vqc69Pa4yubzrU/Ch86X4/xaZGfJ25154aQ1vGRdSeUsShK1AjwObjRkG5GiNSSQF34uNavfg/AU9kzXSHGX6D6fx+GcfE9UbnKPHJ1Zxf7h6sMAkIBsAej5k5zJ2YTZsQ9//TavJQc190Z8tHlXTw9bql17BCfVRUOzyj29Fl4vvw2wJrC0uFr2fs8cgY9HFoE5m5Cq+LTUgLotFSyQ14nf57NWlarPG7mBUap5A8Doh72Xn1+Ty9MnwH/Lk9qMDvPuzrYit6Dp8K3/KzHRJPz0AAcpwJstjK87ki2WnMEaFazdKMumZIOze0Z5FzHQjUtx28vPzGS6D0tyDDdQe0IyrDknyINrL7vFqaQ+3YQnW6kPFeyv6FBibB7MxGUj+X2JN/VKTjqWpD6SKwxx3wNHI3WFWPwXWz3iuR2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 12, 2026, at 06:41, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Fri, 11 Dec 2026 17:43:13 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>=20
>> Vmemmap optimization code is currently split between =
hugetlb_vmemmap.c
>> and sparse-vmemmap.c. The remapping, shared-tail allocation and =
optimized
>> PTE population mechanisms belong to the common vmemmap optimization =
layer
>> rather than to HugeTLB policy or sparse vmemmap population.
>>=20
>> Centralize these mechanics in a new mm/vmemmap-optimization.c. The =
first
>> three patches prepare the move by making comments and helper names =
generic.
>> The next three move the common HugeTLB and sparse-vmemmap =
implementations,
>> then localize the shared-tail helper. The final patch records the =
reviewers
>> who have agreed to help maintain the vmemmap optimization code.
>>=20
>> No functional change is intended.
>=20
> I had Claude check the "no functional change" (it's getting very late
> in -rc!).  It claimed to find one thing:
>=20
> : The vmemmap_remap guard is now controlled by
> : CONFIG_VMEMMAP_OPTIMIZATION rather than
> : CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP.

Actually, I realized that before sending this series. What I was =
thinking is
that HVO is becoming a general-purpose feature. For example, the =
architectures
currently supported include x86, RISC-V, and LoongArch, and support for =
ARM64
and S390 is also on the way. So it might be acceptable? If not, I can =
respin
to fix the issue. What do you think?

Thanks.

> :
> : So on kernels which support DAX vmemmap optimization but not HVO, =
the
> : two guard(vmemmap_remap)() sites in mm/memory-failure.c will now
> : actually take the rwsem.
>=20


