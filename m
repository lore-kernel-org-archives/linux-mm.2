Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A053606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1HmjNexr
Received: by kanga.kvack.org (Postfix)
	id 029D76B05B4; Mon, 14 Dec 2026 06:04:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1D2B6B05B5; Mon, 14 Dec 2026 06:04:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E32D36B05B6; Mon, 14 Dec 2026 06:04:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 819E46B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:04:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0F4BAA02F9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:04:42 +0000 (UTC)
X-FDA: 85542305604.16.55A2645
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 20EDD1C0004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:04:39 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=1HmjNexr;
	spf=pass (imf20.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797246280;
	b=E5QKx14BxlXw9pK3xpl/vzmrB4I2Bx7hhZGxj/H9y1cYNL0/d7x6K5B/mmx/EHluddtcMw
	jUm83PF4MBJJFdJE1qmkoC6KQOpKTjHIoaibQvTttMLfMQ7aZorXoe2/N0U5AQDPYZY7Gd
	obBS3jDcdqN2WwWXmV0vfhjo8JGM/vE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797246280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=anTkeuznJOm6LgTjFhO0UFod+gazQA7w/lP1JY3ME4I=;
	b=47auJtBjDkXXx4KXphCh1HH6gMi+SRaowcvDDHHNmUS0t1ano9zlfQuGf4laQMM68XUdaq
	/S1oguJ4ktyfY65mQjaLEM2sSKXx/ZcQC2wy4HzIf+VHciSD1TX/sM8kfNo2i80FmiHz/U
	95Ae6VE7soix2qMMbL6RHTuGinZNm9A=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=1HmjNexr;
	spf=pass (imf20.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFBEC43CB2;
	Mon, 14 Dec 2026 11:04:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52A851F01563;
	Mon, 14 Dec 2026 11:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797246278;
	bh=anTkeuznJOm6LgTjFhO0UFod+gazQA7w/lP1JY3ME4I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1HmjNexrMEyqARwczSu6a9yK5l5IDeqaDVZCs2+3SLpUX/fKxIzRSt6cdvdZTwsxs
	 dcfmacRPeUUef/QH3ZfLiExqqhSpBuz5l42FOxC39OvMdsEHCDLWjHlyUbLr5gCulY
	 U05FXqiYmAp/81nE3g4kMEJBHrJVnpnyUkHKVud8=
Date: Mon, 14 Dec 2026 11:59:48 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <2026121425-turret-roman-765a@gregkh>
References: <20261120174919.3789837-1-gyokhan@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120174919.3789837-1-gyokhan@amazon.de>
X-Rspam-User:
X-Rspamd-Queue-Id: 20EDD1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: ziz1wncuyfkpytbx41m3qt961i8zx66i
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797246279-83739
X-HE-Meta: U2FsdGVkX1/tjZRD2pj2iRDk8MwV1QdrUlNCFJ4TaGo4LpfDgatgk8Zk9eK688hGTHynxClyHsgOeGYnGNgvotCogDDRflJf5G7yQxhyTg3mwOKp9Iu8kb5Jw0hyJMOaniYSXXNFRZbKTeSMJLTBBbVhN+gDrS9p5TRKJNvYDDQaJ44euUpxrNRoZIHA1SIvGhBk+YS5jOyKaQ22b+WdLSa10FVpntFPEDR1R+6Ha62Tdts6ePXi8xMQXzY1RI/nOAmVx39NlUYtp3DPXEGPNscgFkcE7dGvJV7PxGmS04Apzninmh/utb29g6tYfMZZu94Lt4rlXGrlSHGRNRBZVQRMHzbofgiQZaUmkKUn6Sj5sEKqgIOSYTeMd1To9IIpWc7dTSiPgTUq3Reijj9gwiK6kDFJmXOmvduM0nzxeBDSFIcFia5WrdhHhBT4D7QCXllcnAgOpxg27ju1uaIbsZSol15K030Ff4KI47Kjkbi8emt3C2yCBd6XWw2h8SQPvWjb/+IwbikY4aravBQ1PUvPf/vaM8pjlc0DvGvaeWKP6pblBgWkkFJPF3Yhnwn2olZW8n2T8im1nPBaiDBzV+Dx22SB83JjFv1NqTPbCcXvuqjXYi6AX3Q654bv+iYJ5z2qnucWSDFtFAqP+/dbJQb+0xI7/dK05UsKACNi5GhrWYGbW96LE3FCioa3+IWk3btVcD7CJEuttGoH7UKb2re/OAraQMO03RlGzmj0+61oIGANfBaZrpO8Tv9TC06G+gmp1tQXhlKR0oYYsbGG1hxQ43Mzwh8Rt3wnF+2I4k5IisyvwagNNuUvc+YCttCamNDdL9qu5cu2puInZK8xrzdImxjN0BpKAbGqod56vWzInJbuYXKZha23KZLVUV0gIg47dvJtA4NSjUEJEKnnOevxwGW/AtjCgRGwi1EK9WTQOVIvrBnCZz2iRmfZYsFqifSWJNsb0XVtZDHKaB6
 5CXhtZbp
 Gol/g/nE/sNKn/MRg6jLzZtGHvJtEeueUZ0LRcTEJb/gV0Cr5V87MNvHZjfsEki6Jqyhh1q9oyT7OYIRbYGKdINes0TvT1g3BJTfPZ5QY1yVcz/WNhip2+4+MknvTHmzlTg2A4+gS+5F/Yi8hHQi9txSYtzfrT0Jtd2NYhaBdx18Mx+/fH/SPwSDFHDz4+5z0zpuWs9XjuUPg2OUd98Mw8ZIrzHSCHR1SS0GsgD0KdQg6W358EF33Z70p6pB28Upn+FA+fkXei2KuK2A5/gSQdnn16g1d3Xal0FkiWmPPQ9bL91Ki9XpaFOAJY4DLuWmz/UxB8SzDTK+aD/QSoNIj8U44TNEaPtbs46XDRoEND3iVE7c454WvddmmSZyj3JSB0g3fjmiy01NXoqsgGUX1BwwHjLwQh/FjRmJEOVLeaiOF10PS/7ai04WSpb4b76ED3JR0dt386qgosq92S/WTFfcF5B9TPI5nEEJL81NEpoo8m9rk83gWdHuh6reu2bwQ5a1gDvWaFFfrjNw0QsFraHZK1g6ntYGyKZs1IC2yF8gsb/E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 05:49:17PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 6.18.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> They complete the series whose first patch, 52d95a55a011 ("mm/execmem:
> free ROX cache chunks only when they span an entire vm area"), is
> already in 6.18.63 as e4dcde9709a2. The same two commits are posted
> separately for 7.3.y.
> 
> On x86 systems with 384 CPUs, udev coldplug runs several hundred
> concurrent init_module() calls for the same modules (kvm, kvm_intel,
> irqbypass, x86_pkg_temp_thermal). On a ROX cache miss,
> execmem_cache_populate_alloc() reserves a 2 MiB area before it takes
> the cache mutex, so these reservations briefly exhaust the module
> address range. Each failed attempt prints "execmem: unable to allocate
> memory", although the exact-size retry succeeds and every module loads.
> The exact-size areas then stay in the cache and are never freed. On
> AWS *.metal-96xl instances this shows up on about 1% of boots.
> 
> With 569db54d8b7a, the cache refill only accepts a huge-page backed,
> PMD-sized area and fails quietly otherwise. The allocation then falls
> back to an exact-size ROX area outside the cache. d80773cedde2 is a
> prerequisite.
> 
> 6.18.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 6.18: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.
> 
> 569db54d8b7a is above the usual 100-line limit. A large part of it
> moves the ROX setup into a helper that the cache refill and the
> fallback share.
> 
> Testing was done on c8i.metal-96xl with an Amazon Linux 6.18.62
> kernel, without and with all three patches (e4dcde9709a2 plus these
> two). Both kernels also carried a test-only patch that keeps the
> execmem helpers traceable. Each run did 20 udev coldplug cycles of the
> modules above, with two runs per kernel:
> 
>                                      without      with
>   "unable to allocate memory"         20, 29      0, 0
>   execmem_alloc() returned NULL        0, 0       0, 0
>   module load -ENOMEM                  0, 0       0, 0
>   uncached fallbacks / allocations     n/a        709 / 88288, 346 / 87832
>   median coldplug cycle (ms)        5496, 5777    5845, 5986
> 
> Both patches apply cleanly to v6.18.64, and mm/execmem.o and
> mm/vmalloc.o build with W=1 on x86_64.
> 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE
> 
>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 

Again, we need -mm maintainers acks here, so can you get them and then
resend if that happens?

thanks,

greg k-h

