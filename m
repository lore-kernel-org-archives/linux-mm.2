Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D485606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJVp/260
Received: by kanga.kvack.org (Postfix)
	id F40AA6B05B2; Wed, 30 Dec 2026 03:01:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9416B05B3; Wed, 30 Dec 2026 03:01:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB0586B05B4; Wed, 30 Dec 2026 03:01:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A8E506B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:01:16 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 46A87A0AF0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:01:14 +0000 (UTC)
X-FDA: 85599904068.24.C0AE00B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	by imf24.hostedemail.com (Postfix) with ESMTP id 15CE318001D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:01:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="JJVp/260";
	spf=pass (imf24.hostedemail.com: domain of thomas.hellstrom@linux.intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=thomas.hellstrom@linux.intel.com;
	dmarc=pass (policy=none) header.from=intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617672;
	b=E9srSs6Zad1K0Iw4WfhtcZp0kT6kGNnSD2Nhoc5An6WEOEJBUoSdRjf08woblRn7D0NVnO
	gCRHvIAkLhkU1XRGiNRq5wjd+lv7nEXbB6Dddj0n++W5HIOXUhMHLEh7yVmjN3bJmTrtyq
	S2fCA+Th2fTuhn0FyL+swE1nHNzD7Og=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PsmN71JoYJr7lIfAamG2KDAI1CJ3n5Qa+g1KpDG0cEE=;
	b=8BVEvjUTpiWXq+6gNYpMHUshWScojic830dzibBNqpeSfjGjb7TCqmhKW6SrhFu6iHtBhh
	jLQnf/qMI8cbm2tCVR12Hgg+c3CN0y+fGLBR1NhLTf1wfZbrg/lYC5e6wf8tLmEnMyV/7X
	gOY6QTfP+kK3OU0M9wvZKhmniYhMAuk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b="JJVp/260";
	spf=pass (imf24.hostedemail.com: domain of thomas.hellstrom@linux.intel.com designates 192.198.163.11 as permitted sender) smtp.mailfrom=thomas.hellstrom@linux.intel.com;
	dmarc=pass (policy=none) header.from=intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798617671; x=1830153671;
  h=message-id:subject:from:to:cc:in-reply-to:references:
   content-transfer-encoding:mime-version:date;
  bh=PsmN71JoYJr7lIfAamG2KDAI1CJ3n5Qa+g1KpDG0cEE=;
  b=JJVp/260Za39DE3cPjhRP/4quI0lnLzT4gRFx8NKu4kTqfPiCWjA6j7I
   0x+6p2GqWn3eAzh5TXIq6FKl7libc6vBhCHZK3sz7sWgknv+/mJ6gQX75
   O6B2gBoeEA0TsRGZIRRQsS7YeHyGP1NoZ49QhjPdsdQz7WLw9W8oSXiZA
   whI3TsrBhYJZqtnxCCihjJugY1QPLqMl6hURfiDPcwz0oQpJWK73ZrzbH
   h6DYNp8FhHugO7XHDZwrgC+uhZorarSOC2E6UpSG7Cr7zN4+ZGjo7YU2Z
   YMK5ga7RWN7mS+l6vxRtSl0vNvJwQqRnEFbeEmDKpeGT4HYlQkSspfLih
   w==;
X-CSE-ConnectionGUID: xFRcxn2CR8WfYPYybsZuLw==
X-CSE-MsgGUID: Vq+z9mQuQ46DXZe51zobYg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7457436"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7457436"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 00:01:09 -0800
X-CSE-ConnectionGUID: jkqHOw/BRT+Q9xzA9CoUHA==
X-CSE-MsgGUID: SjI6YwoFTGe2FLScsXG/KQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="21152807"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.59]) ([10.245.244.59])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 00:01:08 -0800
Message-ID: <1550a009a9a27efbab5a58217a8b02d0e6ef6faa.camel@linux.intel.com>
Subject: Re: [REGRESSION] mm/hmm: faulting a never-touched shared shmem
 range is quadratic since hmm_range_fault_unlocked_timeout()
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: David Melikidze <mezigore@gmail.com>, Stanislav Kinsburskii
	 <skinsburskii@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky
	 <leon@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Brost <matthew.brost@intel.com>, Himal Prasad Ghimiray
	 <himal.prasad.ghimiray@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
	linux-mm@kvack.org, dri-devel@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, regressions@lists.linux.dev
In-Reply-To: <20261229142605.32508-1-mezigore@gmail.com>
References: <20261229142605.32508-1-mezigore@gmail.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:49:46 +0100
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Stat-Signature: 9ibj7bhg8ysxx5z8tabj1r55f7b7u5x5
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15CE318001D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798617670-267990
X-HE-Meta: U2FsdGVkX19CAxDXnJJXkJd57RRVQmdXEOCrBC+xy04EHUsn9ZpfHRRTSQS26A1hN05dr6E6PbTol3OVLVx7Q1D9NrHGobsHip75dJJ0g0gC9Ft0M0bbppZZHAgsZ0Eosa9UncgWvCgMMhN/rqHOgccCVBDjzeBQyKacoyn5PLZC6nMxp1a2jZk5Al6Bew58L/HfW1HfCkyTXQATFIv5elgYdiw8HXyOGyOiZUwYS+nNiBBVufuOMz2pDWcwBubqoORKx88tDqz/kkl8F7b0f8XGqDe8wTT3WnZCzw2zODadkqSZzW7Ju0WWWmno3YFnM20fVEW19+sUuQLjrwAzjJ6h986WYd2JaaROlv8hXFcknGd0Afga1DNteL3TOUeNXpqIVtRexGEF7ghi+oo58lqnEGpg113lZdEU6c5yq2RAAFSyOWCwKeLTL7+UejzvWK+w9sB+DIuZtaixLKNj+AJKr/A2LP0u9SA/8J4+2Wm+hEXoPTVb0dpGAh5Xsnw6DefQvDKv54GhWZLOHB3mnwOZNrve0sq0+UOGgEAnWeOAaLj7wCHTkwjzzwn3uQoSL1pRxBMtBMbOgwKMSifo+m4njRI7ewFB5coYMVUglqpNpuq6WIujtWevZm7wjRyq36nktDXuNjB4Y8B0cMFIo4Za90H9lcg/+Xv51b133pMjlStCmhjKXct0DbF/hznjztSSxq2kLarMW+GIEZoZ0W201zU5ltxihcfUv4zGqYq1Afl4ivshSY4Vc4RPpAPdtfd0fppYTyGpeZdwAx0FYwi/i8dLziBahvgAPcfMittL9Jx2qYAswzEAmEFUldKWLmSdcfTKQas9OXD1OwDXYiuAHExVDVD0f6flDS1Wj4Lt9o5EburzDKzCNv27+4n37LPpEikTX/wE7IaxPyEO398UbawjVC9s6vu6GvXRWtCE+u6m4y2DLEFKn3BUN3l+eX3qiHWx5eNAVmJvNgL
 aNw8LPp/
 b6Bw+jKa6Ha2mPhH+e11aS7G7zkYBB+y7/xsULPcq6OUekbL2VoIq+SotMYPj33u2w0FZ8Ne5Qm0dWhghNRSSUtzuqT09T3xUxICzKL0iR8rdHm+gPClyvsY6TzBb6ArLx5Hd6rQxX9MH0b3rq0Y99rdlERJRZuNnBtZ163vEQG4tsPdbhT/vR/2PUfHCzpFbLAlJYVyuynPH6tkiup5M6RusxNKoifI++uBYEXJeYgm49sezcN9dECgNt8gS7gTUiEvwUTLs/12E8cHq3XllHXk0FZXzxGxYHaUyWY4AnlRUUSw7tg6ZuyANqJOyWerDZKh+D038QrGMr/Wig0nKUlet9oE6ZgahapZze96Q/WUxlTxY17XAbZOm2kqTSlUqbFn/ueZ9lFeUEmsPgpNUxDAR9OT9+g7LlSlJw4Mr9+xMRVIQWukOxr3FwNI/z4dLnoP09kU70huYOlocBdU71K2pk2blV+4KrvnDDipRI5XGC0yXAxxTSbgpw5xijgWPVPVvgc6jHFkw8gKlx21rqOXa7ZvEhEfNAvys5dTlbVzWUytPSOHJvVXince8mUjX12jpjVzXBRC2DROvDLwkGqa3Pl58Na7Cui1J024EqRmdbgZv28j+9eY4KdEKytEMI84yB3kGkfpnwHiHtoQOoUVQkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

On Tue, 2026-12-29 at 14:26 +0000, David Melikidze wrote:
> Hi,
>=20
> Since 7.3, binding never-faulted shmem (memfd, MAP_SHARED) pages as
> an xe
> userptr takes time quadratic in the size. Mesa's ANV turns a Vulkan
> host-pointer import (VK_EXT_external_memory_host) into such a bind;
> 172 MiB
> take about 5 s on 7.3.9, while the same range takes 2 ms when it is
> prefaulted first.
>=20
> Hardware: Acer Predator Atlas 8, Intel Arc B390 (Panther Lake,
> 0xb082)
> Kernel:=C2=A0=C2=A0 7.3.9 (Bazzite's 7.3.9-ogc2.1, the Open Gaming Collec=
tive
> kernel;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 its mm/hmm.c, mm/m=
emory.c, mm/shmem.c, drm_gpusvm.c and
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xe_userptr.c are i=
dentical to stable v7.3.9)
> Mesa:=C2=A0=C2=A0=C2=A0=C2=A0 26.3.3 and 27.0.0-devel (c3d4571); same num=
bers with both
>=20
> vkAllocateMemory with VkImportMemoryHostPointerInfoEXT, timed alone:
>=20
> =C2=A0 memfd, never faulted=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 16 =
MiB=C2=A0=C2=A0=C2=A0 58-165 ms
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 MiB=C2=A0=C2=A0 180-256 ms
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 64 MiB=C2=A0=C2=A0 702-890 ms
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 128 MiB=C2=A0 2771-2773 ms
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 172 MiB=C2=A0 4969-4979 ms
> =C2=A0 memfd, MADV_POPULATE_WRITE 172 MiB=C2=A0=C2=A0=C2=A0 2.0-2.3 ms (m=
advise 33 ms)
> =C2=A0=C2=A0=C2=A0 first=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 1 GiB=C2=A0=C2=A0=C2=A0=C2=A0 13-18 ms (madvise 201 ms)
> =C2=A0 memfd, written first=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 172 MiB=
=C2=A0=C2=A0=C2=A0 1.8-2.0 ms
> =C2=A0 anonymous, never faulted=C2=A0=C2=A0=C2=A0 16 MiB=C2=A0=C2=A0=C2=
=A0 2.2 ms
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 172 MiB=C2=A0=C2=A0 23.5 ms (0.14 ms/MiB, linear)
>=20
> 128 -> 172 MiB is 1.34x the size and 1.79x the time. Another user
> measured
> the same on the same GPU with Fedora's kernels: 172 MiB took 12.7 s
> on
> 7.3.3-200.fc44 and were linear (0.42 ms/MiB) on 7.2.15-200.fc44, also
> seen
> on an Arc B580:
> https://github.com/droogie/bbhost/issues/242
> A third report has a perf profile (39 % hmm_vma_handle_pte, 28 %
> vm_normal_page under xe_vma_userptr_pin_pages, Ubuntu 7.3.0-9):
> https://github.com/Wooloomooloo2/bloodborne_pc_linux_intelArc/blob/main/d=
ocs/INTEL_ARC_PLAN.md
>=20
> I have not bisected it and have no 7.2 kernel on this device. Reading
> v7.3, the cause looks like the series that added
> hmm_range_fault_unlocked_timeout()
> (
> https://lore.kernel.org/20260723-hmm-v10-v11-8-c55b003a4b61@gmail.com)
> :
>=20
> =C2=A0 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for
> mmap
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 lock-drop support")
> =C2=A0 aa8543e66268 ("drm/gpusvm: use hmm_range_fault_unlocked_timeout()
> for
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 range faults")
>=20
> drm_gpusvm_get_pages(), which xe's userptr pin uses, now calls
> hmm_range_fault_unlocked_timeout(). A write fault on a never-touched
> page
> of a shared shmem mapping goes through do_shared_fault() and
> fault_dirty_shared_page(), which drops mmap_lock for the dirty
> accounting, so the fault returns with the lock dropped and
> hmm_range_fault_locked() returns -EBUSY. The loop in
> hmm_range_fault_unlocked_timeout() then takes the lock again and
> calls
> hmm_range_fault_locked(), which starts with .last =3D range->start, so
> every page already faulted is walked again: one walk of the whole
> range
> per newly faulted 4 KiB page, about N^2/2 PTE visits. That fits the
> numbers: about 5 ns per PTE visit at both 128 and 172 MiB. Anonymous
> memory does not drop the lock (linear), and a prefaulted range needs
> no
> faults (one walk). On 7.2 the range was faulted under the lock
> without
> FAULT_FLAG_ALLOW_RETRY and the walk continued from where it stopped.
>=20
> If that is right, every user of the helper is affected (drm_gpusvm,
> RDMA
> ODP, nouveau), not only xe. Perhaps the walk could continue from
> where
> it stopped when the notifier sequence is still valid after a fault
> that
> only dropped the lock, and restart from range->start only after an
> invalidation, as GUP does after VM_FAULT_COMPLETED.
>=20
> Applications hit this hard: bbhost, which imports its memfd-backed
> game
> memory this way (about 6.7 GB), never shows a first frame on 7.3; it
> now
> prefaults with MADV_POPULATE_WRITE as a workaround.
>=20
> The reproducer, a small Vulkan program, is below the signature
> (gcc -O2 -o xe-userptr-probe xe-userptr-probe.c -lvulkan). I can test
> a patch or a revert on this device.
>=20
> #regzbot introduced: v7.2..v7.3
>=20
> This report was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5); I reviewed it and ran the measurements on the
> device.

We've noted the quadratic behaviour as well but then only in terms of
NUMA faults where migration triggered an invalidation and where we
assumed the quadratic term was O(N_pmd=C2=B2) where N_pmd is the number of
PMDs populated, and prefixed with a small constant and hence barely
significant.

For this issue it sounds like the range to be faulted needs to be
adjusted after a lock drop. For the NUMA issue we've been considering
continuing the walk to fault in pages even after an invalidation, and
restart at the end of the walk. Tradeoffs need to be considered though.

Thanks,
Thomas



>=20
> Thanks,
> David
>=20
> ---8<--- xe-userptr-probe.c ---8<---
> // xe-userptr-probe: times Vulkan host-pointer imports
> (VK_EXT_external_memory_host) of memfd and anonymous
> // memory, never touched, written first, or populated with
> MADV_POPULATE_WRITE first. On xe such an import
> // becomes a userptr bind, so the time shows how the kernel pins the
> pages.
> // Build: gcc -O2 -o xe-userptr-probe xe-userptr-probe.c
> /usr/lib64/libvulkan.so.1
> // Usage: xe-userptr-probe [max fresh MiB, default 172]
> #define _GNU_SOURCE
> #include <vulkan/vulkan.h>
> #include <stdio.h>
> #include <stdlib.h>
> #include <string.h>
> #include <sys/mman.h>
> #include <sys/utsname.h>
> #include <time.h>
> #include <unistd.h>
>=20
> #ifndef MADV_POPULATE_WRITE
> #define MADV_POPULATE_WRITE 23
> #endif
>=20
> static double now_ms(void)
> {
> 	struct timespec ts;
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
> }
>=20
> #define CHECK(x) do { VkResult r_ =3D (x); if (r_ !=3D VK_SUCCESS) {
> fprintf(stderr, "%s failed: %d\n", #x, r_); exit(1); } } while (0)
>=20
> static VkDevice dev;
> static VkPhysicalDevice phys;
> static PFN_vkGetMemoryHostPointerPropertiesEXT get_host_props;
>=20
> enum mode { MEMFD_FRESH, MEMFD_WRITTEN, MEMFD_POPULATE, ANON_FRESH };
> static const char *mode_name[] =3D { "memfd, never faulted", "memfd,
> written first", "memfd, MADV_POPULATE_WRITE first",
> 				=C2=A0=C2=A0 "anonymous, never faulted" };
>=20
> static void run(enum mode m, size_t mib)
> {
> 	size_t size =3D mib << 20;
> 	int fd =3D -1;
> 	void *p;
>=20
> 	if (m =3D=3D ANON_FRESH) {
> 		p =3D mmap(NULL, size, PROT_READ | PROT_WRITE,
> MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> 	} else {
> 		fd =3D memfd_create("xe-userptr-probe", 0);
> 		if (fd < 0 || ftruncate(fd, size) !=3D 0) {
> perror("memfd"); exit(1); }
> 		p =3D mmap(NULL, size, PROT_READ | PROT_WRITE,
> MAP_SHARED, fd, 0);
> 	}
> 	if (p =3D=3D MAP_FAILED) { perror("mmap"); exit(1); }
>=20
> 	double prep =3D 0;
> 	if (m =3D=3D MEMFD_WRITTEN) {
> 		double t =3D now_ms();
> 		memset(p, 1, size);
> 		prep =3D now_ms() - t;
> 	} else if (m =3D=3D MEMFD_POPULATE) {
> 		double t =3D now_ms();
> 		if (madvise(p, size, MADV_POPULATE_WRITE) !=3D 0) {
> perror("madvise"); exit(1); }
> 		prep =3D now_ms() - t;
> 	}
>=20
> 	VkMemoryHostPointerPropertiesEXT hp =3D { .sType =3D
> VK_STRUCTURE_TYPE_MEMORY_HOST_POINTER_PROPERTIES_EXT };
> 	CHECK(get_host_props(dev,
> VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT, p, &hp));
> 	VkPhysicalDeviceMemoryProperties mp;
> 	vkGetPhysicalDeviceMemoryProperties(phys, &mp);
> 	uint32_t idx =3D UINT32_MAX;
> 	for (uint32_t i =3D 0; i < mp.memoryTypeCount; i++)
> 		if (hp.memoryTypeBits & (1u << i)) { idx =3D i; break;
> }
> 	if (idx =3D=3D UINT32_MAX) { fprintf(stderr, "no memory type for
> the host pointer\n"); exit(1); }
>=20
> 	VkImportMemoryHostPointerInfoEXT imp =3D {
> 		.sType =3D
> VK_STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT,
> 		.handleType =3D
> VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT,
> 		.pHostPointer =3D p,
> 	};
> 	VkMemoryAllocateInfo mai =3D {
> 		.sType =3D VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO,
> .pNext =3D &imp,
> 		.allocationSize =3D size, .memoryTypeIndex =3D idx,
> 	};
> 	VkDeviceMemory mem;
> 	double t =3D now_ms();
> 	CHECK(vkAllocateMemory(dev, &mai, NULL, &mem));
> 	double import =3D now_ms() - t;
> 	vkFreeMemory(dev, mem, NULL);
> 	munmap(p, size);
> 	if (fd >=3D 0)
> 		close(fd);
>=20
> 	if (prep > 0)
> 		printf("%5zu MiB=C2=A0 %-34s import %9.1f ms=C2=A0=C2=A0 (prepare
> %.1f ms)=C2=A0 %6.3f ms/MiB\n", mib, mode_name[m], import, prep, import /
> mib);
> 	else
> 		printf("%5zu MiB=C2=A0 %-34s import %9.1f ms=C2=A0=C2=A0 %31s%6.3f
> ms/MiB\n", mib, mode_name[m], import, "", import / mib);
> 	fflush(stdout);
> }
>=20
> int main(int argc, char **argv)
> {
> 	size_t max_fresh =3D argc > 1 ? strtoul(argv[1], NULL, 10) :
> 172;
> 	struct utsname u;
> 	uname(&u);
>=20
> 	VkApplicationInfo app =3D { .sType =3D
> VK_STRUCTURE_TYPE_APPLICATION_INFO, .apiVersion =3D VK_API_VERSION_1_3
> };
> 	VkInstanceCreateInfo ici =3D { .sType =3D
> VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo =3D &app };
> 	VkInstance inst;
> 	CHECK(vkCreateInstance(&ici, NULL, &inst));
> 	uint32_t n =3D 8;
> 	VkPhysicalDevice devs[8];
> 	CHECK(vkEnumeratePhysicalDevices(inst, &n, devs));
> 	phys =3D VK_NULL_HANDLE;
> 	for (uint32_t i =3D 0; i < n; i++) {
> 		VkPhysicalDeviceProperties pr;
> 		vkGetPhysicalDeviceProperties(devs[i], &pr);
> 		if (pr.vendorID =3D=3D 0x8086) { phys =3D devs[i]; break;
> }
> 	}
> 	if (!phys) { fprintf(stderr, "no Intel Vulkan device\n");
> return 1; }
>=20
> 	VkPhysicalDeviceDriverProperties drv =3D { .sType =3D
> VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES };
> 	VkPhysicalDeviceProperties2 pr2 =3D { .sType =3D
> VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2, .pNext =3D &drv };
> 	vkGetPhysicalDeviceProperties2(phys, &pr2);
> 	printf("kernel %s, %s, %s %s\n", u.release,
> pr2.properties.deviceName, drv.driverName, drv.driverInfo);
>=20
> 	float prio =3D 1.0f;
> 	VkDeviceQueueCreateInfo qci =3D { .sType =3D
> VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex =3D 0,
> 					.queueCount =3D 1,
> .pQueuePriorities =3D &prio };
> 	const char *ext[] =3D {
> VK_EXT_EXTERNAL_MEMORY_HOST_EXTENSION_NAME };
> 	VkDeviceCreateInfo dci =3D { .sType =3D
> VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount =3D 1,
> 				=C2=A0=C2=A0 .pQueueCreateInfos =3D &qci,
> .enabledExtensionCount =3D 1, .ppEnabledExtensionNames =3D ext };
> 	CHECK(vkCreateDevice(phys, &dci, NULL, &dev));
> 	get_host_props =3D
> (PFN_vkGetMemoryHostPointerPropertiesEXT)vkGetDeviceProcAddr(dev,
> "vkGetMemoryHostPointerPropertiesEXT");
>=20
> 	static const size_t fresh[] =3D { 16, 32, 64, 128, 172 };
> 	for (size_t i =3D 0; i < sizeof(fresh) / sizeof(fresh[0]);
> i++)
> 		if (fresh[i] <=3D max_fresh)
> 			run(MEMFD_FRESH, fresh[i]);
> 	run(MEMFD_WRITTEN, 172);
> 	run(MEMFD_POPULATE, 172);
> 	run(MEMFD_POPULATE, 1024);
> 	run(ANON_FRESH, 16);
> 	run(ANON_FRESH, 172);
>=20
> 	vkDestroyDevice(dev, NULL);
> 	vkDestroyInstance(inst, NULL);
> 	return 0;
> }

