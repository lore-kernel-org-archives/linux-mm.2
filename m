Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C08A606A68A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+z2uxMg
Received: by kanga.kvack.org (Postfix)
	id 1F9276B05B0; Wed,  9 Dec 2026 09:40:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AA386B05B2; Wed,  9 Dec 2026 09:40:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C0306B05B6; Wed,  9 Dec 2026 09:40:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DA6466B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:40:27 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 465E81A0413
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:40:27 +0000 (UTC)
X-FDA: 85524705294.01.C150634
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 86144180008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:40:25 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X+z2uxMg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796827225;
	b=ZhdnqHqMXQXeKPJwe1DISgeDuouseRD0f5ezDKzCImURD8mdkN+9YWEMEo7IoRlc6f673p
	7pSV16O1R2xMjPcGCgTRp83vIiSs+b4nx2bIOmlM8DENwK/S0b2Fg5TQxnQ7FFRfWAVbo3
	sO3vJ3uv0XeD5RzYWxqw/jVyro6RmnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796827225;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eC9+exNWvIQs4apFO3YnDordvVCwOd0apRilGO6HFfQ=;
	b=IkEiPLEm3oQ1L10sXuUPw2JWVQXiMRNaZyScOw0VjsYoAtOxP9SbGGtsGQ5vbrH7GKLUie
	czVALYy4+WZD05bsQF0jjOgAj+8Hz8uqghviftXg+rZOf47n+e7QQ99j4tlg12VLH+YZUV
	zU9r98X+H/y5KCBdS0myhji7GFUbi1I=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X+z2uxMg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E7EAF401C8;
	Wed,  9 Dec 2026 14:40:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55161F00ACE;
	Wed,  9 Dec 2026 14:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827223;
	bh=eC9+exNWvIQs4apFO3YnDordvVCwOd0apRilGO6HFfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+z2uxMgwCgq2JPrzyZwW6WNmB0F3cY15fTmi4WFP2YjXYjqTZFWSZ0OF1jupS1Sq
	 2tKKdeM3FChN9CQdsYvN7of2Kzhl/yFM0TGTorf6IWMF/4VwYijQlp3cctrqX0EvR/
	 IF+o1IY0oFrhS0c2lWjA3Skz5x0ZSlJbfV66bbzPgAR+Z6W/6jYVx0CWvjNWttO/pf
	 JBEVTTqs4XJbm/Vvddx5sBG053jcWuVFrTT8pVtUN6bkU7C3HjxGSaVOOaY+3T4CP5
	 8o9034lt+FC3ChP07ziXysHMOTTtkf8a5zekzMpM92L3C/0As8LoijmlWoEa5HhcrX
	 YxxP6wie0oxqA==
Message-ID: <sashiko-outbox-258947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:40:23 +0000
X-Rspamd-Queue-Id: 86144180008
X-Stat-Signature: jk5ehiz5w4a6fz3a1swqmpjqzbkx9rzq
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796827225-132429
X-HE-Meta: U2FsdGVkX1+ygJz0WgBfzoyziWae3ppYW2X1zJ7O+kpuGbnfb67uQUv1Lh+c5kCo46/EOtdGVq5v+ObPw3ZxqJ7Atb3Q7a6ViOTWImmENHjv8CTAP7KKftoJ1BifsqBcgBHe1kl/0sAfc9poBjs6Vvy/iN42eUMU0ToVy0g433xWbYLyZBodW6y+JsVOdP6gTBpC7CHQecnpjzDvBadIgArtApDJTCtRcKjybcslRpXyIu8EvjktaJsLzxXibliN8Z2Dr+srhidHemmreLC6U2o5nDx69cLLa1kPXW86ndxWosza8jRIm5vioE4d4XQdBXmOIUYTvw5L8C7EC5QvjoL3dz4SYDrmzqLfiA/Zd7lrXXkEkvq7MOYT80itPoPU/0IN9d5gDm8hcWmHuVfRtqNviEXp1ZzqeLsAPb4H1/2QgLA+55iSByxURfWPzk3zj4ifXQt4TQdBdnqBbFRy6LgdVA6pRgmn+7yc6qIMnr1QT2WGZvxIcIs3L1QlFoIwu6mE8B70Kv2cQ1Ekjq7t4Oxi2g4xtF0e+qRNI3o3585dZ2iyMilV06WHwAOiUU4kyF8hglh5dSUKmT8lBO8zk07OdFyOmLl0tSCK2mRk7jrC8N5pGf2HQzlIyKjW/8MCv5JhrgWuYGtpvORNlnBFfw/j3FRZ/aom4tC2wlxhG7Aqg3u2jr1PuB7OGClHxOaEg2mrFNq4NFQjhGE/NME/WMLMfkh9WROBj1OFj0e6ieUvrq2i1BwAAzxL0Zk2yee+2j3z71cUWx2q2tSBxdzqnFk9SETEd2edcyT1XcdIJB5930L/MvOXHZPZJ3Vg9+ethPTKi4t90LEtE3o3miWfwgFpOuXguPn7SMWkJ6/qtVeqyD9taODl60D2y/jdJDpxULvwlBuz99qypaQkwEPA115qokpMzXAP05gGrCOETtdvMG7cKsusbET7GEp6cTIprj2LTeGnihor2XojYWt
 GgxmJE3n
 Y4yMSIZ3VPIW0O8Aw/Pt7f/ppzR+5GZntse5/Yw7SYLDtZDLJUhK6ZUsyMnnzoNXO3r0pfWqbtEbkRa0GXqjlCNc1rBWS7SL1SwehUhjAscA0MJaTGmg/mOK5L8AaLlKE/MfFD+xf6vcSqSbgHh+gBBDslwuKgIgEmmTU2nbQ5Us/p166hmnmRYCdbZsOAt+0rtOxjW8dR9mTP5bq3U6yFJHUxMHv7M4YgPAwk+JRB6+lEsWIYo4CblAQsiXStDDYIKkGS6L8ogMcjgNXcfgnSGFaqLW54Q4I+Lli2zBLItmUuB55aTDOMLf+ewQ+H4lNhhoc9ABC0EJpLP1qKSv4ZCz/ngd546gogyxmiCIDNluAQoxtlw3poHVypHdebbTBzJcBJxqEdVrU2GITdS39jtqliZnz9D7cErjU5QuFe6+ZzRKXCHKZZfQKsuoAU74X3I49HCcPtAiZyHld/9RxZqZ3xWr/VLA2mxpZyanyoKiLElrUzoImZjj05kAoG4CGjYIjDwONGzzYwfIsrx3kv1pRTn+wPcpxm0AqHMjORcaOb1OscFHpIkOG0w0q5mDw/gpGPg70zNtCUJ1kaDQAc/cZJ3cE7C83hAjn2V+kYVnvJuzNwpBRztYPf1If5HZ4vwwE+kWzF/1BFRazyo2V//aCQeUMq5kENnxchaE+N3U5b+al0w575coB14Cbn5FOjM94iP9Gyp10FHxeN92c8Zg2rToR9OFNo5qq8Y0fo7io7LW0BKO+FH4fgN6E+804iSj3NcyM3bNzbdkGgubO1gGVsNyiWJ+YpgI5pnitd9Da/NrNlQeo2hw9v0/0UDPCNm8U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: Cc: stable # 7.4.x tag omits affected 6.18.x through
  7.3.x trees
--

commit 26b67469af11897a28702fe3171898c339b4eb01
Author: SJ Park <sj@kernel.org>

> mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
>
> DAMOS action handling functions for the physical address space, such as
> damon_pa_pageout(), walks folios of the given region.  The walk start
> and end addresses are calculated entirely in the phys_addr_t.  To
> retrieve the folio in the loop, it converts the current walking address
> to pfn.  To advance to the next folio, the pfn is again converted to the
> physical address.
>
> In some systems, phys_addr_t and pfn may have different types.  For
> example, in 32bit systems having Physical Address Extension, phys_addr_t
> is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> converting a high physical address to pfn may lose some information. The
> physical address that is converted back from the information-loss pfn
> could be lower than the original address.
>
> As a result, the walk loop can continue infinitely.  The user impact is
> bad.  From the user's perspective, DAMON stops doing the expected work.
> The kdamond fully consumes the assigned CPU.  The kdamond does not
> respond to any user request.  Users cannot stop the infinite loop, until
> the system is rebooted.  The issue is not likely to happen on real
> usages. The real users would not set such extremely high address
> regions, and test their setup before deploying to the production.
>
> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.
>
> Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4=
f5b
> Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")
> Cc: <stable@vger.kernel.org> # 7.4.x
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Should the stable tag specify # 6.18.x instead of # 7.4.x?

The cited fixes ac733f921d4f ("mm/damon/paddr: respect folio end for
DAMOS_STAT") and 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS
actions except STAT") are tagged for stable backporting to 6.14.x and
6.15.x.

damon_pa_phys_addr() and 64-bit phys_addr_t walks entered v6.18 in commit
d8096848e73e ("mm/damon/paddr: support addr_unit for access monitoring").
Tagging # 7.4.x restricts automatic backports to 7.4.x and later, leaving
6.18.x through 7.3.x stable trees exposed to the kdamond infinite loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142639.8720=
2-1-sj@kernel.org?part=3D2

