Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94D25606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QamOw/fQ
Received: by kanga.kvack.org (Postfix)
	id 6F33B6B05B2; Wed, 23 Dec 2026 07:12:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A3E26B05B4; Wed, 23 Dec 2026 07:12:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5926A6B05B5; Wed, 23 Dec 2026 07:12:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2BAE36B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:12:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 86E6A1A072B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:12:10 +0000 (UTC)
X-FDA: 85575134820.25.8EAF9FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id CE794100019
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:12:08 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QamOw/fQ";
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027929;
	b=xdimz+9Fhl5OMgO+y9AaWyVdDYxJUv17aKJtUPTn9nv6CseU1HNRs+QkY7Vex+xRP9dT9S
	u/qEY1s0JVXjYPWaTGBWTO2YLx+jq7L3vUK9OJEh2molxp69jYtoAkm+XJsAPcwO5RjWMT
	jnzxVgGPy4aQS28cj3gc09GPtamP8Qk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027929;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PCW05DRVHrzyfhXXk7t8EMi7WcKEqPFV0dAi1EiypgU=;
	b=uGTUG4vjJpMtiYLdKzs6qzEaSDZv4hHMAnlMInn0xAl7PL1lnJ3LKbsZGo1i+pSifLZKj1
	FGD9nxtaSG4IBRJiRftRkLgBZWQJ7Snhy0BpxWnwW/D8ipk38CuFcfmehLZGJXrFc5cGb4
	ZLC41jcKV+hEXz1UeujohGaVw8vWPnM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QamOw/fQ";
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D072640B32;
	Wed, 23 Dec 2026 12:12:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26CD11F000D9;
	Wed, 23 Dec 2026 12:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027927;
	bh=PCW05DRVHrzyfhXXk7t8EMi7WcKEqPFV0dAi1EiypgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QamOw/fQiCmFkyXp/IxUv7mXGS7IPj5xzb7ZFVIMdDJDHlDFo6usrK+YbU8vV7CZm
	 1bv+cFrIy5MOUpN0r+OmQIEGoRnxmRRefG0nnpbRbixFmNMHE6Tj6hIu92HiW1ia1q
	 j6IvG0dtqXmRm7OBdnGr69pSUqqbyJhgyssEJEYNEUOziQnJCj1+AmAyg46szLrT9a
	 nXHsLgzdSfHvNZMbQBDbDrPavMuTBD3yTXxhsMQ5YbzDZ0BNr4WJA5oIdCdoVY3TFV
	 DoqzhqRrO0tHivT4CIDUlHmLntdRJ/fYeUloIcAS0e6Cyz6eZhqRJmEP1WHeD4XOQ7
	 3PGXLU0s2cRmw==
Message-ID: <sashiko-outbox-286064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] block: add BLK_FEAT_NON_PERSISTENT feature flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianyue Wu" <wujianyue000@gmail.com>, "Jens Axboe" <axboe@kernel.dk>, "Minchan
 Kim" <minchan@kernel.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>
Cc: "Nhat Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Youngjun Park" <youngjun.park@lge.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Pavel Machek" <pavel@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222121146.209419-2-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
 <20261222121146.209419-2-wujianyue000@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:12:06 +0000
X-Stat-Signature: 9t6uifeihmdfzwj9ezgd8yxc7kmdgbwa
X-Rspam-User:
X-Rspamd-Queue-Id: CE794100019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027928-824786
X-HE-Meta: U2FsdGVkX1/byl8NSwgI/kofJANMhfk34gT08ajpz87hPRJDwBbhINAoTSDz0XRu7fHoXWjb8yifqqZ9HXeMiSpQK3DQHble97l7T1WIBMl0yg9sXFwgHFatcbS0zEjoqxfLFNhszqMVDf1HSJyXriaxaAu8eP8Dh/JlZGtxgt6N2r+Up3KDt6IZR/ZYucW76TNgYP/KRbjSdMISQw/NSHZ2ufVYTbWqDpVg0LJZ3OaoWUPUrJJY2H/nmvp20Yho/zvnQvCQooD/pClkhzM0lHrdQOPDI92hDUV9deJ5WNB9k++uz/Krpx5pYp8+yZ0SayGO1M7RRxkYqhoVidX+D03zuy8xREyySJM1Gv5OpiopEXXIIdGGuwET3Y+fw598ti7hOzrAAUwgoKpvocS0PNRjItvhQ0e4sgYFkMA0WT4Ew7PdydkJYta+HZhmLX8RDmTNW5oJVs9Qu6pVPi/a2TqiHPU56xovy+rD4t0FfxKVKppxFo0lISadcj9cBTmEJWOMSxobc0wrVfp4Lc7EIVSADNbE4ekVMa/5BkRIOuj9dpJo2lF4jbLrsmlyullLL3iQKv9uREoMUaITjZxyVrKnMGHGIQ4oAKkYBuLKwOrwiQGRSCUbnK4vk8iXEO1VEf9yl28hnUsOGSuZJbPDKI1CPjgk/JfuSgz6Ap9h6ENGs/0d7fDJm+iq8OzZiIKS1g2qSelIrOi1Y/hdcC03z07wTKakpec5z4xGnfToUVDMfl0E50tDuh/Epyr1djzemRqMyciWN/K8D0kd7Ghg29oDo2kw57+1E6iWXLhmb/k1o79F0pwX1yXUbyk+ntVW8g0KH/6kzpC56SUJtNGZe1iWxFCCliXQR7lHS367uA4reHJ2nQrz7lNQMJ+kndasPrl1yRGIDo+/4rnfJIFv5RqlVXhfHFhM6MlNYWCDvptd6Upn6zOsfD/Vyu6q6nygrASNzNsUWc3qtFsYGNg
 4TWu8r0Y
 sZ3UA+3OX22afJgfcFAg3mIKdcG0hNuyR11M7xZEWhlv4S4oaOnp+asmJsFUqx1+/i9nl95Ud41lnZ1gDO7WCqCkmVY9koTff9ERSXomIy87Qws0m2ooXrclsEqvqeeXC6eqvvXrZt5FkA+vsjLUP/d4s3QuggfGRsNROIUZiInvtn0dE65R5greKPVlHDcgE/LhUgxPX0hJa3qZguIcRtsjooiNth6zJVpm9g2qDaB0vSS8CJAPGIU0LN0Om6nchFlBpJYGhH63tvda2LYEUJ4p2Sj7XLPydXXLIkI9QS7JOuSu0eRVcaf5sLmgmE4kcCl8EsFP7dWHqzBBYJmYPq4Qm04CLqE5hfiNn4fHi/jdQAKinpu0CPnxaHjbbPQGsKwVoT6wtDCsc92Ea6EmBgKE2+M/OT5DWJq4dLxINAx2+zXog8wGFluCpwlXZj0T8hFESbgDcXqA3/eKYC28mjWXPOSimCY6rqwWd6NxfFeFk1D+7lWspihJs01XFgZ9JZA6jwZVRjBdiCTWm7pqOMcThaX5I0evXwUfTT59GiHXTfshFnOlnv9/7m0f8P1AvYQWicpHpEHuxqalLlyu/vH/GN8cExnzblukI60y486O42ev57ltTc+u53ZTCgd3ViHu8BUR+n5dl5V4SSoGaU4VwRVJtUPVhf0kmPd7YtsRbyZNefSHXTnq/4Jq6VnIfe2H/Y4AZmh1CajIk3otwGrH1vUqB5JdfusxkVSBmcvpH6uLb7fnRDFFVKejQ47Lny88KoHJ18cmoRLoHoKgMDF8i3hNGVqGnoRMxcnl6RSoNGghj/n/AXD6aI5O2In3CPPpO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] block: loop: loop_update_limits() omits
  BLK_FEAT_NON_PERSISTENT
- [Medium] nvdimm: volatile regions omit BLK_FEAT_NON_PERSISTENT in pmem
  and btt
- [Medium] bcache: missing BLK_FEAT_NON_PERSISTENT propagation in
  bcache_device_init()
- [Medium] dm writecache: cache device omits BLK_FEAT_NON_PERSISTENT
  propagation
- [Medium] dm snapshot: transient snapshots omit BLK_FEAT_NON_PERSISTENT
- [Low] block: ps3vram, z2ram, and dm-zero omit BLK_FEAT_NON_PERSISTENT
--

commit 9875905ff2c802c1d2c8a180b2b0ac81cc3f01d8
Author: Jianyue Wu <wujianyue000@gmail.com>

block: add BLK_FEAT_NON_PERSISTENT feature flag

This commit adds the BLK_FEAT_NON_PERSISTENT queue feature flag and
bdev_non_persistent() helper, includes the flag in BLK_FEAT_INHERIT_MASK
for stacked devices, and sets it on brd, null_blk, and zram.

> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef0..2d9388679e1d3 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -360,13 +360,16 @@ typedef unsigned int __bitwise blk_features_t;
>  #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
>  	((__force blk_features_t)(1u << 15))
> =20
> +/* device does not retain data across power loss */
> +#define BLK_FEAT_NON_PERSISTENT		((__force blk_features_t)(1u << 16))

[Severity: Medium]
Should volatile NVDIMM regions also set BLK_FEAT_NON_PERSISTENT in
drivers/nvdimm/pmem.c and drivers/nvdimm/btt.c?

libnvdimm creates volatile regions via nvdimm_volatile_region_create()
(for example for ACPI NFIT volatile ranges), and nd_region_to_nstype()
binds them to nd_pmem and btt because is_memory() accepts
is_nd_volatile().

Because pmem_attach_disk() and btt_blk_init() do not check
is_nd_volatile(&nd_region->dev), these volatile devices report
bdev_non_persistent() as false, so hibernation can write a snapshot to
volatile memory and lose it across power loss.

[Severity: Low]
Are ps3vram, z2ram, and dm-zero missing BLK_FEAT_NON_PERSISTENT as well?

ps3vram_probe() in drivers/block/ps3vram.c and z2ram_register_disk() in
drivers/block/z2ram.c expose volatile RAM without setting the flag.
zero_io_hints() in drivers/md/dm-zero.c also drops all writes with no
underlying device to inherit from.

As a result, bdev_non_persistent() returns false for these devices, so
consumers such as hibernation will treat them as persistent.

>  /*
>   * Flags automatically inherited when stacking limits.
>   */
>  #define BLK_FEAT_INHERIT_MASK \
>  	(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA | BLK_FEAT_ROTATIONAL | \
>  	 BLK_FEAT_STABLE_WRITES | BLK_FEAT_ZONED | \
> -	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE)
> +	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE | BLK_FEAT_NON_PERSISTENT)

[Severity: Medium]
Will loop devices backed by non-persistent storage fail to inherit
BLK_FEAT_NON_PERSISTENT?

drivers/block/loop.c never calls blk_stack_limits().  Instead,
loop_update_limits() manually clears and copies BLK_FEAT_WRITE_CACHE and
BLK_FEAT_ROTATIONAL from backing_bdev, leaving BLK_FEAT_NON_PERSISTENT
unset (and not cleared on reconfiguration).

A swap-enabled loop device over zram, brd, null_blk, or a filesystem on
one of them will report bdev_non_persistent() as false and can still be
selected for hibernation.  Files on volatile in-memory filesystems with
s_bdev =3D=3D NULL (such as tmpfs) also remain unmarked.

[Severity: Medium]
Does bcache also need to propagate BLK_FEAT_NON_PERSISTENT in
drivers/md/bcache/super.c?

bcache never calls blk_stack_limits().  bcache_device_init() hardcodes
lim.features to BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA and does not copy
BLK_FEAT_NON_PERSISTENT from cached_bdev.

In addition, flash_dev_run() passes cached_bdev =3D NULL while storing data
on c->cache->bdev, and bch_cached_dev_attach() attaches a writeback cache
device without updating queue limits.  A bcache device over a volatile
backing or cache device therefore reports bdev_non_persistent() as false.

[Severity: Medium]
Can dm-writecache report bdev_non_persistent() as false when its cache
device is non-persistent?

In drivers/md/dm-writecache.c, writecache_iterate_devices() only passes
the origin device wc->dev to dm_set_device_limits(), omitting the
writeback cache device wc->ssd_dev, and writecache_io_hints() does not
copy BLK_FEAT_NON_PERSISTENT from wc->ssd_dev->bdev.

Because normal writes and REQ_PREFLUSH commit to wc->ssd_dev before lazy
writeback, placing a volatile cache device in front of a persistent origin
can lose dirty data or a hibernation image across power loss.

[Severity: Medium]
Should transient dm-snapshot targets set BLK_FEAT_NON_PERSISTENT in
snapshot_io_hints()?

In drivers/md/dm-snap-transient.c, the transient exception store keeps its
mapping solely in RAM (transient_commit_exception() writes no metadata to
disk), so writes cannot survive power loss even when snap->origin and
snap->cow are persistent.

Because snapshot_io_hints() in drivers/md/dm-snap.c does not set
BLK_FEAT_NON_PERSISTENT for transient stores, bdev_non_persistent()
returns false and hibernation will treat the snapshot as persistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222121146.2094=
19-1-wujianyue000@gmail.com?part=3D1

