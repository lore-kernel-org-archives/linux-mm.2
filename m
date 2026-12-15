Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 003BD606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F2qkf60H
Received: by kanga.kvack.org (Postfix)
	id 1A41A6B05B2; Tue, 15 Dec 2026 06:20:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 155A56B05B3; Tue, 15 Dec 2026 06:20:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0442D6B05B4; Tue, 15 Dec 2026 06:20:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D1C1E6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:20:53 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E05B8C06DB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:20:50 +0000 (UTC)
X-FDA: 85545975060.08.E5C5594
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf21.hostedemail.com (Postfix) with ESMTP id 468571C0016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:20:48 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=F2qkf60H;
	spf=pass (imf21.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333648;
	b=OwEDiPNre/O7nyBzSW7ZkgHhPnUXkb1g3oSpGCENiy+GY8lKGYzgIqo1Nx6uN4EMw0/6gA
	Eer/7hsZ4vRIgv7uyUJ8bSAzWgbVm75Hx26RzugEer66ggjSfRJQBnlWoQhzOJpqYVAmW1
	3oYZUw6aKOkLygEm/4o1gEEUzidePho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
	b=p3JESPnHmc0JooAI7fnYH1HfIjzLcWDM+XUmtzQICpNj5vL3GR9kQ06BUgPPIYx1XTEaki
	sm5Lx0VMKQJwint8oDoYkXTRaA2J2sbg8RHKMWkQiw9H3Ai2KrRoT1TK7/V/H9Yq8ZoQnJ
	pKaJexgAwq5MqPCclivtVpgSyeJfH6E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=F2qkf60H;
	spf=pass (imf21.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797333647;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
	b=F2qkf60HbLgP1Jjr+UzAnoYeVl//pt1wmFW3M8k/nHYcYOdmh+fai9g4ptFhSk+GhYszKk
	/OVGf4KiGh3U/OVVeqHZDkubykzTjMzTo1YfBj1yympIDjHN1gQu/JPaKtzw0jqF/tfsou
	0zI79lMz/MrWZZl8b50iV9r1TX4cy9A=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-guOv9GoWOTSHtmT7jwOOKg-1; Tue, 15 Dec 2026 11:20:45 +0000
X-MC-Unique: guOv9GoWOTSHtmT7jwOOKg-1
X-Mimecast-MFC-AGG-ID: guOv9GoWOTSHtmT7jwOOKg_1797333645
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb86c39250so381427a12.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:20:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333645; x=1797938445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FBEUJWjTqa4kfL3rIV1w4iXML0O1tfA4jMyjshrpyY=;
        b=VVfkYrc4zcdUY/JCADCGm+zkGiDOAW7S1CXbPaTt3mh/1rWZWM0YJslbR3OZ3/CVMQ
         zxeIMBWD4SRW9/LWnTXRnc2yBEljlO8y2uhjQac3cG5W9iWHb6pAZmEFVel2DMLM66Ne
         Hyw3vgMjRp/4hErMC0ERG3XvO1CjO/8oXJBb104GoAx68dI6ZoeAfJVlFXqUYzyengGP
         UH+AqWSnYV31McaZfu7SV9RQqNDPW9eVZt2PcMBZnwm9sDIGWsBMqDV3YzX/MobyeW3A
         OgOBthj5Q7iCwU2dMdcdSwO2Dq2MDAdvs6gsz/GouIoT+REoPxMiua9eEJg/7JXIKiDO
         b8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEntMi3MI8y6ORAndcp9GtuGaCTwAgFNp7/Y5TeVzcO5uwEvY4G8TlS2u1tBjbHdKNZF7l4Iwl/3A==@kvack.org
X-Gm-Message-State: AB4q+uHBjICGZjorWKU4z5b4nNZu6Z4jl4CslnukuAYZajlRXA4LpV3e
	E9MTkAbuCY8FZDdakuzRzkbcDQkK4w7fRIlOApIzRB1K9undS2TbsjsXbngkUYivdPtdOqU+lxh
	37/iHSPCzLXjsN5tfvdaA0IsjtLGux+RWxzE63EThL6TOaBoZApDr
X-Gm-Gg: AZFdTZcQ41J3hpap1BsRtJRqGOg95SfHgXrHnxzjZszk3L99JwJHgbn79Sbd96xtpIN
	clHQmyjMVp3fM4uGJPHGvsGe6/C402aGyfiGPSaRH7R7UQqwtAjgyrnehtNP2dzIvnOpOB8Nqkf
	oJwz//dchu30l1xd5VLEWE4PXRgCZckDtJPlZbvyabfp8coc1rJuh/lSs87XPh5jruEfhiOCgnV
	iSYKUddwfAcwkGJkojhKs7vYh/+dy/LEqE6RMvi6Kyp7WdO7JO4dNnFsyFzd2/z+R2hpxJpsXcp
	ttV/lB1QdYUeasmE4FVdDt2jh/jsmbPAwiRyRt8L/SIH2tqSFj+ve0eDfTkfqB/omE5PBgp0OCp
	ANX43s3Tbalp+0uqAXOteEkEBZiy/4eTc/NBuK0fDrdVEwHguyC9qE1HgibUJuNSCPJVjRIqarZ
	3FQ6enAjt/ggid+odP46jDCtHAAlajDHR/h/TTr5FtCo2lpeJIn2DQcOw=
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18344115ad.1.1797333644749;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
X-Received: by 2002:a17:902:e889:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f504420c0bmr18343895ad.1.1797333644265;
        Tue, 15 Dec 2026 03:20:44 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm16100585ad.49.2026.12.15.03.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:20:43 -0800 (PST)
Message-ID: <f92620d2-8349-43e1-a1e5-8f5dd2a04ca4@redhat.com>
Date: Tue, 15 Dec 2026 16:50:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating
 folios out of CMA
To: Tarun Sahu <tarunsahu@google.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org
References: <20261210074617.442306-1-tarunsahu@google.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261210074617.442306-1-tarunsahu@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VvJII_RqmugOIs29UHt35iept17tKj56zPjtXDRrNTo_1797333645
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cf3kx8jfi3ou943mm59ft9iyiefaohot
X-Rspam-User:
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 468571C0016
X-Rspamd-Server: rspam01
X-HE-Tag: 1797333648-860610
X-HE-Meta: U2FsdGVkX18zy+r1KhUp0uATKtpgOepSAtbJW3i8NVgKgaUbQVk/hYnicHN3fLXDi1XX3T0M1OIr6xbykbzglcVwTl78Y4nU8SNOtpYGeIzR+SqsNSPmOjcbaib/364BJXAxXahPbrGeFuXQPy7+VdfqSUoLQ8/sH+mdTPGPNa2tE43sLmnseSRssi3oj12CfnZG+Vqjk8A0DtyqlhkhxPBeho5MNWjE18tId3A/PyoMKFA28JfXxsO1nFFVjyw8Gka2w1vtfZV0IWSSRDAV/9zAueUqsGJYw4Adjqo/z9D7CakfqK3qlru8BsoS4BPSutsza8I53W45xujany9/QX3mmTBK9fGAvH/DiVwLU1XVebk9bv7LCJm5QHUlrgS0rlHK/NYSpG2ptGbkFOzwj4gpBSB+tcO63YLnzCvuCTvnnm2PyDn32xjzwAASxQZEPdnmDPNYhgxkzQ65+3fDd21RA7DBTuNbaTd6uYxD4AzNAn0NnhqAuLZmDo5tcPaggs7fdImYE9Xqw+e5nML2XZ1NTz9BMj+olb8WzfMlqDevFP46mA7whFxzHxkOHws4uvO0OcoYNU0ZgNC0m7i88MZcHM46XFVZcWPscCxJeXMPliOzE63MJkz+pOUzrXaVZ0B6BgaQcnYcZEljUbqs9AMc/WjUvccX57H935H7dcB7StInqmmaroxYbSNsq8Od+0m0eCGU6a9OstvUzJckas+3utMSogaNqX45KalCcmYGPu+IanRykDQf0dKJwpSYW0Fs1YNEdJmmJvw5iUFlRExru7ittGOz+UwQBs5GO2+HgGharuqamhWvI5+wvcj1AstBnr4n0iALQVp9GdlXabM8axGPDvIWfzJ0soeYiNQlJb0+kPs0o6CJSptnLVC6UkVZil8HoNiVciG0uiwayxqMhTfKRaOLIKxPaozI4hhn2+rUh1lOjCG2WYgy9VwjpwUNWZziIQRUhuI64nv
 mRo18ABd
 O991DN2Q9qcFfsY5ZMEjfblyGVy3CfPVD73AdZ9EI7d9dYYkDYWR08JCusN4YAy09s/V3JsYvSPZVg0gF9tDTLBqW5uBcC8V2yMi0CWAUWdJSCYiuklhiR1ufCDn3a281Nix6cGtzFjhEIVNMj1y9/rHB/nWKUKN9EWvjjCAPOaMgFB6a5eAqmREAQAMtpKWYRZQ2fqFRgRyaSNZUj5lz4ccGrB/juG+5H8EeShrPAJrhmu39TSAb/XggxmCwZG66nvvZ8DGIfVviCwrIyMtJnSKM//yYT9YbDDPdpczA6vgmpA75O92TUYIs/MbX6iex6Cyd2IoHrNKqHvdtC1imE39ZFEfhLpRTei91NUhsgGgGB05WU9udia50Uz/0uE+jkYrFItwxdjvmCucQ4FdS2HpHqJhk4ETvegx3lIcGgDstZDqcRHhVNmnAvYn0HWyquNX91mo/D//1vJMnjZwlTslnK6IOMtjQ2tHlBZQQ89JTjSDZoTXq2c8msdRnaQgMGjVAg6KJSrdNeYeyu5DRakB/sz+swleZxR2kVz0i6/bF1I475lTne+2eyjo0KejHSDEKKUAs9giW5+pNEkVqBvSxh/TGqf4gcwktnfsnojOZy3Rl+nEQF6cXZuqdJK56l+z4bHjqaGvzBJ4J743UTNXOwXPZMpLVlWHolC7bOF2FLuc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tarun,

I read the patch against linux-next; I did not run it.  The flag looks
right for the migration target, but the comment and changelog promise a
bit more than the patch does.

On 10/12/26 1:16 pm, Tarun Sahu wrote:
> memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
> and MIGRATE_CMA (including KHO bootmem) before preservation using
> GFP_USER | __GFP_NOWARN.
> 
> Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
> migration target allocation (including order-0 folios produced after
> splitting a large folio) can enter __alloc_pages_may_oom() and invoke
> the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
> left.
> 
> Preservation is a recoverable control-plane operation. If non-CMA memory
> cannot be freed through direct reclaim and compaction, failing
> preservation with -ENOMEM allows userspace to handle the failure
> gracefully instead of killing unrelated tasks.
I think that is true for the migration target, not for preservation as
a whole.  memfd_luo_get_folio() fills every hole with an order-0
shmem_get_folio(..., SGP_CACHE) allocation; under PF_MEMALLOC_PIN it is
GFP_HIGHUSER with direct reclaim and no __GFP_RETRY_MAYFAIL, so both
OOM paths are still reachable.

The vmalloc array/realloc and the KHO metadata allocations are
GFP_KERNEL and OOM-eligible too.  If OOM picks the caller there,
.preserve() never returns and a memfd that another task still has open
stays frozen (SHMEM_F_MAPPING_FROZEN).  Could the changelog be narrowed
to the migration target, or the other sites covered too?  Skipping holes
with SGP_NOALLOC would also remove the biggest source.

FWIW, migrate_longterm_unpinnable_folios() in mm/gup.c uses the same
mask, and before that commit memfd_luo went through memfd_pin_folios(),
so this was OOM-eligible before the Fixes commit too.
> 
> Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
> full direct reclaim, compaction, and retries, but skips the OOM killer
> and returns -ENOMEM to the caller.
-ENOMEM is right, since migrate_pages() failing does return it. But the
comment makes reclaim sound more complete than it is;
__GFP_RETRY_MAYFAIL just retries while reclaim is making progress.

> 
> Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> ---
>  mm/memfd_luo.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
> index b8b995f65e8c..91aa938299b8 100644
> --- a/mm/memfd_luo.c
> +++ b/mm/memfd_luo.c
> @@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
>  {
>  	struct migration_target_control mtc = {
>  		.nid = NUMA_NO_NODE,
> -		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
> -		.gfp_mask = GFP_USER | __GFP_NOWARN,
> +		/*
> +		 * Not movable, so the target is neither in ZONE_MOVABLE nor
> +		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
> +		 * instead of invoking the OOM killer.
> +		 */
> +		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
For an order-0 source this holds.  For a large one,
alloc_migration_target() swaps in GFP_TRANSHUGE, which carries
__GFP_MOVABLE; the target stays out of ZONE_MOVABLE/CMA only because the
memalloc_pin_save() scope in memfd_luo_preserve_folios() strips it.
Could the comment say so?  The OOM part still holds
(__GFP_RETRY_MAYFAIL is not in __GFP_RECLAIM), and moving the pin scope
here would be worse: the hole allocations before it need the same scope.
>  		.reason = MR_LONGTERM_PIN,
>  	};
>  	LIST_HEAD(source);

-- 
Regards,
Mukesh Pilaniya


