Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68EFA606A6A0
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 11:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr0/w+h6
Received: by kanga.kvack.org (Postfix)
	id 622516B05B2; Sun, 29 Nov 2026 06:42:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D2406B05B3; Sun, 29 Nov 2026 06:42:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C1476B05B4; Sun, 29 Nov 2026 06:42:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C7E8D6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 06:42:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 35E1D80326
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:42:26 +0000 (UTC)
X-FDA: 85487968692.09.C37D2BC
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	by imf06.hostedemail.com (Postfix) with ESMTP id 30B5D180015
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:42:24 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yr0/w+h6";
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795952544;
	b=v3IWPfeEU5imhrX31/VzdX2hlVxDvvgODOmjK8K+RYZizQ1iPtmG4VQrJJeIcLRyhC6xRm
	8a7yMJObyDgL/PSZlzvWW+h4r0ZpwIadmT90V7nnBx5Srq0tGznGut2Y9BWcHJKFG1wrMN
	llLUINJuZLI0ezVp+ZQHEKTdy29W4z0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795952544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
	b=DpIK2Gi/3YO078elypuMw1rYRWCAirpdYcqBWH+41JnfbbicZqLTd6xN7PvY9VxYh3HzjE
	mq60DtLMRiO0ajbi4KftVMQJy8ClPxTIqy31mQYCaYL3Hb8HBVEyk8T/f2PDN6DWSczJ3j
	PHuzhNJb9VizsZ8G+dkl8p+XlNEy1O8=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="yr0/w+h6";
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1522825066b.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 03:42:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795952543; cv=none;
        d=google.com; s=arc-20260327;
        b=kcqez3xe9TAwsRUYr5Bi/J0sAvavI89cb/TheMR+GaeJvsHgWdlaoDlZZvnh4r/9kV
         swU2pvz42GUBMcvME1Sy+1fR1Se/JRP7G1JoftxiOLl3eEtgB/OsL3lAnXgjTOHq08oD
         YXRdrPpoiRyKHWg4bm9ZOGi2wjZY3X95RNije587S85A4RTfpMmU8MVTnTGgP4XGIJDf
         hKujZPB+wvVbFz1pejf0v4n0rXDAFR/udFvr7vj/8sVSdEqh0vcuWP9gVYwkdPy9Z0kr
         EtvMFdXhXOdQvBbYfitSDH/9/ZEEpt0WzAiO5C0AGjtUpc8gUOyE25W35aE+7uAzylSz
         PEtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        fh=Ld1wuZPZl7KfqPMnaxioNu4xFjQATC79t9v8sRie9f0=;
        b=QK7v3AoqOuu3/uapVoFvmIs3fCAEgUE5zKRsaiyc4Qfb+pbul6HZx9/TZURgnpUEOg
         5NIRJnxwCr6gs1nUwTWpoCZp2RQHVeOn4sO6lk9lzKPgAc0MU94VtnwmzemUO4kiLcbR
         p0BAcwGtcwQ79kTCue/TBs+Ui1J1qKnvcMp7V04eULKSO3V+4ce6HGL3h5kb5+QaAhct
         dJOccid5Isu/9AIHiZ6mmgDrlQDHy1dfvSBJGB++qIQIO+BOepigQkayqsXRuyM5uAsd
         8BJ+2JNgvWMEZtItpmVX/pq/6eEc5C+FPwlIw/kmszIs79LvVD1VAiCa2yKufzPjHvyF
         z/zQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952543; x=1796557343; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        b=yr0/w+h6DlJ7QIONlQ8P3yqtTsXqai7ipPDk3uvM/Z0VXlRj1GSEAeI2pbIGCI2av/
         EPDREQCVb3BQypTVpU9xGFs/PErO55inz1Haf+Zsk4b6wA51AXMygQO6nuNazkgNb4iq
         RrE0160GOoZzqTH0Lgop7IRx0wkJe6B0BEcz1V0KfzyzPdgxPsTrDz5vSv57uA+xjYwd
         7AuF/HGkaGcYRXVgVDw2wdGkVMQFsuxRrRZVv8YYJM2HWVco5NG4xnLwWgKCTBY1Mejm
         9t6/GeWfj3k/dNYSLZdV2186wFw+MRAQYbzTpUDTd1+9LxtdK/cVGAE6u5tVD7zrXzKW
         v2sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952543; x=1796557343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        b=L0abD/x/9J2KGR3yhYzoHTBJMIEaTmidgAid+MwHqKpeP/X+XFFvbKcVm0oafB6XrQ
         ZIrD6EcYJDVDPWujORXCisCFMh+HaV8xjK2tIGDy8/f8vcW8yKCrj4Y+2PJy9G/B2jk2
         YYTxf/UgHc1Yz+o1NOilgB7vba3uBuWmMldplS/YzmZ5j2Qy+PnagsTsiibcjT+rzO8q
         i+ug6Cn7UGtCufc3qSqUpb10e/wozAGcigBSx9YCreGWTfLbJVNTHSkywO2D2BgA9q/Z
         Qd8bePyGZHoqG8FfXdMs+eF/HBV2WpQ0ufu7Su/PoJbaYet32z4n4YYQUafFPHX8whVY
         gJuQ==
X-Forwarded-Encrypted: i=1; AL+hErGv0Xag6P8Voew6EKRTmvLY+ZC5iVl604JYp+6JpWdELtanMyGQC8mq78dR8GjjrZio0eHhXNIfAw==@kvack.org
X-Gm-Message-State: APuU4Z8/vNM0nELXdcxcTce1WnZ3u5BBKgFjr2Zao9tFHkvdb6uhnod1
	BJEtyIA01HthT9p3Dxsgu3KpQQors9R/39aCIGuIHVDTgzb7o73YBWH6KLR00O2JfEp9ufW6zo0
	0dw8ebhcAshx+/0SrnzS7HMt/c4E4ddQ=
X-Gm-Gg: AZFdTZcr51QNF7Z95jtG9PM6RhG+NOcFtwz54P1ffogFkfn/S9EGu9Tq0mVrej6U6Fx
	bPsccexa0SbGQQMj+go8G3l2PQui7+cuaXJo1gYMqjy9WVY1eQd17THGWVRxp5mtYu3vKZLBsBf
	QJhmLi/w/9m3rA5u65yzvHBVxwfx0zzyGXaPS8c3Cuo8vymxAoGksx59Gufwuv04IE2Q/SGY+4S
	ck14ssfPKc503WNFquUvM7HlJOQtGMafpIsUXRF4IX2u4bVE1waJxBhe/NIL5GfsKPbVieG4kFx
	6iRj4P7iqL/M3fQLbtvC5uoC1vnOqYpk8oWT6GKaGrWwkEcsB2oXs+mcHnFAnimpMD5Bp3zbpF8
	OXtWzsE/wZZk6QGvN4tavR6M3TlPusiRoRXrLWcriKZtqkv5uAL5jtMK1n5cwZWAYF+IS3w==
X-Received: by 2002:a17:906:4fc7:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c513a1df6e5mr2350307566b.0.1795952542475; Sun, 29 Nov 2026
 03:42:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org> <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
 <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
In-Reply-To: <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Sun, 29 Nov 2026 19:41:43 +0800
X-Gm-Features: Aa3M54pgJVpgWf1LCFn8fd4Nf2RuJG4qziFAGDU9T8d_ZIsKHDpXXcjdeZDlG4k
Message-ID: <CAMgjq7BKmLDCAspgLhk=hsXV-qO07NXZRYAXXQ2dGVefgy19yg@mail.gmail.com>
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zhang Peng <zippermonkey@icloud.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, =?UTF-8?B?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>, 
	Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, 
	Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 30B5D180015
X-Stat-Signature: 9pdi8no7gzqq9k6bskcya5utxaswq8me
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795952544-534797
X-HE-Meta: U2FsdGVkX19deDvqYAvTSas4fi92lZAvlhIg/kB390/E1970J01F93lL+4QsvR1b266iuEyPomNtFALLK6MfedmuU0K+McUB6+wEabj8wXL3I05zTbUEIlBTYtVMBA0WG6aSRBHsJ/+Z6/DZoC4Bu2VSP2CkvaY/xBYQsWCVs9Ysdww6p6/k+bz4qjHYFxRWQS4PZ2FBk7Qw1KeGz/2CNCHUqXwQSF+LXZ/Ecd/RY4lgG8bIXx4O43V1cPUP7vBctr6sg4SuUc2wa4rDiFlpoiaAg6XDnG7YeSf0mO4K5L5xAI0hwL9OT7VPIibpxY6mkI1gCgA7AZjbF1kf357AJeV2TrJwMAi+XmDOQc0oj7OlJIlpT0Vv11GRGb6WZbovAeRttjG23LJfTHayuE6Duefi6Qx838r3rhfERVXjssbcw5EUj6jW34+Jen7F7nzQR2GngimLQ6Qhmr4sIHL9NFPL8om30vQW3H5om2RZ66+iRnPXTKBVSmDufK0Dwuz2TqgUtGd+ELG7Qzmm97t9N+AQoiyEBi+GpYS0SGZpZCznB+5c+OQAsYl4X1oKnkGNqIGwyNvJ4nWD2LiVaMy+AOP2AbVusrwZjpTEsbm3xifsb8Lljt0fYn9QK892dI6QSyJftDcIdzUdE0G2lTANYXscHEGH1Tiu8AiZhVfvnA2EzGvLSlpATrLNM7NCykEc7CiYCOAccg7GMYVbCbcdkLAJv+63vvvIPtxpNUt777hvoy10uBdjBtMEd0IyDIuJPL8rJrdtXJxDDiZiiaP++6DorEEKf/8XSd94A/thhdsUk5z31/86yvGFSXzDkyrxxk5uO4PVgiGGvdDbiphVWVK4Lvhj4eH2MoJl8xXyCbaU+rafB3Nx9jzbMCHq4arvigx65hCMhkqjA70FxthV0B0s7KtMt4gjWtf/Kooqr2Ey52yd0foqQjs8DI42YbdazHKh9e+qoq6X42dAI3g
 iEowy3ag
 3g6y5rDnoUqZIuHEOIk38y3pDbPyLFrVk4hWX0eSTC/PCNpGf/Ktw/hyuchL6dvTqqHso+vlz6wszL6IdCoCjdna3+enUJPUVasPwv6nSMVWB2F985c8s7uOgbPAhEnP2s+yiGMLYnruCHwHRdvfdRZA6R2AH1fZv57Pt4bS9PaG/DNodgAbHgltinRAYrQXLArjOMHKG0kbSTyU24rkuTIYKSkotfakUWYRcP6IEBSq6hD1UkLQW1rfNXoI2dygMpkfxOUSjP4NUO3e8CRD0rJ6FdXycITJYb83QuQNbV66PQoXQldGdnKy+TOa4kA4RwbxBM0v88zXbLk1/1J/irnU8e6b+LKskH5Chrxit4QPIkLXf1+Zh52OdfV5bIZ3QJT4fHAqN9xIWgAOT8TIjGI9t2p8ibZPAVJWzASPX45ZqZd2ST7oME09U084vF4Gy4Cpg1t8IAaxeC7yB6t7z4mKFTfvQ0l18SbIJfx4uAJvmMcYb/jZretoEDIGM7zfZJrL1r7P2gKChvI47bIC131vhLI9lHjiW3rprSpJI0ZluKIED5FAnaLRHr9cNWUAtjiu0FRyPUf0rCZQ7drBspGHRfKG94cMUfX2FRXqWKmasVQd1M2t5/qslYKGkR+DaAg1jZWUS7MzhTrT4MXd5f7v19wJG7He1YuKTxDPINgWEnlUzHp56AWjQz7s2X6oWPKhkLsSfV1LdrgRgveSckbks4w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 7:30=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> On 11/29/26 12:20, Kairui Song wrote:
> > On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
> >> dirty bit to the folio and defers the TLB flush. Until the TLB is
> >> flushed, other CPUs might still access the folio through stale TLB
> >> entries.
> >
> > Thanks for taking care of this!
>
> Thanks for the review, I'm planning on sending #3 and #4 out soon.
>
> >
> >> Fix it by reclaiming folios in batches of up to 64 folios:
> >>
> >>  (a) Lock each folio, check whether we want to reclaim it, and unmap i=
t.
> >>      Keep the folio locked if any deferred TLB flush is pending after
> >>      unmapping it, otherwise unlock it right away.
> >
> > I'm not sure locking that many folios at once is safe under pressure.
> > Our first TLB batch flush series internally kept every folio locked,
> > but we found that unlock them improved performance further for
> > some workloads so we switched to the posted version from Peng.
>
> Yeah, I don't see a way around not destorying performance:
>
> I have further below.
>
> "Note that khugepaged and batched (async) folio migration already keep up
> to HPAGE_PMD_NR (e.g., 512 with 4 KiB pages) small folios locked after
> unmapping them with a deferred TLB flush; migration even allocates new
> folios, possibly entering direct reclaim, before flushing the TLB and
> unlocking them. Both also call MMU notifiers while keeping other folios
> locked, just like we do now."
>
> > But to fix the flush issue we do have to keep them locked though.
>
> Yes, unfortunately.
>
> >
> > There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
> > takes a plain folio_lock(), so a thread faulting a parked folio waits f=
or
> > the whole batch while holding mmap_lock, and the batch can be
> > blocked by any non-trylock part of rmap/splitting. The per-folio hold
> > time is much longer too. Maybe we can optimize other parts later
> > instead if there is any actual regression.
>
> Yes!
>
> >
> >> Allocating swap space can otherwise only sleep when allocating memory
> >> for the swap table, which cannot enter direct reclaim or compaction,
> >> as reclaim runs with PF_MEMALLOC.
> >
> > I'm trying to make the swap table allocation sleepless, so we no longer
> > need to worry about that :-D Lian and Chris are pushing on the swap
> > queue series and it should come after that.
>
> That would be nice" :)
>
> >
> >> +               if (!may_sync_discard)
> >> +                       return -EBUSY;
> >>                 if (swap_sync_discard())
> >>                         goto again;
> >
> > Hopefully the swap side can get rid of this too. The discard attempt is=
 a
> > historical thing to avoid OOM on super slow discarding devices, reclaim
> > throttling (which is being unified for MGLRU) can handle that instead.
>
> Ack!
>
> >
> >> +struct staged_folios {
> >> +       /* Locked folios, waiting for the TLB flush. */
> >> +       struct list_head unflushed;
> >> +       /* Unlocked folios, after the TLB flush (if required). */
> >> +       struct list_head flushed;
> >> +       /* Number of folios in the current batch. */
> >> +       unsigned int nr_folios;
> >> +};
> >
> > Using a list is usually bad for performance IMO, Peng used a folio_batc=
h,
> > which I'm also a bit concerned about stack usage-wise.. The overhead
> > could be trivial though, I tested this series and it's working
>
> Yeah, if a batch is a better fit (and we can tolerate stack usage) we sho=
uld
> ideally optimize it on top of this here.
>
> >
> > Ultimately I think we want just one or two unified batches for the whol=
e
> > reclaim loop: from the very begiing of the call stack,
> > SWAP_CLUSTER_MAX is 32 which is the typical starting budget
> > under pressure, close to the folio_batch limit 31 already, and
> > we have a few of them already too.
>
> Ack.
>
> >
> >> +       /* Collect more folios until we have enough or there are no mo=
re. */
> >> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio=
_list))
> >> +               return NULL;
> >> +
> >> +       /* Flush the TLB and unlock the folios that waited for the flu=
sh. */
> >> +       staged_folios_flush(staged);
> >
> > folio_list can get repopulated from shmem (pageout() passes it to
> > shmem_writeout()), so the loop can leave N already-flushed folios behin=
d and
> > get NULL from it. Should be fine, but it blurs the two stages.
>
> Yes, I didn't find a simple way to improve that without reshuffling the c=
ode
> massively.
>
> >
> >> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged=
)) {
> > ...
> >> +               folio =3D staged_folios_next(&staged, folio_list);
> >> +               if (folio) {
> >> +                       nr_pages =3D folio_nr_pages(folio);
> >> +                       goto reclaim_staged;
> >> +               }
> >
> > This looks... really weird; it will be much cleaner with Peng's cleanup=
 I
> > guess.
>
> Yes, please do cleanups on top once we have it fixed. This all needs to b=
e
> separately cleanly into stages.
>
> >
> >> +reclaim_staged:
> >> +               if (!folio_trylock(folio))
> >> +                       goto keep;
> >> +
> >> +               /*
> >> +                * We failed to unmap the folio, or it was mapped agai=
n while it
> >> +                * was unlocked.
> >> +                */
> >> +               if (folio_mapped(folio))
> >> +                       goto activate_locked;
> >> +               /*
> >> +                * While the folio was unlocked, writeback might have =
started, or
> >> +                * it might have been poisoned.
> >> +                */
> >> +               if (folio_test_writeback(folio) ||
> >> +                   folio_contain_hwpoisoned_page(folio))
> >> +                       goto keep_locked;
> >
> > The writeback part may better at least have a folio_set_reclaim() so th=
ey
> > don't miss a rotation? Better if we can reuse the pre-stage checks by
> > splitting that part out properly.
>
> Is that something you want me to change in this patch?
>
> >
> > I tested this on x86 under pressure (40 GiB in one process with
> > swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
> > concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
> > Clean page cache seems unchanged, and on arm64 nothing changes
> > either. Really nice result!
>
> Thanks for the test! That's what I was expecting in the common case. It t=
ook a
> while for me to figure out how to have the patch minimal and yet not harm
> performance ... and while it even improve performance for the dirty case.
>
> >
> > So it looks good to me, just a few nits and a lot of cleanup to be done=
.
>
> Thanks! Yes, I hope you guys can figure out cleanups on top of this.
>
> Is there anything specific you want me to tackle in this patch before I r=
esend?

I just noticed the folio_list issue was also pointed out by Zi, with
that fixed I think it's good enough.

The folio_set_reclaim part is kind of trivial as the window is really
short and worst side effect is some barely measurable reclaim
performance hit, we can handling that by reusing splitted parts of
shrink_folio_list later I think, that's much cleaner and handle
throttle as well.

Thanks!

