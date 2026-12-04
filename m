Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F136F606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbPoupcY
Received: by kanga.kvack.org (Postfix)
	id 15B6E6B05C9; Fri,  4 Dec 2026 17:09:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1329A6B05CB; Fri,  4 Dec 2026 17:09:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1E376B05C9; Fri,  4 Dec 2026 17:09:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8AC7A6B05C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:43 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1C84780628
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:43 +0000 (UTC)
X-FDA: 85507693446.12.26D365D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 53C0FA0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:41 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bbPoupcY;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422181;
	b=6afFGnv4/YDktx/Go2EoUQ8bJLE2FdLjZBHpIrodM8cjNJzwxoxdc3ckEraWiDOBirMIzI
	YNNIPMguIiJoFnUKKW8DuiyJKkmilHPazFM6lyUqqPhHx6N6eXJBkxFcxxBg/IF4qq5qEm
	M0a5KEJJURA+GTrbzw4ls7bf2UxBgUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422181;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GdSlS3xtQtMhsgmJYwxKW1aCD+467Nz+KfnOmLS1vB8=;
	b=coGHEoe7C5jW46/sF41z8dTAhFUnwT/l/dfsJndQSxmmKZp8qMDyXGeUUMj3Sp3S0nVgIN
	B8Foy2n3tcZ8jKaCK4tuU2AVQSW8KAl/b+kaKsJyrhugW08mGNvG36n8+VbJ9bZNCAROjg
	3bqp10OrSVlJI2r9fkSwnQ/UYqf1pjY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bbPoupcY;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A817445400;
	Fri,  4 Dec 2026 22:09:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2FC1F00936;
	Fri,  4 Dec 2026 22:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422180;
	bh=GdSlS3xtQtMhsgmJYwxKW1aCD+467Nz+KfnOmLS1vB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bbPoupcYUvGFyoZHrDpc7d9WzL4MIbwh8NlJpHqLRard4eAkVvzsydrtQ+Yp/418H
	 27m2jBbyGLcMQgW4ZT1m7CubHdmLiKCvAqOYJ+Fsn03UFO+ATDyVKJY2ntmiLwnY/6
	 WzIVHz/ymNd4MazHiuzH4RF8EKA3Rd1c6SZiOD0TZtT3cm5VTQv6TWdF6qWAaMPQez
	 O7IYQVB79lKoqnBZoJGQtxMPNslIL86DjDL2V2zr6afUzcc9IS7LIMY0m9I8sVq29j
	 zqgIA0bLSrFQDY233PPkcMChJi9ExMfy2m/Md0WgP6K/XWb3ePrmHj9Q9hLfFHfHZt
	 SlFmp27pWo15w==
Message-ID: <sashiko-outbox-250737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/20] mm/swap: reclaim physical backing through
 reverse mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat Pham" <nphamcs@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Michal
 Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Arnd Bergmann" <arnd@arndb.de>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 =?utf-8?b?Qm9yaXNsYXYgUGV0a292IChBTUQp?= <bp@alien8.de>, "Jeff Layton" <jlayton@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
In-Reply-To: <20261203220010.1302207-20-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-20-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:38 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 53C0FA0009
X-Rspam-User:
X-Stat-Signature: r9ea8xco6gsqdjsttwgzuwor8oz16h6d
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796422181-100444
X-HE-Meta: U2FsdGVkX19CZDbXt7W5fMaQj4MlM20DMnUT1D1WvoVxjO2PD7k7PV6VmlgPAsYMeGYi6BQY8AjltCM/R5vdeSxHjMNkL4xloXBe8oLSz2B5oKvy/BVjUSWubGtPsjBNppMymExguKuFd0ubHSHHRcWbPK3BuVVtmaceQq5duv66/1MJ2qm3dE3TZnYPSuiCsUf0ymG0LiXN1ZdkDIcwF3F4PsHmMeh5CLeHdamv+0ktOVvc/6l35G7ewhk9E13CFOrmbYrQJtdXZveH1COO/b74qEFP9+P2qUFMDPIDmV/dUnTh2rucV7R1vEPvtTN4K0UAXRzN8CdgHJT0me5jMdh6xn0hTZCr/rB4AAaf3mfH/td/MhAx7ttCgYT7JFumYZ6CEPPe61+LI3+/60oTMVaGBNTXMvrzx+6IwRmW3LhmXFgpjI6qcdEyKWA1Ux0S/6lNVzJzAo3S+TsP5HlIED+lT+pKr4ZwQy6HEE2RTO0T+iuiLV6shPV9L1GB3DUEXiIM4RPFgm/J2HIJtuHQUSsQVRuEcj1HK6WsS7wx4lZj03oQJnH2Ow49D7x6EYesNNUsHnuvh+g0quw3d3mmnewe52nNeXgrs/hSuphnr88pQ/Vi+nAGqhya2BmFtUA295VzL6SED5ruI4J5UIgTLSu8Og1K+3kjM6h0Ur++K+IW/YtsZP577gAvbu3RkEr3Gw3gPMLLDCMrpdyZfo+7xWpr7FuV5Edbi+SJV8bjaomlL5r2WcxdP3wpRSIF25zMo+FY3UGrAB1FdLoQ7yIeBEtkGvZ16F5JYpiS6X872KuJ4I0fxDA4G4JLZKgygSdWsrdHH0MImTc8FTC8KkG3t5FIsAStUMlWjmP0MdRLgcf4+J+HEcp7AGSGKiIJQQf3JLGjswHDAABzvGLPcLJDj3cdLtirFGBBW2+eIZ+zI6Vvl5CavWfcJy7Babx3rSDPkHCmNJBnGH8WjxR+oAy
 212otJPk
 KBmNiR21WfF2MYLcKWGnw3ECdQodWTFOKfM4jDiCAKc/i2AfRuUeUsasj8PjSJ1W2mTIL0LEWmIbx/zjkMzHaaW9BDzGo6JBgY9A91NZ7RYpVmWJk39xxwvYv9s8uZirh4B5PyVdLXkTg8wTjiOAtrg98m6ejs8BpsTUligHpQGPZrYONplIokjG+mT0tSqRZzYI3rWh58GFRfEZLpIuDbeELqsdtBxK6gZYzFSWW/0Fn7fja41caJaSiKTf5umBvRl2x7nYQCTX+cc3lXkkvdnmi0ITCcCWLdhR66FElf+WSL4mbHcYB2tGpC+JzGxKHBbO48wYNNZkZrEZhMMcZIQgBFzCQL4XVEnnW/2NZNbHdpw3K57h+HHxrlWgGGyXqh6nDyghqPbkrtuBv0kH1sx2iZri6WHBoxYhzedHorxJhtuYqLbIyupch+dTXWA5jeYRxst33C/U2xI7ZnBcl5VmETnG6KPK1Vgcnx6EvGt4FFt9c2kGyrbmx3OViHUqIDzjkXe94EUNc1IHglq3Wb7cVjeKueGtbQIx9mrV6KmdkRreslL6gzLKd4MenpNym8l3U0tixrcGhFJ7AKbwZZdlMi2BDSAC4C4tzuvXWnG03PAZMiJPuvQcO5Yi78SXj0bt5TRnXnzttfRkhUoUiETlEIGrzb0oqyA4sajzgmacSp5YebJwinR84+ybgiBUuJPgtBU9hm3vwT8Xy08mZ1Cfr9cn+Yzktfq72PBQuS/WP8bc6hM/T0+bY21N04zC0M87+V4qD6b6KwRmaLIFNG6VlyDdi+lhfkSoswd4PpOfZZ/3bxpFlFrH2lNb/ix5G4xZb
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
- [Medium] mm: folio_realloc_swap() omits SWP_RMAP_CACHE_ONLY on
  zero-count vswap slots
- [Medium] mm: try_to_reclaim_vswap_backing() returns 0 on trylock
  failure causing retries
--

commit 52440fcbb69abc8d4e57c8cf9a12927331e6d4fd
Author: Nhat Pham <nphamcs@gmail.com>

mm/swap: reclaim physical backing through reverse mappings

This commit switches physical swap range and full-cluster reclaim to
identify cache-only slots via the vswap reverse mapping
(SWP_RMAP_CACHE_ONLY) and removes the unused TTRS_* flags from
__try_to_reclaim_swap().

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d71fccce5ae31..3f6c56c51c2c0 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -1014,19 +1002,13 @@ static bool cluster_reclaim_range(struct swap_inf=
o_struct *si,
>  	spin_unlock(&ci->lock);
>  	do {
>  		swp_tb =3D swap_table_get(ci, offset % SWAPFILE_CLUSTER);
> -		if (swp_tb_is_vswap(swp_tb) &&
> -		    (swp_tb & SWP_RMAP_CACHE_ONLY)) {
> -			vswap_entry =3D swp_tb_vswap_to_swp_entry(swp_tb);
> -			if (try_to_reclaim_vswap_backing(si, offset,
> -							 vswap_entry) < 0)
> -				break;
> +		if (swp_tb_is_null(swp_tb))
>  			continue;
> -		}
> -		if (swp_tb_get_count(swp_tb))
> +		if (!swp_tb_is_vswap_cache_only(swp_tb))
> +			break;
> +		vswap_entry =3D swp_tb_vswap_to_swp_entry(swp_tb);
> +		if (try_to_reclaim_vswap_backing(si, offset, vswap_entry) < 0)
>  			break;
> -		if (swp_tb_is_folio(swp_tb))
> -			if (__try_to_reclaim_swap(si, offset, TTRS_ANYWAY) < 0)
> -				break;
>  	} while (++offset < end);
>  	spin_lock(&ci->lock);

[Severity: Medium]
Can a concurrently locked folio cause cluster_reclaim_range() to keep
scanning and reclaiming slots in an unallocatable range?

Unlike __try_to_reclaim_swap(), try_to_reclaim_vswap_backing() returns 0
on folio_trylock() failure:

mm/swapfile.c:try_to_reclaim_vswap_backing() {
    ...
	if (!folio_trylock(folio)) {
		/* Unvalidated: the folio may not even own @offset. */
		folio_put(folio);
		return 0;
	}
    ...
}

Because the return value is not negative, cluster_reclaim_range() does
not break.  It repeats swap_cache_get_folio() XArray lookups and trylock
attempts on every subpage of a locked large folio, or frees and
redirties later folios in a range whose post-loop check will fail.

swap_reclaim_full_clusters() hits the same 0 return and advances one
slot at a time with full ci->lock unlock/lock cycles instead of skipping
the folio.  Returning -1 on trylock failure would at least let
cluster_reclaim_range() break immediately without relying on the
unvalidated folio size.

[ ... ]

> @@ -1070,16 +1051,12 @@ static bool cluster_scan_range(struct swap_info_s=
truct *si,
>  		swp_tb =3D __swap_table_get(ci, ci_off);
>  		if (swp_tb_is_null(swp_tb))
>  			continue;
> -		if ((swp_tb_is_folio(swp_tb) && !__swp_tb_get_count(swp_tb)) ||
> -		    (swp_tb_is_vswap(swp_tb) && (swp_tb & SWP_RMAP_CACHE_ONLY))) {
> -			/* vswap slots are abundant; never reclaim to reuse one */
> -			if (swap_is_vswap(si) || !vm_swap_full())
> -				return false;
> +		if (swp_tb_is_vswap_cache_only(swp_tb) && vm_swap_full()) {
>  			*need_reclaim =3D true;
>  			continue;
>  		}
>  		/* Slot with zero count can only be NULL or folio */
> -		VM_WARN_ON(!swp_tb_get_count(swp_tb));
> +		VM_WARN_ON(swp_tb_is_shadow(swp_tb) && !__swp_tb_get_count(swp_tb));
>  		return false;
>  	} while (++ci_off < ci_end);

[Severity: Medium]
Can physical swap slots backing a zero-count vswap entry end up missing
SWP_RMAP_CACHE_ONLY and become invisible to physical reclaim?

SWP_RMAP_CACHE_ONLY is only set by swap_put_entries_cluster() ->
vswap_mark_cache_only() when swap count drops from 1 to 0 while vtable
already holds VSWAP_SWAPFILE.  However, folio_realloc_swap() installs
physical backing (allocated with SWP_RMAP_CACHE_ONLY clear) without
checking whether any virtual slot already has swap count 0:

mm/swapfile.c:folio_realloc_swap() {
    ...
	for (i =3D 0; i < nr; i++) {
		pe.val =3D phys_entry.val + i;
		__vtable_set(ci_dyn, voff + i, vtable_mk_phys(pe));
	}
	spin_unlock(&ci->lock);
    ...
}

On the disk-only (!may_zswap) path, folio_alloc_swap() calls
folio_realloc_swap() right after vswap_alloc() while swap count is 0.
If try_to_unmap() fails in shrink_folio_list() while swap is not full,
the folio stays cached with count 0 and SWP_RMAP_CACHE_ONLY clear.

Because swap count is already 0, swap_put_entries_cluster() will not run
again to mark the rmap.  Those physical slots are then skipped by
cluster_scan_range() and swap_reclaim_full_clusters(), stranding
physical swap capacity and blocking large-order reuse.

Checking !__swp_tb_get_count(__swap_table_get(ci, voff + i)) under
ci->lock in folio_realloc_swap() and calling swap_rmap_mark_cache_only()
would keep the rmap flag in sync.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D19

