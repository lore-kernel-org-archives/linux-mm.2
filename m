Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E6721606A6AD
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivltPyNf
Received: by kanga.kvack.org (Postfix)
	id B34C76B05B3; Tue, 22 Dec 2026 11:26:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0CB36B05BB; Tue, 22 Dec 2026 11:26:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A23A66B05BC; Tue, 22 Dec 2026 11:26:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7EE996B05B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:26:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C276BC037E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:26:38 +0000 (UTC)
X-FDA: 85572147276.18.B035B2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id C142D140016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:26:36 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ivltPyNf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956797;
	b=OjsWV46N+4R5J8bFQsWqpdC72S3kKQQ3GK3MezIVXtKv6e6+y0NzTHE4T8oieUxvOs5W96
	x9D4VrfGLeRaoLHkF2xwuVt1+e0E+pmjHYch5saAwiG11v/fEa0Y9ZF08Aszh6M5SxFxqQ
	l1aG3HSvgUhz0tkEsY2siCJwossEad0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956797;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zx7Pfwp2/GdD9VkO+Jm8xi803RfMHbKlqYcRKw3tCus=;
	b=ha79TWkPwo1YBwBmHrSBnVGHxZ4H8OYu28MBcqYQGWWmuaF6OPHWcWUHTo3TKDrchZeNwU
	MzIgZmo/p+ViJX0l5OxwvYHkMlkhUQYhTN8GdOjsZ4XOZzUNyCvSwUztkZodjTj5M/8YgN
	FBPwLcU5O4iiTFQOzBROX5lGNGuDNek=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ivltPyNf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 160CB4469D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:26:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5041F000D9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956796;
	bh=Zx7Pfwp2/GdD9VkO+Jm8xi803RfMHbKlqYcRKw3tCus=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ivltPyNfSby34UrppAV+uwiZSsUwbcMn80H84+VQMSRfkEcRmwzo/gybvCglzxbxz
	 HHu2W81FvRHb94cc2bwPockD65M6if+pCGQpj5NJ2HSydURIBFAJa6yye8o9Kk5mNi
	 yeaNLgRj7decofUuI8GvkEfRP2sSIxTTg0txgAFzeQ1xjDkBaLVQzqAChFrSsxEstI
	 A8xZiFBPOisWDWjqHvnon9keOuGjYf5/DpRnan+ElRjcgICdnLY/th3/y+ii5xcJzF
	 BjrTv+TnRIMztj6zFJq7AM84GM61ftQ2F/ITqkJKckBK8+fk3GSuC3uWGG1PZecZLV
	 cCK9Kow12E9mA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so149769166b.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:26:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxyw0OR6gJR58t76qaurQFfbqkcQ1yQbQxvr1l+I4hdlld7TRBsoN9rxuctFHlksK4pFgdEKkVqQ==@kvack.org
X-Gm-Message-State: AB4q+uEc4SSVmwyKYfgE3MBMSas3Yycuxf3AWeSFOmEGzObvZts63ieX
	B2cC1SkIN/HbsTOccmbyCHIGyPFhxVi5lBUEY9n+y/JMBrSUj/HPcGQ/e2KGlKuRUdqOWWWYuN8
	6OYKkdcCqIRZzQwZpp7nIUEAWmSJCdjk=
X-Received: by 2002:a17:907:7294:b0:c59:97f5:bfed with SMTP id
 a640c23a62f3a-c59ea816613mr178110866b.26.1797956794921; Tue, 22 Dec 2026
 08:26:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
 <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com>
 <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
 <20261222023229.57936-2-lianux.mm@gmail.com> <20261222090743.24057-2-lianux.mm@gmail.com>
In-Reply-To: <20261222090743.24057-2-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 08:26:22 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNEeFuVBisH1qzcJk-cEUomGc4HeTV-aU7MKVE8bEuxSA@mail.gmail.com>
X-Gm-Features: Aa3M54qpstsMOShrNJ_j-JEAfU7BuADAOnaD4fkcKBo0yOG5RkupIWo-HchewBc
Message-ID: <CAO9r8zNEeFuVBisH1qzcJk-cEUomGc4HeTV-aU7MKVE8bEuxSA@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Lian Wang <lianux.mm@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6rng5wd6ax4drn9qw1i9f1hpcxbdejzw
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C142D140016
X-HE-Tag: 1797956796-523342
X-HE-Meta: U2FsdGVkX18Y/Wj34QB7F1LTohN3524/WseCglF6Kpa2ZAd0YtRu12rFtKE/7sls/J/pX4GKZ6tIJVtQ1Y85+ai16Nthg9WgumglAj1VvhtiJ3h0pszHgDmS0wmBi8EHlJ+fKiGJDF0YngFJ3MscmnYZoFbIY1RUSftGMCw9RblDaZYPlm6PfSKfLn3JeHT+FHaTrjKCUk8M5mTWW8gU5EB0CxgHG4wyxYWoXDxypCFDw1xDZchEbHBNe6pE4lZCBV//2Bzvyk1XyWxfF+T8JYesyPvIKX6hy+tnS9OHAaJWjwXbuXSQ+XxoRNX9+WIBfNKr7j86LVmTlnsAwX4dupFrCd3qDnB2XUGl82R/CQzOwQy6EXkihuVUKMjs/DWiBmDu7zoSRlzwKAmGj/oOd02sIVZycOXQRtE2XUnOycufIK8Rs5pP5RigGznNwgnnjvj7vAoaKdqmdXqHnUSqtnuf+JeU8CqCwNlUXe6keNdSeJU57E17m5sUwAdoax4sEbYZKfUs62s5PR8KEZYS6/WWepWQP5dNM1rjocHtR8k883oQaH9865I61fXYpJF8hKr1wxrFQV6e897kgKQJbnXpcMd6XrI5fwfgSvsCCLgrbKeqTTXD32Ku5++6fqU3CtFRZFkbosWK+o+MtUyIGAoUfbVcINdLzJV5ms9e8QMac2dCmH84uoxaZXdJrgN7LIMueq/qKbut7dwo7oa8ty/u5mD20kdEza9Z/it6Ddj4qq2vK3bGiDvDdWCOt+SCP++DLjzqRtJUPAZsIFfhbe22c5q3+50Dakn+ii7nL4i9Q/IYL0HXedsMGWLOKp781kNXMVIMDTuajxZNU8HlOaQl1MDpGOVbBSWquCO0CdgjuSLIOetGN/G6nrvaQX13t6piBOaBxlPvArePuerIqsNqLJqQNr2nxNZ8uqGjgV5FlbsNBYaNQQNqSfMrH+DiPB7G4CRcGBkJPioWSub
 kEkDgru8
 7D1XAv3jYOz11NSbMSeJkzdP8Rc9K4IZoaiLXnO4T+qPPZ7Z7hRypbgvVsYsYbmHyhsyeSPfasv8zwpiBlSs15mLKTEOkJQb2EZiza5FKW+ESotfGtVhE0DC3vIw+S7iyGPYoSzmP2L8KrNiPwwgPRgUSyi7bP/hNS+hfsfu7eUrU287mAXkDZEJYDx0p6qYBRMg8D3mhcivN7CbP26H/mnpiQU2B86PfVbc+tG8FButYYRolTLaXns0dX7wVA3C34FoWojAzzF03sE9d+Fg1G6KSZlMB9/mRQjbzfIlRxLN9FsbPCQQ1G/C4oes+GFxdK6ixfvzEHi8hZ4UzbDJUhWbthJo27j3mKZW30qs2VkzjD5G0HaZB0crvPDS2p89WCwLSDmMRsHhNiMt8++L+TUdT8uW+9RfuCTpMsFc8XBLyAigEa07mwkmEYnG5LYeUw2oZDXmfKv4EywwFyi+8GWUtR65VfQiCmf1oLP34sc9qBxB0uTgsSmgrxryizQJjEfeelanZMAdz51HLhNQXhF9lygt+ZaMlFrI2MMN4EfwjSo2qgv8kuP9m4ghf+g0nqy3k0l7ikkH+DXnSWgs0SWn6uVzHpehvhKQauJ7wYsFYZYo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 1:08=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Dec 22, 2026 at 10:32:12AM +0800, Lian Wang wrote:
> > I was wondering whether there is also an opportunity to batch
> > frees across non-consecutive ranges from the same pool when
> > the caller already has those entries available.
>
> One important detail I forgot to mention is that our production
> kernel is based on v5.15. Sorry for the confusion.
>
> The gaps I described were observed in swapcache_free_entries(),
> where the per-CPU slot cache can collect non-consecutive swap
> entries, and sorting by swap device can further disrupt their
> original order.
>
> Looking at current upstream, I realize that this particular
> behavior no longer applies following commits
>
>   3b644773eefd ("mm, swap: reduce contention on device lock")
>   4f79384a25d5 ("mm, swap_slots: remove slot cache for freeing path")
>
> The current freeing path already passes contiguous ranges to
> swap_range_free(). So my earlier numbers regarding batching
> across gaps are specific to the older freeing path and shouldn't
> be extrapolated to current upstream.
>
> The question of how often size classes are interleaved within
> a contiguous range is still interesting.
>
> I'll repeat the measurements on a recent upstream kernel under
> higher concurrency to get more representative numbers for
> this discussion.

The numbers you shared above make it seem like sorting is not worth it
in practice, especially that currently swap_range_free() only operates
on contiguous ranges. However, as you mentioned, this data is based
mostly on replays. The win from sorting+batching would come from
reduced contention (e.g. concurrent decompressions from faults,
concurrent unmapping/freeing, etc). So I think it wouldn't be visible
in the testing scenario you mentioned or the userspace replays.

I believe that Hongfeng is trying to collect data from production
workloads, which should give us a better signal. If you can also
collect data directly from production workloads that would be very
useful, but I understand if that's difficult.

Anyway, all that being said, I know that sorting may or may not be the
right tradeoff. I was experimenting and it seemed like a cool idea. If
it's practically useful we can pursue it, if not we can drop it.

