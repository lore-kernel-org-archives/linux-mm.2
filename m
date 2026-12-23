Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADA1D606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lczszi1y
Received: by kanga.kvack.org (Postfix)
	id 7B8DD6B05B3; Tue, 22 Dec 2026 21:53:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71B8B6B05B4; Tue, 22 Dec 2026 21:53:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60A816B05B5; Tue, 22 Dec 2026 21:53:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 345666B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:53:06 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C742EA95C0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:53:03 +0000 (UTC)
X-FDA: 85573725846.20.1D729F1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id C832540008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:53:00 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lczszi1y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797994381;
	b=2KhuQnOBUwYJumW2v5b1VaIELaEQZkHueycheqiUQLPHffo+1dI0iaQ2mqZmCmra/Tqqr8
	zlByITBzGI3iYBFWoeQg5MNM7xfWaEA0+UG8exKJT/pj69eElp2u4TJjrCGJ3j+Ae4elUQ
	yTQgZ2ba2dHMbBnDqpZhhyK3jJ/ZNog=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797994381;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AN9Hp5m+Evt+DRSV1Aus5kK2kbtLuvf+DHIfAhObYiY=;
	b=NyKGT6MotVoM/EwTBc/IjyIYA0VSelr/IcpYMlmSJOAtulZ8n/7KTNP7dPC0QBs10egMNf
	pfWlbqnS4aDcRYOqvU1dWYHDbwxGcE++RtroPVEdCYeW9qM+fhEnjGYINze0JfkJm4Fis0
	G+9BLou+SyIn7KpZl1zR3xOENDY+qYs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lczszi1y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04C8A4030F;
	Wed, 23 Dec 2026 02:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44DA01F000D9;
	Wed, 23 Dec 2026 02:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994379;
	bh=AN9Hp5m+Evt+DRSV1Aus5kK2kbtLuvf+DHIfAhObYiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lczszi1yXa+2kre339l2bBCP2fWqttUHyvLxpfS8l4f+iqE/O3DJEdxs8DX0CfIV4
	 t/f0dJSohymr1wGeVz9rRjf9iw9RrhcyqVQ3g+jSA6/OEn2y81wxChEn4wCRscTtoy
	 nFvxGf0JAyuORaQvnAvjGkdBl0I65JYg8lpgT7bsTPXLauMLexhjcqZHHpY5hogCZJ
	 jgmp/DRdfT6B1/52CTrs2kOOfIoblAjCNaBUR2G4zU4VC/q/QUK/avZTP1/9F3Cq73
	 iANXVqDnNwPIzKP8/JzbzzL98OmzBviDVSgcuFg9MfMR0W5DT/J9kZmMbyC3rsEDDA
	 gPy4NDiASwatg==
Message-ID: <sashiko-outbox-285300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/15] mm/swap: avoid direct reclaim when populating
 swap cluster metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Kairui Song" <kasong@tencent.com>, "Jihan
 LIN" <linjh22s@gmail.com>, "Kunwu Chan" <kunwu.chan@linux.dev>, "Kees Cook" <kees@kernel.org>, "Gustavo
 A. R. Silva" <gustavoars@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>
In-Reply-To: <20261222102026.16f384397572-11-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
 <20261222102026.16f384397572-11-lianux.mm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:52:58 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C832540008
X-Stat-Signature: 8fs7ndexecji8fysd99p1dq3kxm8bsw1
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797994380-296726
X-HE-Meta: U2FsdGVkX1/FLo+WsUYftt4kXvuufSzXkfg9YznEs6dLY2DYZ4DksqapN1yw3yYqNnoYImYIMG/ehS8T2SFXR5Yo53g6mCyMREog863zUD3cvRmJ3qoRx8U7K9ZROFtj9J6VmKRQcz8JJ4H3vp/zpGeQwCrIf2Fh6TR4Nd20p3f7I4NnI1u8hL7YYvtJ0OSe6YN1KkECE4Ym0/5ePGVr3lxtI/j+zNaAcT/cTR2SWOySw7+1rY0OJwhkNC8mvR3p3+GI5DghrNnpjZhL204J9Y0Ub7sAU62cJD+uTM69tGYL8Z94f676TcNu7IK4m/02lxcqAf3qCaBxVfkWUuW49UAOPJ6bBOAbdjnekQPBc/N9nQjP1Pw69ASgZfc8V2wGf1GbVw5Ql955bc4JGXBwF/JLoPnHMo7NB0Q/dcB0oA9V2NBwp8d1IBbilHSrCxUZcH9dX9XuWaDB9kh9KXOMm5ADZYN48UK5RGtONAZJX1vc5U3F7b+IOHMP4olFfXNa5/7X1l1XGwdMO/svAHQwcXkfEE+s7Hwa3o32H6Fga59IN4JXobcsK9EeStt0e7lQQ6lhhcMcGmt2D54CVMd34WSeY0wIjBRQYUO+xlG9OsvXnGHwXIye6aBx54yeh9qcouocIdwyLDqecgSjT8NhQY5bRGss1A+cgnguueGFL+W1qHguQhL+QqF9meM4tZWw/G0zVybJjKUwQx0W0BiHdN3KOjtFOEOaTNrs3j/LTN9Hxi1f2VgQnQTx+qdv7D54Emp7cfv5/2AgsZyWouVn6/RuOsx1IIKUgeh3Q3Kr0Nh4R1nHHjDEOWj+dwI2fuDx6dxp2HBB06V7libEmzUpglxff8CmY1i9Yl0oT7UTHO6wZhYxhXgDr97ezpkjSuiEVpd53qI1ZaCVoOeLKau9XEPbHiLXKBOhtKo0asQ3PWZw11r9g80GGva2l6M5F2Gm+KSy9pA2htQ/yqh6r5v
 k/NDkbCe
 nu6lRDFOMEeoIhz17q2bUwFGORCjiX9eBy0BheaD+xeCNJmCErxTvp4/tNOT2z011LIeHVAi+Ks4ja/GcS1kBWCwQPtFQN29glTMVB0c0hlgCHqrbWF91fuGmyMMgplGe8bGd2YyF00TOIpVWiyLQ0m8M1NRoH6XPwNcqyW/z1AzwMQ+QDVnswqkFOcbo7QGkY91d1roWP2n6cZ5u901z1gG+6e7uxQdab262z+HUQWmKyc9xjyfJIPtL6Eydv1kKQb5TnT3GfmT/6NmHQt4gtcsf1cINj4Um6DnqfQf/ZjNGjPnISWtv4ge54RJ+DGOay/6w0SfDQyY33xENYE+8wm30ZK3abbcNgXWwbQrla4OrtqJlA8tYHcI1lwTA8xDZ4IruTrFwCZDZk5+kGc0KX2cd6G4o76VKueIkMYNUAdUw3Z4PByCriFaBvMoCOyzwMGw+J64JqUAI7kn/81nXwcfziIRrV74s1i2+wS/Yov0ijKgFw4f9OgnPQs3bHb4kAU/4XiXi5oHlm/snJsxnTPAJSMjKn3di/f070FNQ6wC1yXfSom+//iFjesKchAgCWIw6i5oWWCv6+rz8Xyj9c6NrTiOkvs3JSE7xJkxq3/DA16uyAN6wNanqDQ2Mv+quhee+b16fehmPVOS975kzA0p2N1AVEOf3M5vrbo+SJaOScX4o+B4gtfkg3DMsSl7Qh31AEwD4UjlPFZWs9C8RzZ8WZPnGXeU22pQ/gXWdeSTec8n6F24GaVBbgLprvnSKK0NmtRwlrO9DXnG2FoL6tDfkqljS88PTiOBWIl8ys0k8RpqakPr50TB8I94ykknYkpGo1j3vxR0y00m7jOwgwveKCkm7IFg8U6bT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/swap: redundant lock-drop retry in swap_cluster_populate()
- [Medium] mm/swap: clearing __GFP_DIRECT_RECLAIM regresses hibernation
  swsusp_write()
--

commit 2177c7346e7363f343c62c3110b6d79718325fcd
Author: Lian Wang <lianux.mm@gmail.com>

mm/swap: avoid direct reclaim when populating swap cluster metadata

This commit clears __GFP_DIRECT_RECLAIM from the fallback allocation in
swap_cluster_populate() so populating swap cluster metadata does not
reenter swap allocation through direct reclaim.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 4eb0adc6522e6..ea378222cc11d 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -589,13 +589,15 @@ static void swap_cluster_assert_empty(struct swap_c=
luster_info *ci,
>  }
> =20
>  /*
> - * Allocate swap table for one cluster. Attempt an atomic allocation fir=
st,
> - * then fallback to sleeping allocation.
> + * Allocate swap table for one cluster. Attempt allocation under the loc=
ks
> + * first, then retry with the locks dropped without entering direct recl=
aim.
>   */
>  static struct swap_cluster_info *
>  swap_cluster_populate(struct swap_info_struct *si,
>  			 struct swap_cluster_info *ci)
>  {
> +	const gfp_t gfp =3D (GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALLOC) &
> +		~__GFP_DIRECT_RECLAIM;
>  	int ret;

[Severity: Medium]
Can clearing __GFP_DIRECT_RECLAIM unconditionally regress hibernation image
writeout in swsusp_write()?

During hibernation_snapshot(), kswapd is frozen and pm_restrict_gfp_mask()
clears only __GFP_IO | __GFP_FS so swsusp_write() can still do non-IO direct
reclaim.  swap_write_page() calls alloc_swapdev_block() before draining
in-flight bounce pages with hib_wait_io() and without PF_MEMALLOC.

With __GFP_DIRECT_RECLAIM cleared, __alloc_pages_slowpath() wakes the frozen
kswapd and fails immediately, aborting hibernation with -ENOSPC when clean
reclaimable memory is available.  Using GFP_NOIO (or keeping direct reclaim
for hibernation) avoids recursive swap allocation without this regression.

[ ... ]

> @@ -613,9 +615,11 @@ swap_cluster_populate(struct swap_info_struct *si,
>  		return ci;
> =20
>  	/*
> -	 * Try a sleep allocation. Each isolated free cluster may cause
> -	 * a sleep allocation, but there is a limited number of them, so
> -	 * the potential recursive allocation is limited.
> +	 * Drop the device and cluster locks before retrying. Metadata allocati=
on
> +	 * must not recurse into swap allocation through direct reclaim: callers
> +	 * can retain outer synchronization across cluster population. Restrict
> +	 * this request instead of granting the task PF_MEMALLOC, which could
> +	 * give allocator hooks and failure cleanup reserve access.
>  	 */
>  	spin_unlock(&ci->lock);
>  	if (si->flags & SWP_SOLIDSTATE)
> @@ -623,8 +627,7 @@ swap_cluster_populate(struct swap_info_struct *si,
>  	else
>  		spin_unlock(&si->global_cluster->lock);
> =20
> -	ret =3D swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
> -					     GFP_KERNEL, false);
> +	ret =3D swap_cluster_alloc_table(si, ci, gfp, false);

[Severity: Medium]
Does dropping the cluster and device locks to retry swap_cluster_alloc_tabl=
e()
still serve any purpose once __GFP_DIRECT_RECLAIM is cleared?

Masking ~__GFP_DIRECT_RECLAIM from GFP_KERNEL | __GFP_HIGH | __GFP_NOMEMALL=
OC
produces GFP_ATOMIC | __GFP_NOMEMALLOC with inert __GFP_IO | __GFP_FS bits.
Because both attempts set __GFP_NOMEMALLOC, they share the same watermark
budget, and waking kswapd is already safe under the locks.

Dropping the locks under pressure allows CPU migration and reopens the
CLUSTER_FLAG_NONE race window.  A second partial failure also queues another
call_rcu() deferral of an order-0 swap_table folio and triggers warn_alloc()
since __GFP_NOWARN is omitted.

If direct reclaim is not wanted, a single locked allocation with
GFP_ATOMIC | __GFP_NOMEMALLOC | __GFP_NOWARN avoids the lock churn and dead
flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102026.16f3=
84397572-1-lianux.mm@gmail.com?part=3D10

