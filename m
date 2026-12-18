Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DE9D606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 04:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh9v/xDs
Received: by kanga.kvack.org (Postfix)
	id 2F0FB6B06B2; Thu, 17 Dec 2026 23:44:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A1556B06B4; Thu, 17 Dec 2026 23:44:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DEAA6B06B5; Thu, 17 Dec 2026 23:44:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D13E46B06B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:44:54 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 442E1C0415
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:54 +0000 (UTC)
X-FDA: 85555863708.02.6569686
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id A3A71C0002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Zh9v/xDs";
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797569092;
	b=NmOgfC7Wkc0n9uJ/BdPTHR0hqjzEwMktLkm59PV0K2t44FdV4CYTAVhOt19NZwApnNTYY5
	bbt88K6Mm/mSLKMOLOXvIK7OwUjffsqByy6TLI8mPSSYiVa3Y8oFS8xeKlbNjJjkXaKUK5
	MPQUvDm9EbwwfCE/clbxGD9B7QtXhO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797569092;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xU8lBSXPGQWUDjaAvxxa/cg4ABP5/EYZ8FbK5fXtyJc=;
	b=KOApymqmvCEqy5V5fhvuk64ByH4UCkzBaXXQLWZfVZE5lc47+8XK/RO0awx1Xwu0T0FrJU
	kAaqf2+iGMu3m2LLV90Iy1be1FiDOkqcm2YzSiOT9EQEzOn+7K0GHxoEBaOH/F0I36y3Ce
	FwMFpyyJKLjkeuM8D/LTcuiTzk3u04I=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Zh9v/xDs";
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1ECD3612AB;
	Fri, 18 Dec 2026 04:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBC971F000DB;
	Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569091;
	bh=xU8lBSXPGQWUDjaAvxxa/cg4ABP5/EYZ8FbK5fXtyJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zh9v/xDsI00ZSVnAW83SmllsoaM5upgkceNvMoXicbH+nWD5aeYQYwaEIPrdXUZBk
	 JeEoTlUQ7oJN7MzgDm1pcAr/pooMuOs1AKkB4ZGzX06WYIqL6veW/Zx+jDAZN3uyuN
	 zit0EhMziTG7jCp/4WOzY2jLQwjvt02UqDgwh12vYq7ECFdkpypbNLEIPc0TsXaymi
	 AFU8Vm3FrKS8znLmMALv86GaqjTbbh1CMlnTQmfdL7pGDPdjCNW73zuVuuU8hXYE9C
	 FDXejnKS/TBcFvaOCdJQmMwejf3co06gwUqGeqVCAeJXztV183rt0YmMx9RI2GQQ3W
	 xmMuy7Yh96kCw==
Message-ID: <sashiko-outbox-276729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 17/19] drm/nouveau/dmem: commit migrate_to_ram()
 only after the copy is confirmed
Reply-To: sashiko-reviews@lists.linux.dev
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261217044208.3464597-18-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-18-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:50 +0000
X-Stat-Signature: ye15x8xrxfdjawpr15pzsowssmyr4pig
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A3A71C0002
X-Rspamd-Server: rspam01
X-HE-Tag: 1797569092-94725
X-HE-Meta: U2FsdGVkX19FT9XySxYHPFs0SaMVmqGRYj6AW0xgEVN2lRf7QrP4FXqpt+W6Pxp1ZQ22aPRZ6JTpK77VovrT7LtjHvPi3k8yH1isq5FT0/k37yaBe10vFWjqsnmt2pvJQdcrgTlGHq/aZvteVPH9gIGfbko7ZIzSSPEiodjBDWo06jHVHXfVdq6MfaaUY13Hlcgla1QfyEL06O2Y0uTWzeD3uv1XSZpBycGmcTDDsnIlPyALsUxQn8pWbiq97ZWKnX4/gLm9MylNr2dXcKQupsdq5rDMLhBGBydV6jnH8gbGDmCeGlzzx3SH27mY7NYLWMN/LxGns0M8cxbOSMBt/WuO4ww6RozHUAaynjtrTICEx9+8e61355nRwraSyIrO9lUD6rW3t36GvOcHr3gdn1dJ1Sgha1uyaEoVjlf7XKQPDzathGjN1SHozjGJb55a1pJp2ubr/zQSZX4VDi+1d0Hz1Or+ShV3RBXe1MpGqrjQF7tQKdD4/jEqN32uNdCBqTVjeV5tOeGnJEkCQDo05V3x+loF+cHZNCIke70V1vwL9Ob6J4bVe3jVdGIXqcUn4IzvxGXFXWiReSlSqlcw2MJM8SRAw2AXT2l+Vw0jAbylyZRdJvbAzZe4/B+6/BXR0lk2iItZEanQ2NuZZtw7MQUqBdiF7gs0nrBWsc5crq6w6RQbPSCLxAxzYnBh3Os7+yfjoE2zI8k6rbkUFuZ0CLgY16I7SXLCzJd0E3tm2uTxfAFHfMsrxoPXn1v+PVJYnUPDoTTf407NrLuhwuq39DyLNeXb4/gc5m649ux513Bu0t7F/v+a4M34pAUrSc2Pke70ENd2QSpfHjZzTHoCT7xORdlIViF1rBJlpm/ovLjO8XhJpa7vuOcXoEv7cFP2NiB4gWe9OtW9R+WHD1458eTdsIaROsu39Ajq/XCJxN1YQBcfVymNlxwIuyMNDBo8eX3wAk98xFe5qgqcprx
 sc/rlg0U
 t1ro5/ZVB8+NcQ4tYWgrSJ9hqCatObZr7PRBP2Xq02sFGcWt5TtKxG9qkVabhK/QF34YB8V1PLeE3xoyPy/7NssndrguLWy4NyC17H/FepkRW/5qTdP6SB1jbqaA6D9JklfJ0L/xwJ9EPHFgqkvw2jzS2AZypvzdEfhXUILhJ+CAX8tKxqbv7LsrY7sbEyA8LTz4udGP+nUfYffqx50o9VpVMrurZeWX0Rv8MIwQzDbuAILXIqmITPTHgdQHTq0Fruq5RlcuMOED7I0ZNZgj06r+ROZ47/s3EvI09CWlgQp33xbRht1wh+X0yAYA09hxf1og69o0K5QhOgWD1bqicn/W7uP6TGkq4SeqqF4Mcwij+gY1oLY4HdMJFmo2lba5UlCkc45ARIPIluTXXCn0+vKgGQo413yx/FYQE8s+InC699AkvrvHwBDvWaODMWuT8zSa0PNWqpMLR3GBvXXa3ua6BOo+kI6TsFpIPcrrijpiE3zHxHD7189lmLqpKyU++/RikMyORtrUj9u0iTc/8QRt8t6rJevtwoCa/bAUDQiyNhwFc9+Qbcy5MKwbpQNagRY2jSIe5BGBNiYjRFEKtn1gF1GBYHNn9TY66113VsMYxLBP8hncOaPbXWRxcDjtrDzDW+YbtAxBHbSlZUAfQy548C0cKUk3iXsDLZ1NFUlGfykfRKDlMqpcMB1XKzPC9n1wYZQrT0WnRhI7nvmkN/pqcVLRmbg+u7oUp0gAco3fWEYa84+NO1CRdHwHhZgHdwmBfsJyaaC8zhFaKfKYgbQ0d+pgaUvSXIHVzvuqSox56nksG6jwdnIKIqbIvQmJxlr0u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: unbounded folio and DMA leak in
  nouveau_dmem_migrate_abort()
--

commit 9c1168da5ddeb287b6e798d13b249b09bef4cd2e
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed

This commit pre-allocates the migration fence, holds the copy channel lock
across queuing the copy and emitting the fence, and waits for the fence to
confirm the copy before committing the migration in
nouveau_dmem_migrate_to_ram().  If the copy cannot be confirmed, it aborts
the migration so the device-private PTE is restored.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nou=
veau/nouveau_dmem.c
> index ec6332d7d5b3c..218e016475f07 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c

[ ... ]

> +static void nouveau_dmem_migrate_abort(struct nouveau_drm *drm,
> +				       struct migrate_vma *args)
> +{
> +	unsigned long i;
> +
> +	for (i =3D 0; i < args->npages; i++) {
> +		struct page *dpage =3D migrate_pfn_to_page(args->dst[i]);
> +
> +		if (dpage) {
> +			folio_unlock(page_folio(dpage));
> +			args->dst[i] =3D 0;
> +		}
> +	}
> +	NV_ERROR_ONCE(drm, "svm: copy not confirmed, migration aborted\n");
> +}

[ ... ]

> +	/*
> +	 * Commit the migration only once the copy is confirmed. Without a
> +	 * fence the copy can't be confirmed: treat it as failed.
> +	 */
> +	fret =3D nouveau_fence_emit(fence);
> +	mutex_unlock(&drm->ttm.chan_lock);
> +	if (fret)
> +		nouveau_fence_unref(&fence);
> +	if (!fret)
> +		fret =3D nouveau_dmem_fence_confirm(&fence);
> +	if (fret) {
> +		/* finalize restores the device private pte, data intact */
> +		nouveau_dmem_migrate_abort(drm, &args);
> +		ret =3D VM_FAULT_SIGBUS;
> +	} else {
> +		dma_unmap_page(drm->dev->dev, dma_info.dma_addr, dma_info.size,
> +			       DMA_BIDIRECTIONAL);
> +	}

[Severity: Medium]
Can this leak destination folios and active DMA mappings without bound?

When nouveau_fence_emit() fails or nouveau_dmem_fence_confirm() times out,
nouveau_dmem_migrate_abort() clears args->dst[] without freeing the folio
or recording it for teardown, and dma_unmap_page() is skipped.

Because neither failure sets dmem->migrate.chan->killed, a process catching
SIGBUS and re-faulting the restored device-private PTE can repeat this
indefinitely, leaking up to 2 MiB of host memory and an active DMA mapping
per fault and leaving dangling mappings on device unbind.

Could the abort path latch a failure state so later faults bail out before
allocating new destinations, and track aborted entries for cleanup on
device teardown?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D17

