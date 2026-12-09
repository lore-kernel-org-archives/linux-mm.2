Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F31BD606A692
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YyK/oDU7
Received: by kanga.kvack.org (Postfix)
	id 429716B05B3; Wed,  9 Dec 2026 15:34:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 400576B05B4; Wed,  9 Dec 2026 15:34:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2EF6C6B05B5; Wed,  9 Dec 2026 15:34:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B1EAE6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:34:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3765AA056A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:40 +0000 (UTC)
X-FDA: 85525597920.04.55DAB5F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 75978A000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:34:38 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YyK/oDU7";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796848478;
	b=m2N541BaymldcF1krEWqdOGG6/2voikvPLjoa+oB9eAVkjjTVgYaDGap1l45I4thT/y9Qf
	+DauR1CFqsW/ozTWvBNq86v7P7jIILBMoPKCykItTog7lK/0zyVnr7KdKiOaOLPxPmKpVn
	AWVpabbuBvQEwo+3NGKpiXOCGdgYZ+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796848478;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Ly6Ix9w9W+VEpIAg+5vhDB6KZeEyBMtnT8eTGIPr7M=;
	b=x2Hm5Fgv6mlbREVBoAaqw/QbXb7kJHWozX1ZtvF3C/R6V9JtVGW44rQNdn2A0eeh+e5ROf
	h/+yRDh1pA81cRHxV1dcMnhp0RlSIE9hhrUjXR+51YCSmfVc2o8/l4y7x7w4p4/trCvmVY
	3N0pQdAREs3jxiSvjFt+6kfz1Ji6ktM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YyK/oDU7";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C844940893;
	Wed,  9 Dec 2026 20:34:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56C21F00A15;
	Wed,  9 Dec 2026 20:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848477;
	bh=4Ly6Ix9w9W+VEpIAg+5vhDB6KZeEyBMtnT8eTGIPr7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YyK/oDU7qWxVs2sLHJyEWjUroZsTuLcXpJaMZ7WPMaUDPUpJIztGR5e4WQKm8sIGi
	 Kv7PmfdvNUbBHh3Y5WoX0v2kGd/KF2SJxL2E8Jk3ecNL7Q9PhgXVT6u6RX7XBL6lnU
	 7iirkMK67IjF1gP6UtcD3TAU0NXIA0Q0YgpciT+zllIhrPQj/vk4tJNCGm7gkVsNCw
	 hFO4R8b35zkODAJhe1peKkwCF/mkIoYOQQ96+aiN2J1hZrRhX3ZjmXPyD5MpBFj0Q0
	 4MvAfkcalwQyXJ181g5fAtO/6/PdpNExP49IPJrffLFdsdmPuwEx4hfWs34S9uAKAe
	 pwKYgZ7CAx+YQ==
Message-ID: <sashiko-outbox-259615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] mm/memory: free the swap cache folio that a KSM
 copy leaves behind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>
Cc: "Michal Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Nhat Pham" <nphamcs@gmail.com>, "Usama Arif" <usama.arif@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261209193504.737094-4-shakeel.butt@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
 <20261209193504.737094-4-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:34:36 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ymntqkxgeo1cwh568aswybsmktjgjwmn
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 75978A000B
X-HE-Tag: 1796848478-651776
X-HE-Meta: U2FsdGVkX18IW3LSdlo3byqIs4A7NJmcisA06Id9AgujAV2lOz3r57be+GFjKHO5rYmIKUqZEfCVLsOcS5rSGpDq3oDQSzbPzasMcrpKcKQVuyoIfj9CTMPFFRKA93Ik8lj4mZcG8BfxvtA1dvBeGGIIFsIrghUXo0Mh+spLnccN63IrbQDfNeflnQ2poN82K6etwFO4cVp2Lt0PiR6LW7wYPwo7OQNu0MLVHAACbxXxz1vxmQCMjiA9uDD1XQLRdcBAL7ogiSIaaXMN135b0PABqP0Rg1y7LuSH8yDCdl2MOqoujRVu3a3b8te0kn2uV9yANAIbMOOUS7ZQy9GeQkjKErNBa15JLPTcSJxDd2c/Ga9HRepz88shLCniJ59hKM86V8ilCpGwviJItHpc6QhoiLPQL05xbNJ+KI3KQDgFEr1xk6mUIVeBte4d+SsSxFjJZNi2obqVPOOOZo72Exbs9GUGsPB4/ZpoEUELFlJfG9D6oSODIrpRx7FA5Ldf/nDKIfYiVxvw/dM2ebOusvI8BId7MI4GcSjs75iocmMI04AjoUmGEi2M0d6eCSA1zGkF/d2QKlNI6TCohBpEbpOKeaRrOVG/Ao9CJKllCfg94y6wMzgKsBE1eTrZlztWqu9gBWXkZR4bTT2hjlq3N1S9X8fIy6gCuZdu5ZgExhjJKs3CZFSRBbWU7rE7Vm9u5tBD4e85UPeSCluAC7BllzuU8CkhT3qCLwIdqw5s1ovUZdW1FT+hSMdz9sJiY+heNoAQ8LDW30/zwdSJQLSQcjqY5I7kyxz83GkKfZoZCeqFeoJay85eDx4Pe98NL5glJZSO0XZF7X1mJMq5YHe9lj57jB3Z2GHLLHj86eetjkdpUNBI+/kqRJ6J1gIjBgArl4dxUQdYIvcTjnlOqRR2uAagyj+HJ8vASF79TzIkFMs/gvduYi2XvxQ8cS6eIQDGBHDRzgtk6pOpEk9SpgY
 /DLNpvaE
 HcpiQNrh9OLA3JeE3IabvVfkaojsGVxJj+tqJh2v62c7PcfJHFTxSuGffOd9doXn4QPtuMBqLI8kpb/z+MuVU8S9i6uwXnKzUD7T+HyvUsT7GvvPl3bsbSsRWyoRIecPWIN+5O4ACEMeVo92MhLFv7d9/lEeeS5sJeA3Z4ea2YdtY6dmUNNC2zoPKLFaN8eWbp/tVYoNO+jsnwG6JmLsR9eomdO9NFuPMcj7VIFD6wLnC9OHLe9jGuczFhiTolCah2ogajFC5J63cWWlKIE0irIrBl9D+z1vVMNOSaAnE2gcD59eI2RQ5+PKcgtiLwGco4/PNeYw+kSPc+l3IuMKD0kFQrp+ij6R7R7qqQdbqa8T2xJ9hsNDlYsk1V/14YBZYYteOqy+rCVq0xUhXbr/VcY81KzT3+fTVyyEhRy25DOckOe2I+XDUJ6I6ew+DKrW13DkAlvRy8VCZfFkPvX/kUHDDKdFjU5m4G8UjSWieCg613+e7ASl5nydh37DnVaHhUFGCAi8r9yLwO/PYJ5uHHnq+F4kJJlMQRGke+wCucpkl6D1MAuGEzhBuekNZkOvTL367V9tbOXWrFgWjOw3VLbopP7aChk0p+mLGq7vtC5Ze20jzbFJ+uSlNyV81e/f8q7KAEfiugi0FEq1zlS1bhfucjUDNqdSI5JSbvRCRy7VnUC8W6jIF+DDKRb3OL69bXj19ZmwD62ku1Az2bJPyvcVs3r3ba6HJFsrC/PHLmPrjQtuTquRO5b2r+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memory: missing smp_mb() before folio_free_orphan_swap()
  in do_swap_page()
--

commit 1452fccf6d1b472a2f3ffae7795d0580ab1940ed
Author: Shakeel Butt <shakeel.butt@linux.dev>

mm/memory: free the swap cache folio that a KSM copy leaves behind

This commit calls folio_free_orphan_swap() on the original swapcache
folio in do_swap_page() when ksm_might_need_to_copy() returns a copy, so
that an unmapped swapcache folio with no remaining swap slot references
is freed instead of waiting for LRU reclaim.

> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c6..5bde063857f7c 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5369,6 +5369,12 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
> =20
>  	folio_unlock(folio);
>  	if (unlikely(folio !=3D swapcache)) {
> +		/*
> +		 * The copy is mapped and the slot's count was dropped. If
> +		 * nothing maps swapcache and its slots have no references
> +		 * left, only reclaim would remove it from the swap cache.
> +		 */
> +		folio_free_orphan_swap(swapcache);

[Severity: Medium]
Is an smp_mb() needed between folio_put_swap() and
folio_free_orphan_swap() to prevent a Store-Load ordering race on
weakly-ordered architectures?

folio_put_swap() stores the decremented swap count under ci->lock and
exits with release semantics only.  Nothing between folio_put_swap() and
folio_free_orphan_swap() (including set_ptes() and folio_unlock())
provides a full memory barrier on arm64, riscv, or powerpc.

folio_free_orphan_swap() -> folio_swap_orphaned() then checks
folio_mapped(swapcache) with a relaxed atomic_read(), which can be
reordered before the swap count store becomes visible.  Concurrently,
the process holding the last mapping of swapcache can unmap it:

CPU0 (do_swap_page)               CPU1 (last unmap of swapcache)
folio_lock(swapcache)
folio_put_swap(swapcache, ...)
  swap count =3D 0 (release only)
                                  __folio_remove_rmap()
                                    mapcount =3D -1 (full barrier)
                                  free_swap_cache(swapcache)
                                    folio_trylock() fails
                                    swap_orphan_defer()
                                      reads swap count > 0  <-- skips defer
folio_free_orphan_swap(swapcache)
  folio_swap_orphaned()
    folio_mapped() -> true  <-- reordered load, skips free

Both CPUs then miss the orphan transition, leaving swapcache orphaned in
the swap cache (retaining its memory, swap slots, and memcg ID) until
LRU reclaim frees it.

Adding an smp_mb() between folio_put_swap() and folio_free_orphan_swap()
(or before checking folio_mapped() in folio_swap_orphaned()) would pair
with the barrier in __folio_remove_rmap() and prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209193504.7370=
94-1-shakeel.butt@linux.dev?part=3D3

