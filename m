Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2815A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VEI5hVNF
Received: by kanga.kvack.org (Postfix)
	id 0EB7B6B05CD; Tue,  1 Dec 2026 22:00:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 074F86B0632; Tue,  1 Dec 2026 22:00:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA5696B0633; Tue,  1 Dec 2026 22:00:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B94CD6B0631
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:00:56 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D30E5A672A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:00:55 +0000 (UTC)
X-FDA: 85497540870.29.CFCB433
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7EB9A40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:00:53 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VEI5hVNF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796180454;
	b=vDvns6nlRfZOfBeveDV7P5B7mABPTQZ/sYHV05EDj8zvTt2gS/awjWA4HZDRZ/ENe1vaTZ
	wolTeCoJkofwDcr0089DtMEjHQS68JjQJLlxm/iTl5C8yOCMFFKZmyPwflzVNmp4aPZtSC
	9p9xOwUXpIOwBq/S7SFpQRdKdjPrSAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796180454;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AX3fsHuSZjKv1fDPvtTqJzdW1dAT4KMLVoHaikXC6VA=;
	b=uqQ6R0u6PZoERhEsYbb+GSZDcgEi0c9zuhslMUQwQCIs31yvbsojhDBmz5KHBo0kYbRXWT
	PPZDE2SHXL7+r1YAsWY8nT80U84aVBNXNkh6m1KWUTfK/y2nnRlYCJ07Se0+gouXXUADJZ
	RaLgem3rZZ1NPwRuvvyAnUlq3ejTe8M=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=VEI5hVNF;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.50 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8vUvrypcJTvOuO11ANQrYPTs79r45wV5vFRsavkubh0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796180452; v=1; x=1796785252;
 b=VEI5hVNFyOCodGc/xJX348nMOAcR5/9A5antwvrlDepo0Vx53TRXb7s2QX248CvRY3Q9VgQm
 EEI+lBsZrnKDVJVGIK7qXxjlq1iYZfTF+0/uPusN4eOJ2e8Tgf7d54rtjGi4e4p9aum1ZkhdNk0
 mmEKsAcjc2IeXPY+yb6jwDAw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 04c11007b8557aee;
	Wed, 02 Dec 2026 03:00:25 +0000
X-Mizu-Trace-ID: 04c11007b8557aee
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [REGRESSION] 6.18.y: HugeTLB vmemmap restore leaves stale struct
 pages since v6.18.51
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <67F3ADCC-2F22-4447-9613-470F369B0FA7@linux.dev>
Date: Wed, 2 Dec 2026 11:00:12 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 stable@vger.kernel.org,
 regressions@lists.linux.dev,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E023D39C-DCE4-4B1A-909F-E41683160918@linux.dev>
References: <20261201180905.2170289-1-jbaron@akamai.com>
 <67F3ADCC-2F22-4447-9613-470F369B0FA7@linux.dev>
To: Jason Baron <jbaron@akamai.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: gqypwx1udssodh69x4gb8y87ggf5gaod
X-Rspamd-Queue-Id: 7EB9A40006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796180453-481299
X-HE-Meta: U2FsdGVkX1+p9bqCAJkkcN8Boj6tIkpXsFnyXGk9lGGPf1B9agoL2uy13K1/kSXUNFoCj+OqCOn4O9GtD/TGu5SQaATU41Dsd7YNiTI2oV2peC3LP3SaqugnZcyYLa4ua5XSRxlPgceGlakbmxt/TAP3Y3/nVPGvrH2DoRhbNwDWmkAEoU4M5a3EOlKhf3vvze9QcB4XZB+RF62tRzg0FsaQiEWCLeph/LqouBSFTWQ//nKIjFCFjAikxbF4YIfBai98gufvx8Odd0k6JgT9bvjCtxpyBcGWreo2z+5wCNMNPQ/eTs8uh3QwQxQur6E6gRwK7phVB1Il1PeYG9QG6B/DG7S+iCfMoBX+KiPQxdPt09mnU//4O7ZPESqTFwOcwS/t3pRrnP8mmMtn9cX6C2/KXuN/1vboRWFJm8tznKDwovr0nU1yS/mG5yPiDZNBKDgvyjYkf4HwkUmzj3xJnx3uC+77Ywi30Ta1cM3LAWvCd5IBkPdz+W6WsmC6079bSyQqRVsVu7/Of2rcksW99h6NC+MBxW8EYWADGxFqEAenP3zBccrPXGMAKWuQFL+wFU8vtuu5+LAXD2+GWK8on+5uYwPDGKe3qmA9YOHUjPMDVw3aw7JihCxn1qfETDhNgxqzi2xRuY8g/hWtlYQVbc4o+DL7rmv6bUw7QkjkYaP2hIPr6W7XeG2q2uGDgrFP+FDeH0HxPCw6qfotU7JDh2pvYnzAVrhkOEZbGdK1hnDq1f+1205A0RuStuLOwaUQgLXVjtTTWTjM2rxUedEjILUen3JXO7LIyh5zSd69jwKvqTIvtJn6mEcf/zuy/itc54hPus+gAtuHX2io+xUoNQ9PNWQ154Ru9Jn7/cPxCNkfXxj54cU6rb8Hn5TjdwPDJnHbJp/6o4Py789QWkDomRQzpwWyVDLQUd/BKjGO9UYun+Vzhpg82BLNOblMf+IiwuyDSEnvSTal5fsH2yl
 O+z+bfpZ
 xeII2WkoA//AGhwAJvyFxiYNdMLx1QvCSLrGkTuhwiJa4nhDXXK2iZxWBruSVDleaflpnLya92UOPc5Va9t7/sUvnAqbwXl484HBVQXIKhlmqIZy2QOTf+ZEXthgPJMRZFgrEV3/8l1msr/top/aTFsKjQeEDAuAyZKU+0btfbpz+4BTVn+vMScD5ffioTeVtZOUQktrcyvp79+57CKXRypX7m53I6RoLiGy/VMAGnEiVtyV/cfIxK3a1Wkdy/LchXEtjBHcKXBmc/n5+udHoopBwAZ04fLk12paTrcP7ovrnM4JBVFp+OzISaddWmY+E+XnN5N94p2q7ydctsyoAJGTMiJbMt1H7Uhjuif9PIiOse5EgCdI5pvDhIPPPsHxoHDLWEYblbauoCshk2XVOm5mrNTMgrWNV9BujO0vzoolzfxzY3uKufck0e7z54BqzYBoZNJM3VlwyveCubZckcOnYWVtkGe7G9p6fZY9Y85BKfQX074qv3bDXIGTlYJhFIPi6iZdbsNLoX+J22W/7m2r482g+3ol2ZXt3BRPR+4ewUO4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 2, 2026, at 10:21, Muchun Song <muchun.song@linux.dev> wrote:
>=20
>=20
>=20
>> On Dec 2, 2026, at 02:09, Jason Baron <jbaron@akamai.com> wrote:
>>=20
>> Hi,
>>=20
>> Freeing a hugetlb page that had its vmemmap optimized (HVO) corrupts
>> struct pages on stable 6.18.y starting with v6.18.51.  The stale data =
is
>> later read as a bogus memcg pointer and the kernel oopses.  v6.18.50 =
is
>> fine.  I can reproduce this on a vanilla v6.18.66 build in a VM with =
the
>> short program at the end of this mail.
>>=20
>> #regzbot introduced: v6.18.50..v6.18.51
>>=20
>> Affected
>> --------
>> - 6.18.y from v6.18.51 through v6.18.66 (reproduced on v6.18.66; also
>>  seen on a 6.18.60-based kernel).  v6.18.50 and earlier still have
>>  reset_struct_pages() and are not affected.
>> - x86-64 with CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP=3Dy and HVO =
enabled
>>  (CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=3Dy or
>>  hugetlb_free_vmemmap=3Don).  hugetlb_free_vmemmap=3Doff avoids the =
problem.
>> - Trigger: any free of an HVO-optimized hugetlb page to the buddy
>>  allocator, e.g. shrinking /proc/sys/vm/nr_hugepages, or surplus
>>  hugetlb pages being released when their users exit.
>>=20
>> What goes wrong
>> ---------------
>> vmemmap_restore_pte() in mm/hugetlb_vmemmap.c restores the vmemmap =
pages
>> that HVO had remapped to one shared read-only page.  In 6.18.y that
>> shared page is a copy of the head's vmemmap page
>> (vmemmap_tail =3D vmemmap_head in hugetlb_vmemmap_optimize_folio()), =
so
>> entries 0-3 of it hold the head page and the folio's metadata pages.
>> Entry 1 contains _nr_pages (512 for a 2 MB folio) at offset 0x38, =
which
>> overlays memcg_data of an ordinary page.
>>=20
>> Up to v6.18.50 the restore did copy_page() followed by
>> reset_struct_pages(), which turns entries 0-3 of every restored page =
into
>> ordinary tail pages.=20
>>=20
>> That is correct upstream because 622026e87c40 ("mm/hugetlb: remove =
fake
>> head pages") makes the shared tail page a properly initialised tail
>> template.  That commit, and the rest of that series, is not in =
6.18.y,
>> so the shared page here is still the head copy.  Every restored =
vmemmap
>> page therefore starts with head metadata: PG_head and a hugetlb
>> page_type at entry 0, and _nr_pages at +0x38 of entry 1.
>>=20
>> Those struct pages go back to the buddy allocator stale.  With page
>> sanity checks enabled the problem is reported when the hugepage is =
freed
>> (splat below).  Without the checks, the next user of a page whose pfn
>> satisfies pfn % 64 =3D=3D 1 sees memcg_data =3D=3D 0x200, i.e. a page =
charged to
>> a memcg at address 0x200, and oopses in the memcg code.
>>=20
>> Reproducer
>> ----------
>> The program at the end of this mail enables HVO, grows the hugepage =
pool
>> and shrinks it back to 0.  Run it as root on a kernel with page =
checks on
>> (boot with init_on_free=3D1, or CONFIG_DEBUG_VM=3Dy).  On v6.18.66 it =
logs
>> "Bad page state" reports on the first run; it exits 1 when it sees =
them.
>>=20
>> Splat on vanilla v6.18.66 (QEMU VM, init_on_free=3D1, not tainted):
>>=20
>> [   51.936217] BUG: Bad page state in process hvo-restore-rep  =
pfn:381040
>> [   51.938599] page: refcount:0 mapcount:0 mapping:0000000000000000 =
index:0x0 pfn:0x381040
>> [   51.938602] head: order:9 mapcount:0 entire_mapcount:0 =
nr_pages_mapped:0 pincount:0
>> [   51.938603] flags: =
0x17fffe000000040(head|node=3D0|zone=3D2|lastcpupid=3D0x3ffff)
>> [   51.938607] page_type: f4(hugetlb)
>> [   51.938609] raw: 017fffe000000040 ffffcdd380bebc98 =
ffffcdd380bebc98 0000000000000000
>> [   51.938611] raw: 0000000000000000 0000000000000010 =
00000000f4000000 0000000000000000
>> [   51.938612] head: 017fffe000000040 ffffcdd380bebc98 =
ffffcdd380bebc98 0000000000000000
>> [   51.938613] head: 0000000000000000 0000000000000010 =
00000000f4000000 0000000000000000
>> [   51.938614] head: 017fffe000000009 fffff7664e040001 =
00000000ffffffff 00000000ffffffff
>> [   51.938615] head: ffffffffffffffff 0000000000000000 =
00000000ffffffff 0000000000000200
>> [   51.938616] page dumped because: corrupted mapping in tail page
>> [   51.938652] CPU: 21 UID: 0 PID: 3199 Comm: hvo-restore-rep Not =
tainted 6.18.66 #1 PREEMPT(none)
>> [   51.938656] Call Trace:
>> [   51.938669]  <TASK>
>> [   51.938669]  dump_stack_lvl+0x51/0x70
>> [   51.938674]  bad_page+0x6c/0x100
>> [   51.938678]  free_tail_page_prepare+0x65/0x240
>> [   51.938679]  __free_frozen_pages+0x543/0x6e0
>> [   51.938682]  update_and_free_pages_bulk+0x1c8/0x240
>> [   51.938686]  set_max_huge_pages+0x2e3/0x3d0
>> [   51.938688]  hugetlb_sysctl_handler_common+0xc4/0xf0
>> [   51.938692]  proc_sys_call_handler+0x183/0x280
>> [   51.938696]  vfs_write+0x2e1/0x3f0
>> [   51.938700]  ksys_write+0x52/0xd0
>> [   51.938702]  do_syscall_64+0x6c/0x1230
>> [   51.938725] RIP: 0033:0x7fb0d7b14a87
>>=20
>> (Module list and remaining frames trimmed.)  The pfn:0x381040 page is
>> entry 0 of the second vmemmap page of the hugepage and carries the =
head's
>> flags and page_type; the 0x200 in the last word of the last "head:" =
line
>> is _nr_pages in page 1.
>>=20
>> This can lead to an oops later when the pages are allocated. In every
>> oops the faulting folio was the second struct page (index 1) of
>> a 64-entry vmemmap page.
>>=20
>> Reverting these two commits on v6.18.66 fixes it:
>>=20
>>  git revert --no-commit d73f79d1a2c2 daeffb841bb9
>>=20
>> daeffb841bb9 mm/hugetlb: refactor code around vmemmap_walk
>>              (upstream c0b495b91a47) dropped reset_struct_pages(), =
and
>> d73f79d1a2c2 mm/hugetlb_vmemmap: fix incorrect vmemmap restore in
>>              rollback (upstream c7bde43f6daf) then made
>>              vmemmap_restore_pte() copy_page() whatever page the PTE
>>              currently maps.

Of course. I think reworking those two commits is a good option as well.
I found that daeffb841bb9 was backported because b1b7c045e808 depends on
it. The fix for b1b7c045e808 should be relatively simple, so it's not
worth us making such a large change=E2=80=94especially in the case of a =
single
patch within a series, which is very prone to problems.

>>=20
>> Happy to test patches.
>=20
> Hi,
>=20
> Does this [1] work?
>=20
> [1] =
https://lore.kernel.org/all/20261130035130.2441486-1-songmuchun@bytedance.=
com/

Therefore, I'd rather revert these two commits than merge this fix.

>=20
> Thanks.

