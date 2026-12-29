Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AAC7606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIaNeK3X
Received: by kanga.kvack.org (Postfix)
	id 72B6F6B05B2; Tue, 29 Dec 2026 09:26:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 702B76B05B3; Tue, 29 Dec 2026 09:26:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F16B6B05B4; Tue, 29 Dec 2026 09:26:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2B6CF6B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:26:28 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B8855A0946
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:26:27 +0000 (UTC)
X-FDA: 85597246014.03.C6E9EE9
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	by imf21.hostedemail.com (Postfix) with ESMTP id E639B1C0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:26:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WIaNeK3X;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of mezigore@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mezigore@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798554386;
	b=tIMVeWB0CfCwAIxT0xByTAxtAc9lY7+QnJkHExFOjOhGLXNoIWvS1ncyCDe6eNPo4Wkpan
	AhoZXmi7cxQXRZH6k4xUPzaLMPNqlblqhJ+TQUaNQVvyIIRDbVTMjluLGQZ4+Uwbug/++j
	d6lscNuH5WIlg6zBiWJrh/zxHObPSro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798554386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=U4wOXTuDCLKgrlAB7RY+1vOU+8BxXAfACYRhSdRM2bE=;
	b=c+/uDbscdWBzURsbpOq/SRu6QdKv3Wa9v5d0gr4UMDruOQOX45ZwhPfCkcPDG9nCq38lxD
	rtv3Y4EPjdGWE6KB1x6vc4nYKZXNCJJI+j2q8x8E9vFTKBF//WF8HmztQknF7DJraXjhGY
	mk2ykkYV5b8VLnMhI6j6mX43/dwIzUI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=WIaNeK3X;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of mezigore@gmail.com designates 209.85.221.47 as permitted sender) smtp.mailfrom=mezigore@gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so981635f8f.2
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554384; x=1799159184; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4wOXTuDCLKgrlAB7RY+1vOU+8BxXAfACYRhSdRM2bE=;
        b=WIaNeK3XZDe/hPiCTAtyjYh/xAvlASD864BEW8KSSqsEPHxw8WMKJzNmmN9SodNil8
         xzKdPA6GuAvWP1aFUTPO4uYYVJK/rOn83fsgneYXorebaw9TO1lQfYSuQh7yoddDtraz
         /4sUgFI4AhLH9pERuxjzmZW7E5nnFMz/r+lhrFaFIPkNqe/ifyxrvJok/YBay3bn/aTQ
         PDVr9MGad2owoJyCVoGCN5qVXVUWwpuWHoYEuEb10MrEaH7El+f5g7GWZ/5jtQ9qitgJ
         960dvaYOCSAeAivWG/1cX9hPtKZBhZ0+23NlUghR7iFh3wztaHssw601s5ZYpn3Yix8M
         S6Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554384; x=1799159184;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4wOXTuDCLKgrlAB7RY+1vOU+8BxXAfACYRhSdRM2bE=;
        b=2jGghPk/ammwR47f/Aa2tr/PXrpMI14ISYkSAAF8qTqRXKzMVDtKZf5bPK4YK5i5Ru
         km3C7YzqXopYanOTg8T69xFYrBMW/3hr4ctqYqm4gOPLvugcptAQ11kLn33XHELLcWPP
         gVht8WZVLtHA9P2kgoQpCE+yR1L5rYJILr0EIBW3YOzD2VG2wNmc7qhfGARDl0L9NGup
         vDAAd4Mu3VVjYmtu3z1PV4FRrLHZ2NwNX9wukx0tAw68YDtIQKWtNicEvSPHaAWPirMG
         7/7vxrpgca0s0644VfnzXD6Ya2/FPQyxMds6CCBC/vy1zwW1MWSS/zylCzthtsRCpZ94
         ITIw==
X-Forwarded-Encrypted: i=1; AL+hErFmJt7LJL7NECbCKkP95+jriX27YwjKn30RsHgaADw70ChTkF3CeGewKEIeeQ7fMl8rduNfNtIZTg==@kvack.org
X-Gm-Message-State: AB4q+uHpmlRL75g435Aih8ZySVTpHK5Tj2Fb4C4TD+gQYkBGEwD1Cjv9
	IoEZCCHlNY6GapSW4ShZ12+XBAV6wr+qxMTX6BU5eGFJhvc+K+TH4JSb
X-Gm-Gg: AZFdTZcp0vFgkG7dlWskNuTZYRholXAwMGL+vhtzvbn3p/1o53SaQDCx4OeqvMD07vW
	r8ZDStawziIvoxMS4wVuV6VYnJggLvS+dSWgF+7Lw9bJue5iNGONJ7k6LTz5908YEju3Ci6cpVs
	0ymCRQm626PXtkR63udGZR+Ecw7WjaIOD675+TW/Cgl9j9xfseSlkJGGFVJ/xgVtW/g5Zfi6Xc8
	01Y34DN9//A+8LeSeFnYfTMQrihzo83yNfd2xfwGI1x6teQ05lq8AWtR+RcJHdYfRw6RPxC9P+P
	k/Mlw00eY1c3gQRr+DFfD33EbIGOXzpC2KrNrYWYAX51Aq1djUss394rQEluVtie+27oee9olC4
	W1XkfQZGrw3LiAi1vbSRglkHPiOr7+H52v3xYF/CUWzoJdPChdMXBJOjF0TTVT4rzJq6sxZxS/L
	qdYl4XFZ55k9PRWl214C4oMeWWdGB0o3GiY2bvsU0bZg/DHKcI5DoEyiXcnJ6IFQbNGhwBVhZXl
	Q7Lu+KKHKFUBrBsiPy8voS9KU5Ihwu8trSfNOoM4SIBS6KW60fcXGTAzCVUnIriOP68gLRWWsAB
	qQ5wmFtK85/8MHNNI0qw1NtJ2hnTpi3f4Ku/EfSQkX0+P4GAAXicuwxLBVkpWSBYYmIHv7/YoHb
	bu2t9OrUbxBx6U191VOV4UA8xUgXVNTYgzIe08QNmwu8n82+4AoopxQWqnDykCoaFwQmK
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id ffacd0b85a97d-4effe7bd1fbmr35636497f8f.40.1798554384214;
        Tue, 29 Dec 2026 06:26:24 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm34622194f8f.3.2026.12.29.06.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:26:23 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Stanislav Kinsburskii <skinsburskii@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	linux-mm@kvack.org,
	dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	regressions@lists.linux.dev
Subject: [REGRESSION] mm/hmm: faulting a never-touched shared shmem range is quadratic since hmm_range_fault_unlocked_timeout()
Date: Tue, 29 Dec 2026 14:26:05 +0000
Message-ID: <20261229142605.32508-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E639B1C0005
X-Stat-Signature: ywze1muw46mzy4g46ycdu758yssp44s9
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798554385-815045
X-HE-Meta: U2FsdGVkX19Wf8l0jZMv+RdYMDABIgWkp3vnQ5CYTRI1k06BSMXL3siDeJXQrOVqXc13P9aZ+QcaJ5TVhrJnB0bs1OTXjYHWqp1Dtt8MNqvUMZBgPosJBNOlC19fl6FOu2zLfKV4G5Y98EzJ0ipT36fQWJYzK9FqwrHtgR4aUsLTFq6zP0Dto8/soP5yeO8CacY0CdwxyqhcDfjlOvFN4f0A2BURyELbggVcLxCXCawso4I8SX3Gp9Lup0t0jzn1iWo3nHLNp8Gtg/VU2+usuOOKfIRK7h8/YwAO6ZS17+6PIUl5SzItgIXGCLI4vv2AUrbgJQOF8E36pwxoUMXkLOSpnT9d+A8rZspfvo+BmfVrMkO3awTM5rkwkaZ/lzNuleaT50MyAF2/X7QRefS9HD7yzVu2XTZTi5caLB/3juDCnjLTzHRYOJBnMY8/0e0wdB1W/89D0Hr8EGMJMPArtyWiQ8/LXyFuwIvgU0WLuuJyrFPWaYwcfb/S70S9kIxJZ08rjQ/sTOMc7KFSAgsxMV5k4DTk3uei1cDhg4Mi+USt/L0cyhz+Y5VOBVmQr6uZlaDG63m0qglo8uU7T3BgZv6Pa8dzw8Xwm00E2ehEeBz0/uH1KEuO51iDyvGWnsjysJKqHyjsRV1AS3AoctUk5jn41Z3qPZ/8GRyAHCmGFNpjdCS3U50/jG+8Hg3n1odwpAJv5AR+r8BHolUx7vq6qGcv3jjUFEC+SmMLZI1x1KuROusCu2kKI7JzKhTv2FEJOvxvVpNkbSY6pPinbJpyaVXqqkr7axMW0Ix1D9aBT0wkDLOHmRx2Q1osCqxEfwyGKoWFCwAZxEvfIoLGNsfHggkKUiHmwYPq2a1BVPQ2F1ly0W5f/4MUPqZw0tnBE0YnsZ3TQLWyezIbEa3SGu/ZPvKx8JGD4gfbwqXAc+UVJUl/bavFcZ7EG1gKgv07Zn/dcQV9n70OwXP9YV9ILFf
 CsGeyDGv
 UJQXmPwdVkewT5ekmM6BtZ1FCtq3Ua84yMattWlceMJSyasfmL6S3ElZTz1YN0ixEt5MB1IMuS5o0V7RfzqpkuNmO/8E3T1NIAMj+P/ReVlTVQexFAw477med3dRRfCW/7bVX3Os0Val9TV89IJCWIPQZx0LJ7vOM4X2jpSeTkOPx/a26aTrBC2CO/J+FHitXQhfbJSynQbOXPZh6Vv1ah/7bpecMbaLsbe/O6MEdQNIVGMNpGr0Tkx+jLqivWSRFinc0u8ZKrKzy8ounCZ7Wz8XF5Fdnl7gFPJPKWP6q1b3llvrj9xFHZ16yVGtOx/sDBSNw5Q9Y17HPrOtNFbjUWASiJm+0b9EDejdPJIRfxM7Qn4d9bkhubFoJWAYBMs4PGgXoHjpJgTpSwP+lKzASVurj5YwFS38KGOhRxXiEgWbxD1WRg3dYK4G0FQ372E28anrAv7vL0fthfJQTj6/Rxv0kYIGoAUoDagp8przuqW3hiKBgPCiQ/JMTxiTzCPMOjn5FVceoJBvUONmIkXpx5XnKXy0yYimifsqq82oTJBbkYiKxn68pTtvsgYAlkNpNfR2gjnFrZON+q4+LNNpcLxNLtfhNW6l1ViOZvXztrB2tzAfuj/hHLJtmQDnSH5mSzXejlZexysZi7JVuwlIymVlYF3n8OKVz1KTEg7PFAl5h40adAAxTSJtf4PN/1DSC5BPXRfKuYAJSbUR4QJ6aI2wHtxbCXF8u5suUamgU8NZE4TN9vtyEm/yp+GyOMBvaZ3PQJHGTzNEe94olHMLajwQql7wScWrCAJUT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Since 7.3, binding never-faulted shmem (memfd, MAP_SHARED) pages as an xe
userptr takes time quadratic in the size. Mesa's ANV turns a Vulkan
host-pointer import (VK_EXT_external_memory_host) into such a bind; 172 MiB
take about 5 s on 7.3.9, while the same range takes 2 ms when it is
prefaulted first.

Hardware: Acer Predator Atlas 8, Intel Arc B390 (Panther Lake, 0xb082)
Kernel:   7.3.9 (Bazzite's 7.3.9-ogc2.1, the Open Gaming Collective kernel;
          its mm/hmm.c, mm/memory.c, mm/shmem.c, drm_gpusvm.c and
          xe_userptr.c are identical to stable v7.3.9)
Mesa:     26.3.3 and 27.0.0-devel (c3d4571); same numbers with both

vkAllocateMemory with VkImportMemoryHostPointerInfoEXT, timed alone:

  memfd, never faulted        16 MiB    58-165 ms
                              32 MiB   180-256 ms
                              64 MiB   702-890 ms
                             128 MiB  2771-2773 ms
                             172 MiB  4969-4979 ms
  memfd, MADV_POPULATE_WRITE 172 MiB    2.0-2.3 ms (madvise 33 ms)
    first                      1 GiB     13-18 ms (madvise 201 ms)
  memfd, written first       172 MiB    1.8-2.0 ms
  anonymous, never faulted    16 MiB    2.2 ms
                             172 MiB   23.5 ms (0.14 ms/MiB, linear)

128 -> 172 MiB is 1.34x the size and 1.79x the time. Another user measured
the same on the same GPU with Fedora's kernels: 172 MiB took 12.7 s on
7.3.3-200.fc44 and were linear (0.42 ms/MiB) on 7.2.15-200.fc44, also seen
on an Arc B580:
https://github.com/droogie/bbhost/issues/242
A third report has a perf profile (39 % hmm_vma_handle_pte, 28 %
vm_normal_page under xe_vma_userptr_pin_pages, Ubuntu 7.3.0-9):
https://github.com/Wooloomooloo2/bloodborne_pc_linux_intelArc/blob/main/docs/INTEL_ARC_PLAN.md

I have not bisected it and have no 7.2 kernel on this device. Reading
v7.3, the cause looks like the series that added
hmm_range_fault_unlocked_timeout()
(https://lore.kernel.org/20260723-hmm-v10-v11-8-c55b003a4b61@gmail.com):

  121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap
               lock-drop support")
  aa8543e66268 ("drm/gpusvm: use hmm_range_fault_unlocked_timeout() for
               range faults")

drm_gpusvm_get_pages(), which xe's userptr pin uses, now calls
hmm_range_fault_unlocked_timeout(). A write fault on a never-touched page
of a shared shmem mapping goes through do_shared_fault() and
fault_dirty_shared_page(), which drops mmap_lock for the dirty
accounting, so the fault returns with the lock dropped and
hmm_range_fault_locked() returns -EBUSY. The loop in
hmm_range_fault_unlocked_timeout() then takes the lock again and calls
hmm_range_fault_locked(), which starts with .last = range->start, so
every page already faulted is walked again: one walk of the whole range
per newly faulted 4 KiB page, about N^2/2 PTE visits. That fits the
numbers: about 5 ns per PTE visit at both 128 and 172 MiB. Anonymous
memory does not drop the lock (linear), and a prefaulted range needs no
faults (one walk). On 7.2 the range was faulted under the lock without
FAULT_FLAG_ALLOW_RETRY and the walk continued from where it stopped.

If that is right, every user of the helper is affected (drm_gpusvm, RDMA
ODP, nouveau), not only xe. Perhaps the walk could continue from where
it stopped when the notifier sequence is still valid after a fault that
only dropped the lock, and restart from range->start only after an
invalidation, as GUP does after VM_FAULT_COMPLETED.

Applications hit this hard: bbhost, which imports its memfd-backed game
memory this way (about 6.7 GB), never shows a first frame on 7.3; it now
prefaults with MADV_POPULATE_WRITE as a workaround.

The reproducer, a small Vulkan program, is below the signature
(gcc -O2 -o xe-userptr-probe xe-userptr-probe.c -lvulkan). I can test
a patch or a revert on this device.

#regzbot introduced: v7.2..v7.3

This report was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and ran the measurements on the device.

Thanks,
David

---8<--- xe-userptr-probe.c ---8<---
// xe-userptr-probe: times Vulkan host-pointer imports (VK_EXT_external_memory_host) of memfd and anonymous
// memory, never touched, written first, or populated with MADV_POPULATE_WRITE first. On xe such an import
// becomes a userptr bind, so the time shows how the kernel pins the pages.
// Build: gcc -O2 -o xe-userptr-probe xe-userptr-probe.c /usr/lib64/libvulkan.so.1
// Usage: xe-userptr-probe [max fresh MiB, default 172]
#define _GNU_SOURCE
#include <vulkan/vulkan.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/utsname.h>
#include <time.h>
#include <unistd.h>

#ifndef MADV_POPULATE_WRITE
#define MADV_POPULATE_WRITE 23
#endif

static double now_ms(void)
{
	struct timespec ts;
	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1e3 + ts.tv_nsec / 1e6;
}

#define CHECK(x) do { VkResult r_ = (x); if (r_ != VK_SUCCESS) { fprintf(stderr, "%s failed: %d\n", #x, r_); exit(1); } } while (0)

static VkDevice dev;
static VkPhysicalDevice phys;
static PFN_vkGetMemoryHostPointerPropertiesEXT get_host_props;

enum mode { MEMFD_FRESH, MEMFD_WRITTEN, MEMFD_POPULATE, ANON_FRESH };
static const char *mode_name[] = { "memfd, never faulted", "memfd, written first", "memfd, MADV_POPULATE_WRITE first",
				   "anonymous, never faulted" };

static void run(enum mode m, size_t mib)
{
	size_t size = mib << 20;
	int fd = -1;
	void *p;

	if (m == ANON_FRESH) {
		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
	} else {
		fd = memfd_create("xe-userptr-probe", 0);
		if (fd < 0 || ftruncate(fd, size) != 0) { perror("memfd"); exit(1); }
		p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	}
	if (p == MAP_FAILED) { perror("mmap"); exit(1); }

	double prep = 0;
	if (m == MEMFD_WRITTEN) {
		double t = now_ms();
		memset(p, 1, size);
		prep = now_ms() - t;
	} else if (m == MEMFD_POPULATE) {
		double t = now_ms();
		if (madvise(p, size, MADV_POPULATE_WRITE) != 0) { perror("madvise"); exit(1); }
		prep = now_ms() - t;
	}

	VkMemoryHostPointerPropertiesEXT hp = { .sType = VK_STRUCTURE_TYPE_MEMORY_HOST_POINTER_PROPERTIES_EXT };
	CHECK(get_host_props(dev, VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT, p, &hp));
	VkPhysicalDeviceMemoryProperties mp;
	vkGetPhysicalDeviceMemoryProperties(phys, &mp);
	uint32_t idx = UINT32_MAX;
	for (uint32_t i = 0; i < mp.memoryTypeCount; i++)
		if (hp.memoryTypeBits & (1u << i)) { idx = i; break; }
	if (idx == UINT32_MAX) { fprintf(stderr, "no memory type for the host pointer\n"); exit(1); }

	VkImportMemoryHostPointerInfoEXT imp = {
		.sType = VK_STRUCTURE_TYPE_IMPORT_MEMORY_HOST_POINTER_INFO_EXT,
		.handleType = VK_EXTERNAL_MEMORY_HANDLE_TYPE_HOST_ALLOCATION_BIT_EXT,
		.pHostPointer = p,
	};
	VkMemoryAllocateInfo mai = {
		.sType = VK_STRUCTURE_TYPE_MEMORY_ALLOCATE_INFO, .pNext = &imp,
		.allocationSize = size, .memoryTypeIndex = idx,
	};
	VkDeviceMemory mem;
	double t = now_ms();
	CHECK(vkAllocateMemory(dev, &mai, NULL, &mem));
	double import = now_ms() - t;
	vkFreeMemory(dev, mem, NULL);
	munmap(p, size);
	if (fd >= 0)
		close(fd);

	if (prep > 0)
		printf("%5zu MiB  %-34s import %9.1f ms   (prepare %.1f ms)  %6.3f ms/MiB\n", mib, mode_name[m], import, prep, import / mib);
	else
		printf("%5zu MiB  %-34s import %9.1f ms   %31s%6.3f ms/MiB\n", mib, mode_name[m], import, "", import / mib);
	fflush(stdout);
}

int main(int argc, char **argv)
{
	size_t max_fresh = argc > 1 ? strtoul(argv[1], NULL, 10) : 172;
	struct utsname u;
	uname(&u);

	VkApplicationInfo app = { .sType = VK_STRUCTURE_TYPE_APPLICATION_INFO, .apiVersion = VK_API_VERSION_1_3 };
	VkInstanceCreateInfo ici = { .sType = VK_STRUCTURE_TYPE_INSTANCE_CREATE_INFO, .pApplicationInfo = &app };
	VkInstance inst;
	CHECK(vkCreateInstance(&ici, NULL, &inst));
	uint32_t n = 8;
	VkPhysicalDevice devs[8];
	CHECK(vkEnumeratePhysicalDevices(inst, &n, devs));
	phys = VK_NULL_HANDLE;
	for (uint32_t i = 0; i < n; i++) {
		VkPhysicalDeviceProperties pr;
		vkGetPhysicalDeviceProperties(devs[i], &pr);
		if (pr.vendorID == 0x8086) { phys = devs[i]; break; }
	}
	if (!phys) { fprintf(stderr, "no Intel Vulkan device\n"); return 1; }

	VkPhysicalDeviceDriverProperties drv = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_DRIVER_PROPERTIES };
	VkPhysicalDeviceProperties2 pr2 = { .sType = VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_PROPERTIES_2, .pNext = &drv };
	vkGetPhysicalDeviceProperties2(phys, &pr2);
	printf("kernel %s, %s, %s %s\n", u.release, pr2.properties.deviceName, drv.driverName, drv.driverInfo);

	float prio = 1.0f;
	VkDeviceQueueCreateInfo qci = { .sType = VK_STRUCTURE_TYPE_DEVICE_QUEUE_CREATE_INFO, .queueFamilyIndex = 0,
					.queueCount = 1, .pQueuePriorities = &prio };
	const char *ext[] = { VK_EXT_EXTERNAL_MEMORY_HOST_EXTENSION_NAME };
	VkDeviceCreateInfo dci = { .sType = VK_STRUCTURE_TYPE_DEVICE_CREATE_INFO, .queueCreateInfoCount = 1,
				   .pQueueCreateInfos = &qci, .enabledExtensionCount = 1, .ppEnabledExtensionNames = ext };
	CHECK(vkCreateDevice(phys, &dci, NULL, &dev));
	get_host_props = (PFN_vkGetMemoryHostPointerPropertiesEXT)vkGetDeviceProcAddr(dev, "vkGetMemoryHostPointerPropertiesEXT");

	static const size_t fresh[] = { 16, 32, 64, 128, 172 };
	for (size_t i = 0; i < sizeof(fresh) / sizeof(fresh[0]); i++)
		if (fresh[i] <= max_fresh)
			run(MEMFD_FRESH, fresh[i]);
	run(MEMFD_WRITTEN, 172);
	run(MEMFD_POPULATE, 172);
	run(MEMFD_POPULATE, 1024);
	run(ANON_FRESH, 16);
	run(ANON_FRESH, 172);

	vkDestroyDevice(dev, NULL);
	vkDestroyInstance(inst, NULL);
	return 0;
}

