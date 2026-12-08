Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF47F606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/paSBWD
Received: by kanga.kvack.org (Postfix)
	id D22D66B05B2; Tue,  8 Dec 2026 05:01:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD3D96B05B3; Tue,  8 Dec 2026 05:01:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C10786B05B4; Tue,  8 Dec 2026 05:01:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A307B6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:01:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3ECF5160AC9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:35 +0000 (UTC)
X-FDA: 85520373750.30.1D6A346
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8C24910000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:01:32 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B/paSBWD";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796724092;
	b=lykftrVSvQoPD2LgLGR7tuyZcaIA7Fz0JtOGc5bXqLWN1u6AQtwciQQI+3hC694O7qQyw5
	C2EUbRtvJLJu6juGdDgtKxVvn0N720oMDViuEPIUPQd62qlU8Vcira0pJDwfEi17uwfBBm
	gmGiUyMJFd9TmRhuDUe6kEASYgpcq6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796724092;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZCeez9FaE08u92DlL0utyg7oWygYh5aJefwmUG7wodo=;
	b=pbPeHxCgAF1i3jh8HdtQXh1hmuUcJLQEbJB/HhloexENqyIY8uamZvPBd6eA4vkPaG+BFs
	7+wa6AlZRAkkssHiKT6Rj6/mz9uP1g4z1+sQXXz9EBumSDAouDpkncVNZ4qZJb6VN0dfwj
	UTTzZdP4W5ESGumj3KK2Wla5W9TkHFc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B/paSBWD";
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A00AF60233;
	Tue,  8 Dec 2026 10:01:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36EE71F00A04;
	Tue,  8 Dec 2026 10:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796724091;
	bh=ZCeez9FaE08u92DlL0utyg7oWygYh5aJefwmUG7wodo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B/paSBWDOp9kyOuBZywPznZ4rjE0IW89fq5c6g9Abr607HUXs5CHWFrux1xT1UfCh
	 /+CfObtisfFrBZ0/2jIrjsZvKZsJN5iAY6AUfSwTHzHJoB153feZDCRf2KTIZNkvRr
	 Y40fdaZYWhAVXbOw48qxVRC7/gDO+6mte7qlKPagPrCqq87ArrTW5BIp8CqpvT9rLf
	 lRDP95cSt7B78IZybXXqgfFYSe4P829FNYsBIcVXNhRXA5VaALOKSG8/RAd6GD2tbx
	 qwHLq4Z4Q7M4fbBJPXfpL04HuOIRoXDbHxQYA7CxK3okpxdkfhjVrX7T1wAfB6epFm
	 hsHTLhxxtQYcQ==
Message-ID: <sashiko-outbox-256131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm: Generalize PERF_COUNT_SW_PAGE_FAULTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nam Cao" <namcao@linutronix.de>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, "David
 Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Justinien Bouron" <jbouron@amazon.com>, "Peter
 Xu" <peterx@redhat.com>
In-Reply-To: <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
References: <cover.1796634200.git.namcao@linutronix.de>
 <0d47a1d6d9954299803b3a2f2a60cd4cbc0c94d2.1796634200.git.namcao@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:01:29 +0000
X-Stat-Signature: s7o88pzn7c55gsaxnqc1pgz1bwfdgt38
X-Rspam-User:
X-Rspamd-Queue-Id: 8C24910000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796724092-255814
X-HE-Meta: U2FsdGVkX18zR9D3z3hS8CevT4AVMdjMvvl1uUY21CrkAGbvEZAjTyHZ/cUOKOnIDm1wYh/g69xlYTtpQBGesBY2vOPGMyM2wXu7JiOqAVhyGbKp3ip9KDfc4J19q7Zmtk4IFzmt5CukNDHXR/voIXrmxMFQbKbVnu0ocL1roHd/e4d/njyrlLfHNnPZOecL8uzi0R0/0keOtocuYhqBWed4+770G5Eqp7+njQiBCnnLRydKW1G3c/AtLaGmQc/sqxahfUxFmSSSfCsKP42eVO5C9CMvcb7eFcwn2vAMO0LXMV/m90kjtVth+Q5K76pLhV4wSqCq+3Qj/j7mJ03zl+rbR2w8/K3Ds3bvtsz/Gl9ROm7WoOEch53NdV8C7FDgEv/N0hMIQyHfVeK8Em5nYiHuHx7RSY3RmS6BYC9Yosjox8IULbhYLFSoJ+Rfa+B0vVgwmajGKXajRQoNk+Z6wKzRzmdCpAerHD0FdlXfw0gP3q4QxfW6vWzKU+AHNV/BcI0iwa1cVeX6fLKWrZh6i0JalOLvtX/FPuMEFH4g6VUZ9li+HRxAewmGBfCXYF80RHjIMsBh7bIBMbjjniWtHVSOzc1914dHMgiEWdAf9omSOW8/fb0LumuVaOsj0ucb7C5dvNKQe6dS/GusFU7DvDDFWqBpr03M0CrEpBRnbbRv/VtHmcRnH0fCMtmqF9W4xQCrCy+oVheawLlWagiI0XQKZe4ls9eF+grYR0tqu2LANJmdAF0txfmjwEP+BxyAkP0f7BmvzT6NT0sh82d1O5HbLjwQSrbal6Fe3T09317YZKcZ2wmwsRZSBJ1kkxId8R6DIB1X04bpXq4lY8Rn4g98w/1lpAKXpMPMZRwNsub5/Ax8QbVXteNQkdTidfI4/m6shgVwV2BDuRtV6prEf5e8uWSb0a2nmrsaW8OCa6uLq41QcGXbm4nIfR83MWGEiUv6xl59D/s2+rpfCZ7
 ZJol2vP+
 KWXHAsfJ6SkRrTKeZAPDWKviINEbBJ4iMujrG5H9QZv56n12aZOUMuaqo3Y5bGZrZ4jrilMlKZyhyLjFA7y7RDh6JNjnx8QJDCh71sG9f6qr1oG/1gIa7afAgEOpYtevKngXRBlgpsKg6V9sXr8opwyFeWMfIWWNbg+Q1JQtZYfBLAkMNd7K1Xx9ApHjirJgpBSFgxTCd8x344IsDTeTTs0F0K6RjZoB0EnXgNwOfNB8ajY5zFAmVvx1wH0KdFVG45x5zZq+dmrK/YSggQ19hc3mHbnDw0lC9m5TrkWWiFFbDXBM0VjD2KS+IvD4Um13IopBMq47ZzLjtjFabAT5I05gNoRUc6sKkBJxCwcA2rA9XbpzOZwRIV41m/0ynLGF1hK89UNVIGNEiSUVg3YBBtxE5D7jXwYUSppZDaOOnmXjCiSRNwuuXK0ZVbdd+oTtjxXDY+bUdP5tXNnR95dnEEpX+PvcDyYj9XpG7je+5TqwsJO086N04UQaoMp02n+QAWpYG7d6p2IEvEezLDSaB8jEMEI8tQVIxmnhXNv5xA+J7XbRjw+vQpWL/RTepyGBLiDp1R2BEpT3cGALVIOK39pZor6J7Ecrb6YDGdtR8rwIaaK8sxiHrO0CcNNI+W1L8RMxJpnqtqS5zVLrY1xck5gdScNACDLbQXA9S9y8xHYH5wpQgiSUqCY4EHQvXWE/ezKkpAiVgfnMz+KTdqLAHq3pmybqJMyIHKZDMQKA6oyiduPl6757vCxQRr07SCM9gcj0k9EFhwwKlJ1Ug2c+weeVxVFCMeC6wewg2RWuSbvthRhl4IfCv372txI32K8ayZjcLi5NuAUUvQi7nXsdp27u4sA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm: do_page_fault() masks addr on mmap_lock path for perf
  faults
- [Medium] mm: moving PERF_COUNT_SW_PAGE_FAULTS to mm_account_fault()
  changes UAPI
- [Low] mm: mm_account_fault() kernel-doc omits
  PERF_COUNT_SW_PAGE_FAULTS
--

commit bd1b4e471302ad875f3f720211fa19a580005da7
Author: Nam Cao <namcao@linutronix.de>

mm: Generalize PERF_COUNT_SW_PAGE_FAULTS

This commit removes the per-architecture PERF_COUNT_SW_PAGE_FAULTS perf
event calls from arch/*/mm/fault.c and emits the event centrally in
mm_account_fault().

Link: https://lore.kernel.org/lkml/20200707225021.200906-1-peterx@redhat.co=
m/

[ ... ]

> diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
> index 0a09d4ff77185..a177aff4d0d5b 100644
> --- a/arch/arm/mm/fault.c
> +++ b/arch/arm/mm/fault.c

[ ... ]

> @@ -382,8 +381,6 @@ do_page_fault(unsigned long addr, unsigned int fsr, s=
truct pt_regs *regs)
>  					 mm, addr, fsr, regs);
>  	}
> =20
> -	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, addr);
> -
>  	/*
>  	 * Privileged access aborts with CONFIG_CPU_TTBR0_PAN enabled are
>  	 * routed via the translation fault mechanism. Check whether uaccess

[Severity: Medium]
Does removing this call cause 32-bit ARM to lose the sub-page offset in
PERF_SAMPLE_ADDR on the mmap_lock path?

Later in do_page_fault(), the per-VMA lock path passes the unmasked addr to
handle_mm_fault(), while the mmap_lock fallback masks it:

arch/arm/mm/fault.c:do_page_fault() {
	...
	fault =3D handle_mm_fault(vma, addr & PAGE_MASK, flags, regs);
	...
}

With PERF_COUNT_SW_PAGE_FAULTS now emitted from mm_account_fault(), faults
that fall back to mmap_lock (such as kernel uaccess faults or VMA-lock
misses) report a page-aligned address instead of the exact faulting address.

Since __handle_mm_fault() already masks vmf.address internally while keeping
vmf.real_address unmasked, passing unmasked addr to handle_mm_fault() here
would avoid the regression.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c6..f9dd5b084880e 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -6866,8 +6866,7 @@ static vm_fault_t __handle_mm_fault(struct vm_area_=
struct *vma,
>   *
>   * This will take care of most of the page fault accounting.  Meanwhile,=
 it
>   * will also include the PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN] perf counter
> - * updates.  However, note that the handling of PERF_COUNT_SW_PAGE_FAULT=
S should
> - * still be in per-arch page fault handlers at the entry of page fault.
> + * updates.
>   */
>  static inline void mm_account_fault(struct mm_struct *mm, struct pt_regs=
 *regs,
>  				    unsigned long address, unsigned int flags,

[Severity: Low]
This comment still says mm_account_fault() only updates
PERF_COUNT_SW_PAGE_FAULTS_[MAJ|MIN], omitting PERF_COUNT_SW_PAGE_FAULTS
itself.  Should it be updated to something like
PERF_COUNT_SW_PAGE_FAULTS[_MAJ|_MIN]?

[ ... ]

> @@ -6916,6 +6915,8 @@ static inline void mm_account_fault(struct mm_struc=
t *mm, struct pt_regs *regs,
>  	if (!regs)
>  		return;
> =20
> +	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
> +
>  	if (major)
>  		perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS_MAJ, 1, regs, address);
>  	else

[Severity: Medium]
Can moving PERF_COUNT_SW_PAGE_FAULTS into mm_account_fault() break userspace
that relies on counting faults not resolved in handle_mm_fault()?

Since commit bce617edecad ("mm: do page fault accounting in
handle_mm_fault"), PERF_COUNT_SW_PAGE_FAULTS has been emitted at fault entry
across architectures so it covers all faults, not only resolved ones.

Because mm_account_fault() runs at the end of handle_mm_fault() and skips
VM_FAULT_RETRY and VM_FAULT_ERROR, this drops intentional userspace-handled
faults such as PROT_NONE write barriers and UFFD_FEATURE_SIGBUS faults.

Making PERF_COUNT_SW_PAGE_FAULTS identical to MAJ + MIN removes the only
perf software event that can observe permission-denied or failed faults.

Emitting the event at fault completion also shifts PERF_SAMPLE_TIME past
mmap_lock contention or blocking waits, can record samples on a different
CPU after task migration, and changes kernel callchains from fault entry to
mm_account_fault().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796634200.gi=
t.namcao@linutronix.de?part=3D1

