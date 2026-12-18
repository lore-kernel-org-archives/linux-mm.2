Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 661D1606A690
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjWjbda2
Received: by kanga.kvack.org (Postfix)
	id 47E476B05FA; Fri, 18 Dec 2026 07:01:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 456476B05FC; Fri, 18 Dec 2026 07:01:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36C706B05FD; Fri, 18 Dec 2026 07:01:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0CED46B05FA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:01:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 848D980736
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:45 +0000 (UTC)
X-FDA: 85556964570.20.04DAA1A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id BFDF220017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:01:43 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DjWjbda2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595303;
	b=oEuHqp6/c/vIufaHYmGSKfpw304YSZKQLYSeLdmejHVGen0X1wJZ+TMwVSlQOw1CJUO9UH
	/doNB0XZm8TQcP1+fpZRylxFCvoNa1bRRUfHXD7QRqnWUJH02Zh7YEr5GFfm93W4xQyWwd
	GY7QN1rWZ6u2hkYvLf07RGTQpMslJIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mZysBODb691KI4Ek4QX0GBfjYiP1bdbF+DL2FvmSqfI=;
	b=aRyP1Uf3qaiiKlpXlmL08lbFpoGzAPdvhZWf9Dstjarv+DitwlwqbvD8B5mQpUBKpqE2By
	3Yg80TfEZwH+7p9G4SpkE0qxR44NbDiuYCCKQ+zaBi5grzr0oIUOIgOR8PAIwU4HOMdkfM
	SQ7nzl294+Q0kM8HEHfOGWcVjariy/4=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DjWjbda2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E234F447F5;
	Fri, 18 Dec 2026 12:01:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6F541F000DC;
	Fri, 18 Dec 2026 12:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595302;
	bh=mZysBODb691KI4Ek4QX0GBfjYiP1bdbF+DL2FvmSqfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DjWjbda2+Jryhcogq+kIv+V3LJftavr8GCETChuDc4M3BttlVmc0nsXaHKIt1m0G8
	 Jq78/5efCGEh+f6rPfojSsQuhOCi6RNHnw7XJ0K8xIsAy50bR3dvWUlixGxu1iSybV
	 /gyprIo5hJsQRbDWbuTvaAaTo8AVnLBPvaQLvl3mOQf0Pgcu05klZ37gOCa/Pq20S0
	 GOZRu/Ky32KCtM/PrkS07bgk+ckPHYcvmoDlD1opauohmoR3IERcbnpI2GRmY9q3KK
	 uuJ6hDMYSGpzZpK69mVHrPc1Ixk/ENj7eqX1LAlfMnUQXKOpZN1WjuekBnXCyEj/ll
	 U2TjDrhcCTUaQ==
Date: Fri, 18 Dec 2026 12:01:30 +0000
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
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 04/28] mm/migrate_device: reject unaligned ranges in
 migrate_vma_setup()
Message-ID: <ayUgg1wN56rvloCj@gremlin>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-4-294d43c772ab@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9o6smh9biacj6y8qkh6dtn1pminztabk
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BFDF220017
X-HE-Tag: 1797595303-848980
X-HE-Meta: U2FsdGVkX184Hy21piM4Ue3Zi857loAWvW1NAaEJOZKri5tvzSEDGU9KT9agRyCKDtDTJvcPIyqrL9Rzro6tmv+dUoCySVJOo/DCrM5ihqEnXQj/3wEb8biG9ALQEbTHU6yXIGXT5v297ZS60QDMxq4hKVvmVhE3VRJTQy27KSShM4fvTjVTuazKP3aH1CFvFAqOcVISmzsDU3xAmMle3XXzWE//hUIWafjwe45YjOJPNnU9SacIKzMYG7RN1wuF9/lcuFZ3hwMpSyvglzzLfWSYZfZ3NO5dagqaHmfBdcp8tRWOc8rdezgF2n2ACt4NrDnEjZAFtdABgiaMU8+iSrb5pGwO2f+qTBBLrFvVlLBTNHf8uRcZxp6G7OPyqUAMYwirlYE7cj9noIIkq+xcu/DwMWsFotgT0uAu35wgHNUS3JjjfC913QlLV+Hw+p510oY4dFLtX+08YcngtXL/y+sU0BJI82MTNQt66TTeM8tHjHS0t89py/6Y4YgsgQUsv6qbnjb3F3nymEb+WK0oSgvjZoc+1hsu29w4Q+lca5Mj98Ii+EMRsn8ny7epor5sId8kVOZvFPtDMaf0I8bv6xz0BIzHWv1VA4gXGdcg96Pk+zaL3wJen91nJ5IC34fDZq426DHb62Hq8fm/4IBAxnnKy7pgjfPt0SFZDk8he2EyqXJR+Mcm+RvtwZXQVqpBj630DM6lZTAZ5hZtALnj55zKUTnadE6zOEKMd9MxANJG0XbF17fYXHJIqfXmyBUXRoU7wcha3vBfYcBjTqNpU1tRn/XI5XtKr+gbK/SWNa/zFTURMm/wUCpn/2qJAw644JlZZRluN8tnQbeFlnKoHS0GhVE39FAT27P63/HJ/SOnmlFYymJTQOsrVD+8qjSN2C7tuLSuNMbxzlDOjfLM3Jvhws3GfDHRp+XvEZ6/Kn3l9SNIrLYcWbvGJWL4NPTkoRF+TogBr4g7jQySbGI
 626/NH7C
 Lfu+uKHx0H500j11vdz20issCiaqWtYrzXlBFwNHqOPlA6Oo8kkPYBQvs2aUWf4dAN0IGBeDTc7S8XVJwYnHwtxzvKg/9kjcl7cMeMYtAVsb/yGXFNncYOyVhyZCPKOOfAxZkEj4n/otpsW6BzaLSbSB4K5XSs/rshGZ46MvMGap/Z+ssU1qvx/aVhRCN/LU1ajMvo8T5mqteZfn58puCPag+Cu+k1A5zRJGqpNg75GqW5W7BAyWf6vjDksC3L2jRasPV6fKyOk84h2GbEqsiJY0OQse3BWJ7dseUpP2yPVHc82evOSoUUFzT/m4W5iaUBnAFdeB1VMkQi5GnexMODk5m/IPU3AvTDYUogpOzOBYH+zChUb/dMezZesuvtWI9/dkJe12Ss2EN+GESONebxzeHSVFqUJGnUzrKn7CSQxnte5ymlgo4XCZH6ktM702TYM+GidliSoMlMNBKW/KD5VwXBsG/++WcrVEO0N4I+xPDo3HrjJ0ArR7/7nlYGsMMr8FwHmWYvhCTK/A2GK7Hi7YVCGIKkNeHFybVzsQdtZPDMnF9wn44++x04hdW0tURjJTXE/+9Gk2PddRjeMQBGwzsDsWloUIIABQdlsrHeJBvNO6M3gGR1AefDw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:03:04PM +0100, David Hildenbrand (Arm) wrote:
> migrate_vma_setup() computes nr_pages from the unaligned start and end,
> but then rounds both down to page boundaries.
>
> If "start" is not page aligned, the rounded range can cover one page more
> than "nr_pages", and things will start to go south when filling in the
> array, as we would write past the end of the caller's src and dst arrays.
>
> All in-tree callers pass page-aligned ranges. Let's make sure nobody in
> the future stumbles into that by just rejecting unaligned ranges.
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/migrate_device.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 4f2f9f5576005..07bf84f6a8f38 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -723,6 +723,8 @@ static void migrate_vma_unmap(struct migrate_vma *migrate)
>   * Returns: negative errno on failures, 0 when 0 or more pages were migrated
>   * without an error.
>   *
> + * The start and end of the range in @args must be page aligned.
> + *
>   * Prepare to migrate a range of memory virtual address range by collecting all
>   * the pages backing each virtual address in the range, saving them inside the
>   * src array.  Then lock those pages and unmap them. Once the pages are locked
> @@ -785,8 +787,9 @@ int migrate_vma_setup(struct migrate_vma *args)
>  	const struct vm_area_struct *vma = args->vma;
>  	long nr_pages = (args->end - args->start) >> PAGE_SHIFT;
>
> -	args->start &= PAGE_MASK;
> -	args->end &= PAGE_MASK;
> +	if (WARN_ON_ONCE(!PAGE_ALIGNED(args->start) ||
> +			 !PAGE_ALIGNED(args->end)))
> +		return -EINVAL;
>  	if (!vma)
>  		return -EINVAL;
>  	/* The migrate_vma page walk has no hugetlb support. */
>
> --
> 2.56.1
>

--
Cheers, Lorenzo

