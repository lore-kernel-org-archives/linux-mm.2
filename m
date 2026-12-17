Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C65B606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRhOgPU
Received: by kanga.kvack.org (Postfix)
	id 8501E6B05D3; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 801C36B05D9; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62BAE6B05D3; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2BBB66B05D5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:07:49 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B432F4043E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:43 +0000 (UTC)
X-FDA: 85554560406.14.D521430
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id EA8644001D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oyRhOgPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797538062;
	b=Axx8Kk09Znhr614gDOkVq1SSjPUA6r2NMumkyV//YVZKhgCgqXWKxdpHo9glAwOQPbIKS0
	t/2m0MX1x7V7zDqXxTNzY8+ltmUCHZ3ZdNZq3sCFuWxCYPXWeIrUuGcQQkIP/Dvjzqs3wx
	C2XzBDTPZX0OOOIMdEJ3AZNtHnPa3LI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797538062;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F9YWdLsHyue6xS4Ujjt+lcLNMi+A1L712Vf6qe4h+C8=;
	b=hnXTnSxUg0M+6gZdLNFN7jMXtF6z4VPSaVNoS6xK1rxzMRUg4UnN62XRNTs5pa5Qmb4Q8v
	M9SfsCD64DRpPx9bVVOeIova2qFMjwyit40m/CHHP988WGDnanuLFZjQpQfQ5J9Jfb3xNw
	2OTgm6WVL7LolgIaoyly+zSHgS4aLMc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oyRhOgPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4737B446B6;
	Thu, 17 Dec 2026 20:07:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524D01F000DA;
	Thu, 17 Dec 2026 20:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538061;
	bh=F9YWdLsHyue6xS4Ujjt+lcLNMi+A1L712Vf6qe4h+C8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyRhOgPU+q/oQ1ioS0rcHhA+xhC1ye9zF/fgJtKSFp7SObgYbf46zv3rrK4xr1aCz
	 HlF9MzdN8T70fA9fmO67I461BFDGcT7HpFrzgTSuxTmunWF/9itJLyIzj5seUYNvrz
	 MmdA+einrE6fZtk+U6ayylMDN/l3uQExb/h1wTtCFSstaImiD1H/+5K/HzXbCGWO84
	 zZNzRh4ZpVJYI9UmHpfA/++O1GhDp831I16jBqgIZUHUhYmazhSD0ruSvXOX9dySEa
	 yjvr1P8Z1bMmO+BhkFHfa88aQwJpuu17Tqv+QaPKvW11YHih3G/bJOn3T6XX6IPeg0
	 F5TAiJNf700Ig==
Message-ID: <sashiko-outbox-276127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for 7.6 15/26] fs/dax: set PG_folio on a fsdax folio at
 its initialization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi Yan" <ziy@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Barry
 Song" <baohua@kernel.org>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Byungchul
 Park" <byungchul@sk.com>, "Dev Jain" <dev.jain@arm.com>, "Gregory Price" <gourry@gourry.net>, "Harry
 Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Matthew
 Brost" <matthew.brost@intel.com>, "Nico Pache" <nico.pache@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Rakie Kim" <rakie.kim@sk.com>, "Rik van Riel" <riel@surriel.com>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Usama Arif" <usama.arif@linux.dev>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, kexec@lists.infradead.org, dri-devel@lists.freedesktop.org, kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org, nvdimm@lists.linux.dev, "Dan
 Williams" <djbw@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, dsterba@suse.cz
In-Reply-To: <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-15-ee31b3b253a3@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:07:38 +0000
X-Rspamd-Queue-Id: EA8644001D
X-Stat-Signature: nxf83ime34wiybm6ag8imtff4ed7uezx
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797538061-248555
X-HE-Meta: U2FsdGVkX197kxqLL10rz/ZKU/Ese40rM87OwRVSjiYevKQwFoajMfgUxx1RJ0oNWIpc7kDX7ftxKv6SIz8ddPkqbVKv8KWr0bliukkiz6q2qEe8jPs3uWmreKwz6CElVrFKt6WNYeDfHpy0ZI3x5AkpSAb3WKJwvpLzdWQtuY4lT0OFGSUS/dMYj2JkuyNKXspXf+RqsvQeTsP5lkGtJir2PmC58NkpQ46pW67J0ZBXF/yMF5NGLhTIIkK03gyuVGU/IwOv8yrr99IaZ2hg9A6Fc9+PC1Dvun0cMhy0BM9ZtzAmw/T+F7A8Ozi07FhnAnSIg+TZFqSfGF+HcrydHGXUdcyiDrx3vu2WXhwTAskfFK9cnl2jdrO0woxBzKFZ3Ivm3UIn89noswEC/Ra0ITZK5giF5YIz5ICkIvr1/N6ZCAEKp1cqyQwD8r0noz8Csavv5wVCxD840X8oGzQaCfAKg6+BuIbhSQidt22scZ45V5OUulBqV+30abcPMUXhBwO2c1u7H7vaf7zm8DfTINTWWaimxCmdUejv0JWbMhqsqnaD8iZyvydpZTO9Zjb0bXjIxQlY89HdxIWcanqE9+ZGxYXXo2VBAAjy2XSnnnxQsxI7Gu24fhH5QmOZXxMuYJlmZenbfuFOYirJmIyl888G1E+Z5CoHQl20nwTo3kyYe2MaAt6cuZ/8XlanCb0U8sQIwUDRvp0j8l+CHjjQcfp+zrlNI+gLIKu6opVhYmbHzPSSUYlEHbWKD6pw3qKcHPYfYYrg6qDiE9r2NcKT8ZMnJjV48VcvQ3fUXN0501F1N0p3hSCopnkvwkGhgiOTiWuwI/hdqdFmVNqSXdCJprcnCY8BUTGMHVJMgRqr0wE048uTpLUJ3mZZNHnPmWcOHmDlwfgCg+gKmlPahJ0LE4UmB8BBYDQwcDaYfwcGaFAw1ziRxINWMaKGQn2K+G+PLfUScq5wg4JasQX4AWr
 lMWzdppC
 4HoChguf8lG3dW+w4dcTLYbXw0VQdpXA2zSujUlHAksvvUf/uRahdOTBhxoUp4hvmvydM619k5WZsASyBAZcRc6wTVaI6eR7nElx3aEGdPXbRE/QpekEl0nasGYOVmcFc4PJD0ouTSv7BwsZvqdSc2OWeLe1emscuRb6+3SEd8MheLPi8WNbUvYqnp5VbBsZMc5LPLlop+KGGhtRd7DX6IP6ODloWlHnbE/fWcNpu0murXft4t4HXxrIuPfS/3bK94cdWFYI9mVqzk4fCMCqwCMjtKXGimLzVlvp0nSX+N+OtnvPYelpvnHKjPzrpRrVwegfxfqcn5MTRMqLdpQekIv7U60TjZLKQZy/qFaNuIYMx7+jHXXkV5I48YM+cow4qstTx6DD2qK9pE/MQtDaqtN4VRLyO0ggWTwxRXhdF6rFtMj7F+H4nBcPhUkM8it21EYQMELfzJfmu5sWyvJN7VRcT/vIsQi2gdZoPEYmEyM5woKAmOt9pRhzJEkHehT/v/l+6EP6CvyQDf5Li8BusjY+vexjI2kGxrqpLmF+1RgsYRKu1QB/b4qiw0G+mzWbs3MhC78/iP4gyAuc7f7SY/ijgWNJKGNtmQ3K91l+MnqCeR6f7uIr2PeG4IHjWA9Sq/BGx/5k8g+pzmBvu9LTP+nlVIv9laXDskaxAOOJpRAfWc3SPWdjrhQ88vTBmzNjHXZ4+TnkpgjRWmBc2uSDEwV211fE5yTDTWVIKIGK4++R+L7AvEMuhQAqT9Rd7MFCeyrvjRzu76m9NgNtmUcgz3dyu5xHwM1pA/l5FwO98IpCfGMAOIaADOw+2+QsUdrMVY7ZBKbvvvOo4W2wK8kwhfXytbfahGVxT+oDiHkVErkoC6BG/v6VbSivpXoSCCM1xF3I8Vy8vJ4unBa/oktT4+X8lCNiC2g3QyX4M3EHeOBPZIbJOjU3IlaG2yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/dax: non-atomic __SetPageFolio() race in dax_folio_init() on
  shared extents
- [Medium] fs/dax: redundant O(2^order) PG_folio loop in
  dax_folio_init() under IRQ lock
--

commit 33c3963b31864ec30da1c75d951a73d4947c7b17
Author: Zi Yan <ziy@nvidia.com>

fs/dax: set PG_folio on a fsdax folio at its initialization

This commit sets PG_folio on every struct page of an fsdax folio in
dax_folio_init(), skipping pages that already have PG_folio set.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..03cbd995773ff 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -471,6 +472,19 @@ static void dax_folio_init(void *entry)
>  		prep_compound_page(&folio->page, order);
>  		WARN_ON_ONCE(folio_ref_count(folio));
>  	}
> +
> +	for (i =3D 0; i < (1 << order); i++) {
> +		struct page *page =3D folio_page(folio, i);

[Severity: Medium]
Can this loop be avoided by setting PG_folio once during zone-device memmap
initialization instead of on every fault?

dax_folio_init() runs inside dax_insert_entry() under xas_lock_irq(),
right after prep_compound_page() has already swept all tail pages.  This
adds a second pass over 512 to 8192 struct pages on every PMD
re-association, even though PG_folio is never cleared.

All MEMORY_DEVICE_FS_DAX providers initialize their struct pages from a
template in memmap_init_zone_device_pages() outside any spinlock.  Setting
PG_folio there would remove this per-fault sweep under xas_lock_irq() and
keep idle fsdax pages consistent before and after their first fault.

> +		/*
> +		 * PG_folio is set at the first association.
> +		 * A page with PG_folio can be mapped through a disassociated
> +		 * entry, so skip the non-atomic set to avoid losing concurrent
> +		 * changes to the page flags.
> +		 */
> +		if (!PageFolio(page))
> +			__SetPageFolio(page);
> +	}

[Severity: High]
Can non-atomic __SetPageFolio() here race on page->flags.f when two
reflinked files concurrently fault a shared fsdax extent?

On XFS with DAX and reflink, xfs_dax_read_fault() holds only the per-inode
XFS_MMAPLOCK_SHARED, and dax_insert_entry() locks only the faulting
mapping's xarray.  Two concurrent read faults on different inodes sharing
a block hold disjoint locks and can both enter dax_folio_init():

CPU0 (inode A)                    CPU1 (inode B)
xfs_dax_read_fault()              xfs_dax_read_fault()
  xfs_ilock(ip_A, ...)              xfs_ilock(ip_B, ...)
  ...                               ...
  dax_insert_entry()                dax_insert_entry()
    xas_lock_irq(xas_A)               xas_lock_irq(xas_B)
    dax_associate_entry(...)          dax_associate_entry(...)
      /* mapping =3D=3D NULL */             /* mapping =3D=3D NULL */
      dax_folio_init()                  dax_folio_init()
        prep_compound_page()              if (!PageFolio(head))
          __SetPageHead(head)               __SetPageFolio(head) <-- race

Both __SetPageHead() and __SetPageFolio() perform non-atomic RMW updates on
page->flags.f, so either PG_head or PG_folio can be lost.  A delayed
__SetPageFolio() can also clobber concurrent atomic flag updates such as
PG_dirty or PG_hwpoison once the other CPU maps the folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_fol=
io-v1-0-ee31b3b253a3@nvidia.com?part=3D15

