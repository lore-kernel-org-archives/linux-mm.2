Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F32FB606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 20:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q96T7DJK
Received: by kanga.kvack.org (Postfix)
	id 9DC666B05CC; Sun,  6 Dec 2026 15:36:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98D916B05CD; Sun,  6 Dec 2026 15:36:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A3E16B05CE; Sun,  6 Dec 2026 15:36:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 662FB6B05CC
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:36:20 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EBAA9A7C2C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:36:19 +0000 (UTC)
X-FDA: 85514715678.23.A1511B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1707E140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:36:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q96T7DJK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796589378;
	b=f5lEJWbL0L7uBgx6qgn1SwkNeKHgE14JQ6qFzxBMm4ETY52gr8UwQuqApP8fPUv5e5Td5u
	toiI5BSzUPF5ic/nlf8YNu0TNY20OsStvCW9fPz9UBdJL1buAwrCHKcCD3ysz4Ho5/Ugxq
	5M15PjkYxkXGTH4DixCtJSi7ncoB4K8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796589378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uwsd+CRhcox/i4cu/+8r86e8jnP8oZrVeapF4D088Ec=;
	b=ns5NdReqLmM50dE8S2oCFO8PqOqYX8fsAR+nyJ1QM6YV3yYm1jDz19MFGcYOEHkuT+Lvg6
	KYx+05XhHUmHSzHHS7UwZxMBY7x2qmZmw/ZKlXKjLago958Zb/Jd161cXIwy4cluLW0Wga
	zXjX2Quc+9DYogA3qpHmkmR9uLO+nMg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q96T7DJK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C460060F4E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E23E1F00A11
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589376;
	bh=uwsd+CRhcox/i4cu/+8r86e8jnP8oZrVeapF4D088Ec=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q96T7DJK7QyT2pmKkW4r5ceYH5RPT1sanxmoa4ysSplJn1iEct4pyzNSqOyog4aMb
	 Hp5SVwvM+Wla6FFXa5S1iFjoq59JSGJ924W0LeuS1+4OsqKpesplXFwtUSjavWASmY
	 MouHbLXiaKP1zDoB9nZcNK4GCdbeXKqUl1jg/kVy5Wj3eeDvI5Y2IvA5YCEcE74AbQ
	 yGWFA6RSlrFjfakKoyOrP7SCzauGPvqsnOxZoT5MHuK59NhMqQxjoi21Te7ucCTx1q
	 iTDk4KeHT0NlZr7Wu9l+b1nSx3qlg5knpSsqp/QKQHjHZkTZNSXCwpHBe6EJPskR7T
	 SnjiuhL5K/y6A==
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921df7e7f36so37883056d6.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 12:36:16 -0800 (PST)
X-Gm-Message-State: APuU4Z9IsFTeNXXH1A5hx92jPtQ4ati1PkfiQZKefxAaOJyrMbFuzG/1
	ocer4u5ffAhRdZajts/lmygGkE0mW7cn7k2voxgqDNRFcN20acitV+JEM7PZug1tAjARo+KlwiC
	BtD4xtXDCmx0fFsr8+ITwOnYI00kSyVI=
X-Received: by 2002:a05:620a:a990:20b0:94a:847f:86a0 with SMTP id
 af79cd13be357-94a847f8708mr779713785a.17.1796589375856; Sun, 06 Dec 2026
 12:36:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
In-Reply-To: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 7 Dec 2026 04:36:04 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
X-Gm-Features: Aa3M54rw37oeUwhQdsRZz_191cjwWC-FNYJGaVxqMMc0F__COy97Fhi3O4M5FC0
Message-ID: <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
Subject: Re: [REPORT] 7.3: kswapd marks the node hopeless within ~1 s under
 MGLRU with ~45 GB of inactive file cache; classic LRU does not
To: Thomas Andersson <thomas.andersson@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1707E140006
X-Stat-Signature: xbozp13a9u6odtu9xstekcje65ghej61
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796589377-379992
X-HE-Meta: U2FsdGVkX1/m3kvBQRWYEDc1YXsqwjJySFRsBpGSW/aPDkfdrukxD6ATddmKSjwe9auOTbW/py0CwaC8kWrqMKpTSqEEn8fh/Lm2v7dAH7WpWRxXUhpZ5W4nG+54zG9YmL1Ubk44MWp4+NlVEq9cJqOMSOO5tGyUlF31CXvmpBsf6BlsahYv7kABesY7B1q+dKNrR95gOzixAG0ERrskLVwCdIRqdfL6orAREbFJs3PcikfAFRFkhN4+ikf3Xx0PBrzEKx38Um/E9wuLltDfC4DRPPtoXz4oZFqMU0rsyvd2gNo4C746WuY6NbVOg9qCoT3XuZd5hNJh8bsMswgvE6JS57tKzCnGMGMn4eY71BcyYbE/efopEUIjNQq8OGkwgH0akiko+YyyfCe8Ca3s/tGHkPxyGSGn5TZt/pKv+U9tJHxIsZlhhgwSFTYpzTETUL2TYo+a6IsMvZI69VYs5WQmS47d384nvMWZDlzk0kK2EwnwCw5xofz9OVCCelGlH7R7rEiqzz3+0EOuW3aDEtAeSf5sVGKDrwdQ/n+V8eLbjSgEKRr6LWFDHTeDqRW7UuuyhXdEvU8DMEGqAHKZTTFi75AqhSNgofFpkERkdcLUHUVUarbgi1w6rrrR+StDI5arZ8HyTo3gP7jpwbfKvu2JS0Apn9toW4GadiqBYpW6O313FawkdgYxXj7qtxSMPc96lDObtRUoI0LpsUZ31Op/jH210axotoQGiNINwcq0afyko7XoiffKrrR8VHeecDA+R+yU42jKKybGvEovvpBxig/uqR9iksxPSFtM2kqpOA+gyJioO2UPFP7pbDNUSjI8c537liogriyecQJ9t3cLxpeLI3F6WrX/BVMg5t3wbfOKl31wWYRdxzikYfUCKP98PRNh0l8v0sa2S03kdFV3jFEoZLhGNWp6lzxySfnBJSO+3jOeZMN8lVoVuuJJU62zKbR6UI8hfc0kWFD
 NdWcUh1Q
 u4H9APUTz3SIaWUlAI/OziRYxtDPjRc5mWIiuwMD5SNtl5X3F3PdWjG4HIUSdz7K9rj9qw4YRuK4af/o3LHuu4+WBqz12Kuz8oSEcPZLypQbqcPZxs/Q9/kL9KwmsZMKKTUbGneyewIJIZW0dWbXtw7MlGm4V1ICQqrEgA0k7Dfb8/mharIODxukUCxBiAGiw0emtxQ58nEoSgEd+y/CvRwBcvMQCbmx6ir444fbfRPzRWZdZ0k/Mdnntfsqj/QUFv9KziWrqOaWLOMWBies7hjYQxZC0VnW5ItfOQ8FhLRNLvL6q4picBTkDrCs774I1IVLNlx8J5QnE89B2gkHD7QRMWLdNvGOn3gYVSosBVQYEO4vMRUaUQWIRvAzVdv5Ah7MQVXo2itWrMbtJM5jpuul5jJDHFh8ouVtDuocMQg/PLaM8w/JD6SwGb+Qg3ouZy57sBlzv7WXyCJP4x5ulwNcMIjNhbd3BiCy/sqa/GCY2gwHwl6cIWuNnX8pOxEfBYhY2d9Zhy4Hglw96XtjzUiQzuuqc/mMnkg1i/1JFaIBNbM8kjSiHSyYq6b8UYhnKq/ueBhf3elohIdhVyHwiExJEDfE8RLofc5/HfgVtvvmk/O7jooBLHL8adf14xdU/HK3EVVmtPhaN/VCn+MbD2sejKuMROCZ1I3clUGA9varTAEfSBCMqX2a+Qg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 11:49=E2=80=AFPM Thomas Andersson
<thomas.andersson@gmail.com> wrote:
>
> Hi,
>
> On a single-node desktop running 7.3.6, kswapd repeatedly reaches
> MAX_RECLAIM_RETRIES and marks the node hopeless within about one second.
> It then stays parked for minutes to hours while 40-48 GB of inactive
> file cache remains. Every allocating task does direct reclaim instead;
> we saw allocstall at 290-1,400/s and GUI stalls of 0.9-2.5 s. With MGLRU
> switched off at runtime (echo n > /sys/kernel/mm/lru_gen/enabled),
> kswapd recovered within 18 s and has not parked since.
>
> System:
> - Kernel 7.3.6 (distribution build of the 7.3.y stable tree), one node,
>   94 GiB RAM, 32 CPUs (AMD Ryzen AI Max+ 395).
> - Swap: zram as large as RAM (zstd), swappiness=3D150.
> - min_free_kbytes=3D67584, watermark_scale_factor=3D125 (Normal zone: min
>   16,605, low 319,083, high 621,561 pages), watermark_boost_factor=3D0,
>   vfs_cache_pressure=3D100, dirty_bytes=3D256M, dirty_background_bytes=3D=
64M.
> - cgroup v2 with memory_recursiveprot. memory.low=3D20G on the desktop
>   user's slice, with 18G of it on app.slice and 2G on the session. No
>   memory.min anywhere. Docker containers and batch jobs carry memory.max
>   / memory.high.
> - Root filesystem btrfs on dm-crypt; a second NVMe with ext4.
> - Workload: a desktop with many CLI agents, browsers, several
>   Docker/Postgres stacks, and restic and rclone runs. Page cache is
>   about 57 GB. About 28 GB of it is charged to the root cgroup; the rest
>   is mostly unprotected (system.slice about 11 GB) or above memory.low.
>
> What we observed (bpftrace on vmscan:mm_vmscan_kswapd_reclaim_fail and
> vmscan:mm_vmscan_kswapd_clear_hopeless):
> - Three episodes on two boots. Each began right after a reclaim burst (a
>   snapper/btrfs snapshot cleanup; a restic backup plus postgres
>   activity). The trace shows failures=3D1..16 within ~1 s, with CLEAR
>   reason=3DKSWAPD in between. For example, the latest at 11:28:33-34 UTC:
>     FAIL failures=3D1, FAIL failures=3D2, CLEAR reason=3D1, FAIL 1, FAIL =
2,
>     CLEAR reason=3D1,
>     FAIL 1..10, CLEAR reason=3D1, FAIL 1..16
> - In the minute before: 13,220 kswapd wakeups, and direct reclaim
>   totalling postgres 9.2 s, rclone 1.9 s, the GUI app 1.7 s, restic
>   1.2 s.
> - While hopeless: MemFree about 1.2 GB (below the low watermark),
>   Inactive(file) about 48 GB, allocstall 290-1,400/s, pgscan_kswapd near
>   0, pgscan_direct about 25-75k pages/s.
> - Once parked, it cleared only with CLEAR reason=3DDIRECT, when free
>   memory happened to rise above the high watermark: once after about 20
>   h, once after about 5 min. The third episode ended when we switched
>   lru_gen off.
> - With lru_gen disabled at runtime, the same workload ran for 2 h 25 min
>   (and 14 min on the earlier boot) with 0 kswapd failures, allocstall
>   about 1.4/s and pgscan_kswapd 11-53k pages/s.
>
> Questions:
> 1. Is it expected that MGLRU's kswapd path makes zero progress for 16
>    consecutive balance_pgdat() passes while tens of GB of inactive file
>    pages exist? Each pass ends with sc.nr_reclaimed =3D=3D 0. Could the
>    age/eviction gating (min_seq/max_seq, should_run_aging, per-memcg
>    MEMCG_LRU segments with memory.low) return nothing on a pass right
>    after a burst?

No, that's not expected. It looks like you're hitting a bug.

The only similar issue I've heard of was one where a problematic
folio pinned min_seq, preventing should_run_aging() from making
progress. As a result, reclaim was unable to make any progress
either. See:

https://lore.kernel.org/all/20260730072349.1360449-1-zhaoyang.huang@unisoc.=
com/

> 2. Commit 15da1e4978dd ("stale protection" in non-kswapd reclaim, Cc
>    stable) and 9436a736a148 are not in 7.3.y. Could either explain this?
>    We are happy to test a patch or a 7.4-rc.

Ridong's commit 15da1e497 fixes memcg protection, as we were
over-reclaiming protected memcgs. I don't see how it could cause
the issue you're seeing.

9436a736a148 might be relevant if memcg reparenting is involved,
as the MGLRU lists could end up in an inconsistent state.

> 3. Michal Hocko and Shakeel Butt noted in the dc9fe9b7056a thread that
>    high kswapd_failures usually point to a misconfiguration, such as a
>    large memory.min. Here there is no memory.min, and memory.low covers
>    about 20 of 94 GiB. Would memory.low under memory_recursiveprot make
>    MGLRU's kswapd skip enough memcgs to return 0 several times in a row,
>    when the classic LRU does not?

Very unlikely, but I'll take a look. The issue Ridong fixed actually
points in the opposite direction: we were reclaiming too much from
protected memcgs.

>
> We can rerun with MGLRU on and per-memcg tracing
> (mm_vmscan_lru_shrink_inactive by memcg id) and send the data.

Yes, please. We'll also need the memcg ID in the trace data.

We'd like to understand how shrink_many() is behaving:

1. How many memcgs kswapd actually scans in each round, and whether
   it gets stuck in a particular problematic memcg.
2. How much progress kswapd makes within each memcg (i.e., the number
   of pages scanned vs. reclaimed), and whether min_seq gets pinned
   by some problematic folios, preventing further reclaim progress.

Also, Ridong posted a patchset that provides more detailed tracing
for MGLRU:
https://lore.kernel.org/all/20261104130817.849089-1-ridong.chen@linux.dev/
In particular, this patch:
https://lore.kernel.org/all/20261104130817.849089-6-ridong.chen@linux.dev/

Something like:
mm_mglru_scan_folios: nid=3D0 memcg_id=3D1 classzone=3D2 order=3D0
nr_requested=3D64 nr_scanned=3D0 nr_sorted=3D0 nr_skipped=3D0 nr_taken=3D0
lru=3Dinactive_anon max_seq=3D3 tier=3D3 min_seq=3D1
         kswapd0-50      [000] d..1.   650.877686:
mm_mglru_scan_folios: nid=3D0 memcg_id=3D1 classzone=3D2 order=3D0
nr_requested=3D64 nr_scanned=3D64 nr_sorted=3D0 nr_skipped=3D0 nr_taken=3D6=
4
lru=3Dinactive_file max_seq=3D3 tier=3D3 min_seq=3D0
         kswapd0-50      [000] d..1.   650.907558:
mm_mglru_scan_folios: nid=3D0 memcg_id=3D1 classzone=3D2 order=3D0
nr_requested=3D64 nr_scanned=3D0 nr_sorted=3D0 nr_skipped=3D0 nr_taken=3D0
lru=3Dinactive_anon max_seq=3D3 tier=3D3 min_seq=3D1
         kswapd0-50      [000] d..1.   650.907729:
mm_mglru_scan_folios: nid=3D0 memcg_id=3D1 classzone=3D2 order=3D0
nr_requested=3D64 nr_scanned=3D64 nr_sorted=3D0 nr_skipped=3D0 nr_taken=3D6=
4
lru=3Dinactive_file max_seq=3D3 tier=3D3 min_seq=3D0
         kswapd0-50      [000] d..1.   650.909040:

Thanks,
Barry

