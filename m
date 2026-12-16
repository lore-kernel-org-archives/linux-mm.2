Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66C30606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 18:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XQWrjcBH
Received: by kanga.kvack.org (Postfix)
	id 423046B05CA; Wed, 16 Dec 2026 13:37:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D34C6B05CB; Wed, 16 Dec 2026 13:37:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C3516B05CC; Wed, 16 Dec 2026 13:37:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 095E26B05CA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:37:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8993CC0AF9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:37:51 +0000 (UTC)
X-FDA: 85550705142.03.6CF876D
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf11.hostedemail.com (Postfix) with ESMTP id A326540015
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:37:49 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XQWrjcBH;
	spf=pass (imf11.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797446269;
	b=7RVreEUkKSQew28UTSu5xwx4Esc3AFrSvB+BYfXCqSgdPw6NrHVfYcsw9X0v7s9YHXAang
	eJ2N0r7wpSi8t/Ytvbo+9PHCHY+ET0vt7Lgzcw7/q21YNhcFOPJlBuiEAjFKeJk5WsvRoo
	o8+DIiyRw8DTqtp4vWR71EeOXjCF9CU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797446269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
	b=FRGDpnfwDIOZVt2WY0iPeg4G3k0UpfQRLh70P99BEAEBsTquK3md8qT2Vr9K/cFjKnFzL1
	+NO4dK3UEaSqdwn2uWOZB0dMm0pYW7mhJDVwWl4G69RM7on12AjfddZoVWkqy1zHDi4XDX
	hHmE1Yq/FdKIZwUBuxGjUQNb+fM/5hY=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XQWrjcBH;
	spf=pass (imf11.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so250533885a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797446269; x=1798051069; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
        b=XQWrjcBHhIadizaDq7OuMeAUg4So2d4LawjhzvkhQgbEutQVjRTlWjo86fKPRdwgDQ
         y+fgTIw524Em/KNAlU+dg0runTZyyoRrqCSoiAUtCGVaNY35A3jPVYdBCnZOP3bm/8T2
         C9MwFKRQjq5uaFsTEpZgLILBbPnf5XagYpCc1IYTET5/VqX2+4FNQt9XM/VtrEi/eGHS
         RY5Td1KfgK3HLQ9XV41ROnMlg8tGT59iZsvLP5qxqsJRGd6wO7h8iS811qP0pwnoXydg
         EIF/gqu3OFvbSXghoop1th20Ic/EPcalnnHTyPwzA8Eu1eay03m1ju9p+bhpPxo96u7c
         IICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446269; x=1798051069;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfiF0v0q8AzAz0BKnr5rVGjWnA38O9ofd/5dzFJcFXk=;
        b=FXqS8hBM03WP081nLuz/8AwBROY3Tm1yMomJX62LbL7/mMh3OS3z9XHmFvxwIjkOlG
         bwcM17vODMZjx/taIc5oUkxiIqc37JrN2hsPbxq5d+oDS42btlJv0B5f/fMfRsC7+/34
         GXqpCdh0gqXMStPqdLDYw9U8TwKLqApv/5X/SdTrvOA3coo9m1M4YJZKlc7dcLIl/zKo
         z+nfCymMgaZlhGJcMu9JW6DTFrdfkznXKgD1qEzkJDARKQ5upqf9Hh5HQo3/T+W3uLZw
         MI/DtKLV3bssOV5rE02CxEQkdlQYPiM2XurQjCPnD8+5xpeFPzO3YYaFWKvwyErdft+n
         07kQ==
X-Forwarded-Encrypted: i=1; AL+hErFFhn0zbam10XZOCQrTDSfEYEgd8QRlgkgrFHmS4N3D9z3TBwWbIt1w8qCk354mXRVuU7uZYSdNZQ==@kvack.org
X-Gm-Message-State: AB4q+uFBt24qRbEIm31ydyXtqhzeOAEB63hSVadRLdkzX9CvLanvgpKr
	9Dgybt8eVtTiCMPuhBLg9CNXPuqY9HeWxfH8uX0I/8gD5qMxpnjhJXFeTMXuoDBfBxo=
X-Gm-Gg: AZFdTZfJYPdL+hA7mKiNiS9aFPVJDRAnWQXsrte684dnGMcKw7ute82h6/5ovqKyzla
	LB3hRlvCOdPglnsQXfHi7lOv1E7hXa3kt8iqHT6aThh0RTOxXwXkZHRMKh6GTwJT841ZUHXFo2U
	E5cP6jfxmKRhgnkjLhYiacaIm7Gb0pn5OXmbESdMaozbFIyoXK5JNeZNm6hWZCpEBTYEf5736mI
	oLe2w6w3c6g/ORzY+8+RpjD8i+3CWfQ/EhN9yqPKQAtLuVPlIwMZOpS9R5vOUq+X4gbzH8BSwkr
	bbwvz/TKelQy9TqIv9XQOwKuaiLJ8rule9EnUjYKg7LQ+Ugeg8rrbDimML8Yqfx2PHnZOCJympe
	M7dODlnDsxHaEeSamKvqApQ/zKzRtewecOlP40xywuHjNXP6NEvbme4AH7wGx/NeQMBED/3FcOH
	FIsrnUptX6UdTVGzxPKn+CsuZU7BpZD7NDX/5mjFgpT763dZrUVfxdz9RpsrK4hItfNX9+HgUuc
	XJGI2yBVadC2aj1hfQZADjJoziNfdlhctTU80vUHMsTA4/kyeobciop4Bo/MSBfFAcDuSasZLxV
	6s/FcizA8TxN+x+9jxoOy0vXjMor6fWSFbqFtVH1huMaePoQGdUJgLmavVqtCQn/wCn1KcH5fTn
	MpyU52B+zSkBA+6wXlk9rqh3iM/PGaQIR906/guUuZpgw4azP
X-Received: by 2002:a05:620a:28cd:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94d4991fba0mr634552185a.67.1797446268673;
        Wed, 16 Dec 2026 10:37:48 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581b1bdsm24460676d6.25.2026.12.16.10.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:37:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for
 promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 kernel-team@meta.com, david@kernel.org, liam@infradead.org, 
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, 
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
 ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, 
 ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
 lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, 
 akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, 
 ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, 
 apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <sashiko-outbox-262377@kernel.org>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
 <sashiko-outbox-262377@kernel.org>
Date: Wed, 16 Dec 2026 13:37:47 -0500
Message-Id: <179744626712.1830275.9783540100091884170.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A326540015
X-Stat-Signature: wgh5g9a7ceccoaxbnyy7oyxoqwyoycpi
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797446269-981336
X-HE-Meta: U2FsdGVkX1/2DduRPDIVnnDHUspXgHwtwPMm33VLYh++72fp7a6M8TJt6utzVP7rgM+zqtjSkn0xVuIsC7HnarTJ5ni4z/bUGKLk5/Gksc6oZqj6cIeHztXVGK+czm26NLZEo8Pq6MPgXkwXskVZ+8+vzUS72g5c+IX8ReenG1N31P6o4rdIdOddTFP1aIhwrr1Dor8TX+I1ldPb0VazGfbPCxaVFNmKMqPAz82j/7DrEtZ81agFoOKWgoCGme8sWxN1A/SG02MkNKULEiPw/nKYe7et42g4u3U8JZh9a11iS+2gk4vUdf53QaqVHF/3FF7IU+T7tnSmNOiNSKs8n2uQQZ1m8LMsnXGrj7L5F+QlC34SktVLWAH3PVFCZELGULB40vYtvXKPe9iX0gyuX6HJRUHdNNqTXHPUvNX7AdBRhKw65nmwUnu1O+UTcN74pK9voTBdYoC9fg9OsMq08Xe+JS9pokufb28redig2ZvKmo6jjEIt8bsStB73te8XZVzxAUz15ANmIL/XUzLEB0XxKEpPQ0VG3NgJZM6alemuxeJhS+PFeETRBqLHsL9/m7U/Son4tDNtNs+0ymxPJkSRYxbs7NtGvzzbtMqagjc97ZOM/uJUHWLkPp5tK65T/bNmJoJfpWLy32W1szbXHhbjxDQLxery3CZW2C30OVXHvrWAL+/ODUEPtYwJPPHsTqa9eY2pRozAedq0h+RA/Mp2kRdTIxkzoIr123UIZrOi4R9z+ULV/GgSLJAVVI93aBIM5abBWHpGn7jypjzYAcr0NGLIINzlDpJNebpjaaeLBLJ+ZzJzCwqTQoew7Yh/jjnF0zf1cRkBx25DGYn3CNVKlEb5yoW2JXDYfiIIpm2+Rbe0zWr9mXyYtCbmINqEnRphiF8AZk4uDHayqaRuFWv3MuC4oc5D4uqm4dXFzkPU6h8V0Ca9jsuZg/B2vhAaUZPlvx4cfTbrjkQg/n1
 d49TDNmR
 iWBfwcc2g9Lp2QknEDVu+PGSOZLCggh8tjmSORqAQ0znVzXEiLlof78k/IIeFsfbdSpNOD7/GRWvHjM3n/5lV6rSr8nrUuMVaIXcyHN/8XhoXMywldCOw5LyNLa1dOEsq1qPnuEWiPyoqgv1qmtEELiXJkM8DiGRJarzFR26+Y1WVQPP4vicNUGWn8mXZ5fIkKapekzNEDnaFqcQPc1BzuEVR1ojl4M3475v1CLkFhsRbjB7VITcQBH6wV/A5TGlrHbZ0LpcU7TZZEvvd6ZEm4GiV1HXQ84fCIM4Hq2FJ3cTiW9ETPbgir/1C5I3IT0X+/1cWmQoOET89DHjoZhkdafzND1gmISKJL7qYnex7MJgiLAtcqK9WWVTUrK4r1oWr8345rkjv7fZFB0qmQ2EIDq/hTpiw1dDxvXskp21+PZ4SRGQ62CSXmPdtVB8WZkqprH7sQ0mihSCCq68kBiArzWzSfZJbT8N2nFiPpDACItYGQIYab0ggtCGsnXsVAVdsygz3aMPnBuL6WioOJUToDEzp56jvbcob7S2p14rmnGaH7556Ap1vh12esZrHbXLbkM+N9CtiUn/g57kzRd+pepycDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 02:29 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] sched/numa: tiering bypass in task_numa_work() starves
>   placement scans
> - [Medium] sched/numa: tiering bypass triggers zero-yield walks and KVM
>   EPT zaps
> - [Low] sched/numa: unsynchronized promo_only and
>   prev_placement_scan_seq accesses
> --
> 
> commit f708787a0c151e3466369814420d2d0d39e7fe5b
> Author: Gregory Price (Meta) <gourry@gourry.net>
> 
> sched/numa: scan PID-inactive VMAs for promotion
> 
> This commit allows PID-inactive VMAs to be scanned for memory tiering
> promotion in task_numa_work(), keeping the scan policy fixed across
> chunks via promo_only and tracking placement scans separately in
> prev_placement_scan_seq.
> 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 7cd8a667f1948..3e1faacca6c83 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> 
> [ ... ]
> 
> > @@ -4464,10 +4465,13 @@ static void task_numa_work(struct callback_head *work)
> >  		 * Do not scan the VMA if a task has not accessed it, unless no other
> >  		 * VMA candidate exists. If a scan is already in-progress, finish it,
> >  		 * but track continuation separately from starting a new one.
> > +		 *
> > +		 * The PID filter must not gate promotion. Allow PID-inactive VMAs
> > +		 * to proceed when memory tiering is enabled.
> >  		 */
> >  		placement_due = vma_needs_placement_scan(vma);
> >  		scan_started = mm->numa_scan_offset > vma->vm_start;
> > -		pid_scan_allowed = vma_pids_forced || placement_due;
> > +		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
> >  
> >  		if (!pid_scan_allowed) {
> >  			if (scan_started) {
> 
> [Severity: Medium]
> Can unconditionally bypassing the PID filter when tiering is enabled cause
> zero-yield page-table walks and KVM EPT/NPT zaps on top-tier DRAM VMAs?
> 
> Previously, PID-inactive VMAs were skipped in O(1), and the vma_pids_forced
> fallback scanned at most one VMA per window.  Passing every PID-inactive
> top-tier DRAM VMA to change_prot_numa() -> change_protection() ->
> change_pud_range() fires mmu_notifier_invalidate_range_start() with
> MMU_NOTIFY_PROTECTION_VMA for every non-empty PUD before
> folio_can_map_prot_numa() filters out top-tier folios.
> 
> For KVM guests, kvm_mmu_notifier_invalidate_range_start() acquires write
> KVM_MMU_LOCK, unmaps the guest EPT/NPT range, and broadcasts
> kvm_flush_remote_tlbs() IPIs while updating zero host PTEs.  Because
> nr_pte_updates is zero, task_numa_work() does not decrement pages and keeps
> walking under mmap_read_lock until the 8x larger virtpages budget (2 GB
> default) is exhausted.
> 

This issue is partly pre-existing (unnecessary zaps), and won't be
addressed here, but we will address the the skips.

-- 
Gregory Price (Meta) <gourry@gourry.net>

