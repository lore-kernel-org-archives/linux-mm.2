Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0089C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBnt9MKk
Received: by kanga.kvack.org (Postfix)
	id 930E96B00EF; Tue,  8 Dec 2026 18:08:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E2736B05B0; Tue,  8 Dec 2026 18:08:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F8146B05B1; Tue,  8 Dec 2026 18:08:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 58F326B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:08:24 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E37BEA0258
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:08:23 +0000 (UTC)
X-FDA: 85522356486.12.5259F39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 40B454000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:08:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBnt9MKk;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796771302;
	b=2EJYsq0hU1rXrJVd/uUwK3g6IPS/lQueG2/wMhOf1yrO3A1mqeHNfrwqU6+p4lzwEQk/de
	k99CA/wE0XDHc+f4Gc+mdRq9Gpx6ljpWLSASLk1Jd0BA983eGFgXlnfgyl/E5QY2DEgJ2R
	Khqna2bxgkPda3CCUmEgFHduLpS4qLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771302;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWHivZTtGWsUD7Utv6MXJEcv/tSz75ZSLlnN3TnsnJA=;
	b=vfh4JHyZE9vPJhOLCwpU5d8InAMOZbRdZL+O/WdFUdJYLMsUunZX3fwPgZJQU8E6poI1Y0
	2htQLLOLx472btGu2rq2PUYXFiu76bD06kLksodEUOEoXzfZWD+phlUTzNYR1ZHm6C51bQ
	CliVPNvUKTNpiVkmSC0yHuF9Q1EKHQk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QBnt9MKk;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7190360A6C;
	Tue,  8 Dec 2026 23:08:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B551F0092B;
	Tue,  8 Dec 2026 23:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796771301;
	bh=NWHivZTtGWsUD7Utv6MXJEcv/tSz75ZSLlnN3TnsnJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QBnt9MKkeHMZ4fxdZGRb+B17nnny21CFc/g6DEzzuMRtGgT0ggHTFyhibWrdZb8QT
	 AHjJGcE+Ixzk7BpSTGQAOaEhZGsXGmkuKgd8Guh7CJGOtOj4wxrrS1bFPV7vHgsFlF
	 yjsL+ycESGC3c48HlevASQ/mLMjfJWrFUdmdblijhCSR10WiKjdVPJoxuD1k9dytWu
	 gpg/IWjd3XPvzqxyDiHUtkqg0VNFFEn1RtOcs2OGsnF5t5wNBIMjHXSmKy1o1ip6YT
	 Ns8PH9uwocP82MGTqwtDY9WWvuQUzdybX0yAaZQtUfJsAOiZIsuaraWBoEn2JFa0P7
	 8oGioseSkJdiA==
Message-ID: <sashiko-outbox-257649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Matthew Wilcox" <willy@infradead.org>, "Chris
 Mason" <mason@kernel.org>, "Gregory Price" <gourry@gourry.net>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207230805.3005925-1-kas@kernel.org>
References: <20261207230805.3005925-1-kas@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 23:08:20 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 40B454000E
X-Rspam-User:
X-Stat-Signature: pdowpztpowmoei7ehjh6huywffd78pni
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796771302-264778
X-HE-Meta: U2FsdGVkX1+bXqA/7doH0mfxhMdBHmAmtRaABR4aA7vVChJ1Ewneo76x70x6OR2Z0DH+sGv3ks02rVJ5ADqnR40oGReslNTDvOpTyDINhcLJB3qS9Q1HUkiVTw61+prnOpzn1uiTfgHgk+De++UG7AU+e4GMBGYkTY7psczjkg1WJ/p94E2ip/hxstjp1CsYchUpZCx7lrl80MeIR72mtDLqRjgutUGaYN1EuCZPPa+2uI7wz/d5o2O+VVflaGCuyRSnYu9078sRBauj0yDld4x5WVFRnJaJPawVOsYMWlilkw2BWfzzpGJc5Pc+u1/ph3SxLpr3b9DzpSNE7QY/vDcTy/ur1rTY5uFzUzf6V/Y22vRF/6TOyayHZx3WVU7sdQDsVPNNFf5iPv01zM5Jf40/ML/TB1TJ+mxNOSUP9L393ITJ9dqaElMmEAdAhawcWTAMF2eJ5dqA4jQXg26/rshFqLlnAfRlCx6FqxK0g0yCMYnZbwyVpAzewbq0kKixhrQOIEwRPUE8DdxIs/TB5h1K4ERtQTzwaUnU9F/XGGnNpBkQfbJeMYWQX5Ixl6HQ8KzvHgcu9OxJ/USnOErAtn2lF5ajHo+4qpjHWFqph4rq0zDM+Xj25GcFduW9IEEGdS95y8pqr2ztO/tYj4vlx3zcs6FQ2punVLLP4Vi0PmiprY2PVgO2eXvrcQz4s1vMbBgmZBiY5ujG8uahja8OPHIWVlNqEeTHZVwgQlf8aq5ILm3hVQRUNEd5RoRaAE2p1vI2xEbL9cOJRuK8z0sEf1Dl2q3BFvaAN0RfIB5P704e4fddVV3ybuozbhe2xGuVroRvTlKU5Ev8GA1kq+POgGiM+0GiCb2cV9FHQHNHL/igCyVfpL5p1Ygnlbg2StH1q+fR8nCLiz+T4OkxOyiALWyatfK6IoFD6jQ3YiLIqCFEl2TXny79XRnVghmaAsO7g1fjs/KGoQlt5A4U+iC
 3oD0yOin
 GDCTX/+dy5Buc3/5acMQS7EXyUOBunHfHdCldO0FZqh3+LTdcj61dGVPGdQr1URD6tM5ZIewZ/Ksaa+51qqrUilJMQM1ySxNDZWVtb7PEScn/VrDB2EgxDqgdFCOEyLtxrFKYEk6vFMrFTF12Dxajv0FhplvHXnmDxzf/rvUtLOVLGw4z4WIwi5WXcwg8l39i/HbgwBWvXs+Koi8ynF64g7nIAorwwojIooL2QFFV8wdM53XgV/LWVq468YEzl0x3EcacXpjYzbo/bZ3GBp0KadaiMgZ+jbTuahkAKjtEJ4Ey8B8cvDuR/dJ1L64j1UDvN6Ta6aBF0FVrZ/i/pejekFp+rUsXjXtuAqnusG+AW9MI1EkJoEdivo+rGVi4THumNI7qzAb/Y5x/bxQ86MgkIJo+QO0HDZ6+GrEbkGVLt7ix2LT16AWrSUbcFk+apryXsJowYW7u7O6KMqOXy/DgRscBp3kdx9ilBbqIrWlQ2x3r65Br0veLi+ItI8YSkt2laOo3I2WtocEuj4smsAbZQNIOLfcftmAlBsvsCy7x4eym9y0TPpimgBL3JE4/+Q7r5CgBSB22KY2pMJ13YpUSTLKjQdquBx70P6rjOkc9GIGnMw2IsgU9PSqcxTmnk5ueMieBG9vg6jiOyQdZ7I5kokbneO2h3JGoBJLyM/49bCCL5Juw8KrWrNSwnKAtRrsu3KosUEfgHMDb+5dwSque6qSy3uMdPQphsCS5CNwBK27wCEx/D7QCBM3WXO8ynauWNfc0nbdi7A+XgPTWZ3L2lEVkNSJpisXyQ+eTzzUqRnV8kdzz+0DY7zWxgXxsh9xZlZPnVcD6Gmq6k60=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/shmem: shmem_map_pages() acquires inode->i_lock during any
  fallocate()
- [Low] mm/shmem: false-positive overlap in __shmem_faults_blocked() on
  empty punch
--

commit f7e33a6def7a21e990625cef072194f161d8a11f
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

mm/shmem: skip fault-around during hole punch

This commit adds a shmem_map_pages() callback for shmem VMAs that skips
filemap_map_pages() when the fault-around range overlaps an active hole
punch, falling back to shmem_fault().

> diff --git a/mm/shmem.c b/mm/shmem.c
> index 72f5dd2986a37..5717e0c2180ae 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2983,13 +2983,28 @@ static int synchronous_wake_function(wait_queue_e=
ntry_t *wait,
>  	return ret;
>  }
> =20
> -static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
> +				   pgoff_t end)
>  {
>  	struct shmem_falloc *falloc =3D inode->i_private;
> =20
>  	lockdep_assert_held(&inode->i_lock);
>  	return falloc && falloc->waitq &&
> -	       pgoff >=3D falloc->start && pgoff < falloc->next;
> +	       end >=3D falloc->start && start < falloc->next;
> +}

[Severity: Low]
Can __shmem_faults_blocked() return a false positive when a sub-page hole
punch leaves [falloc->start, falloc->next) empty?

For a sub-page FALLOC_FL_PUNCH_HOLE (for example, offset =3D PAGE_SIZE,
len =3D 100), shmem_fallocate() still publishes shmem_falloc on
inode->i_private with falloc->waitq set and falloc->start >=3D falloc->next.

A multi-page fault-around range [start, end] spanning those offsets then
satisfies end >=3D falloc->start && start < falloc->next, causing
shmem_map_pages() to skip fault-around and fall back to shmem_fault()
unnecessarily.  Adding falloc->start < falloc->next would avoid this.

> +
> +static bool shmem_faults_blocked(struct inode *inode, pgoff_t start,
> +				 pgoff_t end)
> +{
> +	bool blocked;
> +
> +	if (likely(!READ_ONCE(inode->i_private)))
> +		return false;
> +
> +	spin_lock(&inode->i_lock);
> +	blocked =3D __shmem_faults_blocked(inode, start, end);
> +	spin_unlock(&inode->i_lock);
> +	return blocked;
>  }

[ ... ]

> @@ -3077,6 +3092,18 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
>  	return ret;
>  }
> =20
> +static vm_fault_t shmem_map_pages(struct vm_fault *vmf, pgoff_t start_pg=
off,
> +				  pgoff_t end_pgoff)
> +{
> +	struct inode *inode =3D file_inode(vmf->vma->vm_file);
> +
> +	/* Leave the hole being punched to shmem_fault(), which waits */
> +	if (shmem_faults_blocked(inode, start_pgoff, end_pgoff))
> +		return 0;
> +
> +	return filemap_map_pages(vmf, start_pgoff, end_pgoff);
> +}

[Severity: Medium]
Does calling shmem_faults_blocked() in shmem_map_pages() introduce
inode->i_lock contention on cached read faults during any fallocate()?

Previously, read fault-around went straight to filemap_map_pages() without
taking inode->i_lock.  Since shmem_fallocate() publishes inode->i_private
during preallocating fallocate() with waitq =3D=3D NULL, every concurrent r=
ead
fault-around now takes inode->i_lock only to return false.

During FALLOC_FL_PUNCH_HOLE, shmem_undo_range() also holds inode->i_lock
across XArray batch deletion in delete_from_page_cache_batch(), serializing
concurrent read faults on disjoint offsets against the hole punch and each
other.  Cold read faults falling back to shmem_fault() take it twice.

Distinguishing active hole punches from preallocation in the lockless fast
path (for example, with a flag bit in SHMEM_I(inode)->flags) would avoid
taking inode->i_lock during preallocating fallocate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207230805.3005=
925-1-kas@kernel.org?part=3D1

