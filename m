Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B626E606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jP+muhEN
Received: by kanga.kvack.org (Postfix)
	id B5C8A6B05B1; Wed,  9 Dec 2026 00:52:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B34D16B05B8; Wed,  9 Dec 2026 00:52:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4AB36B05B9; Wed,  9 Dec 2026 00:52:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28A616B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:52:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 892C8140306
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:52:11 +0000 (UTC)
X-FDA: 85523374062.20.167DD41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9FE1580007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:52:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jP+muhEN;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796795529;
	b=pLPWgHdNqhIpTJQY5k3c4df9J5956qHBeHSquazJG0BexJ1aixlSRxPsEH0DlH0orM+uCm
	qzGs2cs+lt1yMwcTvqwK4KJcvK/Kd9eZat0EHnjlqFRHok83L+PLI8khzky7t2bg1uux7B
	+UyaTwfXgElNdmV16M73tiAVzkYerK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8t3HRmx81+GXh83OiZ8k01/gDAmAsklxOPE/m2t7KBE=;
	b=2HfS/GAKx4xsKc/W0n0rcocIiW3eZlURud33STytJVRCLpf6jp4DKtevfeEw9VLWcKu42o
	ZNBjn76bO3AD7YNPmeUXGppuJbnMsbP2xsgBEU5XTdnEtjDA07y9m8cXNjo4Y4Y2GBVhVe
	R2fKU2SDRm+fEgxG/NApEbYoJw/sWtQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=jP+muhEN;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7589D439CA;
	Wed,  9 Dec 2026 05:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F651F0092B;
	Wed,  9 Dec 2026 05:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795528;
	bh=8t3HRmx81+GXh83OiZ8k01/gDAmAsklxOPE/m2t7KBE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jP+muhENhRoqoKLnprmwfE6UCvzqzoGCccRTlr3bxf3SyQo8+r9QQJWhBxmN751y/
	 HQuE2fC5hir82C6aPRLzkLdx/ZjGZX38C61FQFqXaDqG+DO9BSZ4Mhka9MzP3t9NM5
	 z++zWoy2YeGKzSkJ327xfEfxr+ms6SgExXD4PDoI=
Date: Tue, 8 Dec 2026 21:52:07 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ye Liu <ye.liu@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH v2 1/2] mm/vmalloc: drop VM_DMA_COHERENT from
 remap_vmalloc_range_partial
Message-Id: <20261208215207.500a98f5c4faf01ebc7fe395@linux-foundation.org>
In-Reply-To: <13fc687a-5573-4359-8410-1127112787f3@linux.dev>
References: <20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev>
	<20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev>
	<awMMuDowZKcMYc-8@milan>
	<13fc687a-5573-4359-8410-1127112787f3@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9FE1580007
X-Stat-Signature: 1bsy1h846chxmeh9rgdwd57emo3wezyz
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796795529-996051
X-HE-Meta: U2FsdGVkX18AydLj1NW3wswxrbn5lIDXYknXf2FfL1qUtDDxYpPAYHs8HgRvUQFFLrV1Mxmiuxq0koQMo4SoclvdyZNY2Dn2jH/2Vp9GcAWqV26Ap2/JUlgordY9Vo8H/jgwDSFpRPNWQwb9gDsTTgvV5o5JDoLk3X8BNi+Vcwn0Zo+IiTfNiWy6kKX1NSwyPN5LGijLlTSj+LdSoQtrvP5Cnhj2vi0m12rNTyzYf9lM1QeuDlMBtvz9EOjEjMH/3//HOP8JOBHbcuWdf5WBUSUSVtNsD3txxNc35ye50hqdyibSTc0H+fp3ifp5B+PU3OitiTDafCicnaOK18u0eyXnQUUUyJ7kDv0DKu+7AobHW8XdyBUDS5sEm1mLOxwLksqpVRMUX0BnO64g5J28b7gDc+iT7Pdrv4TRMd9AVfGhDh8FsI7zjc/fMsTirAwlkBhJOohAMQIWXhr/gSqL54LqWBpJCZ/t8pC+Z+sc6ROi89ifnE47jizEjuw9qVmnGdCuSKJweHRw0e8Nr8vC+L5Dq1QNhAfmzsKogBzqQ+/j8kxbPiTv7xl4iZOt12DBFmCUfTVLk4rsHLsV/1VqYtGsz/0/vZ541lprxCeXNlEMv2IbLnbQVvJoyasQnc2/C19lLPAlkj+3wnvUdLJPleToK+/rDXp+Zj+YlkDhvqcNbPuuf2alfNs0rQzs5t70yCZHcyVnHgunRHmMqj91UielNVu6uy4mR4YmkBniWILe+pwSXnz55eudING4Cghho91qc2fIvxymDgWPMFvipIz09COhth/vhzZd45sxyG73fST1vae6wGB6V6z7BPQoaFsPoCuoIc+4j7gXgCP3Csinfx69vm8nofer/3u+6Y9DixbEL0ePkhfMkGsKriihxPzC2OMHKb+OreoZ2WdLcPWw+D0k0G3WxxHA7NOxNNV/JTffXMF//8NzH58k5Dle5aRWw7igIwtHND1vDWp
 jEJxG1nq
 q+sQCTQk0Mh7VEah0norPW4M0dxKPs093pfRCkKDzBJYHzPSpw3I++oj/QNbO4TPzLRelkm/saylzaktgQ3tVjBNHLUIx+i4gW4cGKjYfAczsWqpt2v4hsJvExrnlrsu9G1JFk1KnQxycL75KcB3JvTKqmaHtY/69eqaMz5DPjqCdQquK7Tv0MSag7+PXwgBat1m/kw7WFkJ0kzv7k41fzSfvJWPV5ML1Ibeyj2ZXijlMx0AvcMraCw2ugyk8FQBQjTKjTkCdz1nEYdOtwXlhUv0sKJzmkvIMOX77P2G6hvjNIKG2G+iryt1srQ29ai0zfX75EoZsEF5ZNsx4FYgHPVXX7XK9N5J5OOr2ydPkAXkQCVPbIS5onIem5SE6xdoarm6/UKHLwR0IrjYYyUZsBBNXw2hVF9qtPphy7gxaQaEkqCIEhrSb5CaTzAuICgYP20LtkO0y4aTdxQWD6b9JnOXFB8+kKzV+xH1r/C+LkZP5WS3HRf+vsaW4HYIyScaa74egzmemCyzMDdUbm8mDv0S7fuM4XHBOIkWRFVCaSlexJ6VLNqHHRtmT/17TWQG3Fy9zTuiWy+mskqXM3M+mvRduXFdQhOxIicWJkTxjzf5MJavYybapZqbx07A6JLiV2kOamgGToXxa2uwMYLpkPJT+e5BWiqaG03VAgJm1sgkzWSqzF+/flUMuVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 10:07:04 +0800 Ye Liu <ye.liu@linux.dev> wrote:

> 
> >>
> > I think we should really clarify why а remap_vmalloc_range_partial() should
> > no longer accept VM_DMA_COHERENT mappings, because this change explicitly
> > disallows a previously supported behavior.
> > 
> > Could you please clarify why we should disallow this now?
> > 
> Hi Uladzislau,
> 
> Thanks for the review. Sorry for not making this explicit enough.
> 
> The key point is that "previously accepted by the check" is not the same
> as "previously supported behavior". No in-tree caller passes a
> VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
> use vmalloc_user()/vmalloc() areas with VM_USERMAP.
> 
> VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
> freed via vunmap()/dma_free_coherent(), so they should not enter this
> remapping path at all. The flag was introduced by fe9041c245196 as a
> mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
> requirement.
> 
> So this change removes an unused/accidental allowance rather than a
> supported behavior. I can reword the changelog to make that clearer if
> you think it would help.

I pasted this straight into the changelog.  Ulad, is this OK?


From: Ye Liu <liuye@kylinos.cn>
Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
Date: Thu, 29 Oct 2026 17:19:07 +0800

Patch series "mm/vmalloc: harden remap_vmalloc_range_partial against NULL
pages", v2.

remap_vmalloc_range_partial() passes vmalloc_to_page()'s result to
vm_insert_page() unchecked, oopsing via page_folio() if the page is
NULL. The NULL case never happens today because VM_USERMAP areas keep
every page mapped, but that assumption is nowhere checked.

Patch 1 drops VM_DMA_COHERENT from the allow-list -- a dead entry (no
caller maps a DMA-coherent area through this path).

Patch 2 fails the mapping with -EINVAL instead of oopsing if
vmalloc_to_page() ever returns NULL, with a WARN to mark the broken
invariant.

Patch 1 is a behavior change (no in-tree caller affected)
Patch 2 only changes a failure path that cannot be reached today.
The two are independent.


This patch (of 2):

No caller maps a VM_DMA_COHERENT area through this path: such areas
come from dma_alloc_coherent() internals and are freed via vunmap(),
never through remap_vmalloc_range[_partial](); all 13 callers pass
vmalloc_user()/vmalloc()-backed addresses.

The flag was added in commit fe9041c245196 ("vmalloc: lift the arm
flag for coherent mappings to common code") as a mechanical
translation of ARM's VM_ARM_DMA_CONSISTENT.

Drop it so DMA-coherent areas can never enter the path.

The key point is that "previously accepted by the check" is not the same
as "previously supported behavior".  No in-tree caller passes a
VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
use vmalloc_user()/vmalloc() areas with VM_USERMAP.

VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
freed via vunmap()/dma_free_coherent(), so they should not enter this
remapping path at all.  The flag was introduced by fe9041c245196 as a
mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
requirement.

So this change removes an unused/accidental allowance rather than a
supported behavior

Link: https://lore.kernel.org/20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev
Link: https://patch.msgid.link/20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev
Signed-off-by: Ye Liu <liuye@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>

 mm/vmalloc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial
+++ a/mm/vmalloc.c
@@ -5046,7 +5046,7 @@ int remap_vmalloc_range_partial(struct v
 	if (!area)
 		return -EINVAL;
 
-	if (!(area->flags & (VM_USERMAP | VM_DMA_COHERENT)))
+	if (!(area->flags & VM_USERMAP))
 		return -EINVAL;
 
 	if (check_add_overflow(size, off, &end_index) ||
_


