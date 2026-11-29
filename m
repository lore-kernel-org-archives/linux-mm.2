Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D48AD606A331
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DH/eu2mG
Received: by kanga.kvack.org (Postfix)
	id DF1A56B05B0; Sun, 29 Nov 2026 15:22:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7B2B6B05B1; Sun, 29 Nov 2026 15:22:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C42286B05B2; Sun, 29 Nov 2026 15:22:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 947456B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:22:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 05CDAA0904
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:10 +0000 (UTC)
X-FDA: 85489278420.07.C77AFFE
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by imf03.hostedemail.com (Postfix) with ESMTP id 4E6C52000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:22:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="DH/eu2mG";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3bokMawYKCBMBDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3bokMawYKCBMBDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795983728;
	b=JYKKhOskJW4iTOXgLjkx7SbKXCxNa/VwsjJggnuem4OIr4iTMJ0fCKzJauiUhmqoJqEYHI
	alxqKObrZ3vOC/0UGzOLdaRSiSC86Uz9YtkfAtNebprOQ97aU0RxbhoiIUOhJDD5XcMGIT
	RA9j/veQ1kv4vM5J+z7n7rQzhbBBye8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795983728;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
	b=aeUaAEONX9g++NCsHpbp20eI3rhlmA5HPUMKs+woi1RM+bskc+LTaPnEjP2aF8btZH82QR
	89fvdDV4GSzakpP3e+Du4sjP2+YPcvG/3zvGW8P8SdAzSLKeznCyjhBmUZaKdLhq9ckHhv
	mGJjnks6RwTbkPPqdejpC21MUkM5fS0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="DH/eu2mG";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3bokMawYKCBMBDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com designates 74.125.82.70 as permitted sender) smtp.mailfrom=3bokMawYKCBMBDAx6uz77z4x.v75416DG-553Etv3.7Az@flex--surenb.bounces.google.com
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b3b45597c7so2543584c88.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795983727; x=1796588527; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
        b=DH/eu2mGdEwmmlh9cMdsDEpOxh/GAhutoppDlDCSHWA1UAATL1EURASVUXeON4CPNQ
         fssiwMI+pRQQNf77EFbzPiy/g6OpvT6yasCFO8cO0U/L+dC8h3roNP3YNV4oQWxnBesE
         rKZ+Vv2/eCaeNjFr6pD8+L3/etD3DwUzpdenmXw1xlKZDnKfKT65HajJlSiZNYjC1gxK
         /Ppqm7N85rJi6AYtF6SQXCwRAmhtYAIsP1iKoHhIQoFiYn88nWN+n6c3IHX3dbwvaiv7
         Li4aSM9bifNj2Vx+9Tf2VQ5xECwsaiJR6yHF9vjDueO0LUj0HtAVCsokqudaj3h1+zGU
         xESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795983727; x=1796588527;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msyIQ0zByGrOualZNhJ148I8FSacYFmBKjOmZVvRDzM=;
        b=Pr2L0DrcAl59nl+sMJTKO+TNuYHU/rxohOGoAkkroeeQRJRtLg9SD50eqNXc9af20/
         rst9IB9kTND70NnWsjYaFaXpqqQsOihuAwbtD7jTrRqpyC7/7cuCsb3Ae54AZoGCtssb
         uYlbZoV2dD+JfnPOJeLH88chk9ZZzAFbliu7vU5fw3vExVZt3GnGv/9rSC+t6osv4cB6
         DgzaWfW2zblvQuQlvqt4qYV1e0R44amZ8LXpxpJjKtzLZ5uUFoRMQXwUpNiQhE9NVD6R
         iz6BVriventrCXcMnVNwQMl1v28q5xxCmDoN0yjvtNA/MO495HmfrYNP5P71Mzj3UJK/
         qoAw==
X-Forwarded-Encrypted: i=1; AL+hErHYEOxAoQ7OaWN1RLH/nVjymKlpjmbPWaj6sX+KVNsvtBSgCTA5a5HUm821Mn5SAJClJitXfA0bhg==@kvack.org
X-Gm-Message-State: APuU4Z/GLoxCzd/SrfoZKSJZaTk0l/q8a33Y5FJKzH3IzSA2ByIb2Yg3
	2Yx3dTryVBFUtTgV3w3EFxRxZlhL8mmtUETGNLEfrevNwtZDhHrYnqt9258IsNrw2pyajpLPf3V
	xwFtTAA==
X-Received: from dldz13-n2.prod.google.com ([2002:a05:701b:418d:20b0:15d:6b8d:2adc])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b044:10b0:181:73fc:e53
 with SMTP id a92af1059eb24-1b5568e7699mr34510073c88.29.1795983726433; Sun, 29
 Nov 2026 12:22:06 -0800 (PST)
Date: Sun, 29 Nov 2026 12:22:01 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129202203.1183277-1-surenb@google.com>
Subject: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from VM_FAULT_RETRY
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, willy@infradead.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com, 
	baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, 
	dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, 
	usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev, 
	osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org, 
	peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, 
	kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-doc@vger.kernel.org, Suren Baghdasaryan <surenb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: aspcd44dzgcpiy5etfyyejt9q1g8hoc5
X-Rspamd-Queue-Id: 4E6C52000B
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795983728-376724
X-HE-Meta: U2FsdGVkX1/SRyA6ph1z93TPjueHaCVIb3ZSXBn+7deL+3k3EJR1McNhcQ7gfsVwpxBTjldkp1NSHgQeiCQvD707zfYf3uu/PN0kLguocWcdt2JpyuFJYfNm76qWWnW7QU42KTqKauthz7Ce23FioJPkW8lWTVo9KEDH9zoEmy2wMnByTbtdJNtqthwnZFIpe5mlE9Ccd7UftltQidxnRqSgs8yt/Nxvk52A1H5h24QvbaOPI3fBNaeq3bLf0EmbjoIIkoKTQ4Jp/j7tKlL60NVZxsVrNiqSX88fvymVo4g9FqP1xD4nLVz2uezjwdbMotNj+g7ZXmB1twv6pvHFbG9A82IMMV5fWbOSmSCXi6/EbdNuh1qpVzTndyGwBF503SHzwQi6vNSYCP9Fx8qJCh5FpSfHz7CmeUW2RFZbzOR3m24uNwHMPM4hK4IBUyQYfsPBhJ3yUlqDAXWLJInZ4QdWFWRVi0CRnRBbx3i3V96UVm3nIuYJJ4S4g6bBd3dOyQSZq3Q7NgWVkzR2GbYyOjt8dOX2aDZWpCUFBVvhSNLgUXgpJAgjKcTRw3K3q/IFsXx2SqGF2TCaNtlwKp6hCmeyOmZ241rIbTekohJItuOnzZln2tArcFh3U/mqZLBH+P/yWW94RDck+hZiAK3izGhZQiZC0qFyurmJINYD2n2V8/oNMh+rdNOgZtcKO+8rD/Bw+p2/wediFo6wgTVHhf1vcNdccgM9NfhOUOLNmDyS8HGWL7M045iHAesdIrtEM4xXNTQUg5BcJsqqhcGUX85SrJSJoL8nsX/hoppMUSZaNMgCasI4JEqMFG1jqHzX8RGOU7osoNgTF/tZIYh+uoDsToXDVFmg55cviIFaA1PSSiyqSRlDvIVY2FJW202HnY6S6jol9A8w+4YycTV2htISKINLSV8qo/bFQ2DdLAcaynxUEfWi+o6gB2/XUvZeaZiBH54b4tDhINUTSJE
 bHUduwMW
 j835ZJqyMcUfUhn9lkI6GkA5sEBeckev4l1oHkVSsbqvRFJg+tyhgQovanBwXzvUhcIerb3Tkupxq5JhhuW80BewFyPcifwDV5wkc7QA2kL+iWA1gwPq9ZkkekrnheZmFw93r6tKRVlXZXyc7xIAOTxs8l9vLc0dMdzRUnuhidOEv7goNMHEBsIzI3Yop/HH/BLDB1Eeb5XrGw10sdt7lH/H0UWBiJKkW/tbo5Mp/6YZHIODwzyOlTZ8+IZUgh9eoSDr3NVZx1i/qC/L0EZegowTFjJ2Ry7Md0bY885JCqwE/jnem6F222CH5+mFdiQNHuLFMUk7Mm+Cxzw3bp4zKnbkxEqZWhVAfl3OAvyMdFt5n6mcMyQl433pDbVBbb2NiqRSzMYCSdzHqhzO1BvQhGBK4rpJlkTMWw1LAisqVnzlE8hLtd0tZ+vFJl69dvr4zCRfMahMKwcBq1TtO69EKMsmsLJUMe1qzoH/kPrlx/ST1Ga4QHv05KRCS1yDzhCdO0IHxcNg1Xx1p3/7NRdqwoDtynrKU+pAf7svukaFhGZjqb3wNenimE6fBEedGgKfsavHojVvSvj/3oZDiY9QpmW4mcdCWgOVE8C9DMHnaGgGr+Hi1VkvirYfRtbBCTkDsmOqf3OXAubb9iwmdyKDQkYiF3g5MwRQPqn0KDF0IofwtvZpbXzs5H/9KeDghatLBWm8mRiYFirFTgXnJKkZT5EdOLGOCYOowbHCrkZVmkAiePezYG9p4txDShX7N2JCTu5MEaLa2OWQ8zu+rpK8RSbVqLvZA0zMMmc92H+Ratx3woiORmtzXbAIUMvDSvwWSgyOgcIXOW7GIQKuDXzdw4uHKfMxFJUw/ZZ4pVl2kdZnLljKolESTg2q+d5j0n5VuT0Np/XZe7gbRGW8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_FAULT_RETRY is returned from the page fault path for two different
reasons.  Usually it means that the fault handler had to drop its lock,
typically to wait for something, and the fault has to be handled again.
With per-VMA locks it is also returned when the fault can not be handled
under the per-VMA lock at all and has to be handled under mmap_lock. The
architecture fault handlers can not tell these two cases apart, so every
VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
retry under mmap_lock.

This series separates the two cases:

Patch 1 introduces should_retry_mm_fault() and uses it in the per-VMA lock
path of the architecture fault handlers, in fault_signal_pending() and in
mm_account_fault() instead of testing VM_FAULT_RETRY directly.

Patch 2 introduces VM_FAULT_RETRY_LOCK_MM and returns it from the places
that fall back from the per-VMA lock to mmap_lock: vmf_can_call_fault(),
__vmf_anon_prepare() and the device private paths in do_swap_page() and
do_huge_pmd_device_private(). VM_FAULT_RETRY keeps being returned in all
the other cases.

should_retry_mm_fault() accepts both codes and the architecture fault
handlers keep retrying under mmap_lock in both cases, so no functional
change is intended.  The series only makes the reason for the retry
visible to the callers of handle_mm_fault().

Only the checks in the per-VMA lock path are converted.  The checks done
after handling a fault under mmap_lock still test VM_FAULT_RETRY, since
VM_FAULT_RETRY_LOCK_MM is never returned there.

Drivers and filesystems that return VM_FAULT_RETRY are left unchanged.
panthor_gem_any_fault() might return it after dropping the per-VMA lock
and waiting, which is treated as a generic retry.

The series is based on mm-unstable.

Suren Baghdasaryan (2):
  mm: introduce should_retry_mm_fault() helper
  mm: split VM_FAULT_RETRY_LOCK_MM out of VM_FAULT_RETRY

 Documentation/filesystems/porting.rst |  4 ++--
 arch/arm/mm/fault.c                   |  4 ++--
 arch/arm64/mm/fault.c                 |  4 ++--
 arch/loongarch/mm/fault.c             |  4 ++--
 arch/powerpc/mm/fault.c               |  4 ++--
 arch/riscv/mm/fault.c                 |  4 ++--
 arch/s390/mm/fault.c                  |  4 ++--
 arch/x86/mm/fault.c                   |  4 ++--
 include/linux/mm_types.h              | 23 ++++++++++++++++++++++-
 include/linux/sched/signal.h          |  2 +-
 mm/huge_memory.c                      |  2 +-
 mm/hugetlb.c                          |  9 +++++----
 mm/internal.h                         |  2 +-
 mm/memory.c                           | 20 +++++++++++---------
 14 files changed, 57 insertions(+), 33 deletions(-)


base-commit: 890dc639d8a33e674caa7ea9993dbd2416660447
-- 
2.56.1.839.g22a8290db9-goog


