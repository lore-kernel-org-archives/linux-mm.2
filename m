Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3094606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PhhD5v5c
Received: by kanga.kvack.org (Postfix)
	id D648E6B061A; Wed,  9 Dec 2026 21:13:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D160B6B061B; Wed,  9 Dec 2026 21:13:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C52B66B061C; Wed,  9 Dec 2026 21:13:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A32146B061A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:13:56 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 240831A05C9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:56 +0000 (UTC)
X-FDA: 85526452872.07.61C819A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 77AFA160008
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:13:54 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PhhD5v5c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796868834;
	b=JIC4LgQUN2gb4+TPdCXakRy0liVAgH3PyoK7YwN1EEKZf/WXAe1ehanwX8LVEXgz6x1QlV
	gAWppd4pM7LutfjuZqoyvl/YaV9Y8HCmIzKhA+YXuadCFLxYy4tEJX39dPU8+I8drzzCYE
	SLAuq+24P32Jl8dlZYCT8sYRA6/2beo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796868834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WLxznVP6tA3p6iRW8fs4dlCaKYjjQvTZ0679n9JZhmI=;
	b=pm+FqEzGReFXIQ7g6jHd3o4K3qkauBbFqdUTqtH+vsUbAGAMce3i/y3maUKB3sBXa/EpUJ
	2me4X+Uvc7M7FVdHEztziV4YQojF8WBmr3EBtfD49GrXdQT7a/fFS8po90EKJPrHijtt3m
	Zr6/kdN42ywzLlNcu0Y5QVP+eTHeKsA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PhhD5v5c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A818140E58;
	Thu, 10 Dec 2026 02:13:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617C61F00936;
	Thu, 10 Dec 2026 02:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796868833;
	bh=WLxznVP6tA3p6iRW8fs4dlCaKYjjQvTZ0679n9JZhmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PhhD5v5c/zD1KCmi1IITlP4v69bEP6JjBSbXUazMucQ2o5dHwWGJtdnm2J3TiSR3S
	 q7qzm4lHQxmqih9tl7wBjnRU+iFipWjxRAKXZpfzIa/9nIW/ze6WZd1wAV8QmmGRTg
	 GGjqYDaOW7enXOXaJRVF3+rUBKRW9EeZoG/+XWSjPp7SpNeg9YZz9v/fPTt6POxoN/
	 LK8piMbHBtsTzfuC5ZkivsYalJUVZ1iHgPRp15QUyFsKqdXS+wSiGolAzrdFc41+iA
	 mXsdx213DnUOUnsBt92itAvdRUOifbKs7PjD9/0fDQTmGUO4hKbqwcf3h+WhAb3sBu
	 0Kjr2cN9HtBrA==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Wed,  9 Dec 2026 18:13:40 -0800
Message-ID: <20261210021341.94285-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wgr6pa7ao4cgzazgunm9ty9ddhesnuk5
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 77AFA160008
X-HE-Tag: 1796868834-239742
X-HE-Meta: U2FsdGVkX1/Ox1ViJKTqmUNgE6xQ7EQRVJ5ZW5vVt9VBCbadbgqFyu8qaRDmDktGkOhNeXii3hJ/ZkzyFl/NsvQSy+l4YnnyKpcUIwMDiNeeLzWWL0SMh+Vzr4Vb+Q+TCtjw+jYlx43xlDo7ML4pFIry+TU4iKp7M+H3zbfZi5PRvLuVFCbXlH/A5H6JJZPU5DE7drT/bw0kdecEu2bGdHGsCbVyfHIGh0jZ97NkyJMW7ZBZuw2UTuClgPI8jU/7jBfLDmqPeMM4a6y0T2wS3uoLk6BwccQXrYRGWzYHw2eXK9qo1PPXnl5d6107frYmlRNeAC+vg7TQzHMgUgRvNjVTSh873pwUAttAK3E2K6Wxm4nXGwmWPUigj1Oj0TYvlcI4ZWgl8P5zsCJ2yrt9oIjRDJRtvM1vZS8KDZ+8Slp7nx3uibxDJs3NdHsSNJGjLd4sE3d9+a3UEu733SQKZClPgFt8jptszaoS5ktKjb1irr+pNf3867r/nzPYt6tsioJq5e9y1084HmRJV5S3jn7a5LcvdXTxXKVBDXDn/DNHcTkVacn7IFFnilyXp1dMVXRge2dth4oyBV7ESdIXyabno6na2nXQqnj2vp8LMIddCGCWZu+ZHLqYtvSjxKHtxJBasiufntwG3hGlwV53yDV9UFI/22TDFn+Mz2Z9ixVbj5Bgc5v1GUfQBs2+U6r3TxxFWwwB+QJnBRs/whNpKCm034BPIRbPz3fwJuvHkhqzyqwB4+R+H2HYNB839hujgI39wotAqM6RZDoo4WRf26fmWrs39re0wjUvDftSUo/XtZfXSgR0lfFUwRQGOgawiuhm5Hyibd0UWTjkjW62+NjRObiqdC+2JtypVyE1bMU2MLjt4PD2PDmMucbUYXZYz+5dwcRwS2nL0DbFiqv3XKVdxfukw0AqHb0zDzw+sKTZ9LdFPsyE8OzyuTR5EAE5/24xGhesY3kqcgWW7v6
 nAGdMVBp
 JYMTKnd7NCPTdKLooKxoOpx1s0JxL+FwPil4oMe5tgT/jNUY6R7t/FDQtz4ik54ILw+ATI6R7s8jFbn/zPM19Ow5XhmFdFAZmBKQktuvEGc5+bZv/twrlda5CSHyoCu/ZZGAC5cqW1FqMMuC9YbjxNd5IJGrc67/1pbuILbbkwPnmiXV2y3Lbupik3NxdD48EfNDQlVL1Sz8PZmnRurQcurlIcRTHOcRpmyq2OY8w/D8iwj2ZjyGQHVD2aSe68WfdYYs3IJyCTTWc+Kgm1brv8wXYAFH19RaluPvMI5ty+z4zogcSizehzKu89GyM1rBgA3Iit61LMjvYQ+/y45IeikGLEFT67XkGbBYUMYSjz3qD1Zvl0n1BAyz5vKu/FIyeegYsCsOgEJ1rrRoNqijWxMA3SyEP5iPhJuV851d0xSjJd50wZqMdpYHxD1kTKIf1xaC/04QqjYx/JPeDRUuE4i76SpMAMi79iBqXUEhlhR5y9S2LOULH/AG6OuCtT8ph4XUQFEME5rDQGjOuDSMXfH3+02Mh7Pe9buFeyKDBvbHoh6GLWBkp2oRoYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guilherme,

On Wed,  9 Dec 2026 19:25:45 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Hi SJ,
> 
> On the hugetlb series you asked what the real impact of the TLB issue
> is [1], and the 'aging_flush' half was deferred until there is more
> data [2].  You also mentioned that similar reports mostly came from
> small test workloads on large systems.  What I measured on an ordinary
> laptop is such a case too, but with THP "small" means up to ~1 GiB
> here.
> 
> TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
> in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
> translations stay in the CPU TLB and the accessed bit is not set
> again.  A one-line change that flushes the CPU TLB for THP brings it
> back to ~12.7 MB, inside the test's range.  On this machine up to
> ~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
> pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
> secondary MMU TLBs [3], so as far as I can read the code it would not
> change this.
[...]
> How much hot memory can hide in the TLB
> =======================================
> 
> On bare metal, a test program keeps writing one byte in every 4 KiB
> page of N MiB in a loop, pinned to a P-core (one pass over 1 GiB takes
> ~4 ms).  DAMON vaddr monitors it via sysfs with sample 100 ms, aggr
> 2 s and min 1000 regions, so the right answer is 20/20 everywhere.
> Size-weighted average nr_accesses:
> 
>     size      4 KiB pages    THP
>     1 MiB     0/20
>     4 MiB     0/20
>     16 MiB    18/20
>     64 MiB    19/20
>     1 GiB     19/20          0/20
>     2 GiB                    18/20
>     4 GiB                    17/20
>     8 GiB                    18/20
[...]

Thank you for sharing these details!

> 
> 
> Questions
> =========
> 
> SJ, is this what 93dd611 means by "On some systems, enabling THP makes
> the error rate of masim test too big"?

Yes, this is the reason why I disabled THP while running the test.

> I get 0 MB both on bare metal
> and in the VM, so a wider range would not help.

But DAMON show some access after the program access >=2GiB memory?

> If the tlb_flush
> preparation action you suggested in [1] happens, maybe the THP case
> could come back as a test for it.

Yes, I believe that [1] could be one of the ways to make the test more
stabilized.

Nonetheless, the user_report [2] might also be able to be used to make the test
stable.  That is, we can modify the access generator program to submit
user_report.  And setup testing DAMON to use report_made type probe filter.

I'm planning to try both when I get some time later.

[1] https://lore.kernel.org/20260830180411.103772-1-sj@kernel.org
[2] https://patch.msgid.link/20261124153636.91854-21-sj@kernel.org


Thanks,
SJ

[...]

