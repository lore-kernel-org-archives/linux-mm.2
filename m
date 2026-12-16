Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B77B606A327
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vxIopIov
Received: by kanga.kvack.org (Postfix)
	id 3DD396B00EF; Wed, 16 Dec 2026 09:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 366F36B05B1; Wed, 16 Dec 2026 09:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2557E6B05B2; Wed, 16 Dec 2026 09:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F2B3C6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:02:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 589821609FF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:02:17 +0000 (UTC)
X-FDA: 85550010714.25.FDC85D6
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 656F610000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:02:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vxIopIov;
	spf=pass (imf05.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797429735;
	b=xe72yVAzABz4Tpz0P6ynaAZOPtbhRv3tQ5NwLG1vOdbdtXb/nQTRSVetusshZhhQ7sQb7Q
	QtQffrUpyVP12ke2ZZv3XzcOGDb8+S/TTuuWnu6zg3SM+YGYWZBeTLNRGAwGB6SRvwHzXD
	xpZbJZT/l0Y2UZNH2FFoMa1QaZyNvDg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797429735;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OCM+I4IvDTbrYpoejBiE9CGeWa9WQj7iUx5fh9SPorM=;
	b=DdCzT9kV8Mow1wJMmaWP5huQzMJZMdfOVRzbJovoGUb4aDYfOe9wJqoYXohqwuUuMfR1f+
	SOa8bL9Ho0XioG+U9qDfb6iGvyfpcOM9fEODdCbsFi12kcA6Pe0lkN27spoWec2QWqULdc
	ZOWU1WuP/ISKSeazEVKjoWv5vFWbDcc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vxIopIov;
	spf=pass (imf05.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 69B68143D;
	Wed, 16 Dec 2026 06:02:11 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EF3A73F632;
	Wed, 16 Dec 2026 06:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797429734; bh=1sPqOeeHJdKjRJIBnql+TsyhZiYUv0ifEGBiCvt+6qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=vxIopIovLnRym9FNv7tJqLNyswdh90qTxV3c/81lLqyW7+6XOGOutFyHArV5r6snu
	 vZpxm3ooGV+5J+qvVSDy1UQ+KyHBQYQMjNxkA3lg+LN5RR9EAGOKEsXFg2Ny7QBNUn
	 m4PSp2Aebj07YF6IDKgZSGF8v3FNnq86hFhzWl1s=
Date: Wed, 16 Dec 2026 14:02:07 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
Subject: Re: [PATCH v5 03/10] mm/kmemleak: use stack_depot_fetch_into() for
 leak reports
Message-ID: <ayKZ35aH47yp9X5J@arm.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-4-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207133807.3175503-4-matt@readmodwrite.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 656F610000A
X-Stat-Signature: r9gk5ozjxnw8sm3x9i69uzec9pfq5ci8
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797429735-989962
X-HE-Meta: U2FsdGVkX18HqlZN+we7wiUrIuCau1zJ/Cx2LCIhVPpbmEA49HttW9D4KVa81eyE6Xol6EWBXBkcb2RcxwZSRxy26ffx/k1jsEinMCqwKDDPGbTYwxw3yyhPmRJii+LbYoRZlvAoih/FgT9qpupom2ZOFOwCvkCnYDqt9npsmcgPeAAlxJsGsGRBdUUmh5UT/OxUBQu+ka7HiYnLwbFPQIkmrGJh8yEbFjLbEeiId5AoiqcYO7zFTtUlJr8Izdf39f3WARTR/QW+m9gh8PRNSTeZce+zCExxaoD+OpUn/1LfIz0wMheoVXhtb+mRs3ah7T/CHozoLxi6rpICX5gWIuC1zmfmQwpjCNEHRp3oRl0uNCzpiQXiBjmlkw+PC2btDZvpkJXmpplqvZWyoMyG/SorhQj0v0/mnkemRzuBj9LK8gt8UkLzKtxsGHsj5A4H5g8lQRnkEVjyrSlVTzptcErPoZN8q60nYjixtVQdOQFxtZ663J8LCsDFjG8nJjJohtnPlLQzxhB+pR66AsGB0veMYR2OPW4fmJS6VMp+jCrAQM3OhcPAjomwNQstNcOqq6vsQDTfZxofm+Ioi8Glul2kjMzQnY8lIqGrUegVz5t4Ka4MzJXnADK0mkJhREYjoFDgaYC6+/SJPWa1K++c4LNtPYG5WXUewP8BSRgGJMlHWhQtSik3s6r7uvTjg9PCRBuM1+e96mpUNW3YQUb2IfmEJkRnVVA+ettojvBRqy5jl/OVpdUnCtgRj9nIi5t6e5WQy23y7c3s7lEWBTzEDLp9GG+NBeF5lz1ykgCb1l24ExtmMXjM0I9SAvuEpAudCd25WEaU2+pIlswgHZU1ZPAkquhIIerF71T4bBjcqB+QfqsWbuaC7+wS7ubhlkzRNKYRUBtd0JIZeEzcY37qRdHvat/hySus9FOpecAXk5MzKdg2MQb/UXCA1Kvj14GYHQ0FTsbPSB+kwk1+/5Z
 jip0zNMD
 XS8jkbSGrjrbFS08/u8HX063vZCXiDzVhhMHRbJXPorjvHazQv0NaiW7flIBvQOy/CLBvMapaYh+GuMQP1EcJyjallpfd4kT+xnW1R5RnGfqIPxUBw7FcBr2iCwldvbLEsYbJxDkNSmZi/61eC+FWDeeh0tUYvwVnjg1sDUGYagVBld47SSyhKOIP1YVGiGJDOPoz8RMR49PFGXUXQm9TTVcRvHWrAcW4qhmKEyyKlauO5M3IifxAgBpoyc69/073UtQ1rP6oXHGeIkC0UJUGx8L7o4zI44i6r24Ch+A6t69lJOsMfVXdNdnb0kQPE3isYy1DG2fBkipPgZHRILYX2rgVvZcP2LETpIkD7iGcwrQBdGQX2AaaHeomdJwlEgfKOGgajLiQGPKmoizfJz5iaFRBH/ASSGvnpEGGGtAv3mBvB5ocL874MsE5r/VKHlBXA/UzZKRgm1iVCW06UVFZaVk+vrSmX3OvRpat/r8wh5YSlsu+2el42hisGUEyEF8J+RPv2BVUuNiXZCts0CrM6Nk4022FfXIus+CGTuYRq3llAeJfw9oCB+TaFEfihzyX2q9TkC5pjjlNwXJwszrMR/3FrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:38:00PM +0000, Matt Fleming wrote:
> From: Caleb Kan <ckan@cloudflare.com>
> 
> kmemleak stores allocation backtraces as persistent stack depot handles.
> With compressed frames, stack_depot_fetch() cannot return a pointer
> to unsigned long stack-record entries, so leak reports would omit the
> saved backtrace.
> 
> Use stack_depot_fetch_into() with a MAX_TRACE-sized local array before
> formatting the report. MAX_TRACE matches the save-side limit, so every
> valid kmemleak trace fits without truncation. Preserve frame order and the
> existing report format.
> 
> Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> [mfleming: reworded for compressed frames]
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

