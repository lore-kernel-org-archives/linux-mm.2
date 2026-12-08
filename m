Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21556606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff0Tnogb
Received: by kanga.kvack.org (Postfix)
	id 365A56B00EF; Tue,  8 Dec 2026 10:36:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33CB56B05B7; Tue,  8 Dec 2026 10:36:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27AE46B05B8; Tue,  8 Dec 2026 10:36:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 962A26B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:36:31 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CFFD380C75
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:36:30 +0000 (UTC)
X-FDA: 85521217740.06.F71A6BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 19BED80017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:36:28 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ff0Tnogb;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796744189;
	b=OOJi5aEUt4oMAwEE9OwuM6zZGtpjRuy7XGT7AIQPXhYu7BOJbs6w+7Q5X9c+0uAR2ytBX0
	09uWP5pU9LQ8GSnIZfr0RIyteL7zxsjVGVEm4KxYUB1P5J4QmNzi6M2qVQByGweSdPsBjR
	GyagckYggPRvqZUjNdVxLhGkXvh7LqE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796744189;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D1UMHqWuzsdCM2yJ9e4H6pQnGzY6LSp6ebcrlqx5ZaM=;
	b=yWNLoGxXjZnDyYsJLiXErzyeF4d1R0oA9ZtVgFpMydxsOcOBGAJAUdNGE+9hcEXzdvZlUb
	CEKYQsBeH4kIbwFoXSKJjnvXA13f6M6Qf+CUxvlzxR9un5dbxUR8plL0XK+BwkpBfbCX+u
	BxE2iADVXlpX+UMaW/3xZakZ2m/TBqM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ff0Tnogb;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BE5743D0B;
	Tue,  8 Dec 2026 15:36:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2D21F00936;
	Tue,  8 Dec 2026 15:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744188;
	bh=D1UMHqWuzsdCM2yJ9e4H6pQnGzY6LSp6ebcrlqx5ZaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ff0TnogboZkT2xPDgooP6JFpGqUYY5Gy64xTawIPHzUU/vp9+fl0jpcY5A+IXDDMw
	 meeTUm5VC1lWb4q7ghe400bT5aLLl277J4vVVBihSrsJtkjjozR4NgpwTQgNItOP6b
	 sc91mY5YzgEws2rGBBnx1wVz+yfvNnZfaAwA6QJrNPOVKfm299lJ3P+90qmjQPXLuc
	 GWKoMmjh2gzY+ieMs7hxaSCYhppvKzCDfq+zC4nkXLocJnSJNn6wu2vad+To68eUcL
	 /gZ9o9SwiaOuq7y7RB3QwZigkLsV2zvLOwdITlmNexMrAWDjdooQsIwPznku/zqUW6
	 RILN6pU9zbUyg==
Message-ID: <sashiko-outbox-256918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:36:26 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 19BED80017
X-Rspam-User:
X-Stat-Signature: 4hcou53mdgryd9etqkdmm9skfaxz77d6
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796744188-572212
X-HE-Meta: U2FsdGVkX1//LMdRTbwZpmhsF5eJtKPpsSfKNx5pLKuVBsmVtXTdlRjX7lXKxoAZSQlT0ttuBLHiMUOdkvc4GqvdAQ5v70bl6qP2EMkzFQmhqS7tp18HzO5cUvl1/O32OB7FeI+MGXB5aTmOb93vbXKpItO34PFKhTx2+BjP3A95bjh1WRCikf3j+OLfvTl4hMZoOXWgqhdaqc8WmN+QanlaGvCguRPwqhimnEu+6WIuY7YHNYYtoh+06SWgwlmiYZ6LfLlTwrdscHNXDE342xLLmRCp1FAspjt3Bw2ikylT1l21qpuHsal8wzFujit9oMmZ9HGbZkYizTCYD2Tnwg7EznfPVeTLXciaSNejvP2pyIQlFkaGIwykNrG827xgdFcleVPRyWk8wdiW3gw90QpP4IDvsoKJOz7pbPQ11Cp9eCLPW1QADRg5ZQ5AOelHzcDkAFtzhKwLlWnPL2cV/OPJNRGdpInQmNzRLosdF3bFIcl22Hh+asGnDgPzNDOip32wglOcvvxQHie3paC2EuwiErKex0a+fEeItod/AjJu05lz19bYeCbzG3i4DCXqfW/iAHDjMGAtUjyfF8oho3s2g8RSVxJqYRkQ99GsZW/HB63AeElPYBUcbtZECl0+/d87M3U/cm2TFRF7VpFfhj0/xRnfV16IXChL3r0Dc96KAFAtdk5bi8FEhTHjEtDRwtkh3Tkb/ZFT0UTgNKiudH+slnpNl5fOAO5776XMCjLat2TZoqVY1Jup9j2jzHVCMVGF1BwX9xXtTorUHW0xmLhzT/7K1THZoqmKiloA2oZvJ4yRmc5C6z4AebNwKazyyOeakapn/FEUqPfEZ/Y8iJ3gb70XAI6sFfVPK+8nuwCmutm3lHAKdcFiGLDJfKYfD6VHDDS6/DFfubT/VK3Lkt4WhmBH4tMHY36b2cwSBmg+Dn7bh/SaId1eGipXZIaYT/yR6lAvElwg7/8vf+S
 h7S5tDTf
 IhaS9Vmxhi+GYdKBLSNPcvyZ8Znq/D7CvEOl/NVFrK46lgma5wgx9pZ9phYYW7F/4cv8mM2TfVed03xGNbvYUUzcswaMLlmr34adE5P3UtgE1JFEh6b4nY6Gm+RYxZevqr7pcPg/Y0Nf9cRQxqPkxL9hmJpuZlTuStpM3aNrcdLdtU52y9FErZKyU7JDACx6hTRFdbFVwF/GnqQvI7/QwFhcGz1tIOCg57yaNVPnNu0tSJZvHxSIzc9M4CNvjIjn/Yz4Xg+GzM1k2THk03SGyKnQHAEcRvz+l8Ht6gxuqg2dqdpp1zHprJg7ukhuqUx/ppBpZPg5hiXa3F8fSE1FgtYVORbQoCVCaglmpz3Y2ffQIHS+fhZpxh5EN9NvAhRqqc3O1JohpC14VtCIxJOc46EZgf4tTYIEHc7U7z0elMmvZyJZ21mXh7JYiNhp9vNXR7uhFyoAwsqchXQdwCB+RmLPdgwfXuReGfH0WVOxIts0f5VtO0fCZlkllaoI8Cmdb/7bOEvc9DYQ0p7vfhv7LNJBQQZDtUMXrQf3OoSzDAnwTr1RMgb4gM497XGXnj+Yc4gtJwGSZz1Nrlr4j/q008oah72sD9Bbw3quwBY1CanbW5DUWQtDqF7rimoZ4mrV6lngyc29L2mX77vZophNnVdadWWECcsQJu7+ZbFME0Vc1Ox8cdzESIOjHsf+9cfnI4ITI26yWr9PzWXtYVHD4h+RDvZRFA1RRSRU9d4T6OSJMirWMC9R5qXh9S9PbxqRfwF6lpPf5jkD48daw85HlF0ENEvFS8sNsJ3nc1BKByEgJmMkvixYk/K6fBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kho: concurrent kho_disable() can return before bootmem
  release finishes
--

commit 33b026729d2b4af249ef3bc68d8c0ccc0468cc30
Author: Avi Kivity <avi@scylladb.com>

kho: allow disabling KHO at runtime

This commit adds /sys/kernel/kho/enabled so KHO can be disabled at runtime,
converting its MIGRATE_CMA bootmem pageblocks back to general use with
release_cma_pageblocks().

> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec=
_handover.c
> index 42c6609a1766a..c972c764aa8b3 100644
> --- a/kernel/liveupdate/kexec_handover.c
> +++ b/kernel/liveupdate/kexec_handover.c

[ ... ]

> @@ -2114,3 +2117,136 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,

[ ... ]

> +static int kho_disable(void)
> +{
> +	unsigned int i, cnt;
> +	int err =3D 0;
> +
> +	/*
> +	 * Holding the kexec lock serializes against kexec_file_load(), which
> +	 * places segments into bootmem and skips checksum verification based
> +	 * on kho_is_enabled().
> +	 */
> +	if (!kexec_trylock())
> +		return -EBUSY;
> +
> +	if (!kho_enable)
> +		goto out_unlock;

[ ... ]

> +	WRITE_ONCE(kho_enable, false);
> +
> +	/*
> +	 * Stop treating the former bootmem areas specially: preservations
> +	 * there are now allowed and hotplugged memory is not made CMA.
> +	 */
> +	cnt =3D kho_bootmem_cnt;
> +	WRITE_ONCE(kho_bootmem_cnt, 0);
> +
> +	/*
> +	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
> +	 * rather than hold it across memory hotplug locking and the long
> +	 * bootmem scan below, where it would make crash kexec and crash
> +	 * hotplug updates fail their trylock.
> +	 */
> +	kexec_unlock();
> +
> +	for (i =3D 0; i < cnt; i++) {
> +		unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> +		unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].size);
> +
> +		release_cma_pageblocks(start, end);
> +	}

[Severity: Medium]
Can a concurrent write of 0 to /sys/kernel/kho/enabled return success before
release_cma_pageblocks() finishes?

kernfs_fop_write_iter() only serializes writes per open file description, so
two separate opens can enter kho_disable() concurrently:

CPU0                                 CPU1
kho_disable()
  kexec_trylock()
  WRITE_ONCE(kho_enable, false)
  kexec_unlock()
                                     kho_disable()
                                       kexec_trylock()
                                       if (!kho_enable)
                                         goto out_unlock  <-- returns 0
  release_cma_pageblocks(...)

CPU1 returns 0 while former bootmem areas are still MIGRATE_CMA, and
enabled_show() likewise reports 0 as soon as kho_enable is cleared.  A
workload waiting on the write (or polling enabled until 0) before starting
mlock() or unmovable allocations can race with the in-progress scan.

Also, because kexec_trylock() runs before the !kho_enable check, writing 0
when KHO is already disabled can spuriously fail with -EBUSY if a kexec load
or crash hotplug update holds the kexec lock.

Serializing kho_disable() with a dedicated mutex held across
release_cma_pageblocks() (while still dropping the kexec lock before the
scan) and checking kho_enable before kexec_trylock() would close both
windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-kho-runtim=
e-disable-v2-0-6cd810c34767@scylladb.com?part=3D2

