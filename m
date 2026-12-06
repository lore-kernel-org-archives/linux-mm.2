Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 538A4606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyVz7bNl
Received: by kanga.kvack.org (Postfix)
	id 4294D6B05B1; Sun,  6 Dec 2026 00:44:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D9BF6B05B3; Sun,  6 Dec 2026 00:44:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C8B86B05B4; Sun,  6 Dec 2026 00:44:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AE4BF6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:44:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 43AB31A0723
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:44:38 +0000 (UTC)
X-FDA: 85512468636.13.2654F7E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 995491A0009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:44:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JyVz7bNl;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796535876;
	b=QVqmhufbeY/v6TI0TsUqo5EEy+gYrz3hASoALftcdJ0z9x3XnqW52mXZGFR+f99pKhKzEA
	lXQlUz88uam4yNA5jhJPx9Oc2BDMKM44DrOZq590p5iwr408SrC/9CEJgMAhBX/uRaGZmc
	oMnP2LN+VX5AhXcJYsLvftJUIjnBgMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796535876;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jXwI2keeupC8cll77xXLTiRgRs8bl3r0U9XCfBvVWPU=;
	b=M+63rW8DYMTxKjozFaq9h21g7oevdL37orUQ70wyozsMO1fAu8can7AUW38umswnJ3GLh4
	q6PaeJaA3U0xnq2sQ6fTqDZ03A7PcBjg0VgJLWzlO9ZvQyhzq/y7HHnR/E8MYJsnEkTZUc
	Bzj+JYeDJc/p5zXCkqGljyo+RBd50RI=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JyVz7bNl;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D20DF41145;
	Sun,  6 Dec 2026 05:44:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D0B1F0092B;
	Sun,  6 Dec 2026 05:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796535875;
	bh=jXwI2keeupC8cll77xXLTiRgRs8bl3r0U9XCfBvVWPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JyVz7bNl0vk/YrOLCj0Ae6ycSon4BOpS8cjEP81fd5lMlE2SBZcYFKqzCaJnu3KI5
	 HDNnWomYsD4ltaF2zjh7gllEOU28Q8yZN+LnVU/33B2T8ZiDywz3Sz6QSD1xsOpyzf
	 TTCZiUf0n5dwQuVJmz4W8UbtAOjWJA0mQYddvhKnis3RlPDuzu+IqLg8OFnBZrcWrO
	 n2hs1QMqt28TmHcrs3cZejL0P5JEfZcHOqgXxP2Q/6LDYPagcMcFZS9CShcfXpBDDQ
	 Qy/Y0YLY+CFJ0VpPL746nr9a1o210xjWgxiJE1uQ3x0P1d+Yfh18uNKxcC5eZ0dJ7V
	 6jKsmXII58b0Q==
Message-ID: <sashiko-outbox-252190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tools/mm: add a drgn script to show HugeTLB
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
In-Reply-To: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
References: <20261205-hugetlb-resv-drgn-v2-1-a003280b7e1a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 05:44:34 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 995491A0009
X-Stat-Signature: supqm83w3roh6t45yd3dpumwqkc6b5qu
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796535876-239069
X-HE-Meta: U2FsdGVkX18OplEYMBAX9dFzOv5Q+YQbhRnCVhvbv8Tf5BTtc4x2/2itjEzdjBsLTEc3rs0jQhilK19IP5snWg7zrz/08rLS4EgOxpCSn17xZDW4GKORSX/hrXz1ctiX0IGWiZ575iMahJhiCV+TiQey2GT0Tf2WmsTc4+Z4XD4/z1vYfJo+5yfza/+wPqL28qbnAjfDR5qowHidysnLq+Gqd5bM6Rhlx13VdpZFv75kIjbVVAwadryssfEPgGKegwJWVgpZy9HE/3VgrM3SBJSi2Cpm4zTGgVCtMgHxKKCPc4omgW8CTr2G0yGBRK17Z3RvvEPzaqXuIQ1V8b0i7mZ7d6F7Jtg5kn7uaHuMo+vFIxSGwJ74Dk1reJ/2P4ijEg9JWf1qVGK9bjptMUIZ/NNIKuAwQ/OLaJQ91CMMvYeUftyubvsZU5jLNLMbQRLWN2qWSWe+V7vu4DkTyIaJuXDxbz3a3T6aAZG8Zh/ED7yf230Llr328azCJT7y0Goi03uOmH6it5RuaPam5WnGCOEj07Q++ncNgSSUlCiWeB5P43pHPw60vaMUdom4R+FpRsNsezZJ16KtSN9hyPplNWR0GHsnOBLCwX1fuoDxI3L8c3bq1NWxsNN+wIJEm1HOBCx6wgrM67fdhOENffZz+CmVm6TQ0LM7d/R5Qj+pQCxegwUKcbPFOwK3PmZ6lRFVtdqTz1i6y+zXsIbEL7JLUhOeNkKyheJhdncVVby6jJqA0r8HoaoXqOd6svAWFQM8+S4uXhI/5f5tWg5n08fOSlajLLQuhNR7TxOtlcDXC5x4/yp9D82sAQ6HIxC2c/ZEN0xaYsX9z+bn8WGE46zwuEm5njJ2uD/TKOl5BQFvv3GoWrkDDupEcM8m+Nq6+UJ4hAd4jSxGkViuoINEOujqOK8kyqJGTxEWBdk3aSvzWDsQMgmExZU5icGUfR7etJoXJJ8yDMO1tVTb4Gystmb
 Y9keZMNF
 u9A+nQZ9eGgaCX2Ll8i4EMosyUA80S4lTNMuNly3gB3ijWbvIRrFryI/MycrH6uJz4KMOquuW8bVXqt3uPz6OIEPJewtewTCP/YCIhg/hNIl5KrojMwNQpl4vyaz3wa+dGt0spOzElARl5fJnqLfc36eZCMESzyRtJspH+t5ZEteee08Ib4WnwSUwSU+yODVJ5vLlIM6NuGR4xFmOfp4GAaFJqjWG0KZg7Mz27hYR2pfmyZ/pW4cmuXi37AHVjqXMPbEgtHvqKxj2LZYH0wWgwPCr4Sb6d4pLZrF6kScuOc8sSNd/63trEDM5eDS3yOxYCi2cpvPEtFCRZVWx2eQPPGk76M90MG+O9L9R84DT2B8RJtgBm1axOhO1yFaauirvNBf8cnnN5A8hyuAaA4RqiLrVb+g7THZnkhUyOucdXJ+6vY1tXWB7jQoiuSL8e3KUWLCCDtXrv683ZkaH2WaWiwWxQp2TdUIFvA3CdhfL9BtvdhnowoXWVFaBMus7omU/LcnjdosvakMFHN6cIfkUVlmsOEri93VM1UQCvVAWvHuHama8VnsjQAoM+sxb5IPJuCcyhVIG+haZ8ORXI8Wlr2ZqhPV1R1EGy8dmDGfBLecmtfrK4HVgIVQDH7tCVG/lmqC1AgcvaAZnE/ChWbzThtDw10ZKcHOlDsW4aWg5t7Xe/yEr7EBYWPXBVaLHha+aigYDxjCZt7wzeNFIZaD2tCK7h7XVre/Rik6tJWDpaLNLI8dgze/XBPPkDff7eIWPXiHI1wYqcDfaP7e5avxNMfi5ZEwNe18ikENWdG7V1qiy08neBXyG482O7LNxfMoMfwcWfOc+Q2nnWujAQkeTP5hTKgPJW+dGUTCAt8WBvuik7a+nBnPDsWBtHj7DEdQhkJAMAV2amJmGZ18=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] tools/mm: read_inode() hardcodes d_alias and drops names on
  pre-7.0 kernels
- [Low] tools/mm: private_mappings() walks all system VMAs instead of
  inode i_mmap
--

commit 358cf49c98b7fc7aab49399c21a5c680e454abed
Author: Aveline Noir <jm5905938@gmail.com>

tools/mm: add a drgn script to show HugeTLB reservations

This commit adds tools/mm/show_hugetlb_resv.py, a drgn script that walks
hugetlbfs superblocks, private owner VMAs, and detached subpools to attribu=
te
HugeTLB reservations per huge page size, with compatibility probing for old=
er
kernels.

> diff --git a/tools/mm/show_hugetlb_resv.py b/tools/mm/show_hugetlb_resv.py
> new file mode 100755
> index 0000000000000..a3ee2dd622563
> --- /dev/null
> +++ b/tools/mm/show_hugetlb_resv.py
> @@ -0,0 +1,461 @@

[ ... ]

> +def read_inode(inode, hpage_size, legacy_map_member):

[ ... ]

> +    try:
> +        alias =3D inode.i_dentry.first.read_()
> +        if alias:
> +            dentry =3D container_of(alias, "struct dentry", "d_alias")
> +            raw =3D dentry.d_name.name.string_()
> +            name =3D raw.decode("utf-8", "backslashreplace")
> +    except Exception:
> +        pass

[Severity: Low]
Does this container_of() drop all inode names on kernels older than commit
2420067cecac ("struct dentry: make ->d_u anonymous")?

Before that commit, d_alias was inside the named union d_u, so drgn raises
LookupError for an unqualified "d_alias" lookup and the except block silent=
ly
leaves name as None.  Probing prog.type("struct dentry").has_member("d_alia=
s")
once and falling back to "d_u.d_alias" would preserve names on older vmcore=
s.

[ ... ]

> +def private_mappings(prog, issues):
> +    by_resv_map, vmas_by_hstate =3D defaultdict(list), defaultdict(list)
> +    seen_mms =3D set()
> +    with record_errors(issues, "private tasks"):
> +        vm_hugetlb =3D vma_flag_mask(prog, "VMA_HUGETLB_BIT", 0x00400000)
> +        vm_mayshare =3D vma_flag_mask(prog, "VMA_MAYSHARE_BIT", 0x000000=
80)
> +        base_page_size =3D int(prog["PAGE_SIZE"])
> +        for task in for_each_task(prog):
> +            try:
> +                mm =3D task.mm.read_()
> +                mm_addr =3D int(mm)
> +                if not mm_addr or mm_addr in seen_mms:
> +                    continue
> +                seen_mms.add(mm_addr)
> +                for hstate_addr, vma in list(owner_vmas(task, mm, vm_hug=
etlb,
> +                                                        vm_mayshare,
> +                                                        base_page_size)):
> +                    by_resv_map[vma["resv_map"]].append((hstate_addr, vm=
a))
> +            except Exception as err:
> +                issues.append(f"task {int(task):#x}: {error_text(err)}")

[Severity: Low]
Can private_mappings() walk inode->i_data.i_mmap on the already-collected
hugetlbfs inodes instead of scanning every VMA of every task?

Every HugeTLB mapping, including private anonymous ones, is backed by a
hugetlbfs inode already found by hugetlbfs_superblocks() and linked into its
i_mmap tree.

Scanning every process's VMA tree scales with total system VMAs, and on a
live kernel any concurrent mmap or exit in an unrelated task can raise an
exception that forces status=3Dincomplete even when HugeTLB state is idle.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-hugetlb-re=
sv-drgn-v2-1-a003280b7e1a@gmail.com?part=3D1

