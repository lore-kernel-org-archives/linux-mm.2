Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1262606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc9j5fh9
Received: by kanga.kvack.org (Postfix)
	id 0ADAA6B05B5; Thu,  3 Dec 2026 04:26:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05E046B05B6; Thu,  3 Dec 2026 04:26:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB5856B05B7; Thu,  3 Dec 2026 04:26:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C15826B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:26:44 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 57C6C405D3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:44 +0000 (UTC)
X-FDA: 85502141928.23.9F81A76
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id B53914000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:26:42 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oc9j5fh9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290002;
	b=GPRj53tlu7N8QpAs3T9//hB60PdaSsw7wefP3cEgJPsakcFTLc18suT9u1RjaWl5h1nI7P
	D0BZOG70y/yozNm+qzZ/HrUhHZzkB18c3eGs627/1SRSVLqH7uj1TuC1xpH7MAi7AcagAP
	GNv6ifVxoJU2OpveBwlAsnCg4Z/z+QU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290002;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XHMPx2x4BOPZSf4uRdAUpSK3AsO/OmBiW7dV+D+nVGw=;
	b=OhTvmg1vyr0YGk/aqH29sWEZppLtseDeTjxQCFyJ/98X6fs3KTw3LRCHmwbOujlglzdi/R
	+B9TeIv25qgoBQ/+GNgO0WMGerwFH7DmIzxuVs+osL9Ac2H+8TfzkDyxO7+qAtM52msoLv
	nYCQIItAiaXsglNRYDgtZaY7+rRH8/Y=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oc9j5fh9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9667625C7;
	Thu,  3 Dec 2026 09:26:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58001F00896;
	Thu,  3 Dec 2026 09:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290001;
	bh=XHMPx2x4BOPZSf4uRdAUpSK3AsO/OmBiW7dV+D+nVGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oc9j5fh9YEqjA9HdBpcyT/22nVwND/Vqql8MAX4M/lLDPgkCV4BrSv2m0wL/qTGoU
	 Y6lqDmwcAqKUNxUcvKF6U2lYy+dD3NkB3gPSfe2PsCRSILTSirb66Z1727AVBGkhHw
	 zxU7KtYQmfaoQ4x2kQCXWRgtRR/ijeCV8vJ2wCf5ZcHEgH9JNsLgU8i7//Iy6DbQMS
	 5+s7tusybt6Z0DhubGj5yM2Y+ddSWWn8+gtY2EWxRgFZx5MJ79hgSAxlAxCk3h+IIO
	 /LrNuw93mohNQwcZfEF+n2zg+FLL/Pw9SvN31khwawBh/ePeJcvJCirh2nvj6XQiVS
	 Ik8YfC0fJyJuQ==
Message-ID: <sashiko-outbox-247456@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wen Jiang" <jiangwenxiaomi@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Uladzislau
 Rezki" <urezki@gmail.com>, linux-mm@kvack.org
Cc: "Barry Song" <baohua@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Anshuman Khandual" <anshuman.khandual@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Leo Yan" <leo.yan@arm.com>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Alexander Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Wen
 Jiang" <jiangwen6@xiaomi.com>
In-Reply-To: <20261202091212.363755-3-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
 <20261202091212.363755-3-jiangwenxiaomi@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 09:26:40 +0000
X-Stat-Signature: bq7qzuajkqc55euj54eg8adhsqshw4fw
X-Rspamd-Queue-Id: B53914000A
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796290002-183707
X-HE-Meta: U2FsdGVkX1/ZJTr2nw6YTcdCIPUUQz5Nt24NzSeWjrU8mNpRMeWIcc1UJafM1qP2KHEc/tMyLEbILkr7aRgJYrTwDn7P8fcsZtFfoBsrluyyFW5lmTEzvyR8OH+xslgYQnI9uuJrVhLjXJRZiGxf33Jr1y2dOykMYWeK2GDI0B6s5+iSp70uuq97nDd3I4E2eFqN+rM4+aJMVd7AvA9IyLjB014OdEYl7GiKLNoUr5JGDHaroG748Nm9uKX4kDb5rEZpZUKlnzetVB0nJL7xvonblce692DxGrtJqhjv+ykadjw7xyTlQPJPpwK0Ui+2T9DWL670saeO2vvS7uCnmYvKbROI7ogTN9HmJd1/c0YzOx+RS8lWIqy2UCZrkWdjXge33VHOVB/9Hj8P30zbOR+rWLueJFyUD/heFyMVf37xldKhlOPTYP/Zub66q+LeTglDVtz77QghIGHXB/ylDis/t6mQLuANVNFUqaUdBpeTuUqWlhL5ElvQ6dLssxru7YdsicR0dksA4uWGMpoab3fj3dI/1WDMaKiQdab7GqEJJHHLglq3Cx1yruccNR++8dwNk1N8Io0HUqmoVKlUjCWy6liIzwthUQ61/syf/7CvIrzo2m82yQ7wPeaIg4U79KUV4zr5oXgtCfV6yWueF1ZqTaePX1lEBusKENBFffkTZI60/HdEKvR2kAmpxHQAbw/EdmBVjO2gfD4ScoUN9MfumqTsvNfNZb17HKteNAFcggiSfM/5LildoUhk20I28uENn19qzyscnB262WXWgVzdkG3ybnKl/ms68u9yKuBEZQbZXHQru7Qyrtu8s4KwlZ6UBhD1+DND0pNWrc4gGyGyotiqwdt0QWNNZOq+vxtuR8FviDQ4apudHDsXtTXQAp9C3AoBM2TAMZ+JvOIZA6vuzbtuy8tGD7b8+pNsnyFTttco7EyTTBLKbB0ARukabYFj3+RwwlWga7r7V34
 UhVRBiR1
 aKJdD+ibBTVH15KSVbG4Dhk2+8pZxexTIDrERAsFMiuXzBCjZPweYwqkp/gKPza65L6oYKepPhDUwyeRlpT92GlFALYXMdHrXNNdC039pHrW7u3kvobGDvUcf66wUigAkWq4Llci9dnKWNHiwmWWbP0ycJGqXMH+NcAjfsXvOVh9hUKKQsKs5rJTdL/sy6+WsSdN7vCMe3zhpK0WHthPICQNIaGxI+1yq1Qg7YuaaWb9+QQNl0hMRx7+hERTNJ/BortVt0vj5rkVRkAza1W2L6XEoEmp9p0YjRp4PKdXWBjRQAr2JXN2L3ONbdYztSueyH+1PzTcXqrkWqEelOp7/HOmcN+Jr0JOc32vfd51ac3WU84EvT2gwBvEbiSvzcqmWAFT5RS18BvWJHg4bvh2QvrkrBSKiZ5XVKpKTBLD0hSZng6NtK1Xd4Q0m1d1tse6hKy6J8sJugqdwpWD/FBvo5Q9rqZY1z3kilfbHLbC2a5+9D6pqpen6xf58mte0X0NmbGmw/jRFrrpZAcJC9kiltGAs5p/bD1NqQCe/1zJnOqOUO8hZ4g6NtYSQ1OthlufbAPr0D7Nd8wgHGaSWpboHBqarOW/WgjObEmQYlzMmp4Or4mBPR/fQpCu7N9Aw3a1ADaKJ5R0lo7eAUALDRVYFalFgr7SEnMeIzAMbRNZQUhNuPrCHDzdKQjDzvGVx3cJPsEx7lnXBx2Fq+T/QAc0x3zXpynFl/FbiB2XebnorysJrIJ7JLmPnVtTQrqSTFLk42D9dP50M8oQHf588kLDGR+6DCaErB1p2TJmGo3Psl7y+GsoetJDXx5NndJnxN/4/hvHw9Ynalc77oTAkyieTWKRE9PbcW12dJx6ISFrkmK1KWOGZTQjy9u3zBJnRKWQOxSAf/ec9BapWUC9CcxTuDIHyZOOIYjdjicVyYI+zLqEOV3MT58sR8aWtxGNPzfW9WhaeoI+zypTFsnY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kho: missing VM_HAS_HUGE_VMAP and page_order in
  kho_restore_vmalloc()
--

commit d2fc3c17bc7bc213d515a16185a8e014dcf7b7c0
Author: Wen Jiang <jiangwen6@xiaomi.com>

mm/vmalloc: add VM_HAS_HUGE_VMAP

This commit introduces the VM_HAS_HUGE_VMAP flag to indicate that at least
part of a vmalloc area has huge page table mappings, and updates
is_vm_area_hugepages(), vrealloc(), and KHO to use it.

> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec=
_handover.c
> index 42c6609a1766a..c2d5823b498a3 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c
> @@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsign=
ed long nr_pages)
>  EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
> =20
>  /* vmalloc flags KHO supports */
> -#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP)
> +#define KHO_VMALLOC_SUPPORTED_FLAGS	(VM_ALLOC | VM_ALLOW_HUGE_VMAP | \
> +					 VM_HAS_HUGE_VMAP)
> =20
>  /* KHO internal flags for vmalloc preservations */
>  #define KHO_VMALLOC_ALLOC	0x0001

[Severity: Medium]
Should kho_restore_vmalloc() also set VM_HAS_HUGE_VMAP and area->page_order
when restoring an area with order > 0?

kho_restore_vmalloc() maps the restored range with vmap_pages_range(...,
PAGE_SHIFT + order), creating huge page table entries when order > 0, but
never sets VM_HAS_HUGE_VMAP in area->flags or restores area->page_order.
After restore, is_vm_area_hugepages() returns false and shrinking the area
with vrealloc() attempts to unmap tail base pages inside a huge mapping,
triggering a warning in the vunmap path and clearing the entire huge entry.

Exposing and calling set_vm_area_page_order(area, order) in
kho_restore_vmalloc() would restore both fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091212.3637=
55-1-jiangwenxiaomi@gmail.com?part=3D2

