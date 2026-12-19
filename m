Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED28A606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 00:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=QNR3gI2J
Received: by kanga.kvack.org (Postfix)
	id E65996B05B2; Fri, 18 Dec 2026 19:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E155E6B05B3; Fri, 18 Dec 2026 19:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D03D06B05B5; Fri, 18 Dec 2026 19:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 926DC6B05B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:43:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0DF201A0AD7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:43:53 +0000 (UTC)
X-FDA: 85558885146.06.CD96A5F
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 15142100010
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:43:50 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QNR3gI2J;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797641031;
	b=NTAN53f2Qfc1+E7uZfut1aVV8DYaT5XdM5AcQqQ9yQgJMTcC0IcsmlYiQgb5VaoZj8kgt9
	oUZCXxCTXnAlxUjlE1tldqgeYOj5quaDtHG02tsFc3vZZB0rU7jtX4UtvYJKP2BH3zhlxx
	g+gfF3CNWXZ6sCMcYT7xDswRyqi1PNQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797641031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
	b=RSxOFXGwta3WQM90ogTYyE1gc9lC4eu+vDtZTQGNxYTqUQONhV+Y/bG1Bm1wfah/5LHJkx
	FPqP82J8g9HjpGrykmHbN1DmnLcjJO4Ak+XhHnk2Hdvh2N4xOcRDvUxdiN4Pj3cLEM1ro0
	HZU3PSOUTBURQ5ih3k8hGXG6m9SK8nM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=QNR3gI2J;
	spf=pass (imf14.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.172 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e0e8bdd43so19345351cf.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797641030; x=1798245830; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
        b=QNR3gI2JhlgrxVCjIjfYmTsHMcIkibnQMoVDq0mXUUoUyYRCjuz+IoxqNaSgFal556
         2ru4oRAi15Sh+jHamH1kico1uyYtNnApF//k7XOrp4eE2jkK+I6Q4HdGDL04uSos69b5
         EhUzuhnpkWZlx6dm1L8AqNYo/NhA36iDCs7sUwnKcwUaBwbJHu9MUc+/sW+bh9DHkWko
         uHprk/I7hEnUQ4WI0pJ1T/7FwZY02MwDgzGiSeNXYeOzAbZhvRyspY3LnuwTFxgtqhIf
         voRdGCQ5bH4MfFCHNMGxL+dTa7MwPlUG4BMUzd0WVUtvjdUj1PSdP+QCq6UUB27mzz2f
         Cc5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641030; x=1798245830;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObPF7mWICHPxHDP+EyvUSTJb90pbFfqQ9bjn9zIhpTE=;
        b=aP/NDMRZWET7ijK5GqoaBZoxKytHttFAV8BQuZTfHRwQwKhyTu9LZ6c3KN9xy1UFf+
         GzOX+kB2z0EnaKk/Lp2jPLDJAavyEZ+qWErbq+mIBjfACRcbtGDxFkQzfweh6FRZvReZ
         G17aGrtqQMEKkj/ALOvtL4qbHmhzcF2mWBWPahF0jsmjNmZ3B3U/fCUbBOQkpASyYBj0
         4XXUudPRgY13hbMG6KHBowD4hbOrEGEGuiVT3BxqBcSYZ10juE/ivQdWgXaDGVeUkksz
         oTpDm7BQrUno2tGnibx9BijHy/chgzUlybIASooXNfxykopG4N1uhO1HSO8YkjE8UVIu
         cXBQ==
X-Forwarded-Encrypted: i=1; AL+hErG0BsvtRXrPULlwgVwEwP4IuNJz6DwXD5k+OyxKVipxBLXRXURRjU1vl6hHIzALBpdkbwL/NHM6uA==@kvack.org
X-Gm-Message-State: AB4q+uErWvhcjrkFlYfzwdRTIZhcF3g2Yy3emLU9Ffre4YaTRwTFPY29
	nYvxyGeYqYlyE1NS8F5baHUdHeZrP24O+9HVxhdXd4OjR99g1gb99GHgAFzG7d/+VmY=
X-Gm-Gg: AZFdTZeEPXG828Y0RWrQAAQ5sSToYffdjPXHPQFxisxxmqfSDzANIO6rbIERghCR8O+
	JnDv5D/BYo0b0nV17hCKoIG23BqRYJ9ky1ZWBl+eBC3OZgEvc4SiTssZ/wh4H024lj986TLhBlZ
	q2qvHRrOCiC4D7lmJ+/xPeQ438OpgZyETUbd5kgZA5ynChNAEbXe5DqKp+OcPubfEt5K903H23D
	TupV+Vq9gRiS3Y5DC4Xu5Cb0Kr3B+NLqWsgVhsSX5P8y7PmQnPr2zN3gGKLqh775kELcOnL2vOF
	Frzx3mx2fLTbIlKOa57v7nmA4lTBN12TXMOUce0y5+n8RsIPoVvqkR3lte2Wti6+mT5nlFVLNO/
	ckQINU45BMN7kgWTM92qXmjU7SzTZ2iI9Gp577J84z0gCMYHCItWbP7VW7MqSdxWMmxtRbA/r0l
	Okw+qz9Eh6QdxkQq+gu3BYPzFEmS/lBVz/WW2BkC+NEaUyVar/2ONBC0+J5I2ERKwa2516uVaEp
	sNf2/OfpZDSU+92lkUzDOt4LBup1am0Tjgy5IZCA+N+Ky3S51x4Xfbdz7eccPgBSH0S0/4j/Sib
	T6p+Zq5TP8JpOLnStx3AE2zxmAT+f0aherc9duY2QHpmtoYUknBHoW8aZCyqbljGsAS0P0hO7+1
	CCbST165n1JiCNCabABCtYELxLDc=
X-Received: by 2002:a05:622a:8304:b0:535:1fe4:64df with SMTP id d75a77b69052e-5606a50f36amr4866931cf.12.1797641030008;
        Fri, 18 Dec 2026 16:43:50 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a685105sm2004911cf.26.2026.12.18.16.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:43:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 5/9] sched/numa: separate VMA placement from scan
 continuation
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-278737@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
 <sashiko-outbox-278737@kernel.org>
Date: Fri, 18 Dec 2026 19:43:48 -0500
Message-Id: <179764102840.3888756.2324771101641925221.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: p9kiyrss4e3qtiwghse4zz6zbp5czbo5
X-Rspam-User:
X-Rspamd-Queue-Id: 15142100010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797641030-295736
X-HE-Meta: U2FsdGVkX19OVTFxKAPWDI59oj1S5QgvUc5uQvfGsHik1Yzbj8gJ0TYEXxzKb+YUML8aWgJ3WW5va0oueHQtnl6IpEyR/k3l2UA9w8jYMLfIGRJE3GG00oipHwk3TDipNpKijE02igaeCg6L/l7Ft93mMJ6liT6Sbv1gPwhZwkLsMyY9IDLLljXJ/oCUGORp1iu9DWr7NTevQO5XCPbcTDUbdgakmsHMIC5Z6XIMRsRZ8Yriw1An3gyJ81u+oR4EMNYm2A4MFkWgIZ8D607KqbR77TqZ/ftzN/Vzm6iM8onCX/nrfdHJSSgzCN7tgi4uCF2a73NUbR1vT+vFFL475uz4fvcGsPo64f+/jbIMu5iWCtO1YTelcRdjfmHc0+H39dPxM3ta5abxhBPtfafN+7nWgqDMoahkbNzzeKMmbBFpW7/lRt8jwk5SCxOpIWbz8fp1RjzdZWYSYgZ0JRFzatvCL+TYwU1Ctfv0/ImZ4jGAwTZqTDB2WNuuVTbAEEXDrAB3O/VaQRNE8KvUkvXvz8FnfkIMcND/pQK7bfnYaigsW6fMZ+YXMtsEym1Z4uoFBYZT0u8AMrSIvOUc5f/ZPWSf4ydJzQ5ekzsMnXkaVVUC3NMNgnHdYKtpjn5tjBY6Ge7umJMqkiBxN1rgjEPuPCcA78ZnqRsPL0LczO9WazMeCQ10ufc7BFl3jtqp5+q4dTX/FJWofhOc210iRO9Tq1VFlk1o52uijYlEQBzODAZmX6n5aJnRvmKExvS/fptCAO4g6uLDjSJEQHBdG9wUkF4SuWtMW6ORYCQL6PWyDKVKT912WVlrYz5zTzTySiMD0UyfZo+IfjNYRosRFwCJpADg1yZQil/U5szVprUhAOZixXrHkejX60StSUj8TawGn0pZSescgI7avNo1aU/1/NsxSGqpAWpVFvGeBbF70wBvhcjBxwEX4KK7qlsQt4A5PFNYxCIt5jYIL0NZ8b0
 XyglAC2A
 vf18zZZe/fMJs2daKpbVVqeIqix/LEXVbG4N39MgWJAIn4E8ovALiKEGMPQtA7SxgNW8IS27VjxNdNh71agvxw8k+vb7ITJ6Gg0hSPF4JvuLAgcvOQjWlkEm+CFrDwZTfV+Zq4/C5kXAa7UnNh5PMyWPtfUwHMKEHEbUHSLO2swL+zHekdQxUQbCeaPIUe3/ow1s4+M82+qWLf3B7hZ8Fd/HHq/5ziulyA2aTXak90IzAmPnZ6K5CZAh70oF70I3BNSyjTRVbLolEknlwBY7hqDUaUL85tAyjHQek7VmSV75j11Zzqe7LOkfI4u4Zk0Ec/LVM/uVKLJwzlZaSeUmn1S4x4aSNyzLRUpxKXdBX/+1ylLzvfrMGjy7MU0xuyHIka7urgK35mD8n0ufOR2uyAPRxDAOiR0Wft9XCTGSgKPyTHGcPCRR0HX1Qj9aM67Ho9IlsBXM/GFGIlT0WPFXL6ge9o7LrwOtpHRYIMmAFKFkB00DXKtfrin3XbujSArg19enFTHf6lVecGAztmHtOgIrMsW5Eish1uQfcyWNHnSF+JZWykzbmNP42QpRzlOw0m+5BmrsXVxGX0fKII5w8wG/+Pw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] sched/numa: missing release/acquire ordering for promo_only via
>   numa_scan_offset
> - [Low] sched/numa: overlapping task_numa_work() windows can clobber
>   promo_only flag
> --
> 

both of these are either pre-existing or partially pre-existing and have
a very limited effect (once misplaced scan).

At this point i'm concerned any fix is going to cause more low concern
reports than they'll solve, but i'll give it another shot.

-- 
Gregory Price (Meta) <gourry@gourry.net>

