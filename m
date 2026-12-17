Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F466606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5o3ZFAR
Received: by kanga.kvack.org (Postfix)
	id F13FB6B05CB; Thu, 17 Dec 2026 05:20:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9EA86B05CC; Thu, 17 Dec 2026 05:20:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB3886B05CD; Thu, 17 Dec 2026 05:20:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EE9E76B05CB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7F45C1A0296
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:16 +0000 (UTC)
X-FDA: 85553080032.18.23EEECC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id A58991A0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T5o3ZFAR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502814;
	b=JlOT1tkewIvBM9QNo3YCk8nG7v/BA4fRhltjZDY1WOv3vvCvuYHUeejZc312gUzhRlrzDn
	PdW+1Q5vfOl9U/BXQMTcvWUWPJIi/Cvkw9DWSxwYJjZQkQd/p08NUhIP2XVmx12mTMPPld
	rW1+IFH5FbDG9cfpbyH8FyXYcdYiApM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502814;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hnuSZn7tJnQvCbNQoG7kHwql8jXvdam7i87wolQ5KLI=;
	b=vSEYjflwSed60EP1UsRFgHARHWSDCUtfj6sgqsxd+IrYV6fKWjETyCTfxX/zfSIGS/wi57
	e3JZxENYiODkGkwIV3FT0Rq3xrbJrF1I2D+zRcJxBEzm2MoEdcBb4PV2aT55CLQOTb1lGE
	2hATSDmd4bEQDyRlM/2RSEZBlYWWBiY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T5o3ZFAR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20CD345415;
	Thu, 17 Dec 2026 10:20:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0567D1F01565;
	Thu, 17 Dec 2026 10:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502814;
	bh=hnuSZn7tJnQvCbNQoG7kHwql8jXvdam7i87wolQ5KLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5o3ZFARoK4eOZ7aRHSpma1MpT55KmU/UOcgtjE50xFYCdp0djaBtKKivn/KbYoQ8
	 5Ipf9EfBeH1oz6QzIXuxe7C1ndOTkvKGV7HgXTdGDLCuVMJnrENYqX76UVqSD9Js+3
	 +vLPEgMGlKzThT15gOFHjcgKdKaiQGWH9+c+3nKiUr9QZUAluubqOuRP2zRxx1ue6R
	 wzb2bnEjHttoEtG2baXZHivx/1qZejrooMlO8bWwcQugzljfuBH7bt/tX+EqidP5eP
	 9ewmoW1altbav/OE5x5LBxQ4DMNF5hMR5Y9NP5wxDo2kZxfHH6WUYI53O4wpI9SqDJ
	 XixOb1WgIrJbg==
Message-ID: <sashiko-outbox-275004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 32/40] nitro_enclaves: Add NE_SET_VRING_CALL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <148d6bb74d15c64c102ef08d5badcb67795862e8.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <148d6bb74d15c64c102ef08d5badcb67795862e8.1797067768.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:20:12 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ftdpro9ok9nhjt3juh1wnqu6dyixr6dh
X-Rspamd-Queue-Id: A58991A0017
X-HE-Tag: 1797502814-241644
X-HE-Meta: U2FsdGVkX1+McDXESZV5tQYbj9qEAqqsWwYR4p4U4ax774VWZkm1XCB50FuyMByEDerflkraSis0yy9C14V8DRkvwCrsGr9z9euSw5/u4euiSD6JkUrg2manMP5p509WqRUHrBHjucKVpugRVCYKukg+ct4Elbwi0Y+JxkjMvkj/SL2hM8VwqR9Ptogc5E4sSvTP5Amj1zB3r1H1da+9UJ4yeMSHRPCUOGPEwlwTIuDX8g/5AhJXtBmqY0fDm6P8q0hKkEGY5vGW8T74EQjYFhOssM8FWPAlBOoPapwqLWFf//5+my3YiX99GigbAwWg8Vfifmi0hPRbGSDFAN4T3LpAR+G0pHadKy9UsQB/PhYc2IRYo2qjMod0WJjRG+xYNhHWjN/Ua1LYcP2tTel5QA8vcDdD1Ol34XI+nMKZIodzd6tl/oLqPlrH4GyaQuRWvSGU41GOPOJGGo29wxXAKSlS7XhFTHNXtIW2OwMo0M1JErZRMCmEZy3J7/70+vri/i+c6mFn2mRmGrMULv5B9X6zDLeMfw+2Ekl7ekTzO2zHAOm64tNnRnD0rtoqFEZmt38yHuaEpEUz2r0PenBbmISGBpeFgW+kSWr4Dd1qK3mHKJ3m8cuwVzrzBza2Eddfab57+VYSE3C9+0wfEdvrsW5AyginTkLsPG0sf0PQAAtxT3ZGrH6QrCS+jD8iJoDMqNZFARmxPEicjLhF9gvJprbDdp6dDuGvmCn3M22rD1C6aeB4tP8wQoh/EoifBD90RQNZejMlaHSvcDjz8RsvVwZwk0rGaBj3daeDCNi/p8BvrxL0mFlR9jXgRDwyfMPwO0Spmfcfxgfbys7RuntvNH3gIkFrGFcDInBHBaPGRrN2oLdFvX2fm9hiiG911m1+4lZ9VueX8+K0KwzJXQGnb2G6gMkiKX+AAbYrE5X4R0f16JoGJoI9Dj1Y/NmJXbyOn4n6XFZEsmENIR6CHi5
 9bS4xRLl
 wxpAH8xFNEcWKINLFgrqfLbH5cavxn2BtWIVJ654DD1v2Y5Or1rgmu6guB/J1QT/U05CGdlb078/58on695KZMkgo7a9rUBW1ni7CLW7nIcWdy9hIL9XNIu0rb+Req1v+AG82Ed4DpLsyEPykMJ2eLYS+632ozyakkuOQo4TKQTGnKnE2r7OVUbCOpnr9x2xTtausJSVMkRk9sIlR+RaH9P4Vg2GA32+WE+W9nTER7eMf24/MSLVJ4g5bi5JT5R7WCKdYnyRMIh26qnbYbZ6z3IscNr8iHYeaUr6g5Nn5M09swNYc1zkkAhb7AwTfgGlExRuW3w2/TcfAZEjoRIOa4HbxzZxG1Zlp1ESXP8nkKTlunJIKdyOGzgo0JeV0WPt20O8SsVJEM/bvf3g/vWlaU8RgO0+h8roG+5iXwUAeBHahJ/6I5eM9fTBmsshkx6mEOaw/xdL0n59DDulW/vV7iMiwfaL+9RI85TMAzP6gUnuKTCmTXM7X2xH8KAdBaHFy/+yjytv1xTcYRQT+ifvQt6l5jf3NZoxx4E8L9qErGP3E3HzLEgGsF10fLrwV64WYtW9c8OjXP5MuwmWehXo/ep87Rd31Ijs+zaE+igCdtCDB41th3l/csMuPTkVkI4yfKHWyVazDqLC4sO6Dw6ATbB4GOC/7m+muKqv+qZt+qJexqSjxplEoO/6jr9ossf/2EO2BI65paxieLvt8J1YH5Q9TbSZ603vjds6P0pEU2IlP4HFdDuKDty5ozbl4BOpmr+Z4Zv8ZCF/R19FOPROwSOpVXDjyosXOdq1iyeSj5EYmrTlzxXYFUYoniXkKdgGzxLv/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: undrained eventfd count in ne_doorbell_arm()
  wedges writes
--

commit 756c6946c9c1c9bf748dda0444f08afd412c9b8c
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_SET_VRING_CALL

This commit adds the NE_SET_VRING_CALL ioctl to bind an eventfd to an
enclave virtqueue doorbell so that signalling the eventfd rings the
doorbell.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index daee939c75e7c..03286cc49551e 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -2272,6 +2272,328 @@ static void ne_enclave_remove_all_notify_binding_=
entries(struct ne_enclave *ne_e

[ ... ]

> +static void ne_doorbell_arm(struct ne_doorbell_binding *binding,
> +			    struct file *file)
> +{
> +	__poll_t mask =3D 0;
> +
> +	init_waitqueue_func_entry(&binding->wait, ne_doorbell_ring);
> +	init_poll_funcptr(&binding->pt, ne_doorbell_queue_proc);
> +
> +	mask =3D vfs_poll(file, &binding->pt);
> +
> +	/*
> +	 * Ring for a signal the eventfd was already carrying. The count stays
> +	 * on the eventfd for the wake up path to take, which runs with the
> +	 * lock eventfd_ctx_do_read() needs held.
> +	 */
> +	if (mask & EPOLLIN)
> +		ne_doorbell_write(binding);
> +}

[ ... ]

> +static void ne_doorbell_disarm(struct ne_doorbell_binding *binding)
> +{
> +	remove_wait_queue(binding->wqh, &binding->wait);
> +
> +	eventfd_ctx_put(binding->ctx);
> +}

[Severity: Medium]
Can leaving ctx->count undrained in ne_doorbell_arm() wedge subsequent
writes to the eventfd?

In eventfd_write(), wake_up_locked_poll() for EPOLLIN only runs when
ULLONG_MAX - ctx->count > ucnt.  If the eventfd is already saturated when
bound, later writes return -EAGAIN or block waiting for EPOLLOUT forever,
and ne_doorbell_ring() never runs to drain the counter or ring the doorbell.

Similarly, ne_doorbell_disarm() uses remove_wait_queue() instead of
eventfd_ctx_remove_wait_queue(), leaving any undrained count on the eventfd
across unbind or rebind without waking blocked EPOLLOUT waiters.

On EFD_SEMAPHORE eventfds, ne_doorbell_ring() also only decrements
ctx->count by one per wakeup, so writes with ucnt > 1 can accumulate to the
same stall.

Locking binding->wqh->lock in ne_doorbell_arm() to drain ctx->count with
eventfd_ctx_do_read() and wake EPOLLOUT waiters when non-zero, together with
eventfd_ctx_remove_wait_queue() in ne_doorbell_disarm(), would avoid
leaving stale counts behind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D32

