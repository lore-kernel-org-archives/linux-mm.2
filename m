Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3DF3606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 12:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJwe4Tv2
Received: by kanga.kvack.org (Postfix)
	id A7F996B05B0; Thu, 31 Dec 2026 07:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2F2B6B05B1; Thu, 31 Dec 2026 07:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 948466B05B2; Thu, 31 Dec 2026 07:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2AA9C6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:35:43 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A16FCA025A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:35:42 +0000 (UTC)
X-FDA: 85604224524.19.FDD3957
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0C990A0004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 12:35:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJwe4Tv2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798720541;
	b=wd++pO3GrY+ZW1g0+2MiNsv95Ewm4Cq11J+Z8iXguGLh7a2R1mrgLMfCm8u12si8SggKdE
	wmg717lgh0bwznx4AshnvTNEZxT35DzkdXoCxi60YMPYNcPrhb16gahsCzJjMIteobcExT
	DEGsnIB/1rE6PyiM7MSyYc3rZLVifxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798720541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vWvmwSCa5fLVEUqHb0DDjNEvemT5FDxMLWw+6enie5g=;
	b=kxt/fn5iB+ZElYzJP+7de/829cMNbPlery1fJC/slIcvQnG+/Z6enZZ9JQpYP6q9IIqs5V
	YikPKTrGhlx6jKMa7OpkaZRt2MPHvDS82yYuy8ZPcbRVLktTx5qMrbHiq5GQj8rAw2gOzT
	LX75zNfdyzM+9TZL8K/iyzZVn18C1nk=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJwe4Tv2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E20264428D;
	Thu, 31 Dec 2026 12:35:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F391F000DB;
	Thu, 31 Dec 2026 12:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720539;
	bh=vWvmwSCa5fLVEUqHb0DDjNEvemT5FDxMLWw+6enie5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJwe4Tv23dP/s7FQ9cGxwNI4iIBEfC7gl7XIyFGreUWCnBDBMHfIJ0WG3kbC9yJ7C
	 qSXH05xr18JM+6x3CN/dDGRUrB18UTDukizOOVIo6pAE5HGgYNOMnYckLktVq337LH
	 QMHxNa+nS+1ZrQ8JsppUcre75t8EPrbGRC4VElD3lcnYmmV8TqfbYYPAXXi51A1O0G
	 4i2bF/xfs/pXTm4npSHgvfXWpOAHspBFDvVBn5aMB5S+M08/5NqOv5mrMPGilQsoxp
	 xXHjz0XZTETB/Tiej+TZZOgoqU1Yo5n8MGLkbL5V9J5Y4PtiLBJ4I0VT9jXiNbkDPK
	 GK4NsWis6j9zg==
Date: Thu, 31 Dec 2026 12:35:37 +0000
From: Harry Yoo <harry@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Alexander Potapenko <glider@google.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Message-ID: <azZLyKpvRtwPqmam@kernel.org>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Stat-Signature: 4qyp9xhymfh6f99ybdsthtsd5sg77iou
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0C990A0004
X-HE-Tag: 1798720540-182849
X-HE-Meta: U2FsdGVkX1+fJxwpJmjWs3zrGkXOiSuQPKu66p5cNiigetx10MmL8Zub6Y/KwARjdv6TVd9u/+EQ0d2mFG8K2iY9Wkf3p1QIKgrIYMzx/gHUSBYsXQxm3LSbtmTsH9I0cc/3JL/Xq3yZ41ZyJ+LAKn8g4UsjfC6RMFh+0jmb7D4g6XZjM2/kt2SW1Do3wTAFshabLV2TepYoMYK7VLTfz4waQjY+LNkPBSvTIUOFbLud6ljQTpF+gwmWDGqeWDqwj0+pCE2i6OBU0uZF1kzA4qF4LmiR/iJtfkdl6myJ3ZOxXfyIEVxt2fBVRdCwJsETrEVG5t+C54RQ1Y+YvgYGVXLJ3jpbs0nS7PJ9/w7Ag4E+0vbwyr13M0g3dSKmAOnvg2Uh8SWdcJiaCrYHnCOwM5PbhoZK8BP97W8u9nMUKgD5oX81S9FoX8HRIQ8ayMua01v0up5Gq2luAb/2Uz6/Ci1ZXiv5E+rYmz1v6rjfJfZqLEDg90OQJBHwfwr2lWKwy6UB9uJUrnyzPVegHb3xUw85uSIjoSRMOTPLM9qFhd5a5hlzujeoQh00b1zm1elG+1/q7KU622hbOkN7xa8M38EXluUXsN1JyZX+ZB8BespWoaPI4d/6+Ox0C63ZjtJG+JDajkZ3Ze8ZUyabSGsVMyO5NrM5sZ7QOflLalKHFrKQp+8SHpcLF/SziYsZgSdM1+DqnlaInvzOBAU1bacaidm+dcWwJ3pI0/3bDtjplWD7zrqkCssAr5Qd191feaMaFolh0aiX35mb3CQHpI/1qDl6piloY9e5l+hI6mYl4Z7yL1jawZKfdA4O998xfleUS85+XIuUmadFmh3fK6++A/Rj6g1COlF51vKm4OsrHtFeCLtdo1JzG0rHLwXawCcMP7ccPX0kbMyJ+0f8iKk7VIjxxqhnloB9GtEuI0fGLzMwc+RJvDW86sTPnsNhIJywfOEZcC8VYtjsaIlFEoe
 ATAILL6v
 bJ6jFPWrrWQHL5vMl0dv8aT8OPGfsdVB+HYzerz2YCMDa4DEONKJNqWqtxoMt9purr7ImpupbBHPA3m+yOhHxQvDy8ZiZWvUNOkGIChVo7TNxlFmGbsi3g65pZ8cE2eKbZq+E7z/M0VzYJ/owrfPq7ts4lES4BUKKttugGsfChL9HHkCmarMOrU4C0QzA20uOtnqILeWKoD2O3ZfnyeDnnls4/K4elsQvf0pN9QPWxjL0wFiXLc8QpYFKbFUWJSlkV8jsMvc2gMMk5KSzNsan8K3yPl99RGChJxEmEmbbmMNW9YO9bRQUNzn/Ly7jildrLMeIioEtRnDxHxSBj8zE9fYpz5EH8AQsLqQJOF9OirRmEviKQVk+tCrnU8ORVoTPyO6XknXCPeoUpgvsaR5hJxOo7crYBrujeZgf5Iq0kI6qz0fX1Nj7xSR81z9oKAqKjiVqsJIAlnJtCBTcZLcN6zePRWMi2CbtKhCVhQcAXfBI7CJHwByBWTi/916bkFXW7q0wka/imbkP4P83F6yoYW7yqEuRF7yuKRI30KFDr/s3YBVuCggJeJ+Tix9neKHy9dqE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:36:41PM +0000, Muchun Song wrote:
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
> 
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
> 
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

