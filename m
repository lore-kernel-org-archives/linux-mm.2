Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F24AD606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqMZ/vs9
Received: by kanga.kvack.org (Postfix)
	id 20C4D6B05B2; Sat, 12 Dec 2026 21:41:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1948C6B05B3; Sat, 12 Dec 2026 21:41:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0828E6B05B4; Sat, 12 Dec 2026 21:41:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D39856B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:41:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5ACB9120284
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:41:06 +0000 (UTC)
X-FDA: 85537407732.23.1CCE65E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9AE40A000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:41:04 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cqMZ/vs9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797129664;
	b=z0MDErMB/8Pk20vfK3HAh7fuoPge52wlfm49D2Iy/PuvHU0sjgGFSPeLsf+9L01onxXQyJ
	N/hUIanK2PPOxkdyoxq2e/y5GpkVkvzIzqMJUysm24ZclamRMHzbaw4To29khcQTAdlPbM
	OBM83wFdz2f1ou7fHFFH9bWerX/zSxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797129664;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y59KVxQoyBaSWLZmXkOKZzRUjZg722EhkBkPVJrs4Xs=;
	b=zYpsT1ctRwZal08TQ2xRyGek3ll7rMeCUUvSIN5fXwqyYf1DdRU/dc4Ow95uoHQj4T7EmB
	ee3rzQ6k47//vtiGOmP4Zi6QohP470zpy8jyR4mui2Vh/kirmSEYvecGCJE1cocyAX2x6f
	kY3FjjN6GllIk+pbj9GsbQwEuhiykQ8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="cqMZ/vs9";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BEAF644262;
	Sun, 13 Dec 2026 02:41:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480F71F00936;
	Sun, 13 Dec 2026 02:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129663;
	bh=y59KVxQoyBaSWLZmXkOKZzRUjZg722EhkBkPVJrs4Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqMZ/vs9vcyMLt/DH1GC4AoRFj1/xNTZgvffYOLWJp1Sujv6SD9+xIPU+TloGhDxL
	 RIz7lklOvLLO5s4WR/Qk5zLFI6/JsDCG+nDHrwjBkf5VEYEVthOJ41m9P26SjaN3+f
	 31d7la4qbcxr1V56/BHu5DKSJmS4HrBXy230KYfLgHUTd9twWwKtHI3l80LtRdEiNn
	 2gZqt2qGMNVE1eg3SFjAmOK3XXEyA8DcmHTU/Zt5Y+6CgM9e1eRtngvE48MS6SS05/
	 17czVUwEoOUQW1FJhf7peJE7T1l3xJ2SvjrO5vN3dkMwWAmmRkhJAfJd+yO1zViDME
	 kXnMtEcNZ+hnw==
Message-ID: <sashiko-outbox-266235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/zswap: make zswap_pools xarray lock IRQ-safe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Masaharu Noguchi" <nogunix@gmail.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jianyue Wu" <wujianyue000@gmail.com>
Cc: linux-mm@kvack.org, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
In-Reply-To: <20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com>
References: <20261212-zswap-pools-xa-irq-v2-1-ce8a498b9797@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:41:02 +0000
X-Stat-Signature: jtqba7cbmfjaq979exhn74cecdcokcbp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9AE40A000E
X-HE-Tag: 1797129664-225028
X-HE-Meta: U2FsdGVkX1/YH35oj42pdAuPoLVgWtoPiGpJ1UC3rDBHX7+kUrSt660efq0Z8M6x4zFWXPz+016QSPN4xn9wmCx3+7PwJpTeKvC8g03nSfVJrGA/4rP/aAyggqY6mOz/LztqUmvDwaJMnMwZuq5i6ZF+jq2uYAtVFPHWIHHzfzQG4lNMn6OLYen/HAoLHA2Fcx05LnsVnGj0XKpLibaIukoewHn82VxNpX0Q2TjvkTNGOQRsLFhPV+2dEJ9DE2IwpjzL7MhUzNwVsrfn57ZcoVGCNp62AK4Pidp/OznTboS6elkm5Vmxpq/YxFO3nHb2ZK+nUhqhdyafmO2yGVJGcODK5LfZdg9Jnhbn24WPtIl490itJlSuaYK6ZqqM81xVKE72XmlkvAxnvyUqXfTdaJsGbtfrHeQRsfw/rlct5YrItrnlbZoy665k6iLNsi6pLk+1hp86dssb2EWPRQ86PPjE9f3RdlDMCJMpsvrEAVUH2WU6NN8riPFqeQ65qIEAUiDaom6lP6JIydGBvwy5flNYOnFQmxWPS8+YcoezaV21VnwS/O0ce9pYYbFsxgJqSB9DmnnopMsOQXOzCZXPLHxzSo+lJL1TqivgASPgfOG3Jg/V1mWybJZfBEDCcwiwjpV1OjB5HNStZWKTpuXhiDdXmrEjaHAfH4KJY6OS6CH0TIOtzWTcnoMnj+x+RlJACDxOnhCo/gw34M4HkVZgJIIxzNX7trddj6PXAzRy3pb5WjaiwH3kQ5H0ePS83lTwWVwpeq0n/lcJXyQkTknQ4FjeF+PrxYIXPpGymqnOYcro1yDfo7YDupLQhNVhhbCjaKqPtqY+LENR038XJIi+DXt4Mm2zlPrdPBFBnFql9m3iht0hvNkRsT8H3eRyT0vARDVJXP8TO8EFrT+lGYVXpkFT0LQSFdoq3pvXodr8rDcCEQYH6kw1jqktEX4WfnAlvBvKK83mD3dqFx7eITh
 sYH4/2BE
 P26qRo+HRYN+jAnCj0I4jN81ZpDbtxf2uXw7oaXdHYFom07Z2m2s0MeetPwWSBRakObiINCH8B5WSGegy20yQxwOwxIKp98zEuPHEcdfWQxKZTtDTxTBXyPXg8nOguyKs56YEQPELM/QxqDu41O5EmTU+dMZXcHg1NtSWMz6TuOl9NNPI/aITz9TRnw0SslhXkjJKqPEhvEn4zqftwMuJdBN2ElMAPt+j/btCMmIJA4q3xsJGEMOzrzqlh9MOYg+a6mA8hJi0xNGmQkAv4GI29H5CR+PWlvFstkGjNViaLNuQrJbIxQUD+AgmeTBmGbXTCEDfkbdW+jCWp5kX5ve7VWKDq4ETt2jEtbbfEwUpUJ+UFLxwDTQh0ZoJieJLi+3r+vFO+3nJ0JVJAyWzqx6UlZU6a0RmUYQNtRhOZ0jmF4hB1+BueMoP4j0GK06COoTxkhX68m0/pX1NvA1e4E5qPwuQhzRZqDoYSO7szg1p3cc+jwkCVkvG97z6g8MKIbwhkoO+doDurgFU0LCXWtxwaaJTYEQlDCq6qw1ob495ZJcVsfivufBywSpnoZJiMW7TM4PKhq58+1tBejXXktbspOW6UsQSMEM8iS8Vdr77KacBrt5nzVfcpjB3xmevfsRIsmEx0bsod6DF6creqQnO/QUHgkSJBSyPMqv4bTklvxbjduHriijrORjPRbfVWAmp5J32KCW8bld5mduM3c+yr2wKbo8QIKoIIdzDgZunPG6I+0HxEfRhoeYQEEnoI3zQjxH3o+MQN9VF0uw2rPwAALVl4p8xhISqdnXCz9yKVw5gbGmc8hku/5WbJ7QHFOp8wyZQkenb51qS0DBHa7HQhkom18TstZxeiZn/NzK8fdmZoiGWavUhjytwmMtyktNass8EM34NhD9ayPrYHsNZ9aWuPJpHguyRH5Qi4t3m0MAF+sSpyHJZXgTqoyIAp/XhauvgCKgoA8ouS1eW6xzGlDUrQC7E
 etc3rNiV
 I+K2C8jKZu9qb+SmZINtqjob8EccC0ZM+rKZNRU51RyRl8QKv2eTzdniSSeOjOO+ClOgDaNlSYJtdYq0sImo1DsNw0KiAH0p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/zswap: Fixes trailer cites refactoring commit 6ff57b96ab6b
--

commit 892ecdd945a5484e225556bb073c2be986135f4b
Author: Masaharu Noguchi <nogunix@gmail.com>

> mm/zswap: make zswap_pools xarray lock IRQ-safe
>
> zswap_pools is currently initialized with XA_FLAGS_LOCK_BH and updated
> via xa_alloc_bh() and xa_erase_bh(), assuming __zswap_pool_empty() only
> runs in softirq or process context.
>
> However, when zswap_invalidate() is invoked from __remove_mapping() ->
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> swap_range_free(), the caller holds swap_cluster_info::lock via
> swap_cluster_get_and_lock_irq() with hardirqs disabled.  If
> zswap_entry_free() drops the last reference to a decommissioned pool in
> this path, percpu_ref_put() invokes __zswap_pool_empty() synchronously
> with hardirqs disabled.  Calling xa_erase_bh() then invokes
> spin_unlock_bh() -> __local_bh_enable_ip(), triggering
> lockdep_assert_irqs_enabled() in kernel/softirq.c.
>
> Convert zswap_pools to XA_FLAGS_LOCK_IRQ, use xa_alloc_irq() in
> zswap_pool_create(), and use xa_lock_irqsave() / __xa_erase() /
> xa_unlock_irqrestore() in __zswap_pool_empty() so erasing preserves the
> caller's IRQ state.
>
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Fixes: 6ff57b96ab6b ("mm/zswap: replace the zswap_pools list with an allo=
cating xarray")
> Signed-off-by: Masaharu Noguchi <nogunix@gmail.com>

[Severity: Low]
Should the Fixes tag point to 2732acda82c9 ("mm, swap: use swap cache as the
swap in synchronize layer") instead of 6ff57b96ab6b ("mm/zswap: replace the
zswap_pools list with an allocating xarray")?

Before the xarray conversion, __zswap_pool_empty() already used
spin_lock_bh() and spin_unlock_bh() on zswap_pools_lock, introduced in
94ace3fec847 ("mm/zswap: change zswap_pool kref to percpu_ref").  The xarray
conversion only preserved that softirq-only locking.

It was 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize
layer") that moved zswap_invalidate() into __swap_cache_del_folio() under
swap_cluster_get_and_lock_irq() in __remove_mapping(), creating the
hardirq-disabled call path into __zswap_pool_empty().

Kernels with that commit but without the xarray conversion hit the same
lockdep_assert_irqs_enabled() warning and would be missed by stable tracking
with the current Fixes tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-zswap-pool=
s-xa-irq-v2-1-ce8a498b9797@gmail.com?part=3D1

