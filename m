Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3A63D606A682
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaJBdlki
Received: by kanga.kvack.org (Postfix)
	id 563ED6B05BB; Mon, 14 Dec 2026 10:27:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53A566B05BC; Mon, 14 Dec 2026 10:27:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 478DE6B05BD; Mon, 14 Dec 2026 10:27:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FA976B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:27:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2AF8B1C3E37
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:27:16 +0000 (UTC)
X-FDA: 85542967272.30.4734D08
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 822FB100010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:27:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaJBdlki;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797262034;
	b=hu/T8uc9ooihFE8kvcwM3GHJJJedROmVtSOOXTKVhtn67BC3VK/QGrbrnvST2F9oFhOrOt
	quwx7WTuxw369wVR4ZvqaMmUIUYdWRpN9DORB8sGMA+uGoHpj+ltIsnhzcdGAWaUoZc1Sc
	zFHKhHMnhwfkVBcvrdBrfevcoT3BRf4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797262034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hKnXIsZi+j+WqXn3jbbaBJGKMd4jPCVz5pOrSAfz7zk=;
	b=zFpkURPehNaqJtPJfB9CjMrykv/mP/zHXJZJBM6eRjpaPSTwXFdVUB/gx/9N8nETqUVAWJ
	a3s08RwJ1aX6O+NAs+vVAoDjPKMJnxBMODliR6BWlWU9kub4+h14m6pXVZCGV+76bBcTrY
	O70+EywVFOmRlryumV5vzNg2s0SH+bk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaJBdlki;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B47D4419A5;
	Mon, 14 Dec 2026 15:27:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66481F01564;
	Mon, 14 Dec 2026 15:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262033;
	bh=hKnXIsZi+j+WqXn3jbbaBJGKMd4jPCVz5pOrSAfz7zk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XaJBdlki6QaBcdjF1OG0hCMXEbx/0dA2IpxfxW4th34eDMjS6BzWLDP5HGIfELQiJ
	 5JWbuTb0ryHnE/fBmwDOU7dDWjd3NrxoU20/tNoKKh9l93e6W68Oix5J1eLxmcHz6g
	 ItEfyZbhz5FEsIkBYLKHEviLGFmPCj52OrSeGmo5D6w5tAAue0kNNQ7biwLtGOBWHc
	 Qh93SOldTxw33G9D4TO0mp6EWh4CF+VOfdSBf+ETzSYimPooSwNRbSEwRraRrJMjAM
	 Dxeu8dKKm90tinOIeSI5KSbwFEpDnXbEoaX4ipgD31Jcpp2IPTmBAVe4X9F9elbhoB
	 PohDkrBklzvSg==
Date: Mon, 14 Dec 2026 15:27:06 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, kasong@tencent.com, 
	rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, 
	mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org, cgroups@vger.kernel.org, 
	jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
Message-ID: <ayAGSYq74ol43VN9@gremlin>
References: <20261209183228.1312235-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 822FB100010
X-Stat-Signature: 5t1dhwz1kearbthfak78e9njoggeaa6a
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797262034-101376
X-HE-Meta: U2FsdGVkX18REP8UhIT732rZE6SfdrwByozTy4qTy+jGEtQOgRBISO2GH4Hmo4DNyQYWKvm59OHBxJ7Km8jTcUrJl2Bz6Bh+j0dFF+A1ArV808yVb52+SEnMmhBwK1LjqRKHslBmoy/kAeWeecxxdcEkuNo5aeEJs51yG3ONsWqNYNr3CYtYgoKXJ5V0CJOsZyiv9s14apqGoCmSMaQrLguLdSFqXz2bgjtQEyMzj+rxjLD58T2nLqbZ6tdiBg9ATPie+UsA8tm/3WNH1fno4guDEEeiOUDx9Eu/ZWr6Is05/TSrdsr8WcGcyOSwwpIIO4aP+WK3Yu2fjvuoMO5Z0Ep5pxCUP5R1Cp9ocIIrXL/xCvByxHyfVj8o3wupJtzgPBjBBtclVFHERRSEINj7nEqdoJ3gy2I08Eq8YSjQdkAk96zO5VRLQ60ihwj4mAgVg5KsWOOm5Snz9VlaMxgjwv372pvC0KBv3JbH8FzbAmmppmSxImKoqwSgtoxk+ZNA7ttkqmK4ciX5Uwzm8nEb/837FtVA8Lc2CicFxNr+8f7+kmJ76cBAGuS8ndxv9DEEsKcE609dO/7bQQJ0VVRLigf/FYASfQkPJ9a0UvQoMlbQIKdmhmO5IElbXw9i6yJfBf0h3xnAHwBtWAWv9hRl3cZ62pdY4u1Q9BhGaS9aXpBfu52oms6D0RSkawFsbjfDex2ApanYnS40aLMEGxu2o4hJUSxEJdEgFbqrIvKcilasSj1YF5IdnNISPsk8HK+5IZDvAVZgrVQNYT7eCH3j8FF1c9A5KfnvwgT8VRTmrnanQGnwsjw5CLjo9MbJN+hll7sB2/x/SBKU+vt9eGYj32kA5rxeriNvJjMTtbuz4uwHpG7GeWkBzjcP+XFfofemcLn+6weqB4D5z1/fiOCnXliITMY8x7Psrhvc7RJFO5ejitJwmooV6J+ruvmtVtEy0rTn5CKxhybcULmlVwf
 Hrr0Mvx2
 UCukq5eyaMJ3ScbXT0PnGITm8QnZeWvNTCJZRXgQvzxoWxhghRKDPxl1bisAgVG2yZ0wjYJ5V09I1HbW9VuTuPhTYAx5PxN5fKTTPVLNPWixXKFhVOc+p/Qvyi49WmswCYfV1Jx3wp2dI+fbsRnyFzWiGjQOU5Cn8yfMU4AF5Zzoh72QcHPPbcPjLMzRlVKLDYeaTFF9afb9YKrXhx9QymdXVZ3FM63frSHp+8wbyYvMxbaENpk3sAvIlo0yPtoWRfDPVTaoK/TL1Yul7RONJoKAn9gf6Jz5WqaSy9eZK4FFm5bWQVmqWLXDAR0LSiMADsSVyeYmZE2VoqOSbHzugkxpNeeU8KI7+g8hxCsxD4odtJfkIm49bWXiY78raM2kAWLDqBZBH9NY21+JCLMzshvQLv8adDGabnDB9ctoIvE7QFQM+zW1IMhuLmV67xDFmmCHPbrA/H88uPWC1H8FUclRkgrsxkEa6AkWP+azS5FysxzvMe0gMyahY9Q1J4EyLT3DkY0HQ9gDD5k9+Mw4199pdZRHHfrxu1drmh2Ezq7khTOid78+gTT4scGWZqW1rrOm7RRQ9ENyHCqCqnIBlJEYP25c888VCKk5+lZAKOGvDoEc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 01:32:23PM -0500, Liam R. Howlett (Google) wrote:
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed
> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

Hmm interesting approach.

I do find the whole lazyfree 'mark it once and hey maybe you get to reuse
it again maybe not who knows bye' thing a bit weird, so having some means
of undoing it isn't too crazy.

>
> Patch 4 keeps the per-vma lock for MADV_FREE and MADV_UNFREE on a
> userfaultfd range, unless UFFD_FEATURE_EVENT_REMOVE is in use.
>
> Patch 5 is an optimisation to skip the folio lock in MADV_FREE for
> exclusive folios.  The race with reclaim needs a close look.
>
> Without tests, this is 199 lines added across 9 files.  Volatile ranges
> is 550 lines across 23 files.

Nice :)

>
> Time in ns to give up and take back a buffer, with both in one kernel
> (v7.3-rc1) on a 4 CPU VM, median of 3 runs:
>
>                                  folios   volatile   MADV_UNFREE
>   64K                                16       1035        481
>   16M                              4096      18288      61266
>   16M on 64K pages                  256          *      17139
>   16M on 2M pages                     8          *        550
>   64K, 3 threads in mmap/munmap      16      11981       1001
>   same, userfaultfd registered       16      13211       1007
>
>   * - not supported, volatile ranges only reclaims order-0 folios

Also nice!

>
> Volatile ranges splits and merges the vma on each call and walks every
> pte to take the buffer back.  MADV_UNFREE does work on the folios so
> there is a per-folio cost, which is faster for small buffers, when the
> mmap lock is contended, and on large folios.  It does not operate as
> well on many small folios.
>
> Reclaim and the fault path were not benchmarked.  Tested on x86_64.
>
> madvise(2) still needs an entry.

Yup, the perennial follow-up... :)

>
> [1] https://lore.kernel.org/linux-mm/20261130083407.2669584-1-hiro@pisnp.net/
>
> Liam R. Howlett (Google) (5):
>   mm/madvise: add MADV_UNFREE to keep what is left after MADV_FREE
>   selftests/mm: add a test for MADV_UNFREE
>   docs/proc: say what MADV_UNFREE does to LazyFree in smaps
>   mm/madvise: keep the vma lock for MADV_FREE and MADV_UNFREE under
>     userfaultfd
>   mm/madvise: skip the folio lock for exclusive folios in MADV_FREE
>
>  Documentation/filesystems/proc.rst            |   4 +-
>  arch/alpha/include/uapi/asm/mman.h            |   1 +
>  arch/mips/include/uapi/asm/mman.h             |   1 +
>  arch/parisc/include/uapi/asm/mman.h           |   1 +
>  arch/xtensa/include/uapi/asm/mman.h           |   1 +
>  include/linux/userfaultfd_k.h                 |  18 ++
>  include/uapi/asm-generic/mman-common.h        |   1 +
>  mm/madvise.c                                  | 175 +++++++++-
>  tools/include/uapi/asm-generic/mman-common.h  |   1 +
>  tools/testing/selftests/mm/Makefile           |   2 +
>  .../testing/selftests/mm/ksft_madv_unfree.sh  |   4 +
>  tools/testing/selftests/mm/madv_unfree.c      | 303 ++++++++++++++++++
>  tools/testing/selftests/mm/run_vmtests.sh     |   5 +
>  13 files changed, 513 insertions(+), 4 deletions(-)
>  create mode 100755 tools/testing/selftests/mm/ksft_madv_unfree.sh
>  create mode 100644 tools/testing/selftests/mm/madv_unfree.c
>
>
> base-commit: e685fdf67323bade713c5f81015eda5094b3261b
> --
> 2.47.3
>

(Also I'd be inconsistent if I didn't ask for a new series to be sent as a
separate mail :P replying in-thread kinda breaks b4 and other tooling +
makes it easier to miss)

--
Cheers, Lorenzo

