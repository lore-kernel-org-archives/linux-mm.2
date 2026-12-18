Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9AFD606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0suvVT2
Received: by kanga.kvack.org (Postfix)
	id A07906B05BA; Fri, 18 Dec 2026 07:06:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B8866B0602; Fri, 18 Dec 2026 07:06:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F6A46B0603; Fri, 18 Dec 2026 07:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B97A6B05BA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:06:47 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9FC8A1401B5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:06:46 +0000 (UTC)
X-FDA: 85556977212.10.AC25F15
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id D6E704000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:06:44 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K0suvVT2;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595605;
	b=dE5QkqBSkjH39jaSDWSLk+g2hCDSk/lDwoQXE79cYf12yQeMQlYgK9g/k6NsrRfCpv4LLC
	BdISTEGu2eyZuWN+tHeTJ4xK9zBDrXSZkOhBFJQ2840HxblJNpxAPS4dbm57IJFfw3tv0/
	rN4w6c4RDS+9U32TsFad2I9xtbJByAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	b=FMUqZh7+C8hz3H9fkWHGHnF0qkkqAuWuUGZguAMLEG0oRkMHtOMINiiQT16QCh4QX5SYgu
	U74zcccduukc+AMCWUEGOHe+Rq/8xeQuWAsU8/XTZVboZSUI+6m5VC3q8pfkxV418vXL5E
	Mol2GZdacoqo9zk/zXigRFyYkyhnG/4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K0suvVT2;
	spf=pass (imf04.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D507041878;
	Fri, 18 Dec 2026 12:06:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791381F000D9;
	Fri, 18 Dec 2026 12:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595603;
	bh=/7wxswsyIdLkliCR6GHUuo2pC0+dvr0C8jvDwamrU48=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0suvVT2xkNMiv2mPpbKpHGac4uXFrMaPE9tDMif8yhaJlPkGyF77xjopCykaCF1R
	 N4bWVS1sbSsGQ8tT7TlU106y1NsVF1b9JD3OlbzvMtJ69AEvYMWj7ZZcEM8n3U3vSq
	 isnJLRbdonifW7BL9XKuKAY0SMIkO8x2ug7KYEKe0X0UZGnk14ZEQGLPlwZ36uc+cO
	 93T/h7tPaVUQzyYYO8dSKF86WmNdA3/bOaEC6gABaWDgf4vJSn9lT6NHASGI3jkYCQ
	 2fObJktS3qnjmeI154FzJRUkzLkWOcQ7rf0aFt+VBK9aaTcL+CjdMpz/Dx5P9LZLPp
	 8iWTQOBKoTYXQ==
Date: Fri, 18 Dec 2026 12:06:26 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>, 
	Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>, 
	Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Suren Baghdasaryan <surenb@google.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	John Hubbard <jhubbard@nvidia.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Naman Jain <namjain@linux.microsoft.com>, 
	Michael Kelley <mhklinux@outlook.com>, Roman Kisel <romank@linux.microsoft.com>, 
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Jens Axboe <axboe@kernel.dk>, 
	David Howells <dhowells@redhat.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>, 
	Dave Jiang <dave.jiang@intel.com>, Steven Price <steven.price@arm.com>, 
	Rakie Kim <rakie.kim@sk.com>, Mel Gorman <mgorman@suse.de>, 
	David Rientjes <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Wei Yang <richard.weiyang@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 05/28] mm/migrate_device: account KSM zero pages that get
 replaced
Message-ID: <ayUhuVK4JlQ31cbJ@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-fixes_core_4-v1-5-294d43c772ab@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D6E704000F
X-Stat-Signature: pf96h41k5n1m7bahzqg3ttmuf4q6zj9a
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797595604-650907
X-HE-Meta: U2FsdGVkX19v3PNjCT/htwgn+gJI5kXp3Zdbu1QdeHtyWT8Jviuk9ZYVtR9mB50KJVM5GPUc7hs62TlUYKsK0VgdIYuNAOT0yDxgul/iQSxSK6LKLri75y+dQvLlOct7oNavGKzjzdNHuMorJFwhyPKYk7BU+IgdNYyDVwI4+QIyBnllcghFKMVn4p7GayK14jzz+UBOxc2ReciOQivFethlpnxzFqprkL7VBAFfHyoBuivs5q8/+AaZv0vHFt54JxmJ32S5nSABIPeIIfP87Roqyr+KZ92P/bEbQr4/e8ixBkOPmJ9Rv/3Adk2OvqhTSp9TbOuR5HX5oUfn4KDNzziRHZWRxEaodW3PcLBnEmQUVsN0AfML91WdEQwlxntEC1UxQUyYhR05XiD6FaIX13yzAFActfNDciVGt47WONh4KxVHmVa0Fz/DMo81XT1eUuOHo7p2yItFsxpFq0SDjmJabADFbdZRXFOPefOHcVSzCTVx7xsGbE9NDcxOE+EXMSSUUI+baUU0aKqMbMu4kmI+K7cKpnrTZNqAjxTeLbbgLkQmOPSWgCAw2FnkyHkO6PLw0aDrpat1UdM+VaWBtaGwS/aE7T2KyKvRIeB8SJiv/nF0rxXM3G6wHtSO2fiqKJLPHG6DC5ndLn1fIL3v97T+dJDChQm3zNRG7FovueDNM82Via/4LTdLKkf8Ww75BJM5bAKQbNHA1ZykkVmkBrWed3PKV5fOIHTWmrbvn7njjvttcHsBe6cGS+WqnSIVvLeatteegCF9MdLazkCeYKkHznT+4xm3R38YEp2bRGiNdJ+YPmRGqTGr8jUCC23+g7S42qvKEz9svflWLjRtyUpzNO6uQuSx2K4NMD8mlgBOHbzYQUs2ec4qrrZGD4MS/2nwA+onQ7MaVzlwKHQleoVEzF640mNTMzEYqGOAdadglsYuxvwig8QYQUJbcKo7rw3fuHPGuTGf/7KZhGV
 GueogPH+
 qCm8XdiJY9FvyQJBd76ST9WnBuwrcPm1sHGxW9BxajHpzjdP35mP5ClE+9bdk9sUEBPsFLUTkd7B+dVVzvJNQrYrt0kLXI8iIiqdtc/T/B7kYpA6iR2WLUVwUO6BkG4feNMryROWSXcxhSqWS67ZFkdqz0YQulZu67lzg88O1FA1L9gW1sz//tFFW/Qxjto89lTHOwfaTYBWPP8+TVP+rIE+9r/ozdZJGzVc4AXAYuFSfgnoOIaL/fJu348v/P4zFqDZHQfNOs74BI2+D35PWhkiiD6Q2dSiopV6h0rrMr1a5a9kTJ7hgq6Kc4DV+HyAwFL53DAb4Mt2HmhQDzbpvCnbf3ohrt9NkM2p4/RsDhdBIeEoEFMqb6HB37I7J5BWijdYTAQfqap9+GYquvWKNTf4A8nrjfzASTJEscqbyf513p1Py+zOO+eFRSzXiZDMbYERrErRHF2uFISGy3PgXAaBAHpVbSScD+0PxBMPMAUuKCQIxLA4vuTyINsUbOE0vFyYs+Rmg4ZC3s+omwPGQSe/MmCNrRToVKTXaAIVKSuo+/YrC78UKAhw49JAB9zszh0iOpPntg38oduiDmauZWMh/GqKO2jrgYMRoeyD+j/RTFmFnvyJOHv1JY3LeiH+E50DG0QVC7/IgzEd5aDcf4D3ug/N3Y7tTuZjojd7PYz9x4cj5lfPuldfIPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:05PM +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_insert_page() can replace a PTE that maps the shared
> zeropage. If KSM placed that zeropage, we don't decrement the KSM zero
> page counters.
>
> Let's fix it by calling ksm_might_unmap_zero_page(), like other code
> unmapping / replacing such PTEs does.
>
> It's a shame that migrate_device code duplicates core-mm code in broken
> ways ...
>
> This has very low urgency, as only statistics are affected. No need to
> CC stable.
>
> Fixes: e2942062e01d ("ksm: count all zero pages placed by KSM")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 07bf84f6a8f38..e5841f5a3c39c 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -5,6 +5,7 @@
>   * Originally written by Jérôme Glisse.
>   */
>  #include <linux/export.h>
> +#include <linux/ksm.h>
>  #include <linux/memremap.h>
>  #include <linux/migrate.h>
>  #include <linux/mm.h>
> @@ -1180,6 +1181,7 @@ static void migrate_vma_insert_page(struct migrate_vma *migrate,
>  	if (flush) {
>  		flush_cache_page(vma, addr, pte_pfn(orig_pte));
>  		ptep_clear_flush(vma, addr, ptep);
> +		ksm_might_unmap_zero_page(mm, orig_pte);
>  	}
>  	set_pte_at(mm, addr, ptep, entry);
>  	update_mmu_cache(vma, addr, ptep);
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

