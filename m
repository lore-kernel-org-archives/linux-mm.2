Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1492C606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 05:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGElP3vj
Received: by kanga.kvack.org (Postfix)
	id 87EC66B05B0; Tue, 22 Dec 2026 00:10:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82F596B05B1; Tue, 22 Dec 2026 00:10:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71EBE6B05B2; Tue, 22 Dec 2026 00:10:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E9F636B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 00:10:40 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3DC124179E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:10:40 +0000 (UTC)
X-FDA: 85570443840.12.6483D18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6A88E1C0009
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:10:38 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGElP3vj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797916238;
	b=Z49K92AFyGV9/z8b3KSNoeqM7OkwgXztB8tRBrp/dsjsl21LGP1UJifG84Yn04pt83hbc5
	fReF8b/m5Pq6oBusiBF7ms0MY8dWYg4mxTn4zOvGYTAZEcHLnL6+BglxyIuw79zH73kMmC
	sLihBg+rdV2crfkXBIL7iTMPEviVVrE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797916238;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=otrArSUMgWpK4yr1FNmFHzLPtW7NdBzRMHDEk6X7S3A=;
	b=XDMAAXlAoVTSrx60AuHq+jJ/R/Gf46gNGarx15xFhOEWoCReuaWeK9E21edZrRlLEVsKaI
	lFLyEoR7z3dfHeyKQ+TIw3On9zPWESzBjKZ3HQiXK0h3xprcKEsfGM9wuCWG3G8iyvzShi
	560mz+jke3u0lR+COkKfWHp2ZkcSnD0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lGElP3vj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C5F25443DA;
	Tue, 22 Dec 2026 05:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831B51F000D9;
	Tue, 22 Dec 2026 05:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916236;
	bh=otrArSUMgWpK4yr1FNmFHzLPtW7NdBzRMHDEk6X7S3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lGElP3vjGuLKhLs2XIUH37A1ptIdp6ZPf7X8HszREZGdi1qVQjw9+uw98COwQDg0z
	 IYsTjt5coX5nYgTxSSMt36fGbocnL5C1UUKCmXVDYoT57wJMovEXsCdOz6f3z05ZVM
	 mFeJFhEF2LslZ1RUOZ32Tlm5d07bWILvmkapuqKCVaKhtwWEwkxw31rTrHzcsBu+I/
	 tGbnjKQZ5SIKgSa4Hq21vo32W4LUQ5vSzUQVnLAT03PxSLMAo9NH8ZuYnE7kExI0KR
	 D4UYx6SKktX2VWnzLiCbfjsgmQWgwa4yNhc7aAaPRPNyGcq6Yx0DLy59p2tsxfCvbp
	 66DwgAmfUTdNQ==
Message-ID: <sashiko-outbox-283786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/kmemleak: serialize scan_thread lifetime without
 holding scan_mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>, "Catalin Marinas" <catalin.marinas@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <179782980660.186134.4965535990944003511@whu.edu.cn>
References: <179782980660.186134.4965535990944003511@whu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:10:34 +0000
X-Stat-Signature: h1ng3sk3omgiipyi8o1u3f83nsohp4j5
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6A88E1C0009
X-HE-Tag: 1797916238-94048
X-HE-Meta: U2FsdGVkX19/kYP2aV8FGhglW6TDHgeMlM2wdYbAhRGXSM3QHdSE2+CW5LimQmmTvnIg1FXCZr4qkcge3g6/ol/L/Jt5fbldyZ6q5zwvT5qSlXeJb53Z6iD/vafMMNSo+ssMwIDHn7MD7LJ4XqQZOGIKM9lV5lRrunb+a4YCfTS4xMfDgvZ570JJeTVOGnKNbuaETLN76Xvdh/6bvh+6CECVmm6eQhE/G6YhEVw+7VXZv3uGwxoh9PgFNvV68kdW3ZFTFZt5tiyfHMRKQYXzWPQoaN+WJuH9YS/qCmqMDM0/HB6EpmcuYNxufW2Du00+HYTL6bB8gAHhWH/vvYOEQwsiSeqbLDJ/EGuqa8Dh1tJ9Vhi059RWNfnJvM7a9vxqfS5dN05pmNkF85eBA33B2Ur5L91wttxWo3PZ3lVgsKhoYOhpA0IFhMLgs8hunyI0vu1HnXhjWX1BfeYIqjhtwTis9GiPUhNtNtfKsDgejV1JOYxUpAk2D2hQklg94VHYst6fPuxxvlgxRQCwyJPLMzpQoxgo92NdrAu8sDcfUTRkvCvdkTJsz7mPj/FGI+21imkY9tOfKXqM8XcgbdBCQm/zrixZ1A86AVlNVU1I/ijuVdwKDkDfs2xx+L1QiBfzf9B89hCVdi2Cw/0GixhZpmxwwb54J7gkiDM2uaHuZdUXbTl7UkIZ8fHeYYzhcJ2UEQJRkbsn8T53NoX2rmEKkt0klwO5ExgjrigoHHKrF3aishcVIbLB6zoiL0NgtgmKei8BRARCNpuWwcHtEQ510BYAqiz5SsEuaJ60ZAQT+r5S0UXQQ1UNn5DVZ799fcWtsM45aoMHLSJHnVOBX1pvOKm2Ma0vISTwiT38DkoddSN4rYzVd7qVJZaKO5GbJ1vkh6Ua+9eIQNYb79uez790l89L90rAEqiuna/ZKEr2jtZ8bIco4VOPBAaA3rY9W1/81WQU/47J7HhvIcpcix/
 J43myuld
 IWHI6EbOsbsZ/U4VufC8tHvfJLLDScnrvDsAq//cLVdivypFOQfrq5a/AEI/8YY9UnvbPBkKfvVl2EfyZZvRiBCCr6BoibWELE/OUGN3cjyDbiof5DW+Nacig6VLdHCuna1qmFrxSRs5DCogEKGoBFmHkiSruZlcLogJIClJaXsHSp0+7AKfbMaSUi1/ddddtugIcPtXY2kxGYsqA+gA1dgJNycO15Avcr1qhOdXyF79TT4XtLqQ/rfFDQDBDh+K3JZwJXiJglhyAjWxrl49tDywwlW8WISLRN/r6JC2ITiIPCbq12DwcHZk/MfWjW0LlGtW5OGTkPGTPykrskWhQ56WcEvezjKZAGhFY1GCdIEZ6VXbM8cFnmzBxzebiGvxmd4hy5ZryE6byHbOMbzD1MRa/Hp3mt78bbDIKfuE/flc6nMu4XrG7C7p5us/wK90ZvjD+F8bp8AbVrk1Tzro7ZiAoLIYYHICwhOsi4uDOlQJiCxYKFyOnHgIExFpkAnajXHohnB9gw6TZW4frAXogkno6cI86y37obNMaW6LQDUp8TLdtxOgVXu9Dy8yAX4i5W7Y+wCJUdDVn1obOepSc0eRf2ay0nR8+2HYyYcSLu/mSxsZxZC/9DYAqUhm52My7OX8pfuKZUFLIPMdqK46/grxjAnOIWA+2HFkya3E5sBXCQa8G67eq0Zw0kSxmDbyD/VxdWhX84NZO9Gs+RApt3+7J2pwBZAmV7rVI6kaxgzfM7MU6T5mA7mCrANJJqhJ1qgf2+OdDbwPdHBljOPIbS2dYnjX9L+gJ4YTkOOaZy0pqVPbacr23YfwFuY4MrYLoNx0M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/kmemleak: Fixes tag cites 3c7b4e6b8be4 instead of
  4698c1f2bbe4
--

commit 579f08eac986a5579761c4fe09085eb8215c5357
Author: Keqin Zhang <2024302183046@whu.edu.cn>

> mm/kmemleak: serialize scan_thread lifetime without holding scan_mutex
>
> Writing "scan=3Doff" or "scan=3D<secs>" to /sys/kernel/debug/kmemleak
> acquires scan_mutex in kmemleak_write() and then calls
> stop_scan_thread() -> kthread_stop(scan_thread).  Meanwhile,
> kmemleak_scan_thread() acquires scan_mutex inside its loop before
> re-checking kthread_should_stop().  If kmemleak_scan_thread() enters
> mutex_lock(&scan_mutex) while kmemleak_write() holds scan_mutex and
> waits in kthread_stop(), both tasks deadlock permanently (reproduced in
> QEMU with CONFIG_DETECT_HUNG_TASK).
>
> Introduce a dedicated scan_thread_mutex to serialize start_scan_thread()
> and stop_scan_thread() across kmemleak_write(), kmemleak_do_cleanup(),
> and kmemleak_late_init() without holding scan_mutex during
> kthread_stop().  Check READ_ONCE(kmemleak_enabled) under
> scan_thread_mutex in start_scan_thread() so a concurrent
> kmemleak_disable() cannot race to leave an orphaned scan thread running.
>
> Fixes: 3c7b4e6b8be4 ("kmemleak: Add the base support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

[Severity: Low]
Should the Fixes tag point to 4698c1f2bbe4 ("kmemleak: Do not trigger a
scan when reading the debug/kmemleak file") instead?

In 3c7b4e6b8be4 ("kmemleak: Add the base support"), scan thread lifetime
was serialized by a separate kmemleak_mutex and write-only opens did not
hold scan_mutex.  That commit removed kmemleak_mutex and placed
stop_scan_thread() under scan_mutex, introducing the deadlock:

  Fixes: 4698c1f2bbe4 ("kmemleak: Do not trigger a scan when reading the de=
bug/kmemleak file")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782980660.186134=
.4965535990944003511@whu.edu.cn?part=3D1

