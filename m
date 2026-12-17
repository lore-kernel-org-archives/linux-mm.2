Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEF6D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4dGc3CD
Received: by kanga.kvack.org (Postfix)
	id 3AAAC6B05D2; Thu, 17 Dec 2026 00:48:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382836B05D4; Thu, 17 Dec 2026 00:48:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 297A46B05D5; Thu, 17 Dec 2026 00:48:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F29526B05D2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:48:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8CC6BA75A1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:27 +0000 (UTC)
X-FDA: 85552395054.21.389995E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id C3959100009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:48:25 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4dGc3CD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486506;
	b=d0guFZ339N2pzv58/F7vXQk6FIJR3rANOWtXGip5ReQYlS58ZoEyQYqUhKBAJOpiEHFgSw
	WPpJdhnV9TXA1MvnSyRsadgVij559x2/qlmZILoydx9DIJbIJXwEeIDsCAkvvAoZPjjKzc
	tFEyXpS1ocdWmqGSY2aIF8TNfUdGkVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486506;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dfbHUCUg57KNx0nfj3FFRXQ/L86KAtrKTl4SS1WUaiA=;
	b=FlOFLGU2qlFVEV9yBZPz9iJ52WCaf+8odiygJI+BNhoQYrC7HV2lkzn0JVyd/Si8X58tWJ
	yqtFZyYOJUkBYhzIg0a6HlrSbuuK2PmO8sI4mU7ocU5Meoqkk486/VNPcjulREdND3jwlh
	ktp5mNFzvxFxKyrk0emAXal+iSBwBQg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j4dGc3CD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B537C444C4;
	Thu, 17 Dec 2026 05:47:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A1F1F01568;
	Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486474;
	bh=dfbHUCUg57KNx0nfj3FFRXQ/L86KAtrKTl4SS1WUaiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4dGc3CDuugpsvh2YajY2F6ja/s40eM1sr1dTEEA8onhthhwWI002fPVuLR2vJdkd
	 cn416yHlBhPNINcubeR05aIQgbwgF1K6OVblz8C34OMIYM7fy0lI0xfnzgwAjfiE/M
	 wxpHGmtuh7buiZSvBICIqMMNG92FK6bT2LbDoVOU+9SsbJWis5NXSUT6TYixfW/Nu7
	 k5WYFRjYB6uWeH4xc/2yL39CKzaf5CFjTkpeepnoZQyjtjU+8hNQe9ZhgNGuNcpuF3
	 irsBey/hVfgGNmz8B/vGDpQsSl7D+d9s/WmiFjINQU32tE7jH/apTK7bGYsmWeoWwW
	 g1TsXarSWo+tQ==
Message-ID: <sashiko-outbox-274540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 14/37] drivers: hv: Allocate shared VMBus chunks
 with alloc_cc_shared_node
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-15-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-15-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:52 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C3959100009
X-Stat-Signature: sha3hsrt9k1eku95s38rga4kkc7c4sqn
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797486505-645964
X-HE-Meta: U2FsdGVkX1/YlVSGNOrLJCQuE6rS7dc2ije25blpAXxUWJNbDrTotURZPafij0kz1Ty7eEj9g/nrtWxWqTwe1gBa8VT0yHuaUU+RNzZL8EhP7zrMBZgefaDmuM6mauaf/jH2Iip7o+pdnO4EaZ+1XFYORXH6gpQEmsoMswgZQFRXnie+5MN93mJY9B/AJgZTqUFudGrduFXsPNRHJn6DIhSRV9xH96Ceq9laPdFg/LbduVvhBmKqXuyeHqw7HhI0Mywi/ypIuk16kBwITz0+SjBLl6alslLJhYDVeve9+gwynTbkZgBLAGUKsFbDxQ9Q6q/yTFZ/pO3toXkhlZ0IXuWeeOje3tYPhgBmyjc8RQEcwruFqTwndSw8c8tu5JDaRTu4wPnO7CjRJxCg1bO8ATgRUIsU2+WIQrq/exaRippegOo2kopfqvjDpakmUBDYNYtYKJOzrF46WtwVTZ3Sq2vFRr3GvCWIaB5BfrnoNoCz7zN0IoLTK7htWqr6qBxTzoqsOX3Fo9h4l6m7jZr9VJ9pq1WH4VoXJB5Ib1s3496OoQONfS3UXwCYminHsjlisb3fEmVwrizO0xXVExAoYVoO+hEgaXwgfQpbla0CCWbiVKW5iWDcRWa8S96AVITVwaIIaPw/Duitvel9RI/TZGV//vZCsznwW2nD2uveEhNefrSeWRAFnkZko7r/cmPqT3v1fKigHB1Gg3vNO7Vkju56QA1ycsCwrgtREa1e6s6cKpbJIBNHCpAWYFWjTazbRf/DVceRUop0I4RaUQtwt5eoAZeK64hfW9k/EQa8YvbQrnFbvLSrPEkUOuf/iv/L3JC6bTaBSvs7SB69+cmOR1Iid3PFfvyiL5N0et4B4tV1kUzFF7CERT+mT5FDs7XiC0XGbBRdL7tT7wnzY0lHq/eVNCuZdZATUuht2ASAIBC+N1GEqLyOsG9wI/P8fXPBeUvviLkh2S3X4zD/ngS
 6siNu1pP
 ncDex2gfNb/jIP4WPCnCKZJy1LNaIlxkaqn94iUfUripALMx5yOI7eZSVli2z6CLLpHDHsuccsDL7EV5geufLpHlBbjScH0WKNv5VXqQrcb31Ih9KPtlh3uH9qg2iaSYkOZp1nqQU9JdamJEyafMfVQIkI2FyTNh8SW9j7rLcYQZP6NX468FKGnzd+orJpq+Ot4iicUcANS5dOaEdE7NilGR5Aaf1JhdP/41CbWwFjoM4yc+xeBBIV75vQkVifDEvMahD8n4v+2LbhgtN7nk/n/u8S5HXRW95zEF+c7QxC4RSRcx4YulbPCNlTEuAgFMhP2/bQNgt/8Ad6z+2UsUAlGh1VmDAeqpGiwP3oi7ylQ2m294coRPh1gtGnjGuOw42HYuS1UQ2FC0iA2LBjL30m7oxr3jeAJPNTxeo7s+3ayRXaDVuWNp14R6qex9AAaj9+UFQGC/VBIYPHG0bhCg+3tRjmbKNo67v3q7UOWz7IjJGqy2xxHNuyXZGxZBxILOazdAOYjI8iM5rK6QHdx70CUusIXx6iFxKsv9fCsdPSRu54ioEelEBizh87+SThu2tKF045Fhn6MEPXiMp7QT+/S69KIkJ2BzaZdEBsjvptFgPyTlNnEBKouOLodwsa/WcsyzSQORqcKOzGXqmauLGo6vGxuOeMVzyd3XYklnbtXP1E8Ig3nnJGoDNXtF3kqzNulQlownoyLDh/p2L9Q7dlfzIdVtW26OK9BSj2GWoJYBrtWuurzrMaJ0qNCXJWTQ80nu0UGVJYb3lvP2NMyDtBpiHsoFbCml8wceMguuZxJ61iPxYxl3j4jqFL51+N1QcuFHc2I3RZ/BLrl958ruzCt1/ziNZUccW8PBe5Y+uvgEo2a8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hv: vmbus_alloc_buffer() ignores cc_shared_granule_size() and
  alloc size
- [Medium] hv: vmbus_alloc_buffer() retries and leaks on
  cc_make_shared() failure
--

commit 1fa72922d07d89a335aac2c358e4897b26726d52
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node

This commit switches vmbus_alloc_buffer() and vmbus_free_buffer() to alloca=
te
and free host-visible VMBus buffer chunks via alloc_cc_shared_node() and
free_cc_shared() instead of calling alloc_pages_node() and
set_memory_decrypted()/set_memory_encrypted() directly.

> diff --git a/drivers/hv/channel.c b/drivers/hv/channel.c
> index 997e78182f8d0..9f93cfeb17b94 100644
> --- a/drivers/hv/channel.c
> +++ b/drivers/hv/channel.c

[ ... ]

> @@ -704,6 +697,7 @@ void *vmbus_alloc_buffer(struct vmbus_channel *channe=
l,
> =20
>  	while (remaining) {
>  		struct page *page;
> +		void *chunk;
>  		gfp_t gfp;
> =20
>  		order =3D min(order, ilog2(remaining));
> @@ -712,30 +706,20 @@ void *vmbus_alloc_buffer(struct vmbus_channel *chan=
nel,
>  		 * Use __GFP_NORETRY | __GFP_NOWARN to avoid OOM-killing,
>  		 * but try harder at order 0 since that is the final
>  		 * fallback.
> -		 * __GFP_COMP stores order information in the page folio.
>  		 */
> -		gfp =3D GFP_KERNEL | __GFP_ZERO;
> +		gfp =3D GFP_KERNEL;
>  		if (order)
> -			gfp |=3D __GFP_COMP | __GFP_NORETRY | __GFP_NOWARN;
> +			gfp |=3D __GFP_NORETRY | __GFP_NOWARN;
> =20
> -		page =3D alloc_pages_node(cpu_to_node(channel->target_cpu),
> -					gfp, order);
> -		if (!page) {
> +		chunk =3D alloc_cc_shared_node(cpu_to_node(channel->target_cpu),
> +					     gfp, PAGE_SIZE << order);
> +		if (!chunk) {
>  			if (!order--)
>  				goto err;
>  			continue;
>  		}
> =20
> -		ret =3D set_memory_decrypted((unsigned long)page_address(page),
> -					   1U << order);
> -		if (ret) {
> -			/*
> -			 * set_memory_decrypted() failed; the page state is
> -			 * unknown so it must be leaked rather than freed.
> -			 */
> -			goto err;
> -		}
> -

[Severity: Medium]
Can this retry loop leak multiple chunks when cc_make_shared() fails?

Previously, set_memory_decrypted() failure jumped straight to err and leaked
only that chunk.  alloc_cc_shared_node() returns NULL on both allocation and
cc_make_shared() failures (after leaking the chunk), so vmbus_alloc_buffer()
now treats a transition error as an order fallback.

On a persistent failure, such as -EBUSY from __set_memory_enc_dec() after
set_memory_enc_stop_conversion() acquires mem_enc_lock during kexec, the lo=
op
retries down to order 0 and permanently leaks a chunk at every order.  On a
transient failure, it leaks the chunk and continues instead of aborting.

> +		page =3D virt_to_page(chunk);
>  		chunks[chunk_cnt++] =3D page;
> =20
>  		for (i =3D 0; i < (1U << order); i++)

[Severity: Medium]
Does vmbus_alloc_buffer() handle cc_shared_granule_size() larger than
PAGE_SIZE properly?

alloc_cc_shared_node() rounds len up to cc_shared_granule_size(), so its
minimum order is granule_order =3D get_order(cc_shared_granule_size()).  If
fragmentation drops order to 0, __GFP_NORETRY | __GFP_NOWARN is cleared on
a multi-page granule and order stays latched at 0 for all remaining pages.

Each remaining page then allocates, zeroes, and transitions a full granule
just to map one page (16x memory and transition amplification on a 64 KiB
granule for a netvsc receive buffer), and the inflated chunk_cnt multiplies
free_cc_shared() transitions on teardown as well.

Even without fragmentation, non-granule-aligned tails like the 255-page
netvsc transmit buffer split across every set bit in remaining and allocate
a separate granule for each piece.  During fallback, decrementing order from
granule_order - 1 to 1 also repeats the same rounded-up allocation.

Flooring the minimum order at granule_order (dropping __GFP_NORETRY |
__GFP_NOWARN there) and consuming min(remaining,
cc_shared_alloc_size(chunk) >> PAGE_SHIFT) pages per chunk would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D14

