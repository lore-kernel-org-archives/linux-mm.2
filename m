Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87AE0606A686
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7sH3GYY
Received: by kanga.kvack.org (Postfix)
	id 8BE096B05B3; Mon, 21 Dec 2026 10:32:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86E9B6B05B4; Mon, 21 Dec 2026 10:32:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 784896B05B6; Mon, 21 Dec 2026 10:32:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D3A76B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:32:58 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CE7C9415B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:32:57 +0000 (UTC)
X-FDA: 85568383194.15.D139B5B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1B71580018
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:32:55 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R7sH3GYY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797867176;
	b=OVn6py8JBQpIAHg6raE8JcM4O4aVcRZ+2ybOaQTE+l1a+BWVTVxdX+24wkldAJHhQjW6vh
	VTrF10U8xxSZbvq03Www2lK2z+hTF5TDZwTTeptybJG0s0nM361JC2v1gbCSmqnk/tUFPL
	YER+e7Z0DZOXiiW6ubGf8f9uUlnYAjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797867176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1OWpCqYajrJ9NMsefk66EyT1VmiO25pOjhEyE+kei8=;
	b=Z1AwXLPLUH0Wg5dx+jhpVuGbABlC/4uefUUFgb08FmAGDqN49k+pQexXDlWdtHdGgPHwBU
	rG4W/W944m9IiPK5bnj3blOWiAGETy9UTmFFQ5wvTkEiPb8qXdVd8yf+wigH84We2Si+qZ
	NYQqNHpo6N0L/CXW4muulfIjOIh5FDs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R7sH3GYY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FECF44736;
	Mon, 21 Dec 2026 15:32:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED91A1F000D9;
	Mon, 21 Dec 2026 15:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867174;
	bh=H1OWpCqYajrJ9NMsefk66EyT1VmiO25pOjhEyE+kei8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R7sH3GYYYr5BH40ujECc4evy0Xpv+9xNNU5bbYKKa7GFFw3bHnaycr4juaWghCzlp
	 +FIYja3/8nwBZIDyTqxk+ICra9xrRQ1llCsBgKO11yvZyakYQYUXBQ6KJjaDrO4K0h
	 w0RMMFWJ65ux9P6sWAnDSMEgvV3yv+IdMy0j/gqzAEmY0X+4zXLF9ag8H/F1Iv2omp
	 DG96TiN6tGcrsS+vIK8WCjWqlFwKTgRr3FmZsvfxFrYAoCUlGYaFSVKa4932XFR4ps
	 qDkinx6ViCTdP1hXCo8dAUyYe0VPEoifWgMW8Y6RokuKetVz8+Y2N1KBToVFNUYS6u
	 CBgeh6NkpDXIA==
Date: Mon, 21 Dec 2026 17:32:49 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of
 charge_reserved_hugetlb.sh
Message-ID: <aylGobRm00YAyHTP@kernel.org>
References: <20261219172300.1922581-1-lylin1023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219172300.1922581-1-lylin1023@gmail.com>
X-Stat-Signature: ac8b5ubjbimcnbop1skepmt56c3z5x3s
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1B71580018
X-HE-Tag: 1797867175-860889
X-HE-Meta: U2FsdGVkX18ALjdj5DJaUMT04NQw2BXoBamsCMfuAdUqpFj/p7wSRYWnsOv59jSmF/h0wT9MXFOo7XvJVL99Sm8KfVkkuGdgjmgQ7AuqL0IZVnqtIZ1v9d0Hc84NB8Dk7iCbmPGe0zGeZ5YeHZPZBfbz4v7dZjVc85OCbk4NjqU7z9xTGSJV8RiPgrglXgMq7o+SrXdGI8v4Vzd7D53kRYoh8vGbJBBuc1eE+x1/9jzVfcZI5Plfb+kQljGbxyCJyLE6CjXHRBEQfc1t1rEprxpAsgnuERuxMLV706rh1rboXN51OCSOO/XrMTWhpal7/IRvptXAuSVhdNt8qZtOcIE286ZqeXerXY467oCZhC6F0gC0sVx90BPht1iu609SIUDU7kmiDGQWvvHY8fnlPueJpbx0yrNY51gD3iiTkntvAo7VDOQtkNS8qKgTbDT2KMgBqxYdHYKhSd6cuKt9A83yiI7md8cg+1O+ErGKyEHudfondWvlUmxnhrEShKOqS72sh3r4hBiO6NJrE1lGKThPHhLYY8lefY1UyCV6lq1TutrC3Uycc1Zo3qWpXzlR2AULbDkq/yIC6BL8jQUSkin/c7t09FYYVkygymbYpF6r0OdzNj1azG7Um4wIGWFvAYrqk7ir+xlOE066sXpq/MKvMytoru0JQp6qsQwopXNQUkWsBTmSJsYjHNLyMdqrpevc7riYOj7MFTlB2CBo3pgqgArwz8nIXgp1tu89Qld0fkymkHbf67+Mh1s2ODIINl6UYH0cACtUwISVekloy37ng73lWYInZFJec0rAO2Hzj9GeLaxIDg8QCZvUMXIUGhhIy4TA6xSpMV8eoLpSr3eGSVvwyazk7TihY1JEANj7MvtTOH0eEYw2+nE/UdzlxdL7JESmIlUs5vBgSaUul0fG0gRPzhLoTz2nWmnnCgBpMZ4quUgbBI9SS/kdLEWQVUkJftt7WNuyp9zcEZ7
 pFqVAsml
 Vms+ORET4D9RNBp63u4A6izUiZzg3oFJ46OH66CgNLES0sF1JqnXj3a1ustHHnL8ydNCkZgv0omP/L8VVjvBbXHFPKO67UIdLDKdS/91HMLyhQg8rg32pbwRdndKbgNMlWarG7xHImkZ9Km8uGUFXtqSqcI0rQfSSIL3uIHg9ssAYgRlZk98e6v1n4uRtxlBGd2IlOIqKk1PrRont28HzfFQFolPSba+bNoqte9yXHRiIPKaqadsiijijX/II8HTyIwES7QpbsTu1egxprYgZvMTGRIFlKI8pnib2caoEETqAxlE+ix0mpfDIlv6jSkrOzZKrgB3yAccDFYvTADAzM7ekHh40naXvuQ8FJn8D0MEQRtV2v/yj7PHUa9prFevwkHw4BUI1rns3aSK3YnQb+k1GXsPsnsM9L29a+voALh6ORGkeaOD166c1VyqMFO2ErkCpuacn0BTSAmtCdSdwi57EkWIdYQXeCj6koc/+oGhGn+TZFBffm4Q46phDH2csZaipRHq0+piJGpjS44tuQlHT7g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 01:22:59AM +0800, Kurt Lin wrote:
> charge_reserved_hugetlb.sh takes about a minute to run, which is too
> slow for a selftest [1].  In the same virtme-ng guest,
> "charge_reserved_hugetlb.sh -cgroup-v2" takes 62 s, while
> "hugetlb_cgroup -cgroup-v2" takes about 0.6 s.
> 
> Add hugetlb_cgroup.c as a fast C version of charge_reserved_hugetlb.sh
> under tools/testing/selftests/mm/, wired into Makefile (reusing
> tools/testing/selftests/cgroup/lib/ via libcgroup.mk and
> tools/lib/mm/hugepage_settings.h) and run_vmtests.sh.

I like the idea of rewriting the test in C.
I still didn't review the tests itself, just one comment how about it's
addition to run_vmtests.sh:

> diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
> index 973cb715b326..bbe7094b9b0a 100755
> --- a/tools/testing/selftests/mm/run_vmtests.sh
> +++ b/tools/testing/selftests/mm/run_vmtests.sh
> @@ -318,6 +318,7 @@ CATEGORY="mremap" run_test ./mremap_test
>  
>  CATEGORY="hugetlb" run_test ./thuge-gen
>  CATEGORY="hugetlb" run_test ./charge_reserved_hugetlb.sh -cgroup-v2
> +CATEGORY="hugetlb" run_test ./hugetlb_cgroup -cgroup-v2

Do we need still need to run both versions here?

>  CATEGORY="hugetlb" run_test ./hugetlb_reparenting_test.sh -cgroup-v2
>  
>  if $RUN_DESTRUCTIVE; then
> 
> base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

