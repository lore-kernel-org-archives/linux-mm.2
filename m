Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEE0E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQmfpwL4
Received: by kanga.kvack.org (Postfix)
	id 0AD426B05B3; Tue, 29 Dec 2026 13:01:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 085E26B05B4; Tue, 29 Dec 2026 13:01:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDCB56B05B5; Tue, 29 Dec 2026 13:01:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C284C6B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:01:57 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BD5BA80A0B
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:56 +0000 (UTC)
X-FDA: 85597789032.23.2108557
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id D1655100010
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:54 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cQmfpwL4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567315;
	b=HGFkTvtbAURCICqaFubdSH6jGZDAofMVzPydTSbfqTF1N38P1ZkE0YELZiTjn8XWhjhaeO
	cN51g13U8cvjEBwH3cUNreKponlrMrZkOzB4Bc8Za/Vr6r5Mvv5gSIwkKCw+eFzzwRHMC8
	oYG5v9vW3nWM6B240DFMbC9bzg1P5eQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567315;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
	b=F/BVGxTxV0+Fhx+zKhImqJR64i8e0OBD7xeSUSM6fUh35y7uLHLjWCsB57XMzfEsxjqcf3
	wRzqGhk/+JdRwXLamEBtfYrv4WtxPKRciiDpmqT3e/YmjszW7gQ2d0u4AY0wquwyBxPAy1
	txrOV1F/ak5biXoY8dMhaD+hY7Fo4kc=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cQmfpwL4;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f8418cf993so10035605ad.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567314; x=1799172114; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
        b=cQmfpwL4r82pIrOiF35WHs3RtAGBKaBfjArlvQqyBp6LVqRXlwmczwrycBIvBzIFX3
         mmiiYCsQTeifTvVDxMF7FIw1622Uji6Ufi1FivwS0e5MRLGA1h4cd8fBRHzAWEZH/4nT
         5NIMvrHaX9KpJeKWT2KW8CGGs9MDKeYVY8Qayu+g282ufYPF3dHYgH2o1zlrVC+D8q8T
         KIL99eTi8zavTewmbneuR3IHohysle9e3uA9WjW6PlK0O2zQCUOnBIiq5ZnBP+BAr6/8
         JNS028IhXvxSnFc34/qlolYInbXkcUlNfHB/gO5U2S16MUYCgvm0AKp2jeAwqpnTz+HD
         DscQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567314; x=1799172114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLP6Kasut2stZbQsdvZ7WKiOGAkV7Lna8kdsU0YdKso=;
        b=Mv9ljTeigITjtM5MmPzV/j5pRVsmA79rqeICTYgAHBFfHM9EWsIbcA17kj8OuOY8sx
         n6IaoM8BlROhribBGCQI1vtPPebiSzyBqlRlW6MyfzYb0yGHS+aoE5XUHZ8HuCaofyKt
         5bGL6LJK3Tak0IbOTTVJE+LhH7bTBqjBkDgFnZOWzUAX1ahkJWsByHrE+QXup1nsbCTO
         xmxX5xbFui+g7lr1ki2z+w1Sh7OpCo9G3KiTZUwi5nFK8lARd+ERC4EpNM8TE43O2aO1
         gRiTqR79yW0rPkhQ/2ZAt8AViuGo6zYxLBqhXvv1Re5JL2RPYx9v6P6LDI5XHHoTeNTA
         cn4g==
X-Forwarded-Encrypted: i=1; AL+hErEZsy9wgHyqP1wMzGsIwcdRVJ4OjyvLN+2FVRv2d17p4pItC7xIE//QsvUciKmwO2M47/7JEK2fWA==@kvack.org
X-Gm-Message-State: AB4q+uHHpt3+meWUjZYj0z0J19KQ4xphTHIanx/fBstWQTPKeNVh/dV3
	FXI8hG+K9PcPs4DqewaU28l4zZdBnI30T2IcDq2FCrWXIHlD/Rkjm6jY
X-Gm-Gg: AZFdTZc57awQZdL2R6zQr4ZocUTnJIUKGNc78UfWq4Tqzel5UfR8IJNqWkByaRclAeW
	PwRJDu+yc4M38XJ018zDNnuAGEUyE0SIbTMf6xZAv+C5jPGFG3pP+2/wBoQJmKFag/0hJVrpgH+
	DT050rvGPBGbrYyPB4BCAwHD5qqjqOKCgrPcLRR0CYqxp/ANgcLn9fMH5nrlQyf87nrAe2/Ci0Y
	NXh1GHt11cL/l1wvzhk4lb8M8B671oKWs3Y7bYVX8VpPPFUFWGR+Byxp+T6A+PhkCK8Ich6Tvig
	/vy6yuGTKT7NN037yc4u9B1PMlNYrwQJjswkmPAJIpQ+r342uRu7/rhSv0cAiT52WgM80BQb/Yy
	zikLKTaAcXgPjjKc5e4TIAO7sHuYhsENhsnT72NugJvSxYRMCy469cRSWXK0h+rEXriKNwsscoR
	k3uHERm4snc7beltPxtlC8twhA3kcKKAeJOBCcUkd270yGg3jN2f0QEZxcfHWCIBVkVcMribwVe
	KTJDYnb2gw2KVJ1OXEQrO91xUqUJuN9PjOS3DQuOARWcewwY8OIYcrbQqrydymPsyPigGO9jihN
	9wkR11gbnSbt8wc1kEucY43g6oiybSFXx+2a6m+5cNcRHKwuPAbsjR8=
X-Received: by 2002:a17:902:ecc4:b0:2f2:93e:716e with SMTP id d9443c01a7336-2f77210ddf5mr207692345ad.6.1798567313508;
        Tue, 29 Dec 2026 10:01:53 -0800 (PST)
Received: from skinsburskii ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm71134525ad.4.2026.12.29.10.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:53 -0800 (PST)
Date: Tue, 29 Dec 2026 10:01:50 -0800
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
To: David Melikidze <mezigore@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>, linux-mm@kvack.org,
	dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] mm/hmm: faulting a never-touched shared shmem range
 is quadratic since hmm_range_fault_unlocked_timeout()
Message-ID: <azP1jrblQ3pQgRuM@skinsburskii>
References: <20261229142605.32508-1-mezigore@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229142605.32508-1-mezigore@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: mi3ncudewa4pcw9rsn6hxor3yadmr6mu
X-Rspamd-Queue-Id: D1655100010
X-HE-Tag: 1798567314-336332
X-HE-Meta: U2FsdGVkX19pXUcnoBcHJuvl33EjvMN7nisiL2d2hly9lKDxq7BvTaqdeBzGYjS1g9o0AQf+2z+NwhG5RujlSW/jB0uBeZrOnFj0o9f8P9jLnc66es6Z3suOKtgbyjZxTTEFhCgdnYWCcd382IyjOu0I9qatQJNDlojODvg75VAFhHeyiOJ68DZGp51bk4LUiI/WLL6WW70O8cdZaWgJ2hiwtyR/3yOCrk6RzKGbCC6e3WMgsJ6P01tw0ITlhWglem4DlA+Y/d+fEKx/AmELNCnxh+JKPs95KomBRXX3ArEkkbmdjjozbYklK+RHLubzcJSRG+4wsiFuNcseg7KkSZQHXKnb1dkTsvfGCZOVwOKMm8F3C6n3zIbkNXfmJahiaWvp6cGB9du9+8rtHzdUYOItr9uXkr7s3dICLYys1zjoLiqfrYvsSLMjatd9z72KmSw7pbzn9vwxO2BNmp6OqIBdtD+tvTPaxbOWOjHOK5GUicDy1LUssZCfGq/J86nV+hw2T2nSwXFa22gCl5jbwUJ1zYUd65sTM9bA4BbVe5/5Yr//elnswuA1hyhAS25rmwePCfdRNzIhaAgg20u8uZOzoZX0MYh8cELaMvrZ8bi28+9eSq9I6SFkYIR18DuF5yu9bvQzNYXiOqrHRtm5zjmdng25SGhkcGRDPUnHnL746RN+PA0vKy5Hym4HQ1LJpl/ozc5X8ZIbbZxUZFpy/3gGiLhCWigvE5Zgwy6NIjgswHsNpl+XHKGI8sf7SYAmAiUwj4u2sqwuJEyu1RrJacws0lYEp1QEd52sURS7qyaYp5WLSH14NiDy5v/MihbTBx/O2gbrtKm/I4XnyznmpSyAOr7cwFO/AcTOHJp3LhgBOSDi5AHrcbbXnnAlVOv4h+WnwnBG23jr4L1+sCf96hXBN1kle4zk9QPWxJK/SDsjIPL/TtEPK8BwbBu73VeuwiDkBp7Nv3VURna5IzY
 PLZTsJjH
 rzo7lKmYtGuMhj6FxO1Wuc5FLW8obwkd+aojFNHw30vXAyWsv0YADVTudTnGwJz8YDF6KznZndylHKcoqIzaX64ecQ2ZgKU27HVOgXDxLOAPzfA7fCJsF9HFPyk2uYTGMroW+2gOjNuPB4NTIRiAh+Fr9r8lUrWhTfWDESNIdnPIGcjQTN/UE/F6LcCIGDRTkvc7docsPN3DCnRPRGWatYNwFNJ6/4Kl1LKl8czBjpmYPbTf+jBqDQ6JUpoyvS4nWdjCohfrw51T4GDE0IhHvayPRD7t2S5ApVeAyTM7VqHOu9WUJ8u7gQxED3mY2dXxOU9SAcCpVthtQMEmi2LIizKWQ5JhFsL0hOzFB0PWIetVTHWuqe8vUqirdw82MHEtgGzoNOBYorzcQ9Asho/mLhLGNCAJkDggw6HYqdNF6H6tUmW/OeoNcdj04CuJenLUIboZHwjxqUIXd0QkF2RKUJs8ICM0RgsNJuB39/H2PyaoFG/G5rMyTcoBAj+4KhqplnDwWb0meD/H6NK1YKbIHDCVEIrwMO5DBSsB64dq6ow3gQIk7Ba2EEBqtp+TVHXXrtCUq9sdnA+G9/vcLiK1h6G1oB57EVFt3Wk+fdE++hcxY6oiBNQJVHhvNzVF5pV9O3W6c8rMeyZsGJM7pG4WX6iN5MM68ehep6gykKtjSS55FmNyk0lmS/91HOqERdG6JKQ0AOnCYUzVw3Gi3FMY2AC0vULTExt22ZjRGODTgMDdU2N0p7zFohiILrt42l8tKLz/OdR7jqNoko8+2hnIYFXCOq6eod1WNHH1cxKai2dfF8riiW/icZRTwLespAHHpiBa3+u6j6BBbRI/Hf+ksZN3LdTcVtEMr8Zz8fsvjAySjAPppWuFuJzEoHyHXzbUWdFFU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 02:26:05PM +0000, David Melikidze wrote:
> Hi,
> 
> Since 7.3, binding never-faulted shmem (memfd, MAP_SHARED) pages as an xe
> userptr takes time quadratic in the size. Mesa's ANV turns a Vulkan
> host-pointer import (VK_EXT_external_memory_host) into such a bind; 172 MiB
> take about 5 s on 7.3.9, while the same range takes 2 ms when it is
> prefaulted first.
> 

Thanks for the report and for the investigation.
The fix is out. Let me know if it doesn't help.

Stanislav

> Hardware: Acer Predator Atlas 8, Intel Arc B390 (Panther Lake, 0xb082)
> Kernel:   7.3.9 (Bazzite's 7.3.9-ogc2.1, the Open Gaming Collective kernel;
>           its mm/hmm.c, mm/memory.c, mm/shmem.c, drm_gpusvm.c and
>           xe_userptr.c are identical to stable v7.3.9)
> Mesa:     26.3.3 and 27.0.0-devel (c3d4571); same numbers with both
> 
> vkAllocateMemory with VkImportMemoryHostPointerInfoEXT, timed alone:
> 
>   memfd, never faulted        16 MiB    58-165 ms
>                               32 MiB   180-256 ms
>                               64 MiB   702-890 ms
>                              128 MiB  2771-2773 ms
>                              172 MiB  4969-4979 ms
>   memfd, MADV_POPULATE_WRITE 172 MiB    2.0-2.3 ms (madvise 33 ms)
>     first                      1 GiB     13-18 ms (madvise 201 ms)
>   memfd, written first       172 MiB    1.8-2.0 ms
>   anonymous, never faulted    16 MiB    2.2 ms
>                              172 MiB   23.5 ms (0.14 ms/MiB, linear)
> 
> 128 -> 172 MiB is 1.34x the size and 1.79x the time. Another user measured
> the same on the same GPU with Fedora's kernels: 172 MiB took 12.7 s on
> 7.3.3-200.fc44 and were linear (0.42 ms/MiB) on 7.2.15-200.fc44, also seen
> on an Arc B580:
> https://github.com/droogie/bbhost/issues/242
> A third report has a perf profile (39 % hmm_vma_handle_pte, 28 %
> vm_normal_page under xe_vma_userptr_pin_pages, Ubuntu 7.3.0-9):
> https://github.com/Wooloomooloo2/bloodborne_pc_linux_intelArc/blob/main/docs/INTEL_ARC_PLAN.md
> 
> I have not bisected it and have no 7.2 kernel on this device. Reading
> v7.3, the cause looks like the series that added
> hmm_range_fault_unlocked_timeout()
> (https://lore.kernel.org/20260723-hmm-v10-v11-8-c55b003a4b61@gmail.com):
> 
>   121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap
>                lock-drop support")
>   aa8543e66268 ("drm/gpusvm: use hmm_range_fault_unlocked_timeout() for
>                range faults")
> 
> drm_gpusvm_get_pages(), which xe's userptr pin uses, now calls
> hmm_range_fault_unlocked_timeout(). A write fault on a never-touched page
> of a shared shmem mapping goes through do_shared_fault() and
> fault_dirty_shared_page(), which drops mmap_lock for the dirty
> accounting, so the fault returns with the lock dropped and
> hmm_range_fault_locked() returns -EBUSY. The loop in
> hmm_range_fault_unlocked_timeout() then takes the lock again and calls
> hmm_range_fault_locked(), which starts with .last = range->start, so
> every page already faulted is walked again: one walk of the whole range
> per newly faulted 4 KiB page, about N^2/2 PTE visits. That fits the
> numbers: about 5 ns per PTE visit at both 128 and 172 MiB. Anonymous
> memory does not drop the lock (linear), and a prefaulted range needs no
> faults (one walk). On 7.2 the range was faulted under the lock without
> FAULT_FLAG_ALLOW_RETRY and the walk continued from where it stopped.
> 
> If that is right, every user of the helper is affected (drm_gpusvm, RDMA
> ODP, nouveau), not only xe. Perhaps the walk could continue from where
> it stopped when the notifier sequence is still valid after a fault that
> only dropped the lock, and restart from range->start only after an
> invalidation, as GUP does after VM_FAULT_COMPLETED.
> 
> Applications hit this hard: bbhost, which imports its memfd-backed game
> memory this way (about 6.7 GB), never shows a first frame on 7.3; it now
> prefaults with MADV_POPULATE_WRITE as a workaround.
> 
> The reproducer, a small Vulkan program, is below the signature
> (gcc -O2 -o xe-userptr-probe xe-userptr-probe.c -lvulkan). I can test
> a patch or a revert on this device.
> 
> #regzbot introduced: v7.2..v7.3
> 
> This report was prepared with an LLM coding assistant (opencode with
> Claude Opus 5.5); I reviewed it and ran the measurements on the device.
> 
> Thanks,
> David
> 
> ---8<--- xe-userptr-probe.c ---8<---
> // xe-userptr-probe: times Vulkan host-pointer imports (VK_EXT_external_memory_host) of memfd and anonymous
> // memory, never touched, written first, or populated with MADV_POPULATE_WRITE first. On xe such an import
> // becomes a userptr bind, so the time shows how the kernel pins the pages.
> // Build: gcc -O2 -o xe-userptr-probe xe-userptr-probe.c /usr/lib64/libvulkan.so.1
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
> 
> #ifndef MADV_POPULATE_WRITE
> #define MADV_POPULATE_WRITE 23
> #endif
> 
> static double now_ms(void)
> {
> 	struct timespec ts;
> 	clock_gettime(CLOCK_MONOTONIC, &ts);
> 	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
> }
> 
> #define CHECK(x) do { VkResult r_ = (x); if (r_ != VK_SUCCESS) { fprintf(stderr, "%s failed: %d\n", #x, r_); exit(1); } } while (0)
> 
> static VkDevice dev;
> static VkPhysicalDevice phys;
> static PFN_vkGetMemoryHostPointerPropertiesEXT get_host_props;
> 
> enum mode { MEMFD_FRESH, MEMFD_WRITTEN, MEMFD_POPULATE, ANON_FRESH };
> static const char *mode_name[] = { "memfd, never faulted", "memfd, written first", "memfd, MADV_POPULATE_WRITE first",
> 				   "anonymous, never faulted" };
> 
> static void run(enum mode m, size_t mib)
> {
> 	size_t size = mib << 20;
> 	int fd = -1;
> 	void *p;
> 
> 	if (m == ANON_FRESH) {
> 		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> 	} else {
> 		fd = memfd_create("xe-userptr-probe", 0);
> 		if (fd < 0 || ftruncate(fd, size) != 0) { perror("memfd"); exit(1); }
> 		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
> 	}
> 	if (p == MAP_FAILED) { perror("mmap"); exit(1); }
> 
> 	double prep = 0;
> 	if (m == MEMFD_WRITTEN) {
> 		double t = now_ms();
> 		memset(p, 1, size);
> 		prep = now_ms() - t;
> 	} else if (m == MEMFD_POPULATE) {
> 		double t = now_ms();
> 		if (madvise(p, size, MADV_POPULATE_WRITE) != 0) { perror("madvise"); exit(1); }
> 		prep = now_ms() - t;
> 	}
> 
> 	VkMemoryHostPointerPropertiesEXT hp = { .sType = VK_STRUCTURE_TYPE_MEMORY_HOST_POINTER_PROPERTIES_EXT };
> 	CHECK(get_host_props(dev, VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT, p, &hp));
> 	VkPhysicalDeviceMemoryProperties mp;
> 	vkGetPhysicalDeviceMemoryProperties(phys, &mp);
> 	uint32_t idx = UINT32_MAX;
> 	for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
> 		if (hp.memoryTypeBits & (1u << i)) { idx = i; break; }
> 	if (idx == UINT32_MAX) { fprintf(stderr, "no memory type for the host pointer\n"); exit(1); }
> 
> 	VkImportMemoryHostPointerInfoEXT imp = {
> 		.sType = VK_STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT,
> 		.handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT,
> 		.pHostPointer = p,
> 	};
> 	VkMemoryAllocateInfo mai = {
> 		.sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .pNext = &imp,
> 		.allocationSize = size, .memoryTypeIndex = idx,
> 	};
> 	VkDeviceMemory mem;
> 	double t = now_ms();
> 	CHECK(vkAllocateMemory(dev, &mai, NULL, &mem));
> 	double import = now_ms() - t;
> 	vkFreeMemory(dev, mem, NULL);
> 	munmap(p, size);
> 	if (fd >= 0)
> 		close(fd);
> 
> 	if (prep > 0)
> 		printf("%5zu MiB  %-34s import %9.1f ms   (prepare %.1f ms)  %6.3f ms/MiB\n", mib, mode_name[m], import, prep, import / mib);
> 	else
> 		printf("%5zu MiB  %-34s import %9.1f ms   %31s%6.3f ms/MiB\n", mib, mode_name[m], import, "", import / mib);
> 	fflush(stdout);
> }
> 
> int main(int argc, char **argv)
> {
> 	size_t max_fresh = argc > 1 ? strtoul(argv[1], NULL, 10) : 172;
> 	struct utsname u;
> 	uname(&u);
> 
> 	VkApplicationInfo app = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO, .apiVersion = VK_API_VERSION_1_3 };
> 	VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &app };
> 	VkInstance inst;
> 	CHECK(vkCreateInstance(&ici, NULL, &inst));
> 	uint32_t n = 8;
> 	VkPhysicalDevice devs[8];
> 	CHECK(vkEnumeratePhysicalDevices(inst, &n, devs));
> 	phys = VK_NULL_HANDLE;
> 	for (uint32_t i = 0; i < n; i++) {
> 		VkPhysicalDeviceProperties pr;
> 		vkGetPhysicalDeviceProperties(devs[i], &pr);
> 		if (pr.vendorID == 0x8086) { phys = devs[i]; break; }
> 	}
> 	if (!phys) { fprintf(stderr, "no Intel Vulkan device\n"); return 1; }
> 
> 	VkPhysicalDeviceDriverProperties drv = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES };
> 	VkPhysicalDeviceProperties2 pr2 = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2, .pNext = &drv };
> 	vkGetPhysicalDeviceProperties2(phys, &pr2);
> 	printf("kernel %s, %s, %s %s\n", u.release, pr2.properties.deviceName, drv.driverName, drv.driverInfo);
> 
> 	float prio = 1.0f;
> 	VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex = 0,
> 					.queueCount = 1, .pQueuePriorities = &prio };
> 	const char *ext[] = { VK_EXT_EXTERNAL_MEMORY_HOST_EXTENSION_NAME };
> 	VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount = 1,
> 				   .pQueueCreateInfos = &qci, .enabledExtensionCount = 1, .ppEnabledExtensionNames = ext };
> 	CHECK(vkCreateDevice(phys, &dci, NULL, &dev));
> 	get_host_props = (PFN_vkGetMemoryHostPointerPropertiesEXT)vkGetDeviceProcAddr(dev, "vkGetMemoryHostPointerPropertiesEXT");
> 
> 	static const size_t fresh[] = { 16, 32, 64, 128, 172 };
> 	for (size_t i = 0; i < sizeof(fresh) / sizeof(fresh[0]); i++)
> 		if (fresh[i] <= max_fresh)
> 			run(MEMFD_FRESH, fresh[i]);
> 	run(MEMFD_WRITTEN, 172);
> 	run(MEMFD_POPULATE, 172);
> 	run(MEMFD_POPULATE, 1024);
> 	run(ANON_FRESH, 16);
> 	run(ANON_FRESH, 172);
> 
> 	vkDestroyDevice(dev, NULL);
> 	vkDestroyInstance(inst, NULL);
> 	return 0;
> }

