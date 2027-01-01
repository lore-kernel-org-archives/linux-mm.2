Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3313F606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 16:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7SGMicT
Received: by kanga.kvack.org (Postfix)
	id 03C836B00EF; Fri,  1 Jan 2027 11:05:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 014536B05B1; Fri,  1 Jan 2027 11:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6BA86B05B2; Fri,  1 Jan 2027 11:05:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C417C6B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 11:05:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3929FA8CE7
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 16:05:57 +0000 (UTC)
X-FDA: 85608383154.28.8FB0EA9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 92DAE120014
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 16:05:55 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i7SGMicT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798819555;
	b=t9RFgZcI6wnyhBUEluqt22g2a8Qizj6x6L++qUWK2NsIiHKbK+SvqDGUjm5mLQhHsZA8nq
	E+Z+l+YzxI8mdoZnCieMPASOCC+77XJkULDj+r7GxIhnKSgQEqjqBIoYGd5H9/DM9prz/X
	Qg8XfWTqT1cfs0bTOrTIccD1w5hDu1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798819555;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oY0mqfdv7LUlDGgFFuwhgP4qotzEhflwM5HUmPQ1YUk=;
	b=6YDRjxVFzUpb9wcn5s6z6blkKteqk8ZzBaXIudxxll9oQeVitqHR2jZ3G17aGZhDL4G9az
	DM5KGTLtzLMi8Y+pOhsCMFAkSrL3H6sxv0dbgzjD/H3WotofISnLXFbez5SqpQ0x3Sybft
	tosJR1zU1fA1X81Rddb2V3yhzbKCjLo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i7SGMicT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4721E60CE9;
	Fri,  1 Jan 2027 16:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DFB31F000C4;
	Fri,  1 Jan 2027 16:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819554;
	bh=oY0mqfdv7LUlDGgFFuwhgP4qotzEhflwM5HUmPQ1YUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7SGMicTobc8OX0GdvQgKVyXJwc+HsNbnJyx3+d1c9IUsJnTFyQfmuhCBq8s6CDmc
	 //OEpH+LwsiQZGcgKircSuSxfdZUH1n9FRd/ahY0umn3d4nQ84UcHVwcCqQbeJ0587
	 z0PAaJg64IdZttKiXBRVdxxpu0UB8JYeNNkiOI0UCgTxz7l5g6ao5RS9PkfpD8a6gq
	 krV2LgECwgDS8bc/SQ0vIKAqOh3+cvNZmQ6ybkCNXIuo7FnpA1HEpaxfJfySjEuZdd
	 ImtodONty7iK0aijcgVatcPLkl94CQYKUk5RJ9rSGw5RzpwE0wlB+ZFgjCDItzQw+O
	 Nt6eAifPvoxRQ==
Message-ID: <sashiko-outbox-294842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] mm/compaction: skip no-op list reorder in
 move_freelist_head()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cao Kai" <ck@hitmux.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Dev Jain" <dev.jain@arm.com>, "Hui Zhu" <hui.zhu@linux.dev>, "Hui Zhu" <zhuhui@kylinos.cn>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261231131803.567383-2-ck@hitmux.com>
References: <20261231131803.567383-1-ck@hitmux.com>
 <20261231131803.567383-2-ck@hitmux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 16:05:52 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 92DAE120014
X-Stat-Signature: dy8fu9sc186ye5uc5dekf5rhqcbgswfq
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798819555-98033
X-HE-Meta: U2FsdGVkX19xrj32c80BxRpDOWmX1eK2rIGHklD8rr9Dr/gynvi2W+VFcBDjilXAdFFrop5n2bgKpEUYF/2w3aism0NP2tTZLX73Lxco3g+oZOm9LC/6a1kOz4qXuaOW2hICO+EO0kpp+/EdbHF/uNbtxWA6x0qFlVVSJrM4DzklPz/aUWWYpOWnpy3YGZ39+XmYyKrAHmT4BRaLABH3XwtnAXvz5efldMIguKe4A5DlBi28wfAE/JKs6vpxHOECY8/U1Yook9RMnsCbAtLwyPVRQ1UjMr3C+dYvJF9ozeQH1bcvQg3W6fFJwD9WzvAYe98WDMtx54de5LlFG/hFkrLNIIzCWRDeoZDWkD1sg92UeFBpkpQljEqjiZNNDwlhzyckfe+UVJveliae+lM2SllXUS7O3bB5NZrqSZstPpRQUWaAXlqf5O+RV25Lz1nYp4QTSGwcZ5uttAhVMVvKTd5Mf5GkY3Wob1MzGvC0AIky9m/woVFRuRi0RwiBo8RgOtM6NKVRqSqHE+T/q0p0SuoXUlDuCqkEjOdy33+vyrjiFm3VWNel1anU8dwZqvLhi9x/JX4GJUH58wfm6N1PxnczRL/uqJkub0qmoh77CcFsIHjLLB5qC8093Fvf/TpnXd0Hr2e+WU+ytnBFpOl5FXLGsMmWL5foDfzl2DbGHDAqw2g6zeM3AgoaFOA/9qxM0mq/ZlBm0kpsyDY/R9j0M9/Uf47Tb11I5Cdejo6dChOE7dRoAe5Zd/l/m70NhW0LjWAwYp8p55uw4YRhzIc27tsWGOqMj2jAHSSW0N+4WWBigjIrrrANuMraU/xkVdATLaanVdlzP317TkMhxHVqbDQytKmATIWsnLKy1WhFjapm/qzKeO2nnS9oIQvmBaRBAA54DC8Xacd8A7Yl0IKGfNx+Bw4mMB3e4hHl4Z56rjdpjheH/2y17ywAsi2RHknzanhDnjegxVPXwBo+erV
 LhWCb2HO
 51HUtWdywLpA/Kny4L6PMYDbJX7wnx6mLen7508n5chiNQryy5qT9uImWQzxYqottKky6kF0o1lw3aVIy1ytvKXOg+vQuozAhq9T6gqsyP1nAi3j3llOinaN80ysPIW1HmxiXmubL5JvTqjEkl8TQuLmW2UJD1ISggCCGLoABcDL12sl2ryQOOt8FDq2Wapa5ACv+qKltFfSS7dLrHY0mZH8be0v7tgLyqkRGzyDsrfpKint+I1ZtxsYHUXlKnPwvpH+tq9lKqPqk681KOxd1+sleTLbSLLDwRK8msef7LcPBRdDdAe5yv/BIPZVxXyzYcPYhecJk53ka6wsBobYT7b/Zor4x4sW+3SHabtLdRt+1ly1QZD05pjIQy70XF/W8kpd16JKeap8QWL/nJ+iZ6RVbGpClNcbQmSCayWZzV4uTAG0MXutpyyofWuDaUITqnF501uEYHLzLzslvjo1ktmWZKcESU1dzaD5sr2artuTSZn1OrZngE5T0SxEj9scT2duQRzeGnRpXPAsryFW/LQGidzwRXNFwf/5Btd91GxuU+SjSH9Jhw9ZmgqIierrvuwr/PBCj8ZscdHhwrdeBh/pGbk78c6COuOv/qNTkHTTIAAKCkRWd4OMLpmvRCEcWISDqFb/xyXqHMBs9BxLRUP7PzW0XdURcX/9vZzvAdxCTRDtH2dxEH3FBQfYmEB4njIOudQb6jzaNv/kHJmlixOzri6ChG24woWYSA6DKAztU7W7rZltH0Tg2QB2Mfuo9xIvbiDgouSeY98Gqr1rZecIAGWrIBUiqECiwgk7QY0FJfiF2zCWJfkLDcEsw4kASUzu80LXs74u0jag1qjIpH7KIWB3KKHoK3zIwj7JeMeFVatwantJsaSeFDlXS9vV3fZuqYHC8DoyCJ55WSzvDHajhMA880DboqKwX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for move_freelist_head() bug fix
--

commit c4002d8a076f341de9a21afe3945d7c2bf437c8e
Author: Cao Kai <ck@hitmux.com>

> mm/compaction: skip no-op list reorder in move_freelist_head()
>
> In fast_isolate_freepages(), when the reverse scan over the
> MIGRATE_MOVABLE freelist exhausts the list without breaking and no
> fallback high_pfn candidate was found, freepage points to the list head
> sentinel. Passing that sentinel to move_freelist_head() on a non-empty
> freelist fails the list_is_first() check, so list_cut_before() cuts the
> entire freelist into a local sublist (transiently leaving
> freelist->next =3D=3D freelist) and list_splice_tail() immediately restor=
es
> the exact same order.
>
> Check !list_entry_is_head(freepage, freelist, buddy_list) inside
> move_freelist_head() before calling list_is_first() and reordering the
> list. This avoids redundant pointer writes under zone->lock and closes
> the transient false-empty window on the freelist head visible to
> lockless free_area_empty() readers such as __compact_finished() and
> __zone_watermark_ok_mt().
>
> Instrumented on linux-next (next-20261221) under fragmented order-9 THP
> direct compaction (2500 MiB of MADV_NOHUGEPAGE anonymous memory with
> alternating 4 KiB MADV_DONTNEED holes to drain high-order
> MIGRATE_MOVABLE blocks, plus pre-seeded tmpfs/pipe allocations to
> populate non-movable/reclaimable freelists) in a 16-vCPU 3 GiB KVM VM
> (5 runs per workload), the non-empty head-sentinel path triggered as
> follows (avoided no-op reorders / locked order scans in
> fast_isolate_freepages()):
>
>   12 THP threads (64 MiB each) + 4 slab/pipe churn threads:
>     4,054 / 51,342 locked scans (7.9%, across 43,866 calls)
>   16 THP threads (48 MiB each, no background churn):
>     6,464 / 41,900 locked scans (15.4%, across 32,468 calls)
>
> Signed-off-by: Cao Kai <ck@hitmux.com>

[Severity: Low]
This fixes a transient false-empty freelist window visible to lockless
free_area_empty() readers, introduced when move_freelist_head() and
fast_isolate_freepages() were added.  Should this include:

  Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a =
migration target")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231131803.5673=
83-1-ck@hitmux.com?part=3D1

