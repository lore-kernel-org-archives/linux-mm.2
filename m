Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03C7D606A332
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2aCXhbu
Received: by kanga.kvack.org (Postfix)
	id 183766B062B; Thu, 17 Dec 2026 15:49:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 134036B062D; Thu, 17 Dec 2026 15:49:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 071336B062E; Thu, 17 Dec 2026 15:49:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CA53C6B062B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:49:14 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0545EC0499
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:49:13 +0000 (UTC)
X-FDA: 85554665028.01.58CAE01
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0BC832000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:49:11 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H2aCXhbu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797540552;
	b=G3uvA+VFfbI6kjgBEJy6wJaN5JGp4IY23UOw/0UCtjq5jfG61udqusn4an8GqUMhpf7EIA
	vbJiefejTsRaCOmXdePNpd+njI7mZnLdpsR/jiinpgxpVwBZj1LFzN0F3/z8dPge9YJGAp
	gxeAU1J1iqprQVCsmyWuQT07hZUsfAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797540552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lvu4yARnWn0hOXe3ikU/0LlVhpNj62IeSNB1OldS1AE=;
	b=J8yfXeJ/TgLAQW1mBKFo9D1wm/7BtIaAAvz+wxrbqYmHbaFY9vZAUItSSp1t77C0FmZQlV
	mM9N5q2sI/Nwp1OTga7KrCikhrIczOA9R39KtoiEGjsBFtXU9Xi6qQ5j8QEOFHjTU0TmkU
	Q696siVTKJO0n6Wz7OFqvKjFL5u1uGs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H2aCXhbu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7171145EE3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:49:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590081F008B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540550;
	bh=Lvu4yARnWn0hOXe3ikU/0LlVhpNj62IeSNB1OldS1AE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=H2aCXhbuU8wsNHy4AnsdCBU92HHXdV6+dw/CtrbL4KPfLHn3obGYY6w1exKN/2iXn
	 0VmYCg/3ArWL7+PswYttvuVmmd0jIPvOVjIm3cPC5P2JnZwhYd+kLueAsF4ByLNSsZ
	 r60F9iGMNY7jh7ATTe2lo6oIcN/mFosv5hAiMHAOKZdEGy1RUGEVVO9kiBL+nlYWXD
	 XGuavzhwj0eXDbskfSBJIsKnM1Z7vHWje9aWupIUxlp1TxDpQSsopg1CDCVlgy1HU5
	 4VmtMCBnwKnk5PjW0zLyczL9jeb7H991Wt/7LVkZx6v9c0ewh87G9AsLWwCdl0iioA
	 1L4K7jFyyncUA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566cf8359cso202810766b.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:49:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOVcdYjzf8mycGOOTbYzyCYt/IfXnCWJHinhiW4gc9w1cIf/JeS/tZdIOb8i+Gibo0nzmpZUbncQ==@kvack.org
X-Gm-Message-State: AB4q+uE2CRPqRSSKS3ApgQoFR+vCImlRXyyEbfUYjAD5YBfddBoxP+kS
	+p9f+EU7M1/mRad2/wiQaHq5588m56aNj/3xNWZ1NeHjDG+krp+jYYNPAVl5cjSj1x6zK7ZIfFY
	Z8MDh9l6v5kdOpwdXiyBHZXrb9W+sHAQ=
X-Received: by 2002:a17:906:7306:b0:c56:7a27:5971 with SMTP id
 a640c23a62f3a-c56bf445c15mr2005766b.7.1797540549191; Thu, 17 Dec 2026
 12:49:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com> <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
In-Reply-To: <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 17 Dec 2026 12:48:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQIDFkf5x5_rJYa1rqkQxI7ZP0z_PxZ2_XqtHaS82n1gCPly9Ye0wY5gw
Message-ID: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: yj8kmpregqbe4axddpd1x61inbexdw5q
X-Rspamd-Queue-Id: 0BC832000E
X-HE-Tag: 1797540551-137406
X-HE-Meta: U2FsdGVkX19fNFXdjmHIob2en/tr8ZDqDkRNuj2Idj3YhcqHV7pxQIYkBCwe259Mz2GSeVu2b+HDLUTF6Bk+6nh1WDG6viDj0BP+bjqfgBzqGiXsgxDOkQLRBAtDyQQaHOk99LYyhq/xm5a2nG45fm2tbnMxVMi/q0gaMUoL71A0WotBqAJCl/aza/AWNMEuun3ew0xr0RN9oQNoJajif5c2ECu8XbzhZvPoKjkRqc9xI+ejBWRLQD7GOdvqaJaUHcXKQmFpZxX6+CPQR43/IRk3gRPt7AnsNBGRyVInNYBqEBTg4YktqHGvjV2B/rUU0fPoHWvVYXcnhLkqxORnNCj7nYCcjRGsutuQRyUZWo6w87I1fZ7ox+PKgtW4B5WYrtuGLTHIR5p9lMTrBxJWwEdnLFI/Y7LjGNI436bs3OJ49jbG5bi4lcukQRXRPAerM9z0BnsQG5wS+PMOIiCbcXcrv/P60OHpfvlip9r2jUqkiOV+HpSbnvAqZ9tTTnJHyPh/R1QGsNlVh6WhEM0BjaXLGlsk+5PifWaa9nhDfIjMLDT9PuivoppSuWbUtDf78yGslKS4/tGzmWJuqIUcmtkFRo6ugKhxoxYot3ygE8mVrE/6ukv5RUBeycSL+i2lkPX6jVL/fNnrPUHJAiNbiiVs0HQ4N43Pz2+wwn5xmk3addtU2T8kHtmVBdqS9a/ciRwGy0P1wzXl/1D9Ws1837XKhgItGSZOegy0vRSUnrIw2a62tPJtIxIUAF6uhP9PraLuwwOUT06ErQDNYNg41YtLnz7Gk8JgSpOv67SFViy7o6hdFePmWVKBYpPMEcAT58pTRF9mu9ttkYMkhFfZqOplltDXCJ3FkfljnhwcN5Mbz9zM22sOCo4EQIyTcvcOlr8QL2qYqK8P49ejx+HZAaHDil5iQrO/pixoAk9pUW3Iv0OBFUvljjwG+Ketk2GgwW5J+2JMKk0KX40tqzx
 BIfX8ZBI
 W8Or1WbbVdF+BCysMyc07We2Kpxg7alPiQ4wNe/aLDiUtzqoK2MfncStMMCJyK2x4ZFN24jvpLzBJGEqFUe2pkeIKrkc2Qqk650pC6ExWDJw1RQ+qoadtCWR/NNosip2MoRq3dcd2lp2muW7uGCc7yBNWBktQqYe0AX/OoT20UbPORUlE6h+SGoXnnVY3GQxzRmEVkxVoP1vfXNZ/s6ev1RPYok+LdfLkvnXxO2iJVW0Tndr0GhSa1oJX3hMSfEDEdVnc6NDw68TuC3SecJ7i9nGEiT8zxlUA9pQdanOZV0hbWW6pmmf3WoH+0RUi5F5VSKXFRFK2kU1Etnit51J0Te23jzUeppaG7XWPLs0OpHA4YwK0swSHkcHVMXI00LX1wlx2JyFKkFMhVDwQOPqwXBq1uuctYwjqU34Au424PPlvc3cvgj1LWcC+knY0aRvI2BYJLAYomTNhc5toORbdZkJW1eI2F1P/02Z/Ob9QJfG5Dad2InJTESq4bKd60fGZLyOq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> >> +/**
> >> + * folio_swap_to_device_likely - check if a folio likely goes to the swap device
> >> + * @folio: folio about to be swapped out
> >> + *
> >> + * This is a hint: zswap_store() can still store or reject the folio for
> >> + * other reasons.
> >> + *
> >> + * Context: @folio must be locked. Does not sleep.
> >> + * Return: true if zswap is disabled, or if writeback is enabled for the
> >> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
> >> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> >> + */
> >> +bool folio_swap_to_device_likely(const struct folio *folio)
> >> +{
> >> +       struct mem_cgroup *memcg;
> >> +       bool ret;
> >> +
> >> +       if (!zswap_enabled)
> >> +               return true;
> >> +
> >> +       rcu_read_lock();
> >> +       memcg = folio_memcg(folio);
> >> +       ret = (READ_ONCE(zswap_pool_reached_full) ||
> >> +              READ_ONCE(zswap_shrinker_enabled) ||
> >
> > Both of these can be checked before holding the RCU lock, and we can
> > use guard(rcu)() to avoid the temp variable.
>
> Thanks! will do in next revision, the two flags will go in a local variable
> so they are read before the lock.

I didn't realize you were combining this with writeback being enabled,
I don't think we should move them before the RCU lock in this case.

> > But why are we checking zswap_shrinker_enabled? The zswap shrinker
> > won't writeback folios in a memcg with writeback enabled, so why not
> > just mem_cgroup_zswap_writeback_enabled()?
> >
> > If the idea is that writeback being enabled on its own is not enough
> > to make writeback likely, then we would want to check
> > zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
> > am not sure what's the intention here.
>
>
> It's the second. memory.zswap.writeback defaults to 1, so checking it
> alone would keep free-first almost everywhere, including on the host
> in the commit message, whose workload has writeback enabled but runs
> with the zswap shrinker disabled, and writes nothing to the device.
>
> The expression already is mem_cgroup_zswap_writeback_enabled() && (a
> way for the folio to reach the device): the shrinker writes it back,
> or zswap_store() rejects it because the pool is full or
> memory.zswap.max is 0. The shrinker part comes from Alexandre's
> numbers [1]: with the shrinker writing back most stored pages,
> nonfull-first cost his mysql test 3% of throughput under iocost.

Ack, sorry I misread it. On a separate note, I think the shrinker
might be too aggressive.

>
> The way I wrote it hides that, so I'll check writeback first:
>
>         shrinker_or_full = READ_ONCE(zswap_shrinker_enabled) ||
>                            READ_ONCE(zswap_pool_reached_full);
>
>         guard(rcu)();
>         memcg = folio_memcg(folio);
>         if (!mem_cgroup_zswap_writeback_enabled(memcg))
>                 return false;
>
>         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);

As I mentioned above, it's probably not with the local variable.

>
> >
> > zswap_pool_reached_full is transient, unlike the rest of the items we
> > check here. It could be a sign that zswap is heavily used, and even if
> > it goes below the limit it may hit it again soon, but it's all very
> > hand wavy tbh.
> >
>
> It's transient, but while it's set zswap_store() rejects every folio
> until usage drops to the accept threshold, so those folios go to the
> device at swapout, and shrink_worker writes back stored entries at the
> same time. The flag can stay set after usage drops, but only until the
> next store rechecks it. In a VM with the pool always full, a cgroup
> writing 192M to swap needed 244 write requests with free-first and
> 19,623 without this check. With a small pool that fills and drains,
> the check removed a third to a half of the extra requests.

But do we often hit the pool limit in practice? I wonder if we should
just only check the shrinker.

>
> > I am generally not a big fan of this heuristic, but IIUC this is just
> > temporary until vswap lands, so it's probably fine, as long as we come
> > up with something reasonable and not too tailed for a specific
> > situation.
>
> Yes, it's meant to hold until vswap. Once that lands, we won't need
> this.
>
> Until then, hosts that only use zswap regress memory usage as soon as
> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> increased memory usage of ~180M without this patch within 2 hours
> of running one of Meta's big workloads.

I was gonna say let's revert 2ec6ad932675 instead, but apparently that
fixes a regression from 9a42aed48421, so we'd need to revert both. Not
sure how people would feel about that.

