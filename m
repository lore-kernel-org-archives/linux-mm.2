Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FBEC606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIWbZ5kC
Received: by kanga.kvack.org (Postfix)
	id 15ABC6B08F7; Thu, 10 Dec 2026 12:50:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10B6A6B08F9; Thu, 10 Dec 2026 12:50:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 020196B08FA; Thu, 10 Dec 2026 12:50:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C81F66B08F7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:50:42 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D622D1607C7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:50:41 +0000 (UTC)
X-FDA: 85528813482.20.F7FD6EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1BF112000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:50:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fIWbZ5kC;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925040;
	b=eGJ4cQ8d9kLmYNyScKwuuI8TanS/D6qnnckVW0zMBj3+C242agpJNVbNEqIZjLcpsZ3LRG
	cEBuEGqQFL80oKDOXytp01SrlBWkkZ0dXZSknmYl98WwqeRzDYnfQRGoLXfhRsqkUyIGFH
	1gEyyWw6WOpE3WeFFSwJSdzgjxlq5TA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925040;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NGyxI+LoaqtCc042X+gZBuyo+zFwUbitcqHhQJZoSIQ=;
	b=bphOIazJoakqgtg07FSHIFe9D9MyrzfQYwy1gyOjYv0RIQ84X0DQ5HYgHs8XlxskMoXJuG
	pyhzUXkMvlUJRHCytFpBZKk8iqJQBKwSZKeBMJVU+GUKMh0K+5gVoEHQ93SHtrfX04v0wD
	GRQwncELR2UlhXYWca1jDhBuAIQW0Pc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fIWbZ5kC;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8352A61218;
	Thu, 10 Dec 2026 17:50:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A25C1F0092B;
	Thu, 10 Dec 2026 17:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925039;
	bh=NGyxI+LoaqtCc042X+gZBuyo+zFwUbitcqHhQJZoSIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fIWbZ5kCpWxuosoVE9z8UrqaXL/uwbt9I6fOQRjatdmJFGawY1WdDM4xq25/RhS6+
	 hSWELgu8YQJ0npUVZVSVJIA+cblaW6aFHh+RUcRhu675TNOm0vXRwJmUllZWQswo1Q
	 WRj4r21+8dWeq7Y3tKF085KOeJqPxw2d3D0NMoOikTGZBrBc+bCI2iusR6gbVh1nIf
	 glQS40TFVU21Ou1k93BzXkvpy7v/Yu7vBavaTwiECH3Wg6sQBxKrVNDAkNPoBygzEK
	 x56kDrn4Gx7cgJwD6Cr5J4PPUbvhiRZXEK2hqfHBM+fN+CtZmFotfQXUYr/v+OCJd3
	 1l5XNQjpfeoSw==
Message-ID: <sashiko-outbox-261780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] tools/mm: add a drgn script to show HugeTLB
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Ackerley
 Tng" <ackerleytng@google.com>, "Zhao Li" <enderaoelyther@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, linux-mm@kvack.org, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Omar Sandoval" <osandov@osandov.com>, ye.liu@linux.dev
In-Reply-To: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
References: <20261210-hugetlb-resv-drgn-v3-1-01d0c5d08766@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:50:38 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1BF112000B
X-Stat-Signature: pm13bacprr1p53s71pc9xsc61gt7ryw7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925039-226132
X-HE-Meta: U2FsdGVkX1/o3qU/2oQ6XFLOoHp4um7fwPscVqnarWVv+pq3MdaO38IMFrhk83pgUFyrtyju7QG+0vXI5n11X9Tf+YhF2B7QCTAAVeoAxXaeaHhkP9aGgrDqV2Kq1n+RQT24eHHARPpc6/rIRSfKxL9VepNN13OHdJoA74dvlV9I7xud0MdertA7KsZb/+LzmgmMNGrlfHMKY/BZoGlrCjfDnmdV5w+XXqAtuZI213cBvZ+Ncu7eyHbl+9t8oZ3zXhsAt/V8NNEipz/uwK/xRtSIMf4rQh1i/n508m0gRBl1tLRYJKcEN+2NrhMA9UOuxXJIVlNB6VdT2900c/ABVpbPGEYv40k4mdbFXkaxd3wk7cnSBPKFGaFqOh5h9GgLCGkMOFDCvi7oShujglGNDVa0snnN+2oBCx076NZWLF4UBF1QCQzpI3fz8s+XI0v+prbMFWBcMS2UUuqpQaNXxhrMK9WDTMMPpNTeM1QOB1bYhP3Bs/9SxTkp42qUpKis2leBw3tTNL2sf7wrGRG7KBUvzVnsJa6CLoYczqmSh1e2YMZ2fAn4SgIdko+sSACckN++4S0pr/a/RZB7u6grViQEoIYTFOoF0gai+0giVafCSuz8c3I26sdczhVg4Jjw7w4AFYZEVaOhqQEsztU3FwVdX5WPFnkUXQyUvsz+apGlBGflPWhlYLZYiQXH9QpxC5pIa15GIzhziknueuPEr9SjO0SCzt8IAa4wbRb4/IGnNqyo3N6m4dofODi8qWco/njMjLKFfLxIsd93uol6vB4fL6weWAtdJIzxdT0+b2Nk/J1dtD1XivOUBMngbwO6fkdB/GPYgLlVV5WhocZzgQEJ5TiSc9E/afGwHZYrxJEkdDeobf5bnhXubG6dcewfCfIO5AAzMLuOn2gBP1iSWTlvRCUIPZE3Mv3Wx2l8JmbnIa7lhJz650Nq/x3pAXYioLXMSIr7JM7BT7x7Nts
 f9V4y9L2
 A0cbW7PiYexbsQoFj35HOxs0ZHeC2o8aEcDxer7yIjjeTt+iAymWLaaJUguseVly2QSL5olRDN/En1DU9kUinqM7f63P4z2yR1fSEiv2uo0w2VdQU8x73likoG+8IjhhKsnYFac4ASt3TREJ5higftG6JHd3aK3G/FYnzuPQpr3Uz7U501JbJS1oIqNTdWd91uXKgmtZdJV6wmM3l5eRJv2pJRkgaDMiJ3llAsgIbRjk8TdrpdJz7elXlepO8csCxJUbVXT/Vt9HRHG6qnIcWJCZVgDiuvKdsoQUocitZhucsE/CmvAMLureNoT7Jcrl2Tv2ACmFQJvOoZbV8yx75Mb2F+FYQOhMJzFFmXLbaQa8PuaFkusR36lPwO494yI+xt5VTZJKVGn9kihWP1vs31q4gSO4q02Uec0icFTscGAppiJVpC+vosboT+76YmfvYPdF1bvLxzCwBCu2bLgoGHUG8zotl2tNDBcPxfoYQqvLsh2wH4nJ4HFZlmTcQqBQOZMo4EaIcJdLtoxb2fgyF6qZtFcoYujmAkHMZsFQ0iJYC4gbli0T+gdsx1guMGCvroCrWp1toSQUusoQHuvMH43CR4HDBN8hnG/rhvb5r3AKoztMjbYgf8nRSF68LREO1eQ1V3eklN4ZKk6iF4Dww+rxdk8u7irKqdyVlPFJZ7ZFZNQCKjEKVWMMy2KQAaV/HnYFXDHrCWDKfVToH+cY2HdYjWCzo7Va3N0+obDKd/qEkBm5UMeFEOixc1xjSgyLEvFYjinDUhXKCeVx9a6sAqRw7VZhpRZDIjEE4OvTaot1dN7YgYcyHWZ9K1YGeuVIuW9HmjOj+zQBZ/wFVYGzv36dF3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] tools/mm: subpool_limits() computes min_shortfall when min_size
  is unset
- [Low] tools/mm: missing VMA and region bounds validation in
  owner_vmas()
- [Low] tools/mm: collect() live recheck misses subpool reservation
  transfers
- [Low] tools/mm: missing cycle check in init_ns_mount_path() mount walk
- [Low] tools/mm: O(M*R) range scan in private_mappings() for split
  HugeTLB VMAs
--

commit b297c51bc6786745b65137993cc409f24b454861
Author: Aveline Noir <jm5905938@gmail.com>

tools/mm: add a drgn script to show HugeTLB reservations

This commit adds tools/mm/show_hugetlb_resv.py, a drgn script that
walks hugetlbfs superblocks, inodes, private owner VMAs, and detached
subpools to reconcile HugeTLB reservations against resv_huge_pages.

> diff --git a/tools/mm/show_hugetlb_resv.py b/tools/mm/show_hugetlb_resv.py
> new file mode 100755
> index 0000000000000..a293cff2b670a
> --- /dev/null
> +++ b/tools/mm/show_hugetlb_resv.py
> @@ -0,0 +1,513 @@

[ ... ]

> +def subpool_limits(spool):
> +    min_hpages =3D rsv_hpages =3D 0
> +    max_hpages =3D used_hpages =3D min_shortfall =3D None
> +    if spool is not None:
> +        if spool.min_hpages !=3D -1:
> +            min_hpages =3D int(spool.min_hpages)
> +            rsv_hpages =3D int(spool.rsv_hpages)
> +        if spool.max_hpages !=3D -1:
> +            max_hpages =3D int(spool.max_hpages)
> +            used_hpages =3D int(spool.used_hpages)
> +            min_shortfall =3D max(0, min_hpages - used_hpages - rsv_hpag=
es)

[Severity: Low]
Should min_shortfall also require spool.min_hpages !=3D -1?

The module docstring says per-mount shortfall checks require both size
and min_size, and unlimited or min_size-only mounts leave min_shortfall
as None.  For a size-only mount, assigning it unconditionally reports 0
in JSON instead of null, and if signed spool->used_hpages underflows
below zero it produces a positive min_shortfall and status=3Dmismatch on a
mount with no min_size configured.

[ ... ]

> +def init_ns_mount_path(sb):
> +    try:
> +        init_ns =3D sb.prog_["init_task"].nsproxy.mnt_ns.read_()
> +        for mnt in super_block_for_each_mount(sb):
> +            if mnt.mnt_ns =3D=3D init_ns:
> +                return mount_dst(mnt).decode("utf-8", "backslashreplace")
> +    except Exception as err:
> +        print(f"warning: mount path for sb {int(sb):#x}: {error_text(err=
)}",
> +              file=3Dsys.stderr)
> +    return None

[Severity: Low]
Can super_block_for_each_mount(sb) spin forever on a cycle in
sb->s_mounts?

Unlike hugetlbfs_superblocks() and owner_vmas(), this loop does not
track seen mount addresses, and drgn's super_block_for_each_mount() has
no cycle check.  On a corrupted vmcore, or on a pre-6.18 live scan where
a non-init-namespace mount is unmounted and its mnt_cache entry is
reused on another superblock's circular s_mounts list, the walk never
terminates instead of raising ValueError and falling back to path=3DNone.

[ ... ]

> +        flags =3D int(vma.vm_flags)
> +        if not flags & vm_hugetlb or flags & vm_mayshare:
> +            continue
> +        # Fork clears the child's copy of the pointer; the parent stays =
owner.
> +        tagged =3D int(vma.vm_private_data)
> +        if not tagged & HPAGE_RESV_OWNER:
> +            continue
> +        if vma.vm_file.f_mapping !=3D inode.i_mapping:
> +            raise ValueError("VMA file mapping changed")
> +        resv_map_addr =3D tagged & ~HPAGE_RESV_MASK
> +        vm_start, vm_end =3D int(vma.vm_start), int(vma.vm_end)
> +        # Half-open [from_index, to_index) in huge-page offsets.
> +        from_index =3D int(vma.vm_pgoff) >> order
> +        vma_pages =3D (vm_end - vm_start) // hpage_size

[Severity: Low]
Can owner_vmas() compute a negative vma_pages if a private VMA is freed
during a live scan?

vm_area_cachep uses SLAB_TYPESAFE_BY_RCU with vm_freeptr overlaid on
vm_start, and neither hugetlb_vm_op_close() nor vm_area_free() clears
vm_flags, vm_private_data, vm_file, or vm_end:

drgn -k                           CPU1
owner_vmas()
  reads vma from i_mmap
                                  munmap()
                                    hugetlb_vm_op_close(vma)
                                    vm_area_free(vma)
                                      kmem_cache_free()
                                        writes vm_freeptr over vm_start
  checks vm_flags, vm_private_data,
    vm_file.f_mapping (still set)
  reads vm_start, vm_end          <-- vm_start holds SLUB freelist ptr

Because vm_freeptr is typically larger than vm_end, vma_pages becomes
negative and to_index < from_index.  That defeats the overlap check in
private_mappings() and reports status=3Dmismatch instead of
status=3Dincomplete.

Validating vm_start < vm_end, hugepage alignment, and resv_map_addr !=3D 0
would catch this.  Similarly, file_regions() yields (from, to) without
checking from <=3D to or ascending non-overlapping order, so corrupted
regions can silently produce negative counts.

[ ... ]

> +            if len(entries) > 1:
> +                previous_end =3D 0
> +                for start, end in sorted((v["from_index"], v["to_index"])
> +                                         for _, v in entries):
> +                    if start < previous_end:
> +                        raise ValueError("overlapping owner VMA file off=
sets")
> +                    previous_end =3D end
> +            resv_map =3D Object(prog, "struct resv_map *", value=3Dresv_=
map_addr)
> +            ranges =3D list(file_regions(resv_map))
> +            for hstate_addr, vma in entries:
> +                from_idx, to_idx =3D vma["from_index"], vma["to_index"]
> +                consumed =3D sum(
> +                    max(0, min(to_idx, end_idx) - max(from_idx, start_id=
x))
> +                    for start_idx, end_idx in ranges
> +                )

[Severity: Low]
Does this nested loop become quadratic when a private HugeTLB mapping is
heavily split and sparsely faulted?

All split siblings of a private owner VMA share one resv_map via
hugetlb_vm_op_open(), and resv_map->regions is kept in ascending
non-overlapping order.

Discarding the sorted VMA order after the overlap check makes the scan
O(M * R), which can stall drgn and widen the live-scan window.  Keeping
entries sorted and sweeping ranges with a single advancing index reduces
it to O(M log M + R).

[ ... ]

> +        if live:
> +            with record_errors(issues, "hstates recheck"):
> +                if counters !=3D read_hstate_counters(prog):
> +                    issues.append("pool counters changed during scan")

[Severity: Low]
Can live-mode rechecking miss reservation transfers within a min_size
subpool and report a false status=3Dmismatch?

When a task reserves or unreserves pages within a min_size mount,
hugepage_subpool_get_pages() and hugepage_subpool_put_pages() return 0
without changing global hstate counters:

drgn -k                           CPU1
collect_superblock()
  reads spool->rsv_hpages
                                  mmap()
                                    hugepage_subpool_get_pages()
                                      spool->rsv_hpages -=3D delta
                                      (global hstate counters unchanged)
                                    adds delta to inode resv_map
  walks sb->s_inodes
    counts delta again            <-- double-counted in attributed
collect()
  rechecks hstate counters        <-- unchanged, reports status=3Dmismatch

Rechecking subpool rsv_hpages and used_hpages alongside the global
hstate counters would catch these transfers.  A concurrent truncate of
instantiated pages in hugetlb_unreserve_pages() can also leave global
counters unchanged while region_del() runs before i_blocks is updated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-hugetlb-re=
sv-drgn-v3-1-01d0c5d08766@gmail.com?part=3D1

