Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1252C606A683
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J30R/Hn/
Received: by kanga.kvack.org (Postfix)
	id B16266B0640; Fri, 18 Dec 2026 17:31:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC7276B0642; Fri, 18 Dec 2026 17:31:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B5C76B0644; Fri, 18 Dec 2026 17:31:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CA766B0640
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:31:54 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D856EA8808
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:53 +0000 (UTC)
X-FDA: 85558552506.04.E2BA5ED
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3E8988000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J30R/Hn/";
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797633112;
	b=J17AjiY1H6RDwSxGGJHpQNAZDM4WS9A5rp5+s0YERUFRCvSX5x9/vzhP1Z12jzVkZjmqhP
	CU0e81ooDzd0Jey+uciLBNPKzRTOOY7Cy11v1JX0zUd5b3nbrYk0E54eZyRU0hBsEEmfWp
	5w8I0N1wiZLUqdGz3NaMWaGSd3TUgxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797633112;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ms8453Il7WboJxMDkqCGK/IhfLvskAmFmR9PZqnP2zY=;
	b=Ly2p9tigxj5W4NzCmgB/e32OR3Mrk0JoUvRuSHE0qGKXWK0642qSG6Jqe5os79hcheLjyd
	zvvOU/rHOmUBuEBTkAoVzWdogbbxH6tIBjJB4iEK+ZKvc6tPOTVUVjb/ThiaKR/LQCF0Zr
	ElbrIuAswghZjVxXWel8CpIZv7f0VXs=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="J30R/Hn/";
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2EEE66023E;
	Fri, 18 Dec 2026 22:31:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060D01F000D9;
	Fri, 18 Dec 2026 22:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633110;
	bh=ms8453Il7WboJxMDkqCGK/IhfLvskAmFmR9PZqnP2zY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J30R/Hn/FSvXeG2zNJ+nHv5KWYQdX68+pvXdSLmBO5zDRlZP+xrEAp8E9YnSIMC2r
	 /ZJ3U/iJoDSYsscNSpaYCvs2uYAIVNdwUobmQiT6WFhJROomFJbkLLzkudQDn9uBIZ
	 eKFw5IWzA7CSZu6C6XcTmNMh/3m+AhJfszMcGcq6Mnmn5BHMLzj8aZBdxyJrl+l1ii
	 uirQNA09v21FnMuCEezUpPbgujCPs3JqN+3OCQ/qxoJe1Szo5ukkJP5yVOjLWdVmVL
	 +MtmaU3eVnMLBUj0eK7EKSaeBNUxFVDVY8D4dORY4XiLIsOcCH67DzJok8jgnYlT+5
	 ebbznEL7oZeHw==
Message-ID: <sashiko-outbox-278735@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/9] sched/numa: scan read-only file mappings in
 tiering mode
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "Yujie
 Liu" <yujie.liu@intel.com>, "Chen Yu" <yu.c.chen@intel.com>, "Raghavendra K
 T" <raghavendra.kt@amd.com>
Cc: "Oscar Salvador" <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-3-73f0f321026d@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 22:31:48 +0000
X-Stat-Signature: 9w57jogde1a11jsw3cxztoqj3dfpu8tu
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3E8988000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797633112-328314
X-HE-Meta: U2FsdGVkX18Jlpiix3UulR/mWT7rn5hRnmdPX37Gv4Cvw1sBahEvG4+ISImErpBXp2S4Yt/z2gvDb4BCEDafxmJ0/VF86q29Z/MNMV9+JE0EUBXVDiEWXcgZCLqhzWTRM18tSUMVAre+ms2r9II0PrsR8+Jy040oWgbWHZUzfRSCX8+/yfHsdIp1b154d4Ovm5dG2x3EeILYQ+WhrdWfeUINTCTB4sZHGmcsOUlP8qv6cVIiNQj3XNojioT8qGx5Gds4lFs8Px2Y1IDq2WYrhWsgCP9+KtjlMlDxiyL5t+Y10RyFS6FR/MrEQX13cOXPfkhNyi7Ck3MOL6sA1VUC3e8C6en8UW9Jk7+Tu0qwUUd5HV02MFbAf8C3+VZlP0D0y303VpI7MgYPnshuUBqQMJvbV6onHyELsJnHoxu42Wmd8gXSlD3k9P9recOPq2gHXb5fTJkqxrL/g2jHmaqPZ7gyV/WnhWbOQHJBUcF34zLuZwGlrxSZJH7AHTyS69on/fDB6dyTvZJiU8EMNs2v4nSfezpPLp+2iTO1qqBRQJdhP7CFosPhwE7bzXujLZ28Mf5pNJNvUrKzKZalNHN1ZZNBjsciF764W6/UZjypvUwg9CIOHidC/GYu8WGhhH5rTR/EE3ODyW7hIpWbwApN+p9kY7Ay39LsYc0/Pm/JzgC34nZNKMHIWX3whMEss+VMJdBPm2+1fu1sM9fO65vakzU4GVJqd39JrtaYV4ss58b7esN9vLyuLN3Igq/lag+LsztGFfPf7nlaZnISR07DtIic9v68PoGdXVEs6RO3lnxa8DrQm89ZWtE3EPCa0s9RQHnH1pTUpn2N13oPY2i1szn5hyjGuRk7ePAl7y79LghESPOJLAV3vy2NDaqeoArHq8wfe6RUcR4Yhvn/TfF3NyRzoL1uqs9kf+s9umQC6quBNbWlwdZn7Km9n8VluYCDiG6qbQoEd2JYz4f2jIH
 PGRf6X8F
 x0WKXAOxqHU6QetGQ8WhIfweTF+3bH2IRjtqVwcg4TUbmmrYQimoQhqVdRwAQ/SXL5rnSKnc/CEHPCT/R9Lb2OBzzCul7Vemo8auwLGQSCGB/7H0MmHrN9/+hXylTSskpiD6lXZR/f5EL908DYpOotOX6lxX0lI7ddRxtEPQJOVi48ulliOLSP361gHyNOC+QH6E+mskxHEkHO+rZ6Dq45hugSADSdU2biyfFxK2dJVmYslfdv0djXl+p46OI3nbX45Bp2ITDsSTQfBbczGNpIGjgdtm1cfg1dg/kr5Ozt736A784HFPY7NMelYl+y8lRfcu3JnaumgQE6D/9OO63wTIhzkSMYOksdilqUAPL9x7jHiVct42b21peNBtFfvqshGEbVLCbHDSFr4kxgndOfcyVCxbMFlv+/7C4yjXbQtR2XD4ofpOWHg4KMcIzSV4Hx3O0HfodpVj0QoAk/yFJRHZecAkiZU213N+PtblAIIXJjUXFD4WH3FVjMRzTYefreu1KvJFhWjMfVqjOYP9ZAlia8XSuBD3o7oi3p1CSF3O4dxUlKmvSzN/fApNn1O18vYRYxIGLERBaEXk3dS4f1tFjRnqeNZsLsUSe6ItFdc2iTfSyNSNFK/ABiptWETUMEyNyr92mY2oRwL5wkEMpbHWWQPithLkGRN0IbD+sYEHXBikF/8AGv68oynd4O6QsJB6nmfcu4IZHTJr6WdiNPNgEwTgVerUlqM0WSnJlaBEzWVYC68R5RNXQrc1WFCZjmYMxZY3ZkvWdyPv/MltvSxjkiMy7nQgHI1cWCzKAlxEN4ILc1+HbcPBilEDfxwMhD6imsp9iSEHAlYBhMUmH8jswT6wjjCIVrQ8gHDtQ4FbN6CZb3bFRG8UepH1aK1Ke7Q9pEwi0vnfWEjwAvTvPaX7V4tiURjwOqJflflBqhfQwAv7W+2Ta+M8/6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/numa: commit message omits numa_scan_offset behavior
  change
--

commit 0c2ec0814a2ced0e5ea895e01ac7b22a7d9b7660
Author: Gregory Price (Meta) <gourry@gourry.net>

> sched/numa: scan read-only file mappings in tiering mode
>
> Commit 4591ce4f2d22 ("sched/numa: Do not trap hinting faults for
> shared libraries") excludes file-backed read-only VMAs from NUMA
> hint faulting to prevent east-west placement bouncing.
>
> This filter hides hot file folios on slow memory from promotion.
>
> Scan those VMAs when tiering is enabled, but make their scans promotion
> only to retain the existing restriction. Keep the historical VMA
> predicate unchanged for backport-ability.
>
> Decide the walk type for each VMA from the balancing-mode snapshot
> taken in task_numa_work(). A VMA gets a placement scan only when normal
> balancing is enabled and it is not a read-only file mapping. Otherwise
> the walk is promotion-only, and without tiering the VMA is skipped as
> before.
>
> With neither mode bit set, which happens when balancing is disabled
> after task_numa_work() was queued, every VMA would take that skip and
> report a misleading NUMAB_SKIP_SHARED_RO trace event. Return before
> walking the VMAs instead.
>
> On a host with 768 GB of DRAM and 256 GB of CXL memory running two
> database services using ~430GB each, 169 MB of their shared 185 MB
> main binary accumulated on CXL and was permanently stuck there.
>
> With the change, the binary tier residency tracks its runtime hotness.
>
> Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memory =
tiering system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

[Severity: Low]
Should the commit message mention the mm->numa_scan_offset change in
task_numa_work()?

In the prev_scan_seq =3D=3D mm->numa_scan_seq branch, the patch guards
mm->numa_scan_offset =3D vma->vm_end with if (!tiering || !vma_pids_skipped=
).
That changes scan-offset progression for all VMAs under tiering mode, not
only read-only file mappings, which is worth noting in a stable patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sched-numa=
-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net?part=3D3

