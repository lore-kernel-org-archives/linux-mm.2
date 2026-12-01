Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE174606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbqqvs+V
Received: by kanga.kvack.org (Postfix)
	id F189E6B05B3; Tue,  1 Dec 2026 07:48:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC9226B05B4; Tue,  1 Dec 2026 07:48:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DDF266B05B5; Tue,  1 Dec 2026 07:48:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 780B36B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:48:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 10E17160E6D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:48:02 +0000 (UTC)
X-FDA: 85495391604.18.6D44023
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 708274000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:48:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vbqqvs+V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796129280;
	b=QYDH+KsC7kl7UoWH0eyPT09Z3lGJrUv5ryXOoIC8uCVga5R7SAJS45EJntyToddOZijb5r
	mGSiQ0tA6d/m7zt78aqu5cNErvp91gfpGZeaG++Osx8PNrAOf+wgAv4Ls9bf1aJ29QS+In
	OP2Vw+5o0xYcZa9JoM+wu+axj6baIt8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796129280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qSRYW8Y0RJgHMuYmlcjPTlWIESBywsg41Y6ccVSVxEs=;
	b=gX4oCAn7Hz0mw/HykvUkHkw/3N/uwUbZflBv529PzNPzkeBr0hXa4G88ck9syAcBbJuP7A
	+Ai0maZfmL9Qj71LC+sYqpKcb9g551Rv7Rw756D+liUYu3oT6iPHBCwtnVC3n0XdF4FaxB
	UTb2zP5e0sGntP++D6v6xV2VrmK0Clc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vbqqvs+V;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01A6E624FB;
	Tue,  1 Dec 2026 12:48:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DDA1F00893;
	Tue,  1 Dec 2026 12:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129279;
	bh=qSRYW8Y0RJgHMuYmlcjPTlWIESBywsg41Y6ccVSVxEs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Vbqqvs+VV/C9YfGOw8dJ5cnV6ntcxMVjBiAz6ShJChL0TXUhjwMnU4tIZQgxl20yk
	 J1FRZtnaM+0g4rxW1TaNh6DytodspuCXzUv9T0Pjzrp+3/80oN5t7YGJP9yMGSJNpM
	 D5IqUzZHqIp+/jkuoospK3Htt41pBha8vFyGUmsQESTp6LX0K0txLY3Wt9fA7ttTm+
	 Qe6EJ1/B7KrberU2JqvUZ6U8DJmIPkt3hsc/Ime50T+vYl9y+MesCnsefboy85OvOF
	 zD17P6NfXIttH8ZF568p9TZJ658UWnKXG2w1mYgq3yiiXVlxzpOQE7JQvSJ2ZUO3pH
	 TxxZZmpX94ezw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zach O'Keefe <zokeefe@google.com>, Hugh Dickins <hughd@google.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261201115332.88194-1-azpijr@gmail.com>
References: <20261201115332.88194-1-azpijr@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] mm: don't allocate page tables with
 the folio locked
Message-Id: <179612927164.21369.2577887215549705002.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:47:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 708274000D
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: scf9ck9ezn44gnytuunw9nbr7rwcjkhm
X-HE-Tag: 1796129280-435360
X-HE-Meta: U2FsdGVkX1/MA0FGAp8qsruWdXGRrxhyXVlE7JBW2iPxN4bh+ifRJ4nA9gNSJqE9hhnSXTE15rmEHRkqk/8upYRKA3yVFAlNNfGr48Sj9iqt9JonETtvVA5W0JKwPnYkR8ROBm4K5ZxuNMOmawo7VHJwIuUxnBpV4QoTB5yqEYI7XqkxuC7NdfHQceKgNrIWTQ4IVz15Ch3jzQ7TIgGK2IJxTM4SsF/SgX+8hfjud9nRHHJ+OVaAe1PD+eEdZGtiOCVNSkaLWr+wPzpKx3rZUXdUlPSfXq3S4IyBC9wqooUINrrFftVmrRczNeX9HPIm8od2meIUI4Mo37CX8xeLiNHa2ZdGPVR9af9El48Br0Mj/Mwkp+U7juOYg/dSNqy5xz4itM8bv5202TOSeKD9QUL8oQ18k2FmWX/zOTDB+trOINmhq7WPXEUpX15fZR5kX/XL8imNkmWKNCPT31A1wK40GCAjKGJrvPdvnUY1wQsipFOiEpIk4YEvpvUHgIk5GvsSi4L1aTvWyhmBmjR5ruBTo3jVO3ui1Y0mGnWR4I2hBs2im84wcrYKtCyGKagrY4ka+W3x2tmlNBPT5EKAeMPDOsCLRUBn1+5b0eX3K72QRrUePLFkuvb2KYtfpE7ZJSHe074/XevfGyDNe6ajxyl18z5/pmOl2lzq1Am9pYlMNdzT6w5A5gv2lpC4LuDWyqwaF4i4hlOeGD2k+JoRkMqVPKMwuvckQ1BN8qKJ0Wi4wQQHkJHYRGVgShmR//7F0izwqgKHCanNwJ8N1giYvwSSgQ1Y4NQO+RoYMAmOzeHgQUkQDf7Gd2ekLHcBwO9t5BSOSSkwOhHCfN9ywSgH4rWWcOLkqsd9oKNlDRKs1l1DYpqrHXdhBGq8ji0VWRU+snnexuFORUVNW7/YTsbLuNHYwTPXfgEZPaQkXw2Vf+caODTVmuuZtHZoL1vczzoQW3HKX4hrQjsAV/5rsZc
 KWfwWt0U
 gf2eyyV9jPgPtYjVF5JhVaTMTDMEkfaa7UZHg9u0qUq8b25aQPEAvWiIBMZuh4aAIrZFbvK6DZoC2b6qonkz7JY91Y0cjwzv0sReZ3zffsbUFijBx9MaLXZCuPQU7b36wFj3qFtOtgFY9xOdjKZqvhw+NAhfaaOhLoajDmxwZwR4jD2OgVHmIIzsUQ0RRQMX0JLpDccpUpqhL6GpfGUGGduw8sLmXAeFevVpAgYF7if22bZ9jfgslE6JeaHfycAHCcc+embfBW1IogpqvDfhqYYuej44d+hfWu714OWvWEn6dXuTfknOq6hnUNKFWoT+eM1ynh8AE/wmCfYh8rGoICGW+0TPjjgn/42LV8dOaDYmGu/XrZPNHFgLojk70l+UnTY4CQ7MezS8xk8O6OJBQqyRS1WB6sYZ8YboWUiHDsEwBP2plpvOexxSPzsFmdpJNxAfxulPUdZ/hxZJvHURtKLz06g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 12:53:18 +0100, Jose A. Perez de Azpillaga wrote:
> David asked for the remaining places that allocate with __GFP_FS while
> holding a folio lock [1]. The fault path and khugepaged still allocate
> page tables that way.
> 
> Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
> Patch 2 does the same for the tables set_huge_pmd() allocates.
> Patch 3 makes finish_fault() retry the fault instead of allocating when
> the page table went away after __do_fault() checked the PMD.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[2/3] mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
      https://git.kernel.org/mm/core/c/5e61c548

-- 
Cheers,

David


