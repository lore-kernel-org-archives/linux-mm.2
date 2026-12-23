Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69AC8606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjR4Y++I
Received: by kanga.kvack.org (Postfix)
	id 70FC36B05BC; Wed, 23 Dec 2026 09:41:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C18F6B05BD; Wed, 23 Dec 2026 09:41:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D7276B05BE; Wed, 23 Dec 2026 09:41:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 373006B05BC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:41:36 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A6FB01C410E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:41:35 +0000 (UTC)
X-FDA: 85575511350.28.29AAEAF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id F1BC2180013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QjR4Y++I;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798036894;
	b=L16Ok+OkzpFlAkejDt9wSRaT4KKPVWrZn2Eeby7Hj7wFoVED9Pw8+u+eRx6LDf4IuajtcI
	KU6xScn+uDfQcHUxqYyAa8EgNQEVtfR3GvYsf1TGMOCOa2eYNXl8XEPOIPPkldb5KAKEy1
	70QP76S06UdqZE+6bicj10ahc6jHZps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036894;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IMA00CFAisWOXvTG6k8bAH9K0DsPIBkT4vPTi2vwgc0=;
	b=qmDZBvyJPnfLGsHDCakcheFt6qk17R099nfwGwSbvqKcs5G54Mfl/JJTMxx8x52tZe1JdB
	AwRjbsUjhyIE+IwxhDDPlV9tI1PNC8DGq/BYFrIAyjaFWvonZ6UsgVVkEkWG/sXuaePeAm
	oEr5l9nw1Pc6ztZXU8lA84WR+kQVFwA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QjR4Y++I;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D28D60018;
	Wed, 23 Dec 2026 14:41:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABE71F000D9;
	Wed, 23 Dec 2026 14:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036892;
	bh=IMA00CFAisWOXvTG6k8bAH9K0DsPIBkT4vPTi2vwgc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjR4Y++IQGsCdatR3gb5ROc0eGMkYeZd2jYpSggCMxDSvTw/UuLCbVPy2TL6QeWhu
	 Lpo/Hk/iMhtL1VdiPimkOydfc6oSa6lzTY7W31OsyLqCue+QXCqomXIuzyuLaiUhPJ
	 5KEK/etbU4XOKBjWtJY4MDG869hcWTPhfEfv62cdJ2gqKz0M/Oo9Lo4B1+J/FJmYXn
	 R6O5vwat3qQ/YVbZwPBIMQpfRdy3tviTiYyW4eadaNedNDQr1MQXyaeCLBwMPuW3a6
	 /PvIKMnyBEW/Y0rdkYITUB3CgUIrEwrEtSYDKr1/tgtItmG2E5bJ5QYZ/MUwq0yiK1
	 qLt787foDAPOw==
Message-ID: <sashiko-outbox-286294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page_alloc: refresh percpu_drift_mark when
 watermarks change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Nishimura" <keisuke.nishimura@inria.fr>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Christoph Lameter" <cl@gentwo.org>, "Mel
 Gorman" <mel@csn.ul.ie>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222143940.389413-1-keisuke.nishimura@inria.fr>
References: <20261222143940.389413-1-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:41:31 +0000
X-Stat-Signature: jxmfj57gcb1afoiecfcnpdzhdnmntr6x
X-Rspam-User:
X-Rspamd-Queue-Id: F1BC2180013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798036893-147573
X-HE-Meta: U2FsdGVkX19PuDYlJY5BYSRlIw01SmC8XFrp7HtH4fjxNoy2xGgksHkXgUccUvsi4omxT9P3uH9kTT2LXP532IMsVmcJc1XLHRUtN6RP1GzhHb6O71dRBAthCgvQ4evW1o+m+I14hGq2Z4xOL/tiJXSloWUPyUlxPnRZWwHqwHEq5dpkUZtqFkrkntkCnmQ9I25Hz6a5YY7l1X6qxWGTzVv/mRFnfF7/qMh84i83ket/GKBA4AsTNzGiWcfcH4ySWz/UtjHbaC2HAk8twTwnsF/zOfmA1alJoaXAiEavQX1mgpUFtg3puKMS8QcBOa9QppTwL0AxyJEbT7E16iCRpVjnkaBEUu6kX/Dc0iZbcaPZMIW+6rZNig+DGxAP3kOGwPPq+PC+inCkPxu38NCHaqo14p2N7KeaHfvnQKv/GFzt8uRupqM3izrNkN67z52E1etomzIinrBLREiVDASc38JjXuKPg8HPKwmv2cb3W0yXLzEERXcCXfHp+5qgwDZ+wKNgt8g1IwfRCtq/cnW5y40XrdiHTA6BtFnTOYQt3hSqZInTwph1pHBmdrytqwv2UJ6B3oAIphzC5HXGiJy1cHpeWBa9f2keAAKOaC5fFGxPVzP0VK0gvg4ci9UJ8/iSxLck28mbc8kUZ0G+/tI6GRidSmbb85Y9lsG9eooONT04ptretWpgSYr+m6UpH/1vx9Sv8Nwi3FV8aB9APTHszIrOduziDD6z8Up9WP0CXKJXAb7tWMCHz6UngSEp7z7LoYkpj7mJaTiph2NF11P0xvBC5TkpaaMIWjSgQ5vQG+UIvejFFc40WL/yKbro44F6zqOXneTTLKfW61YCF1T4pK783gAlmewijUSYT5AZ+mLHf3UTE8AdZcWk3tt9B22NcA3kNQe87hcSccze2pcNT5wR4SfDK0o281Rihp2EeW9Otty6D4aLZ9hvxfO0GYlk5Vd4J3/C8AoYwICCcpf
 iChD6yfZ
 hg14r5wfqS6R3L+WaJjhTklRkc+hwduxVfFDcWnlu6T0+b9VdduwMUFtGkbkqxuVdNI9q6GnJAnOoC5MaKktU60uGO2QSVTxVEmDcmwHHeXCvoPHegfCCyfiCRH4ZDj3wtUQHcaBH3ZjBOCKuDlB5tM9+R2CCXIGJR+QEtxmatMRlP0tInSWj/rL9UH8aI/g5fYslOsHgY7wA9q8P1XDN2wScOV/o/DXuJYIC0B9FvjF2mY5SXtT6LVnPzyUPfv0GZlHTqThCTGLgs7+vOtSJNOE5omK+Aloylb9pTDXkM2dvTesKikyzWfiHZOVVyaszf1wIpujaMgh+v2n2bBlT8aZ78OsTZ7DiS1wELbtqNBlfF35IKOtHAEe7SGA0I3RYHY6Yh6UK2hhjjwNoj6AP4CqEqSyHLGlsMSG1p9s46+FKX1mDCcFgy8GxCrnQ4esfggZH8+/N5sHH1w/oAKTf8BnAywt0eRTUCygZD7h4xj+yzy7VLEb/z98DIqWE9NYG/ederul3VqqcZ+ZP9M9QmVqFGtRZdnhRpeeNVBycHpgTZqk3NZNB/VfrQmTIetInhf3r2YVvHlNbuszp6vyhhl/gUmQBKn4hN/uJo98MXj2P0vlrjR0HaIp24moLBXGIiuTqx8nTieYIYJxwEp6Fdb+aaRbI7GTuB7RhpNE9wmSIc97MK/fhKr0qX/Fi1vaZx7/gdNkeO/ik64SMRzaZt/shKzRG0aB6cG2vDILDo2ws5XIAgrH5dPs5qMO4M/b+2Mvg0YPxBKbqCM3SOEt5b6roSHJ63a+mn3E8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm: setup_per_zone_wmarks() resets kswapd pressure
  stat_threshold
- [Medium] mm: unlocked watermark reads underflow tolerate_drift and
  clear drift mark
- [Medium] mm: unserialized refresh_zone_stat_thresholds() races on
  nodestat threshold
- [Medium] mm: setup_per_zone_wmarks() doubles hotplug vmstat sweeps and
  zeroes nodestats
- [Medium] mm: clearing percpu_drift_mark races with kswapd
  stat_threshold update
--

commit 9226cf5164ea131929c74cab7fbcaca27c8c0379
Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>

mm/page_alloc: refresh percpu_drift_mark when watermarks change

This commit calls refresh_zone_stat_thresholds() at the end of
setup_per_zone_wmarks() (removing the separate call in
init_per_zone_wmark_min()) so that percpu_drift_mark is recalculated on
sysctl watermark updates, and clears zone->percpu_drift_mark to 0 when
max_drift no longer exceeds tolerate_drift.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..c4810d4b72e8d 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -6763,6 +6763,9 @@ void setup_per_zone_wmarks(void)
>  	 */
>  	for_each_zone(zone)
>  		zone_pcp_update(zone, 0);
> +
> +	/* percpu_drift_mark is based on the watermarks, too. */
> +	refresh_zone_stat_thresholds();
>  }

[Severity: Medium]
Can this call to refresh_zone_stat_thresholds() clobber kswapd's pressure
stat_threshold when watermarks change at runtime?

When min_free_kbytes is updated via sysctl while kswapd is awake,
refresh_zone_stat_thresholds() unconditionally overwrites every online
CPU's per_cpu_zonestats->stat_threshold with calculate_normal_threshold().
Because kswapd_try_to_sleep() only installs calculate_pressure_threshold()
upon waking from schedule(), the higher normal threshold stays in place
until kswapd's next full sleep and wakeup cycle, weakening WMARK_MIN
protection against NR_FREE_PAGES drift.  Similarly, if percpu_drift_mark
transitions from 0 to non-zero while kswapd is awake, stat_threshold is
not lowered.

The note acknowledging this regression is also below the "---" separator,
so it will be stripped from the commit message when applied.

[Severity: Medium]
Can concurrent calls to setup_per_zone_wmarks() race inside
refresh_zone_stat_thresholds() and downgrade per_cpu_nodestats's
stat_threshold?

Previously, all runtime callers serialized refresh_zone_stat_thresholds()
under mem_hotplug_begin() or the CPU hotplug write lock.  Calling it from
setup_per_zone_wmarks() outside the static spinlock allows concurrent
sysctl callers (such as min_free_kbytes_sysctl_handler()) to overlap:

CPU0                              CPU1
setup_per_zone_wmarks()
  refresh_zone_stat_thresholds()
    ... finishes ZONE_NORMAL ...
    enters ZONE_MOVABLE (thresh=3D8)
                                  setup_per_zone_wmarks()
                                    refresh_zone_stat_thresholds()
                                      nodestats[cpu]->stat_threshold =3D 0
    pgdat_threshold =3D 0
                                      ... finishes all zones (sets 125)
    nodestats[cpu]->stat_threshold
      =3D max(8, 0)  <-- downgrades

This leaves per_cpu_nodestats->stat_threshold stuck at the smaller zone's
threshold, increasing atomic pgdat->vm_stat[] updates across all CPUs
until the next refresh.  Calling refresh_zone_stat_thresholds() without
cpus_read_lock() also allows cpu_online_mask and num_online_cpus() to
change mid-loop.

[Severity: Medium]
Does calling refresh_zone_stat_thresholds() unconditionally here cause
unnecessary cross-CPU vmstat cacheline thrashing and double the work during
memory hotplug?

calculate_normal_threshold() depends only on zone_managed_pages() and
num_online_cpus(), so watermark changes do not alter normal thresholds.
Still, refresh_zone_stat_thresholds() zeroes
per_cpu_nodestats->stat_threshold on every online CPU (sharing a cacheline
with vm_node_stat_diff[]), forcing concurrent node vmstat updates to flush
to global atomic pgdat->vm_stat[].

On THP-enabled systems, init_per_zone_wmark_min() calls
setup_per_zone_wmarks() and then khugepaged_min_free_kbytes_update() ->
set_recommended_min_free_kbytes(), which calls setup_per_zone_wmarks()
again even when min_free_kbytes is unchanged, doubling this sweep on every
hotplugged memory block.  Updating only zone->percpu_drift_mark on
watermark changes would avoid rewriting per-CPU thresholds.

[ ... ]

> diff --git a/mm/vmstat.c b/mm/vmstat.c
> index c6beac6be2bc7..e22797d54e52b 100644
> --- a/mm/vmstat.c
> +++ b/mm/vmstat.c
> @@ -315,6 +315,8 @@ void refresh_zone_stat_thresholds(void)
>  		if (max_drift > tolerate_drift)
>  			zone->percpu_drift_mark =3D high_wmark_pages(zone) +
>  					max_drift;
> +		else
> +			zone->percpu_drift_mark =3D 0;
>  	}
>  }

[Severity: Medium]
Can an unlocked watermark read in refresh_zone_stat_thresholds() underflow
tolerate_drift and clear zone->percpu_drift_mark to 0?

__setup_per_zone_wmarks() updates WMARK_MIN before WMARK_LOW under
zone->lock, while refresh_zone_stat_thresholds() runs after
setup_per_zone_wmarks() drops its static spinlock and without zone->lock.
If a concurrent min_free_kbytes sysctl raises the watermarks:

CPU0                              CPU1
setup_per_zone_wmarks()
  __setup_per_zone_wmarks()
    zone->_watermark[WMARK_MIN]
      =3D new_min
                                  setup_per_zone_wmarks()
                                    refresh_zone_stat_thresholds()
                                      tolerate_drift =3D old_low - new_min
                                        <-- unsigned underflow
                                      zone->percpu_drift_mark =3D 0
    zone->_watermark[WMARK_LOW]
      =3D new_low

Because tolerate_drift is unsigned long, the underflow makes
max_drift > tolerate_drift false and takes the new else branch, clearing
zone->percpu_drift_mark to 0.  Independently, two concurrent callers can
also finish refresh_zone_stat_thresholds() out of order and overwrite a
newer non-zero percpu_drift_mark with 0.

Once cleared, pgdat_balanced() skips zone_page_state_snapshot() and kswapd
skips lowering stat_threshold in set_pgdat_percpu_threshold(), leaving
NR_FREE_PAGES drift protection disabled until the next refresh.

[Severity: Medium]
Can clearing zone->percpu_drift_mark here race with kswapd and leave
per_cpu_zonestats->stat_threshold permanently stuck at the low pressure
threshold?

refresh_zone_stat_thresholds() writes the normal threshold before clearing
zone->percpu_drift_mark, and does not synchronize with
set_pgdat_percpu_threshold() in kswapd_try_to_sleep():

CPU0 (kswapd)                     CPU1
kswapd_try_to_sleep()
  set_pgdat_percpu_threshold(
    ..., calculate_pressure_...)
    sees percpu_drift_mark !=3D 0
    threshold =3D 1
                                  setup_per_zone_wmarks()
                                    refresh_zone_stat_thresholds()
                                      zonestats[cpu]->stat_threshold
                                        =3D normal
                                      zone->percpu_drift_mark =3D 0
    zonestats[cpu]->stat_threshold
      =3D 1  <-- overwrites normal
  ... later, going to sleep ...
  set_pgdat_percpu_threshold(
    ..., calculate_normal_...)
    if (!zone->percpu_drift_mark)
      continue;  <-- stays at 1

Because no other runtime path restores per_cpu_zonestats->stat_threshold,
affected CPUs stay pinned at the low threshold until an unrelated watermark
or hotplug refresh, forcing frequent overflows into global atomic
zone_page_state_add() updates on the page allocator hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222143940.3894=
13-1-keisuke.nishimura@inria.fr?part=3D1

