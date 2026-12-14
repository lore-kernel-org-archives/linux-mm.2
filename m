Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FCCD606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AByp+pnr
Received: by kanga.kvack.org (Postfix)
	id 286756B05BA; Mon, 14 Dec 2026 05:55:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25E9D6B05BE; Mon, 14 Dec 2026 05:55:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 175986B05BF; Mon, 14 Dec 2026 05:55:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA1986B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:55:19 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 87676A8B6B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:19 +0000 (UTC)
X-FDA: 85542281958.28.74C6603
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id A2DDC1C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:55:17 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=AByp+pnr;
	spf=pass (imf18.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245718;
	b=OVztORH8TGK9IyBtudogaNhdbxvIfF44L63OCte5S65F02zXDyPDmzUyF5dHSODTywV5Vh
	QeMQwIVfqzBAW8emXAnhprLwAN4M0qYpI+6XUenUVkt9/7MdSs6jGoUD7sYqGmPkXK5KqW
	2JJndn1aEnZi8k3ycbkniHze6Gq9bR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k4e1Hp+cckynZ4IWaamreu8jghlsmXOzlLea3l3B0kU=;
	b=Clx3XFIU9peFTR+lNx0nY1ukqNVUKHqTF+4q+EwvCrixvAy+dfLgeJy0Pyypddyu+Ogpin
	s86UtMG6Z7cn5AjgdDGv9FgQ9Iwf0tNx+cC8Sd1cL4RHia2+KGG5lLKQaYpS4Av725oG1B
	aboEyBISvDtTROqQgy3JihXpC1hLXHg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=AByp+pnr;
	spf=pass (imf18.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CAB3B4160A;
	Mon, 14 Dec 2026 10:55:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234071F00936;
	Mon, 14 Dec 2026 10:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797245716;
	bh=k4e1Hp+cckynZ4IWaamreu8jghlsmXOzlLea3l3B0kU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AByp+pnr4454HfZ+Q/JKHPUSWvFLP8AVZcisryJlsAZYCH2+z0eAgUpUue9XpFz4A
	 SJftzdCgUSO3xdgrmqbJqIM2gxpqxWaDckx4wz1OJuJhxd7WaBbzwdNaYlCl2dj22A
	 3KbryCavD3P65HujzcSut841pzHfWjz0WbgitK+Q=
Date: Mon, 14 Dec 2026 11:52:57 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <2026121409-unlearned-tribesman-565f@gregkh>
References: <20261120174745.3785179-1-gyokhan@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120174745.3785179-1-gyokhan@amazon.de>
X-Stat-Signature: cm6u834pm1qpi69dcedias5zxnooe9ft
X-Rspam-User:
X-Rspamd-Queue-Id: A2DDC1C000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797245717-300994
X-HE-Meta: U2FsdGVkX18ShYoFhvCXDGIn2V2+/Pt3mTQQ3VF9fdcpKYxDLolSpYHJtSNg/3xCpLtOyG/h0godAohWn2GWFdQ/wWcjsYzkDhIrUsdJtR+BP2Ur7ibSGiND9HHXJPRHlj1cAoTEVXcJDrttV8ZrEel8aHv22BgPiCEQdOtIfwqj1bwLXdc+TvTWMDS81mPt2G/PaN3YrGA/W9MFPPhEpi5Et+34zzYxkT0vTJkeE309PXV/MDckug/ZMmH0qwCHp9CJxvaaiKr7DOFkSM5qofnoZz7UsdHiL3q/OusnmBfi4vSf6iwiO78pex5Fu1Q5VWtPbnvaHfMhCB07tt0/HcmH+TWClzcrcq0XxPdoVdXUUdXeIHDc0abbOHh1dUVYhzBHqPDEfYH38386ER7HZ8pAUFpS6eE+5uzGlOBsSdjnZIyOmv097mGYMQRgaYcWjuO0O+JeXgCDWjWIIVmiv7bA+nPQ7uyno92Vhu1LVudNJ5kCqemchdvoIHlnayGvpl3EjT8uMINcR81cxQQemJDGxl/5OrcgAZcTR/0EwvNanwL0u86wzBN9hWBkhDQspitGgBsQyx29FxktTg0XZU64AIYUovZ6eZVkdmUMbD3wNRJCPLyREvmL+FgXhEDAn/BIEhq8d83KOspw5NQuCeIyYlFe+qhzqLvcKVzGLI2BO0u7s6p8TyYbq6WWP0kchn8p5O02/u9jzLrAN0b2MQs/BL34HcF5VG6IV3dkMHc3fdMg4E6u1OWmz8xg1kht4maPibOJZRm7r056gpBDCH7l2x5gTtJGdhLCHyHd2CKxFIP6q2sm3X0pcfZ4yKBV1IsDAycF/icoFBQ4YoKmZX9GdnxT8M7lh2yTGd00jsKyKZeZzxSLovV5ZqnwkyyEuJfauzXkyM/VaeTh+Q7KMKUVDk/wVZ0Y2wGTmMlNAcf9cJnPj9PfZ+L6PnUki19G/fKZk57I5cGnqVtnlgr
 6kL46hNM
 bXHg64x8Vw1ldPyZ/t1QdsNiNnSyzr0SxE2t6ut/w61PoLyuNQQsNQIw2vV+0OXVjNtmLclKnWEXta2kn+Oj5zLaq8+SI1k0v/ZBgmOuXa3amXhmg2gZrtvNJJf62yrmVIMKdSh0aGYkIDftJebBR/d/No3G4AZdiC+R42DCkP9TXuH9z9+kM6CpqGAjyb0xS9KThcsFVJNe+vs5j3hpvwLgZp/MdC8lef2O1R5Z32qznj50VxQ1Qwn4tacLDAhZQVvScyDzcKc8lJ+Ja6TS3PmZPOjzDZXLY1d/KsA+7xz9MeNfP9/yzIeDSm22XO7tHiXRvvC62DIkLy00lOnvXjonRqLbY0gmDB6k63Slw2XJA4aYiNENWAY+HAq5Z9nZg/TtivVyCMIEPmjZedD/bx7nqBF5DwzwV06OWAW6T8LVj/BdFDtvFqJ+g27teckefE1JOPMyjFOSM5R6BUd9AEdRvPSC1EWkwdFuOJHcDjoMCYDZo113Bh/XnxK0o3+psAVApxqLZymb8ngRf8dKb53FrGEvOBoNR9CXFdXrTLdN3Hv4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 05:47:43PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 7.3.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> They complete the series whose first patch, 52d95a55a011 ("mm/execmem:
> free ROX cache chunks only when they span an entire vm area"), is
> already in 7.3.4 as 8c60564f03e0. The same two commits are posted
> separately for 6.18.y, and this version keeps 7.3.y covered for that
> request.
> 
> On x86 systems with 384 CPUs, udev coldplug runs several hundred
> concurrent init_module() calls for the same modules (kvm, kvm_intel,
> irqbypass, x86_pkg_temp_thermal). On a ROX cache miss,
> execmem_cache_populate_alloc() reserves a 2 MiB area before it takes
> the cache mutex, so these reservations briefly exhaust the module
> address range. Each failed attempt prints "execmem: unable to allocate
> memory", although the exact-size retry succeeds and every module loads.
> The exact-size areas then stay in the cache and are never freed.
> 
> With 569db54d8b7a, the cache refill only accepts a huge-page backed,
> PMD-sized area and fails quietly otherwise. The allocation then falls
> back to an exact-size ROX area outside the cache. d80773cedde2 is a
> prerequisite.
> 
> 7.3.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 7.3: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.
> 
> 569db54d8b7a is above the usual 100-line limit. A large part of it
> moves the ROX setup into a helper that the cache refill and the
> fallback share.
> 
> Both patches apply cleanly to v7.3.5, and mm/execmem.o and
> mm/vmalloc.o build with W=1 on x86_64. The code changes are the same
> as in the 6.18.y version, which was tested on c8i.metal-96xl: 20 and
> 29 warnings without the patches, none with them, and no failed module
> loads in either case. I have not run the 7.3.y version on hardware.

For mm patches that were not originally cc: stable, they need to be
approved by a mm maintainer to be accepted.  Please get that approval
and then resend this series with that information.

thanks,

greg k-h

