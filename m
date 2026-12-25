Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83A1F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 08:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezcC9y4Y
Received: by kanga.kvack.org (Postfix)
	id 804DB6B00EF; Fri, 25 Dec 2026 03:29:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B5A36B05B0; Fri, 25 Dec 2026 03:29:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A3F46B05B2; Fri, 25 Dec 2026 03:29:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 443846B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 03:29:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A66A0120B64
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:29:44 +0000 (UTC)
X-FDA: 85581831888.17.BC8EF3F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id EE175C0008
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 08:29:42 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ezcC9y4Y;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798187383;
	b=ZuwTKTRbNFJiiKOE6ohCEBBOLgFvgVi5O/4HGztJ+fVtrDsUIIwqBvVojuX7eym/yjBVFs
	gYtZJrP2y/51rKbGzmBS8G6I8QzSmr+LCija/en2TpnbJCLS8lrLzr2DPpp4hXu/zRRXLd
	Emt3Zb3o5uqnLatIPqQhFdGdU6RhpoA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798187383;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mLEaxQGPjRVK3rcMTJeGORRWc7g9lB+zgoPKgAkCUVo=;
	b=bBsobf3cVovBrplskqqBUqtnfPiCkY/r7TWukjaPsNTCobFbi+ZiJ/4yfipxajM0uyPE3f
	Z29hScU79k4HfbvyYxDYFRJu1dvPyUH2hyJ/RCTbAAitO6oJxkxkBcM56Zh5xeSSd4NsyY
	p8T9HZzm7xYThE0+Xu4ZmVbnC9vHcWk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ezcC9y4Y;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2ECBB43360;
	Fri, 25 Dec 2026 08:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711CB1F000D9;
	Fri, 25 Dec 2026 08:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187382;
	bh=mLEaxQGPjRVK3rcMTJeGORRWc7g9lB+zgoPKgAkCUVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ezcC9y4YDCYWWeuPVkWq7AYQp9+KLfur3bLZoWeF5astlDQ91Pf9bEMnbAit99GE5
	 bdG4ck44X3WF+PU7jztvtCaCYvmnkFgSiv3h1SR9AvhxfxjnKX42M3eOgFLaXLo1Cz
	 +4Qb2iuXWcHqA9EqJV5nxnMbiA5CqeqspPX/FizTFCro+Hp4QRIRDbOmkr8cU8q5nI
	 BpOR5iu3xUtq/BbDBWPSGeeIPerPKScTHqXscTg7qXUkWXwms7FeGvkjlWCjpZJGM7
	 j+zwoavaVbozffvNiwuZwHI1mqow6ktUkjVpLvB654UlFXEGqsTM4qwQDqaJeGnNsu
	 /GWrOeQCNNNYA==
Message-ID: <sashiko-outbox-288065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: vmscan: hardcode MIN_LRU_BATCH in
 evict_folio_lists()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Koichiro
 Den" <koichiro.den@canonical.com>, "Yuanchu Xie" <yuanchu@google.com>, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <20261224082902.65005-1-hui.zhu@linux.dev>
References: <20261224082902.65005-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:29:41 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EE175C0008
X-Rspam-User:
X-Stat-Signature: sq7bdpimubf4kw5sc43ttp1gkdfm6wrf
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798187382-707383
X-HE-Meta: U2FsdGVkX19K796FoENsGc1oZMCqtfortpyav7kLuHO3BESNqVug9d12b2QYmrQxfXjkMEgbCITnALyBx1Ha5TIHA/XeJ0lQldJU/gmzHc3GZg8EJaFCDkUW1nImgro9BvS4Uq+Nlu7x6KruK7iHkzJUgUsSWpNXhOmh+FbKRQaLo5GG3+vOJaYCZJlm1LCts64s1eoeED95eE46405YioqFuDSmn2/9BC3aL+Ri6wskRbmLajKCYeJXMu9UAGES1znSkCE/5oPC9MTovm8dNRtMZNaY/xqyNwKAFZ2q7Kg2gaql7Q7or7Nmv16IlG35+7Tk9UqmoGv0Leh8HH91K63WKEuZ2R8GLHeYRXYSj8CtfaBwwSaUb5h+8anLDKxkubmeA59XFuWRNJu5eboyQuoemblNfa/cjrw2lzSMDRTDY1IRxE3xD04+YEn99OQJPTugJugtc+Ny2DvCDKj3F8EUE7BVs2Ol8sv/j4aNZBtS6frribgsSKrwyxggn0rYcsTU9QPlT4c/qYdBMcFasNmfbTM8zUKx3y4lU88jtbpbY0uF8j15AVcxhyo9tZ7Heo1s92vYnoz+h1LjBpEDAWUF0x24J1/Qt4KpHV5rxIi6gUgRyc0m9hffjW0qClCWUtgOluYgtaMC/3brmp+fIeIczUj7U8sQsOYSTWldu9i7MrY4pRYuQmHf0RJGc0NDxcdnpzygZmKDqElXahPImod68IVvfhd1es4DJisGS9YlJ6RCQWmAHUWgFenRDR47dEGhP1TwxsmvR8Xs9YLbIuJrC9o5xRw8/k6WKQ+SH9cDi4jkGNLkSBo89CdbFCXYsSMrZ15eb4EB6HlEHsKVBEceONzIv0x8tLHg7ePNmsieU+EYTkLKWYqvj39pxU+H/xz/GgaXJDr2NeZI7TDnjeqnoLh7oBqmZW6QS5SFJIz8L8dzFNQzFjhk+871SCl9wneNIVii+YL6TM97msG
 4FlybLVT
 CpnEqK0BFrzGVlqoCBeDOWF3ss7e/dxvVLNOXnAxJgPrqZpYOEei8Ls/v+NaCathinw6Mnej6NqMCLk+ysUdrthhcULngtqVbAtjdwn3frXN6iziClF9LQlgOhxjked/5JXrWVWD3+CnesRZ6PQqIWSAs4FT6c/U7QfOnMSsKr0BMySsNrajQZxqHcDqVEzEEtjZELwqpOpOO1EuFSZbWFsXYrdSKJVi7Iv/udEc7kEOROsFiJg15FhBkpPfxepUWdILTJgSRwlD5bOlw0W461YfyF8RP3r3x49wDkOmudyIhzgz8jFxQ+vA37K/Ivqn7oOblWCaUKsH5zClkaU/M4HFG9V+acTcXBdYPfIOiKktDxdsnKA062jURgV8hYPGFhD8Fuqblf4yHUQpbvaEr6rxzjtOxWe+OoN6AeCJisG02WYi3GeeBDkipVZvKYnfIw2xFGCsgKSsCucabruDd16O90Xg5x2pKho3tIrfV/4s3bWBphDvbwN7GRBdsoJ8Zn2uz1FdZMaxyAuvjFqPHtTMZAHkRp6B5d/GP/lrd6rBoqAXm7jJ7aaQsluMx4MI0TZQ1RE0bxqQRnaNmlgKURpeSVgbPQlJM0l8DQmnQE6MCEo6wvjbqhc1qvrqCh2KwOchi2Y86LWhf3OTRv7GuGZhUFdTEp1IQTJzivEST6iThFFvD0ujW9lptYzouZqwwMfg9HChxXiZhwmMNGu4XqFB4H3Pv32VNfc+fpE1WU2b4dMLku6Bw09XEVXQUHW6Rb0XBurqjHR4rkQJad6nNAQDafKlYsaBQML7/4EMsvPMl33CkrKz0MseVGpM/qJhvLhb8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: inaccurate Fixes trailer citing af827e090489
- [Low] mm: commit message falsely claims MAX_LRU_BATCH overshot
  nr_to_reclaim
--

commit 0f7e9b9e98597a1340a2059ad9e48d07faff2fd5
Author: Hui Zhu <zhuhui@kylinos.cn>

> mm: vmscan: hardcode MIN_LRU_BATCH in evict_folio_lists()
>
> run_eviction() passed MAX_LRU_BATCH (4096 pages) while
> try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages), allowing the
> debugfs lru_gen interface to hold the LRU lock for up to 64x longer
> per scan pass and overshoot nr_to_reclaim before the outer loop checks
> progress.

[Severity: Low]
Is the commit message accurate about MAX_LRU_BATCH overshooting
nr_to_reclaim?

In scan_folios(), both loops already break once isolated reaches
MIN_LRU_BATCH pages regardless of nr_to_scan, and lru_gen_balance_scan()
already bounds the combined budget by nr_to_reclaim - sc->nr_reclaimed.

Passing MAX_LRU_BATCH only let run_eviction() hold lruvec->lru_lock
longer while sorting folios without isolating any, not isolate or
reclaim more pages per pass.

Also, MIN_LRU_BATCH is BITS_PER_LONG (32 on 32-bit, 64 on 64-bit) and
MAX_LRU_BATCH is MIN_LRU_BATCH * 64, and the remaining counter in
scan_folios() counts folios rather than pages.

> Both callers now use the same batch limit, so drop the max_batch
> parameter and hardcode MIN_LRU_BATCH inside evict_folio_lists().  The
> outer while loop in run_eviction() iterates until nr_to_reclaim is
> satisfied, so total reclaim throughput is unchanged.
>
> Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for=
 memcg when MGLRU is enabled")
> Suggested-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

[Severity: Low]
Should the Fixes tag cite a different commit, or be dropped?

Commit af827e090489 ("mm: vmscan: apply proportional reclaim pressure for
memcg when MGLRU is enabled") did not introduce MAX_LRU_BATCH in
run_eviction() or the batch-size split between the two callers.

The divergence came from 6e9be217a3ce ("mm/mglru: use a smaller batch for
reclaim"), which lowered only try_to_shrink_lruvec() to MIN_LRU_BATCH,
and e133f4ece29c ("mm/mglru: balance anon and file scan budget by refault
rate") later added the max_batch parameter to evict_folio_lists().

An inaccurate Fixes tag can mislead stable backport tooling; consider
citing one of those commits if this is meant as a fix, or omitting the
tag if it is a cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224082902.6500=
5-1-hui.zhu@linux.dev?part=3D1

