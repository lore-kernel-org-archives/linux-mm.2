Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23756606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 07:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4Yt8+no
Received: by kanga.kvack.org (Postfix)
	id 9AE216B05B3; Sat, 12 Dec 2026 02:21:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 910176B05B4; Sat, 12 Dec 2026 02:21:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 786776B05B5; Sat, 12 Dec 2026 02:21:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44CBC6B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:21:38 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9B00240AAF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:37 +0000 (UTC)
X-FDA: 85534485834.17.66E0B86
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0315040007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:21:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4Yt8+no;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797060096;
	b=s4k+twL4IESEiFeTNCT+gwv1ZeUQTC84zQ2S09asRxW/wVMWmeD1SPGAX87mZ119hU53qn
	XOqEoTIybPRF2zqCMEAtgmUOSXTXcwdm4oKbB+jAf4w2U88rDO0IYtuQu7mtN9xNRYrHgq
	FgbR5bUgGxP0Tuxk2eyiQ7AM9EQL27Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797060096;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h6TcMW1yATvPdnIrxCUk7bgU3HdvcYQH41Pj1UH6eEk=;
	b=XvgBuGw1EQL8/Z7TI1L85N9hAZRu7v20vIn3T+8oDH2ocj89a96iPKiNMlI+Wz28g/8lDz
	wTuOA0Ki8kKfdvxyP8hVEOa58pU3cd8H9TbNFHxiapRZ2uJ4+saXZqvKevYdPvkga0dO+t
	6VHilWr03MktgP4GResKVB8KeNydQ48=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G4Yt8+no;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6720A6017D;
	Sat, 12 Dec 2026 07:21:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4971F01562;
	Sat, 12 Dec 2026 07:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797060095;
	bh=h6TcMW1yATvPdnIrxCUk7bgU3HdvcYQH41Pj1UH6eEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G4Yt8+noyJ0O4jgCG86iRdLn5LexPvtMUGrp8U6ayzoD12EzNsYLXRlk7oZ7N4T8n
	 JQ8qvBpeeFgSUF54Dm56RaeJi+jLLHrFiGGRtInGFFp6QkfyCyfw4pLHkzEt2M6GtZ
	 4yqfWfbFDOIWbbyNPmNeCoFlW80b2L9dONI2grFUZyjJ2N0zrfzIl0LDr/Sq6A+evi
	 iWr7CvAY5rAFiwHb6Z1EsL4IYcZeV4OdJiuccnn4kswie7Sofe1yNOCwDzYs+T+B+G
	 sEWuvHKSkUYENvGFJamcid9g6310MwWtFC15AsMSig6p+CvEg9jDtg/2pOxJ7ybP7y
	 MWWbRn+aLZifQ==
Message-ID: <sashiko-outbox-265158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
 swap_slot_free_notify()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfeng Chen" <chenhongfeng0212@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Barry
 Song" <baohua@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Jens
 Axboe" <axboe@kernel.dk>, "Johannes Weiner" <hannes@cmpxchg.org>, "Minchan
 Kim" <minchan@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Yosry Ahmed" <yosry@kernel.org>, "Wenchao
 Hao" <haowenchao@xiaomi.com>, "Wenchao Hao" <haowenchao22@gmail.com>
Cc: "Hongfeng Chen" <hongfengchen@xiaomi.com>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Youngjun Park" <youngjun.park@lge.com>, linux-mm@kvack.org, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
In-Reply-To: <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <20261211072047.1868714-3-chenhongfeng0212@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:21:33 +0000
X-Stat-Signature: 5fssupw6c7g6whjyy5igrii8j15ejpj9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0315040007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797060095-217254
X-HE-Meta: U2FsdGVkX1/Ei2OfxHkzl+Nw7mU+jSGzp9F5MirPjIc713S25lVacqPN9tin1/Rk5/+lOfYAHVn71Ego4nhmmrBcqn/zG+lfTVqZaBCKeybGf7x38bS56drzCxp8VMJ91rz/K76ICiwWY4GPahRXTMy0ETeJoo1L4slGVzBGQ9lIfzJYHcrJ3dR8yhl+MdeNKWvg9c4oZcSyvK5hwiQmMHWxZrNRZhWC5wDLXc5H3CnavIioxxDqBrS8DXYsmDzxtx5sRhKUPHNNTwcIhAAVyK95gj0sxs6pQfe0Sn24uwu98aRfR7+kKswVT8PUN80Y37KX+3m5A54OQXsEEYXKJOv8I1zt1wVuldaNyBDT4DahOHQJGmugWj22Hpy7gucUE0Eif3VgfNqZesj3ID47xjqPKiRnY6/Mjc6HwZAlNUmZ64mUfz6gRZAEsbzqTCWKDEkz2TOElsfAaVbjLj9LAcmhiIuLNx1OnQbpOavQI/p0V7Z1COV1gnV7nk7BLrmyHgTEHQ1ect0yvp8l3kUErDWGI4gq1/SMNzrg6Na3K/Mouhyp592fpUl1KbxvA7HH2xkSmDtV9fhswjPrNUWI0j3qupFl0xiYkPdNJXX8McBOQlozMvDLnFE8fQnhMcalYYOvXb5W6T7L/MFeWZ81MwTIxcwtCwkdBxVbVGDpVW/2EBO9fW/GaUQWkioNr/nRloh3HVj+0jz7lb1NSdp/olVPzFshDE+hp13Gd/KhGJeHTmhgLHKfNCMK2F6BSnQGRP7AUziE31I4pNZOaUJ70n5sBCobeGiErwoofnykcrwMdMxApfGCr/hHRgqQZoX1Z9NNDrTFzUczzDnUhfVRp+m6GTVcAtMTAnPERwdb1aAM2Sw+SqWfwwitKI83IH+SbucOIjn+hDFSBKjNZCuJD84qgs8Fl3msoxzSN2oGg0aOhkWAo/2br1rbj+IGUD8FrYC7S7a+m8dS3bcU8ar
 WmU1Ajy+
 C8imEP2XnUSVYg2YILA59lKFzUwK7fsVzGb57UswrCA90taTvx6LlEujHfbKtmk9PZDpu/Fm/pufTSJtdH+wAd4r+MFqW1/TWjoybQW6HR0nXhgxUUORjUkET8OYJZRRwdPGSltfXkBOeHUVa/LW1jjem13bG2kKAdYycXv1MuKfhITuO2siEy5mxHUzmQy1o8AOYJ+pmDW/9uIrZtIMFksVprUClbXB98LADFGvfybuFym2DiICVESA+ZwDk80oxC74GY8ggPgq9FkI6mJ1PBQ8Ei2nPxpZic2Aig+B4UzVRMig1lWeDE+yclrZ+vHBK2UsDbOxmv7vWp3i1NWXWtrcJgLzSsQewgiOf6tyl+HkMo4Z4f6HPOuRvVkN0LwL4k4TgjhFRKLb7RzsiP8HTF22+QlDf0rQMikXyIE7eI2xYM9ImTPr80DkINOSRhPb5f8b5iMCeZmGCD3eACrgSRWhXsKsIywJ/GBcAhO+McnmghMEKOLQknCw58yqkcrzPixhBA7JE742WeQYIvqwslP3GBXgVGb7PnL95RLV0o6sMBmppSrTWUZo5KUZxaERRExs20NCB3Kj9s0BJGJLcMaftMrKkF00uuxFFMkzUlnpYWw+RvAHK2sPhtZmE/a7y0BfSwvy6Hfi69S/kRHxXmfZR3vWR0idtjRY3JuCe7Wg6TsYtGIbIl7ZEcudtZ4OBvWtF8dMZoPeMnnhcK+A5KsTV2T/CcqTxwZL0jmA4sisaihqp9SR6owjkFC1Xx+F9LLSSU3ZhbR6chDOiXzoFWhIe8uQBN8Xx1kMPlmkFVdUkZzrf2HjoW9q2rx3V3fs1mbSKP9S+j7bvu1eYSFtldxnqyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] zram: slot unlocked before deferred zs_free_batch() in
  zram_slot_free_range()
- [Low] docs: stale swap_slot_free_notify() prototype in locking.rst
--

commit ab812c5e731fb9decfc0d4bdfa6d41267cadc06d
Author: Hongfeng Chen <hongfengchen@xiaomi.com>

mm/swap, zram: pass the freed slot range to swap_slot_free_notify()

This commit changes swap_slot_free_notify() to accept a contiguous range
of freed swap slots and updates zram to batch zsmalloc handle frees with
zs_free_batch().

> diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
> index 6e1d25f51da6c..3413ed45fcc46 100644
> --- a/drivers/block/zram/zram_drv.c
> +++ b/drivers/block/zram/zram_drv.c

[ ... ]

> @@ -2860,13 +2871,50 @@ static void zram_submit_bio(struct bio *bio)
>  	}
>  }
> =20
> +static noinline void zram_slot_free_range(struct zram *zram,
> +					  unsigned long offset, unsigned int nr)
> +{
> +	struct zs_handle *handles[ZS_FREE_BATCH_MAX] __uninitialized;
> +	unsigned int i, n =3D 0;
> +
> +	zram_stat_add(zram, ZRAM_STAT_NOTIFY_FREE, nr);
> +	for (i =3D 0; i < nr; i++) {
> +		unsigned long index =3D offset + i;
> +		struct zs_handle *handle;
> +
> +		if (!slot_trylock(zram, index)) {
> +			atomic64_inc(&zram->stats.miss_free);
> +			continue;
> +		}
> +
> +		handle =3D __slot_free(zram, index);
> +		slot_unlock(zram, index);
> +		if (!handle)
> +			continue;
> +		handles[n++] =3D handle;
> +		if (n =3D=3D ZS_FREE_BATCH_MAX) {
> +			zs_free_batch(zram->mem_pool, handles, n);
> +			n =3D 0;
> +		}
> +	}
> +	if (n =3D=3D 1)
> +		zs_free(zram->mem_pool, handles[0]);
> +	else if (n)
> +		zs_free_batch(zram->mem_pool, handles, n);
> +}

[Severity: High]
Can unlocking the slot before zs_free_batch() cause a use-after-free or
corrupt zram->table[index].handle?

__slot_free() clears the slot flags and size and returns
&zram->table[index].handle, leaving handle non-zero until __zs_free_one()
runs later in zs_free_batch().  Because swapon() opens the block device
without BLK_OPEN_RESTRICT_WRITES, concurrent readers (such as blkid or
udev) or writers can enter zram_submit_bio() and synchronize with
zram_slot_free_notify() only via slot_lock():

CPU0                              CPU1
zram_slot_free_range()
  slot_trylock(zram, index)
  handle =3D __slot_free(...)
  slot_unlock(zram, index)
                                  zram_bio_read() -> read_from_zspool()
                                    slot_lock(zram, index)
                                    read_compressed_page()
                                      zs_obj_read_sg_begin()
  zs_free_batch(...)
    __zs_free_one(..., handle)
    __free_zspages_lockless()
      <-- frees zspage in use
                                      zs_obj_read_sg_end()
                                        <-- use-after-free

The reader sees the handle still allocated and accesses the zspage without
mutual exclusion against zs_free_batch(), leading to a use-after-free or a
crash once __zs_free_one() zeroes handle.  A concurrent write or discard
can also call slot_free() to double-free the handle and overwrite the
zram_table_entry union (for example with element in
write_same_filled_page()) before zs_free_batch() dereferences it.

[ ... ]

> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef0..6e00ad2f24774 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -1589,7 +1589,8 @@ struct block_device_operations {
>  	int (*set_read_only)(struct block_device *bdev, bool ro);
>  	void (*free_disk)(struct gendisk *disk);
>  	/* this callback is with swap_lock and sometimes page table lock held */
> -	void (*swap_slot_free_notify) (struct block_device *, unsigned long);
> +	void (*swap_slot_free_notify) (struct block_device *, unsigned long,
> +				       unsigned int);
>  	int (*report_zones)(struct gendisk *, sector_t sector,
>  			    unsigned int nr_zones,
>  			    struct blk_report_zones_args *args);

[Severity: Low]
Should Documentation/filesystems/locking.rst also be updated to match the
new three-argument swap_slot_free_notify() prototype?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211072047.1868=
714-1-chenhongfeng0212@gmail.com?part=3D2

