Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFD04606A334
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=jq+jWog8
Received: by kanga.kvack.org (Postfix)
	id AAF5F6B0653; Wed,  9 Dec 2026 23:54:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A87016B0660; Wed,  9 Dec 2026 23:54:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99D2A6B066D; Wed,  9 Dec 2026 23:54:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3555D6B0653
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:54:40 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C4680120632
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:54:39 +0000 (UTC)
X-FDA: 85526857878.18.6EF61D0
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	by imf12.hostedemail.com (Postfix) with ESMTP id EBBC940009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:54:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jq+jWog8;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878478;
	b=AWH8LlBamOhwEnf0YSQmkd/z1U+EU6f1FsQiCy6UIy/ouyyxf/xNSAXwQDGmHMMDC4ubyt
	TGaQs1BjMjZK8ZPi3xrYIbSk0I3BNDWHDVydHCOJ/9kea9cN+5DOIdBB63xhF6l3ud5a0A
	TdAWaHialgyT+9PUROR2rgy+zD/gnpQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878478;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
	b=JKGgbnFaz7qdbEslpeQdS5dI3F0tl4JaMpxpIn35S6Fmfy9cAYqcOkvquz6R84uCMqa0sn
	VKLJ+YBFYSWlT3mKtl65VjuK0n15MV3THUlsFlF3k/R+AeK6kRA82p29hLVfeMjm7i2TVg
	gdB2j92eURPtQ6kyzWu4t+HbHF2umW8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=jq+jWog8;
	spf=pass (imf12.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.170 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949589c1495so20021585a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796878477; x=1797483277; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=jq+jWog8hEnvJihD8XjVbS0Lm01TsMeHK8wLvT94X6x9w0gqqpApXtjzThpPXI3XRb
         2DyPjgTm9ZWHgcfFXJ4UyAFCwbD/m2saP04XWEIVYIQdnf+ko+2aSVFzeEA9s4OHUiOR
         UkRNy2xot8xbdYXbnehKa7jcYf/kyJW0oNPLPfGYBFnfsmMuhzCeCyeskC/KgKJxVbr2
         CliUwS6ZmvVHkKQHKI4ljQi4Igc+uVwHMlN3lFt3zIXZh4bFFy+uvGNk3UNuMWz82q3i
         5lAEGUPNXInxNJRnVlOmifmLiJUkJiUkL9AucL4KmnuRhpY1TbYM9LCIvSDq6XJuAN63
         SMBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878477; x=1797483277;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=P4e3FiByFfzGqpVE1ERNCsBHkM6T5AbCUQp769NCrXH1cHkwp3US6qglClxjgIMrzK
         UymamxmwV80QXldF75OD5ZW41o8ZTji1MBqNuuUeohjG2rMT1siLzZPihnMA9HT/fL5P
         WHL3jkBIrdQFj7ZgGOC9+bu0hg+ejM05143Bi7TaSBBs2btqNMY0YiOfm/yo/Oug3DCi
         Qzl5BOqxdHAUnJs3diJ74Rrp4dAHljirEeDUwQXc22+gBX+rR2vIvhQFKIio1Zxxg7dA
         ioVgbcYcVU61cGq/ADUzHYYsLzicaA4BpgJ76BEEWZwpCOgl0utC+BEQCs98KAQzQ0f5
         Mr6w==
X-Forwarded-Encrypted: i=1; AL+hErF1RhYtTD/YaFjHbqIRJ9jEFIz2zzGmaliMWir2Ey0SXXo6t+ahxNJhsLN1AnnGBv6JUeXsAfyj2Q==@kvack.org
X-Gm-Message-State: APuU4Z/EXY9qPSOnZTjWkn5ktyXQ3SuQ+hsHRFmK7bN1f3lFBXDAKATr
	LWqDG+NV5hum3aogXZShJz0hYNlRvTLeY5HsKmPylMFrq2LiK/186WFzw+p31Ut51CY=
X-Gm-Gg: AZFdTZdnM8keT6nXjGA9hudo7Ae0gU57fzKBxOmykgLXfWJg0Zw7a+L71kSqogM6lIS
	2C2wokOt7KhIE2nNcMWzQlEbzuRwJp00a0Xx7oXNHyoQaBgEhduGDD8UdV8nhWxgeVseBKOL58U
	wTGdJi467iaO3fuBsu1Yd6kB1XHs1t74zEP1pE6c/1CkfO7sVlUUI2UluuWDJvpXTECUL7OvgNd
	A1OGtAYvuN8/7zs4N2qKmk0ow/ohqHySTo/sEn/C46FURldb9Y1bOYB10saQwQOUj+phiX+wn2g
	GCBgHn2be44UOH2g6W/CuEn1ohMaorRvzQyjfGo8WDFvv4f/KvsGg3OWYRfAOqzM5LloG117It4
	vMKW6HPFJiYNeUxIHb5Zvopqk021C8sDp2FWU14D+Teb8Xl9ZTwYlDs/QGjaRJANVrlHkgcF6Uk
	nnXGlRnC71j8H5o+I7gLqG+vJ12TLvpLTL+9EHQtL+OOOlSB7cmt1L/52YnCVALsbFHOfWjJfuC
	7Rxng4gpSYFdsGmcGpwozjh6rBVgZ06vydQ56inXC3Y2WdWWCRJMHLVohsxPyqaiyPcrfSKN+I1
	8XnZpSgA3PqqY/eAtiEpYl5w5tn8fV3XhoAb9hSOHYGuxZHaq+AzgO9/kzwho37s/EROXlZb3xI
	u63Nl1cU=
X-Received: by 2002:a05:620a:4809:b0:93a:2e8:5aff with SMTP id af79cd13be357-94ac2ea62e6mr931085285a.21.1796878477116;
        Wed, 09 Dec 2026 20:54:37 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm351337585a.20.2026.12.09.20.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for
 promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Chris Down <chris@chrisdown.name>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, david@kernel.org, 
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
 kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, 
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, 
 kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com, stable@vger.kernel.org
In-Reply-To: <axovhvtE9jShNrCm@chrisdown.name>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
 <axovhvtE9jShNrCm@chrisdown.name>
Date: Wed, 09 Dec 2026 23:54:31 -0500
Message-Id: <179687847168.3270528.4918267433895287192.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: am4mtq1mxszg36i61omyhytuf843paw8
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EBBC940009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796878477-577997
X-HE-Meta: U2FsdGVkX191HeCLtJ4x8aTLcW8grFFt8AJ5WIr5MgtJkb5MoUGYflP1IaaxnLj2fz+EgnSqbhWVpZeizC9c7GP+96lpNnZKZkF/v/tEzyrMDZvo+bQWna1d6eeLq6T+F2X6muCRoOBoNRkFOhwdagQatcR6R30j4wNDncpPOW6UBQCnoJ8PUcSlyrG84lZsPB3kkor4f2OwQHSQCgar+4t5L5VEB2Jd9fEKbQxe7+i+csUg2bnLVlRJRel1IRtaIR/vG+lLyLoU+I95fX+g0qy7EMgmRtPPkEDLHWbOUC2owNBLpmNIydkN3eyNYZrXAxNiyrV6Yz+4OoEmQJ7+ip0HPMa+s9lLh9TJW6JoJFlmpN1QlmuOCVjcMtvd3Grirx8qwIQ2NHuif+pFKi4IeZU1qTZFK++7JnG+AKReDwr4xKaqMKT8sfHOqsC5bgK29cgb6HVSv7zL8x7QxXzK3YcKR/knDjTmlEu1sDrf38UQGBdjszME3RwDfbh7NgsMMFp+eLmvJCntuHXmeMA6ANEVAVu950rJEi23ilawC7Q29BnvlPJbeoDMpFBJz7W8N0zsjuDvE857PbcMX9vKmqOo/utRIO7rMcmzu9v6ecebxwcQV29QcT/tNxR90AN7MQEwgHWYMzfpl1kM0FzooDxLEMNi1E3oSuPsRuBkdb1IZgCJGPVDGGKBzhUwsogGCIs0m1Gbgzoe/W5Wq4CmShZScO11QxDuRNGoIlT1w+MaFOFzlpQZOcrrz4XaqRSEGSQYjkcp408bqvvdYvC+oSrr38qsNXh79AT8ggeAjlnrafWIWJEGhvyc5evWfPweSI/iJ6hZ9Rp736M6xJ1AoedPb2fJXXvKFFOcy39hcDaR8SlVdYdFSGonNlfRvsCxlRQGnZ4jkrplCsa1yblkmOi/rCEPaT4EkS4LnZWJUJnmYtytLXRN3KSsXfUpCB7AV4+ZOmOoKxw96sJkpL5
 XBhmNeTp
 cYc1apdWmjkUDtKWQtS4P96caH/gymF25YAXCwidUgyGypK79O22T9aosWRl45uHNCQsmfGo15ac9NqNLm2TtURqSLZ8StmTt//7AGtPbjq9hism5iiaLLpl+rfNonKtYJtrOCZMNNs1suyk3esWarKVEVeeRfGcVabwm5JPNyBYap8ikq3PM3kSWC8c36q6nWwlCDm1jtByCZQWpdS7zeAT8rFgTglf8O3OLVE3unPXyAOCJXsaWdyRlraZJWdscIgRPeEO1QX1ijdfpLFt7iprWtRDZmuvD9UfG+d7zKXAiOyM33FYTXHnF8oRWjNUBI/LFtS+jAXRL8i8RN8dTnmR4yCVF3iDuaa5LXuikcd5qw3UpAkpcyomG9ijRUh3dX+tE7bL2UvpkTAa7KLO2rcj2aIbLZmBbqUPRANPOVA6n/EMR7YEFNHQmsDzgh2R6qOMLt+bqDWn3xj2uPd618XMNrsNXhDhbrAyIsfBgWwIsOpYkr/Sza9Dc6zP3qwB1Uuus
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 23:50 -0500, Chris Down wrote:
> Hi Gregory,
> 
> Gregory Price (Meta) writes:
> > 		placement_due = vma_needs_placement_scan(vma);
> > 		scan_started = mm->numa_scan_offset > vma->vm_start;
> >-		pid_scan_allowed = vma_pids_forced || placement_due;
> >+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
> 
> Hmm, I think combined mode still needs the force pass, otherwise for VMAs
> that are not placement_due a bunch of work that may be needed is missed
> (like placement hinting faults, PID history updates, the starvation
> fallback, etc).
> 
> I did a little test with 64 threads and a 100-200ms scan period, and in
> that case affected VMAs take 16 to 23 seconds to come back in mode 3
> against a couple of seconds without this (or in mode 1).
> 

Thanks for the testing, i'll give it a look.  I see some sashiko reports
in the queue as well so i'll wait for those to come in.

I think we're close on this though.

-- 
~Gregory


