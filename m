Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 342A5606A333
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm18eq5L
Received: by kanga.kvack.org (Postfix)
	id 27DE86B05B0; Wed,  9 Dec 2026 00:15:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22F456B05B1; Wed,  9 Dec 2026 00:15:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 11D936B05B2; Wed,  9 Dec 2026 00:15:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE2776B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:15:44 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C3E94802F5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:15:43 +0000 (UTC)
X-FDA: 85523282166.22.4659100
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id DE98DC0010
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:15:41 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mm18eq5L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796793342;
	b=FAD3mBDKnmtkshn/a8iApqLZ0XY4FIas8Wn4PNhZNNRcIDkbN+no4zMQjGt6IOBb3+D4Q6
	F+6teMNYtyn39Pz6zyTV8HNYW9fFCjYw5GVIPQQrNdV5sVOW8uYjjhh4U69MISae4ju4T+
	KJ7s3LDFN9aw1UFy0x3EBdUOC0mAxOw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796793342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zkZDx8UoObrRJ7jF1UY/XVjM4BlTCPlMsYT/6sFCwrA=;
	b=2C9xeSCba1cafalS+8eh1T1K9Evb4IEbcaLa3k6x7qx5JIVM2zi2joz38IjgBYB2MM1NIW
	NI3Yj739nzC57ba7RbP+4KSSbVU+7vakcKHnZy9IdTbp0paRdXcQxSFMSzDk2R+O+GTZ/z
	FGluJ2AV2LbXVPqT/5wN4qCyk6VJsxI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mm18eq5L;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D076861302
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:15:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F351F00A10
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793340;
	bh=zkZDx8UoObrRJ7jF1UY/XVjM4BlTCPlMsYT/6sFCwrA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Mm18eq5L4ShiUePiVhfwUdtkTtO+5OQUpSP65TymWK6xFxvLv5WsK8tqSvAo2OJ/Z
	 uQH6EP/gVZOLuOx7dU6ZxNBr+W7Kv4EoGCinTX8BhNiV7ouzsa+j9pjycFpdASXsMH
	 SrDxMHrvasH4WovgpOKv232ergReTNn4q31MIK/i/veP8m2EE9YJ4z1an86zqeFP5b
	 rZR8lYX2R2X8fzor3L996Dmw2/WHZXhmfnCcgOHmF63hnV+Npr7G74dt/hzWqCb/5y
	 RZdkEIfhxmEO8yOrpdLCS77gRYphQZ6UEjdNQuGDwdmpN30Lm1h58jkNC8HsT6ULF5
	 W1xumehXnrMmg==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949664ee41cso69515985a.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:15:40 -0800 (PST)
X-Gm-Message-State: APuU4Z+k5t0AynQjkxw++vTFkKHSyLzJbNDDFnuCC9DGKmMQgTeWGDRP
	98E90Ao8rfDE78S70WYo2v2pkvFwpw/GeLWZW67WJgI/OcXcZEjugHGWj0tNPOQjUhJ0zA2qEPz
	H6WlgAnAidQgWc/NI6ayWZNKd4uMpdrQ=
X-Received: by 2002:a05:620a:1a04:b0:949:57b4:388b with SMTP id
 af79cd13be357-94ac2d3ea5dmr341382985a.41.1796793339886; Tue, 08 Dec 2026
 21:15:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
 <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com> <CAD56fSYSj6L-hWuDFBP4S7qzUu0W7TBJbZaLYiCpvWRnX+km4g@mail.gmail.com>
In-Reply-To: <CAD56fSYSj6L-hWuDFBP4S7qzUu0W7TBJbZaLYiCpvWRnX+km4g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 13:15:28 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zNrHeAgjMwhNtt9t4J0M8W08CD79ui6AG94-sPq179PA@mail.gmail.com>
X-Gm-Features: Aa3M54rlqTBM_e1I_3CaXcwyGvGVmoBoMXhbETrQRgTjQD5RF6tyxAnPexjubgM
Message-ID: <CAGsJ_4zNrHeAgjMwhNtt9t4J0M8W08CD79ui6AG94-sPq179PA@mail.gmail.com>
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
X-Stat-Signature: tdnwgxfh4dmch9zg6gasi3u3nqsk17rw
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DE98DC0010
X-HE-Tag: 1796793341-220961
X-HE-Meta: U2FsdGVkX1+qR/heZ8NSxUNlJvwSjVkUdHjNCEkkOXMwN0ICYMC/6cD4hspKvx/5q6ME1Sc1dRjtQc1ZiptNOPQTPxTtvsPkXyh7tfQ7lsgVlr88kzNV3i12OYxmVTyN4ZgdY3MRknJGUmJmFp2ClOkwh2LcwEJm/VJ3l3z6VlrvsgLndwEqSkZmuNpUTkW2k4ny7osDaFcEIgzCzkHFfx8BoMzFH22gh3GSCIthj4YSh1m4vXyOtwAsI0BN12GQhkEk26KHt0CaI2HdFXFwDZprFnCVBsYinm9KCGlOjUrwhVneAWRS6fZ7OL9xqCRQNl84+quihnMVeokRGcrc2XH+JxD35+NeR8YwFYWYkxHzXwp7pA7pBE1DQZUMddMeFOj/NgTQbQ18JLxy5kjwuIR0thPiTUPSOh7d0PznoN7xEI19OLBRRXc5+IKwtGLpJVFjWUNNvpskbeqCLEmZ97CcxeyS7TeS03tZFdEVMKEF+Cs3ONYVnJoXYnVK5daVNbjVXtDh3ldVyWquJgB/QTStDKsKF8ECFJPsg+nwgNpUT6fnC4AKLSkp/1fZe9djA/4lT4ew39/8Itr2w27t8WQBzoCFFkuEVrvLqTPAJkq8GYmvVFXp+9YMZfuZ+xzAVi0Z6BKyyH3Mt5soTNRmQNLTxSRhNtTkz9Yqyd1KIItGLlYbdb2py++GqULp9tY5AdCECVSuF24QdDqYeUscEClKC88JKpLoTi9lOmN+1qWEGycqX2vlxO1MxCG/lKFFG9QFnFZn2MEQ8ChzJVpTYjKVo5HWDj0pyuf/iuWFS5LOS/2+z9h4zdGUFXgQ3j6bYTadYwe7YLemSanYjE5+YzUOK9BKS56XALu/06QpmofEQRRaMIZSdG4L1BZb2Lr/mdRALgBW9FYnQ2EIgPV23yDlUAqHfpTnZHRRKf6yptY+r2j6Tc/U+Ky1Tm2zKlRDVdzFq48T/aFqZVbwKcr
 Mp6fFZgW
 oq0jKcff/BNYToFza4lq74fz5HgOGfTeINOm5cdB/DK9QQaleos8jQRx0yAvvz1mI/w4nozm+jpV2WxsclcOciylFvQiIflOQbPMAeILBc6Rr+0qBcgzSn+cI84hDD732VKLU3qtHSQiy7BEcAAydrBxRb3bXZNBNRKGtGEcSNt+8bbsXcPibNBUEWzSBOtXplREoDF35UAYKs+9GY07e6SaeNXK5u+XAJjtVuYS+OsB6F2qrjP+3UKVS7O+vLhV+vvvYMMW2EWHJiUrfJA2aSnsR6wdAW4bAWeF102f88SwSAHU92LJZCP7RQDf3HOFsjeAUlTGds8X9gseWFNtMhbJztxI4N8NOdRhEnkGXpBvv3LFD4FPb1MegUhQKW9pb4tB1K2WUit+QrdijyD7pqSeEokEmw/Pbivy5OQedE067scGLYO4v7uGP1qHCebwNmO1OXUysbzvRtyHOL5lSfNG6KQOK187H2aZ7vzxNxaTpf+WaVmqf1DFG3U/p3L77Ib5SE/McxbnCzE/Vylq5Tbsn72m53q8UaELZAZEm8f2uwABy79tK7jYzzSXNrZv3YM9JMe0Dc96tf0uYuUaPpR/E2c6/KPBtoZ04CGAIgfuYLTFzduY5OVy6qmTiU0FBSDijWHaXzbbrcg5+RX6hlP6ItQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 5:08=E2=80=AFAM Thomas Andersson
<thomas.andersson@gmail.com> wrote:
>
> Hi Barry,
>
> Thanks for looking at this so quickly.

Hi Thomas,

You're very welcome! I'm also really curious to understand what's
going on there. There are quite a few leads to follow, though, and
it's hard to pinpoint the root cause without further debugging.

>
> Two corrections to my report first:
>
> - 15da1e4978dd is in 7.3.y as 269a9370df2c (since 7.3.4), so our
>   7.3.6 already had it when kswapd failed. That rules it out, as you
>   said.
> - I implied the problem started with 7.3. MGLRU folio reparenting
>   (f304652609ea) has been there since 7.1. We ran 7.2.15 for a month
>   on the same workload and did not notice stalls, but we never traced
>   kswapd on it. The same distribution update that brought 7.3.6 also
>   moved vfs_cache_pressure from 50 to 100. So 7.2 against 7.3 is not
>   a clean comparison.
>
> We do not carry zhaoyang's patch. 9436a736a148 is not in any 7.3.y
> release yet.

Zhaoyang's patch is actually a workaround for another bug whose
root cause has not yet been identified, so we don't have the patch
applied anywhere.

What I mean is that another underlying bug might cause min_seq to
get pinned, preventing MGLRU from making progress. CLRU, however,
doesn't suffer from the same problem, as shrink_active_list() can
still move folios to the inactive list. Such bugs wouldn't prevent
CLRU from making progress in the same way.

I'm not saying this is what's happening in your case, but it's
a possibility worth considering.

Shakeel's commit 9436a736a148 fixes an issue involving two consecutive
memcg offlining events, where a memcg goes offline and its parent
goes offline shortly afterwards.

>
> On reparenting: memcgs go offline here all the time. In the current
> boot (about 10 hours) systemd removed about 1,100 Docker container
> scopes, about 1,600 short system services and about 1,100 user units.
> That is roughly 380 memcgs an hour. Many are nested two deep. Each CLI
> agent's processes run in a scope inside a per-session slice, and that
> slice is removed when the session ends: a child goes offline, and soon
> after its parent does too. Batch jobs run as transient units under one
> long-lived slice. As far as I can tell, that is the
> second-offline case 9436a736a148 describes. We have
> CONFIG_LIST_HARDENED and CONFIG_BUG_ON_DATA_CORRUPTION enabled and have
> seen no list corruption reports. That would not catch the generation
> mismatch alone, though

I'm not quite sure whether this would trigger a list corruption
report, as Shakeel's commit 9436a736a148 only mentions a KASAN
use-after-free in the reproducer.

Also, according to Harry, offlined zones can cause problems as well:
https://lore.kernel.org/all/20261208-mglru-reparent-fix-v3-1-d0de7818ba38@k=
ernel.org/
I'm not sure if you have any offlined zones.

T.J. has a patch to avoid rotating dead memcgs to the head, where
we might end up scanning them unnecessarily. I guess this is mainly
a performance optimization.
https://lore.kernel.org/all/20261028010611.3929937-3-tjmercier@google.com/

Even if a dead memcg ends up at the head, it shouldn't prevent
MGLRU from making progress, should it?
Sorry, I'm just thinking out loud here. :-)

>
> For the rerun I plan to use kprobes on the stock kernel, so no rebuild
> is needed. This bpftrace script loads on our 7.3.6 (dry run):
>
>   kprobe:try_to_shrink_lruvec /comm =3D=3D "kswapd0"/ {
>     $lv =3D (struct lruvec *)arg0;
>     $pn =3D (struct mem_cgroup_per_node *)((uint64)$lv -
>           offsetof(struct mem_cgroup_per_node, lruvec));
>     $sc =3D (struct scan_control *)arg1;
>     @lv[tid] =3D $lv; @sc[tid] =3D $sc; @id[tid] =3D $pn->memcg->css.id;
>     @r0[tid] =3D $sc->nr_reclaimed; @s0[tid] =3D $sc->nr_scanned;
>   }
>   kretprobe:try_to_shrink_lruvec /@lv[tid]/ {
>     $lv =3D (struct lruvec *)@lv[tid];
>     $sc =3D (struct scan_control *)@sc[tid];
>     printf("%llu SHRINK memcg=3D%d max_seq=3D%lu min_anon=3D%lu "
>            "min_file=3D%lu scanned=3D%lu reclaimed=3D%lu ret=3D%d\n",
>       nsecs, @id[tid], $lv->lrugen.max_seq, $lv->lrugen.min_seq[0],
>       $lv->lrugen.min_seq[1], $sc->nr_scanned - @s0[tid],
>       $sc->nr_reclaimed - @r0[tid], retval);
>     delete(@lv[tid]); delete(@sc[tid]); delete(@id[tid]);
>     delete(@r0[tid]); delete(@s0[tid]);
>   }
>   kprobe:lru_gen_reparent_memcg {
>     printf("%llu REPARENT child=3D%d parent=3D%d\n", nsecs,
>       ((struct mem_cgroup *)arg0)->css.id,
>       ((struct mem_cgroup *)arg1)->css.id);
>   }

Well, if we have an accounting issue, reclaim might have failed
earlier, e.g., with nr_to_scan =3D=3D 0, because lruvec_evictable_size()
returns a completely wrong value. So looking at nr_pages for each
generation might help narrow down the issue.

>   tracepoint:vmscan:mm_vmscan_kswapd_reclaim_fail {
>     printf("%llu FAIL failures=3D%d\n", nsecs, args.failures);
>   }
>   tracepoint:vmscan:mm_vmscan_kswapd_clear_hopeless {
>     printf("%llu CLEAR reason=3D%d\n", nsecs, args.reason);
>   }
>
> When kswapd_failures reaches MAX_RECLAIM_RETRIES, I would also save
> /sys/kernel/debug/lru_gen and the memcg id-to-path map. That should
> show which memcgs kswapd visits in each round and the scanned and
> reclaimed pages per memcg. It should also show whether min_seq stops
> moving in one memcg, and whether that memcg recently received
> reparented folios. If the data point at reparenting, the next step
> would be 7.3.y with 9436a736a148 applied, and Ridong's tracing series
> if it applies cleanly.
>
> Two questions before we turn MGLRU back on. It brings the desktop
> stalls back, so we would like to do it once:
>
> 1. Is there anything else you want captured in the same run? For
>    example, isolate_folios() and evict_folios() return values, or a
>    specific debugfs file.

I guess we're more interested in the tracepoints in scan_folios(),
its return value, and which memcg shrink_many() is currently
processing.

> 2. Or would you rather we start with 9436a736a148 applied?

In any case, you'll need commit 9436a736a148 if a parent memcg
goes offline after its child. You may also need Harry's patch if
you have any offlined zones.

Thanks,
Barry

