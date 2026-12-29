Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40AAF606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 00:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjereSFh
Received: by kanga.kvack.org (Postfix)
	id 1899A6B05B0; Mon, 28 Dec 2026 19:51:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13AF06B05B2; Mon, 28 Dec 2026 19:51:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 029606B05B4; Mon, 28 Dec 2026 19:51:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BA4046B05B0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:51:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 139BF402B9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:51:48 +0000 (UTC)
X-FDA: 85595193096.05.D35E47B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 31733C000A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:51:46 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjereSFh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798505506;
	b=J8QxJKGZqXb/qWm7KecH2RxWg9f5QJ8XPsCL4HEXBu3JG9FP7zyWorx0snnAttexIsfOQh
	csD+K7vBkC9gM2NDSTv8wv/kctPxI2lM14hFXVrIqXGJNZ7e7wSKUqf0WkQT1KP+e8PPu7
	Hyd3eO9t1H3z/Cu1dlzWWxISvMh5gFQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798505506;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NKOiLcI3ZCVGrlHwNWjaoAuUKzGEO8BQ7rsKmtq/FZI=;
	b=KRgbCKN9Am0f9kz4vCSyC2WZ8dm7FAgoNg9lcUOxzY6SItXURQ5aDiklFr2In9GauxBpd3
	+GOMJ68be7eKtFQnvX/7b4LL32Ir2DF+DzY4RF6unMBfMMVh7FFTFGa08s3E0s7mfBZ0lL
	NlDXYuJSGM2rRtuCuLcJKntIYy9GYMw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjereSFh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 623FB4426D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:51:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F7C1F008B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505505;
	bh=NKOiLcI3ZCVGrlHwNWjaoAuUKzGEO8BQ7rsKmtq/FZI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MjereSFhe9itmrWeug0SfwZkTveeJM278PKNqLevPpRvFiqQSSxV2d3/OAh80ZjCX
	 FlOSI05gVFpgZtwoyjxDnZHTG9M9yyy+201l0os2iQXHDrvDWdBmJOSexPnJRbdAqm
	 tT1YBYrxCk5gChUJENSk0a+1XQ+O1V0yP1ASkMDNl//YH2Rs34g22UB2Ij1gVRISCK
	 96UoIjk7g0nspCQcPoACNcM2X3h8zfgEEOTdm8G33rLSjMxb9na5xyhedt9iKd9aGz
	 3D9fekp3M1SXtLr6RJ7UxqKronq7N4b8srJQSLHbQTosySv9BC50GnUTg8eP57+upj
	 oKs13swheiW0Q==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94bc68130cfso593821285a.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 16:51:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5jjxEg914sKSHsIIE4zNrDYWgRlcGWDv3WKK+W2Btvcbjugj0+zoKsMCY8TcIvMP6kfSqv206cA==@kvack.org
X-Gm-Message-State: AB4q+uGvOtgdmTnqLFUcquwMKoUqv69SmRTWlH4Y9O+jcodcDArt/IBB
	vROfHSVqAWJYlqrdAp85mFpC+cISswSKTmg4fNDyjNfQ248EsorAqnEb37ss/ReileQVIuco4BH
	EMEe0H3n7Xrnx8/5vZTqXj3xQ87GZta4=
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id
 af79cd13be357-9562c004425mr3776859085a.15.1798505504534; Mon, 28 Dec 2026
 16:51:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
In-Reply-To: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 08:51:33 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w=iT1Ndzvk0VtLJMcVqhH9ga2oHzWCOPju-Uj4FD=VdA@mail.gmail.com>
X-Gm-Features: Aa3M54oWwIH7FOgosy5CqMvcDRe-iI2ezZ1w2YyaEjz-AAe0Gxnx4cBF66DH5J0
Message-ID: <CAGsJ_4w=iT1Ndzvk0VtLJMcVqhH9ga2oHzWCOPju-Uj4FD=VdA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Xiang Liu <liuxiang.277@bytedance.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 31733C000A
X-Stat-Signature: zmpqstuzsg3e3fz18w1y9un3s9nredrh
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798505506-44328
X-HE-Meta: U2FsdGVkX19nGTCS2PVH0Nk1KEvcKJ1VTUzIHB2emBFuiJSSoblFuWYpeecA5Q7EKPni0n+nCZFnEYhPV5D+g7VVqY4m8JqWu/kzH/iA6jtnhDdL2WpU5+AC+NOaYyJw4GEnwiRXBtSRYuS901UhE4oLyVSNrnwefqra4dkjkr3WzXU56ucmvhB1C8OKabvW6j02OMhk8TrDvFELA5t8/DgrkAlsVAJM7h2RB8KHfRDYF1AcFrCp9FtQ/iA/Dqj7b2iBXPV22KBYgZ/QoV4b8PvLw4hdJdRUh0IbDG2rW7QxDYuqLtUeFXJZctHvvXcH6n6mr2DwgzjKnE4PZcUxICDhLtA5MQXcrYzSuBRum4MPZsKUm4ppu3j5P1Tsy46iJGxU4sh30uvrQyvGy0p3AAx7ytjUrulDQXy996XHszHbNxvD699y8nORB7uO17MBm8tLEATdPHp8bdJsMh2ZSdQaLQVKfAuxgK7sdni/vd+NMm/4A/HOpycQXiEB9DmgTP7mXRhNNuJgdVtm6HyB6V3EVqkOOKn9quPy97KVC5IX5giH5i/m3TtmC7jZqnSnFOcfn4YLaC678zjVyxUhsPFjjWArfIxJwTI/Kj+Lmg5sM3huIrysPpoSl04MZPpH341AKaR+bYDBYdZNjV1ZXoWdp6vD3Nux/ksq/tDFfyldJNiQyY3aybBz9ZbZVGZ+oCbXcegTDCP8Q0mVO23HigTWIcSr0TxPGKh3pi6S0UCkXxjBuOS3EiEXy1iP+PWpwpSpDzDUJUj3A1WXneSBQnysB2L180lyus4r61MbuvTRcOD1lVctz1hreyLc50GTg3HZjvUguGEbMOswYoBPQgrZnqjvBUEwBUq+VOb9CYAajFWNpetDQyDchtPWbc+aRyHwe3h+r6BM93pAHkNSRXOIwWBpbmucqNhZykVzJRt1RID3AlFgKEtdHnCirkwUttuKsLumSTEw0iiovHe
 gWR1iCVL
 dol81m4omSgUfwj5GOsvF23y4FMx6W15kIiui1Xa+oUT6czamsC9qu1NiJ4psFHS4bb7xG5CjuN08RjTWZkwknwUjdgJzEuhNI6IKL2UqQuOkZRUSeUfG1d5RXVGybGRdsQasrHWndKqnmUf5SjfddA0Pv8Zw/NHng3cuJfSjmOBgB5YyeyHLCC/D6eF7lUdlp//MNuq8x0t00c0ANqArx0uiR2CMuZkdDkk/Q/85kaZI5lyD/67skz0vSMBJ4h2BRN0bNBwfdZ5Rnge7V6cTMtLfaaYLu7iRKrcfnL0wb/v1lWFIACkRKFsfkOsVbZ/0Z2NGyPsMCj9nrpZ8ohrv38tE+RuLi9ZUB6v8IFcgPa7sIMYXq+ITCL0TCVFtjHA29slnMBLzB9czK9QUAVra935J5cffKhMcziCSDddSWKAeTorwzy+t+jw74cwJSrfqH2KYAf2KHk2w406EJpBznHO/HgE6ijv2esPcek+07yKYuHWMPuVXSfV1NC3ncvYVG/G7NO8Asdzvy0PJydF/CzKRTLK33lGoMQxuvrmI3NCME+ulOMQnPZd0WjpJFFObZ/rnNGuRGakG5csvgo64DCcSxw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 11:26=E2=80=AFAM Andrew Morton
<akpm@linux-foundation.org> wrote:
>
> On Sun, 27 Dec 2026 18:13:57 +0800 "Xiang Liu" <liuxiang.277@bytedance.co=
m> wrote:
>
> > Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> > tail") restores tail placement for folios that may have missed
> > folio_rotate_reclaimable() while isolated: when do_rotate is set,
> > move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> > unmapped, clean, not under writeback, unreferenced, and has no
> > unexpected extra references.
> >
> > However, move_folios_to_lru() does not check folio_test_locked(folio),
> > unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> > This was noticed while testing that commit under asynchronous I/O
> > workloads (concurrent async swap and file reads), where
> > move_folios_to_lru() placed orders of magnitude more folios at the LRU
> > tail than had actually missed folio_rotate_reclaimable().
> >
> > Specifically, both file readahead (readahead_folio()) and swap-in
> > readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> > their temporary folio reference after queuing asynchronous read I/O
> > while keeping the folio locked until I/O completes.  Such an in-flight
> > folio is inactive, unmapped, clean, not under writeback, unreferenced,
> > and satisfies folio_ref_count(folio) =3D=3D folio_expected_ref_count(fo=
lio).
> >
> > When shrink_folio_list() encounters such a folio, folio_trylock() fails
> > and leaves it on the put-back list.  move_folios_to_lru() then puts the
> > still-locked folio back at the tail of the inactive LRU list instead of
> > the head, so subsequent reclaim scans immediately re-isolate the same
> > locked folio and repeatedly fail folio_trylock() until the read I/O
> > completes.  Just like a folio with an unexpected reference, a locked
> > folio cannot be reclaimed yet anyway.
> >
> > Skip tail rotation when folio_test_locked(folio) is true in
> > move_folios_to_lru(), matching folio_rotate_reclaimable().
>
> Thanks.  I discussed this with LLM for a while:
>
> : The potential downside here is that a cold folio which is locked for
> : only a few more microseconds gets another trip through the inactive
> : list.  So we risk reintroducing some of the cold/hot inversion which
> : "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
> :
> : In particular, speculative file and swap readahead which is never
> : actually used could displace useful memory.  And the new test covers
> : folios which are locked for reasons other than read I/O.
> :
> : It would be interesting to test a frequently accessed file working
> : set competing with a streaming reader of a much larger file, both
> : within the same constrained memcg.  How are the working set's
> : throughput and refault rate affected?  Also reclaim CPU consumption
> : and the streaming reader's throughput.
> :
> : The reduction in pgrotate_file is encouraging, but what are the
> : effects on overall application performance?
>
> The promotion of currently-under-IO pages is most concerning.  I expect
> that the kernel will often perform readahead on pages which never
> actually get used.  Oh well, shucks, we tried.  But giving these pages
> another trip through the LRU makes the cost of incorrect readahead
> higher.


I guess there are two aspects to this issue.

1. Correctness: the intention of commit 664208a30604 ("mm: vmscan:
put rotation-missed folios at the LRU tail") is to rotate folios
that may have missed rotation because they were still isolated
when writeback completed. Rotating folios undergoing readahead
I/O is an unintended side effect of that commit.

2. Reclaim efficiency: putting locked folios back at the tail of the
inactive list can lead to repeated scanning.

I guess we could construct a scenario where the tail of the
inactive list is packed with folios undergoing readahead I/O,
and I/O completion is delayed because the task responsible for
completing the I/O is preempted for a long time. Reclaim would
then keep scanning the same folios over and over again, as they
are put back at the tail after each failed reclaim attempt.

From both perspectives, I think Xiang's patch is the right fix.

As for hot/cold identification, if preferentially reclaiming folios
that have undergone readahead I/O is beneficial, I think that
should be a separate topic, provided we can demonstrate a workload
that actually benefits from it. We would also need a better
approach, as repeatedly putting these folios back at the tail of
the inactive list while they are still locked doesn't seem like
the right solution.

I once had a patch Android hook that attempted to rotate a folio
in folio_unlock() if reclaim had previously failed to acquire its
lock. In ACK (Android Common Kernel), we have spare folio flags,
one of which I abused to track such contention.

The idea was to defer rotation until the folio was unlocked and
became potentially reclaimable. The implementation was quite ugly
and potentially buggy, though, and I never properly tested it:

+static void folio_rotate_contended(struct folio *folio)
+{
+       if (folio_test_clear_contended(folio))
+               folio_rotate_reclaimable(folio);
+}
+
 /**
  * folio_unlock - Unlock a locked folio.
  * @folio: The folio.
@@ -1584,6 +1590,7 @@ void folio_unlock(struct folio *folio)
        BUILD_BUG_ON(PG_waiters !=3D 7);
        BUILD_BUG_ON(PG_locked > 7);
        VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
        if (clear_bit_unlock_is_negative_byte(PG_locked, folio_flags(folio,=
 0)))
                folio_wake_bit(folio, PG_locked);
+       folio_rotate_contended(folio);
 }

Thanks,
Barry

