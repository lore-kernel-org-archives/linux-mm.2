Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D843606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FtCATwT+
Received: by kanga.kvack.org (Postfix)
	id 218296B05BD; Fri, 18 Dec 2026 05:54:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C9636B05BF; Fri, 18 Dec 2026 05:54:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B9A26B05C2; Fri, 18 Dec 2026 05:54:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E69256B05BD
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:54:57 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4A6E81406A2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:54:57 +0000 (UTC)
X-FDA: 85556796234.15.88630C9
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5EC29100004
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:54:55 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FtCATwT+;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797591295;
	b=4Qebk4ObMHNwHxjm0wEy92ChYPa1/08sSgn0enKn4lmdrv2ggtCOUeeSlibLLbaZDiffGk
	jazTcqaaYorvv4jggL2GagI9dp+i6Kt4n8WKY0oElmgQs5IJ73fxmT1nyLR8fYTwioCs+i
	jQNvvOw47UWoVXPLi3ze8Vcb9znve3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797591295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C7i8FZRVvsmkqQAIN7GkFb2/QrQO9P4kVz+70QnyafM=;
	b=1qetj3vPykkZrgEIuHwpR/W3BdyKTlYMh/QU9h9PxvsRJlyZr7lLzVGcyQIuHdQz0pgMsx
	X5mTYBN+as0XBkvn3NKFF5QhcRctyDLvkPTLXOvDskAUsSmaqR8hqxwUCYULYAdyx30wuy
	0p9vLJ5ZxiYy+klPo/g4N1ws20fKQBs=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=FtCATwT+;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5EB28143D;
	Fri, 18 Dec 2026 02:54:51 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A9EA93F86F;
	Fri, 18 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797591294; bh=ZummpuNMj/fi0euRP9+JTfu6udDD0DIE4VZPGq0XZV0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FtCATwT+6/a9oKaEYyrOG/9BIbcgz1NNc8VNVA8ZORM/k/dBLXGwHS3c69YALKwGB
	 2+JykTL/cyllkGeDgOgCA9gYg9vgimu3zjR6kDdUe17ETJAmZ4vvWAV4dSSQk580fc
	 KiPXj38AcOBRestfUxUYppHgRn183SWQV9hhSRM4=
Date: Fri, 18 Dec 2026 10:54:44 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
	Xiaokai Ran <ran.xiaokai@zte.com.cn>,
	Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Hugh Dickins <hughd@google.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	John Hubbard <jhubbard@nvidia.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, Muchun Song <muchun.song@linux.dev>,
	Dave Jiang <dave.jiang@intel.com>,
	Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
	Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Wei Yang <richard.weiyang@gmail.com>, linux-fsdevel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
Message-ID: <ayUQ9DOvNVAOdTAc@e129823.arm.com>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 5EC29100004
X-Rspamd-Server: rspam03
X-Stat-Signature: abtx6jz16zi36a5yt4sdn1ayba7feboj
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797591295-701383
X-HE-Meta: U2FsdGVkX1+XaylizzT39P/x8AoJo9Zodhtr6+2EDtZaUDNT88gwtAcyTcQ+36tMGvc2hz8uJ8qq7jex8fk8HN8czhc2rO92xxxMQtScYlPIvHMNLtAj9YeVFKt4yUTKxSoJQH+8l7aGKbzdF+KMjwfzu6QdaoH9x/nDt8le4G7I7u1Nbc+P7aPh1sIX0pLlErHxP1EV2XShzJYLU7+KoyHgJnBGMNj2HHGWNUvG6s5w6LtJaHTgGEvv4BFfGb0e+K7LUysjB09EH+xiaZy+CkKo+Dy1B3ZZrjDqPKBKBhNtnR9hZcRPiarcCcR8BdPmCZkjqMbpxH2zajGppPNX153JyfTy9htI7l/GO2YbARI/g2M6Dg8/sCktQHfYb7960iKMNgL8cF5fia201iXyCKB9e9rlf7O+Fc69jAejdfirv7PxTpZTkEeZZR61od+aqx5G0CQTjgrBuQC9hIyHIub8MBHdrlkCxVnuEuYfQrB4pfc+rkUhseqDMCEK8fxmPMkI4mIazWRUlU4muSXveJR560eN/sys1n/lY/Qhwqt2OI2aMPuJPauBRkBiXKJkXb+amH3RSXSo6wbxZLUgT1MRxDZdVJGpKtsJWTpS3VyONV9ODX0ivlQmTxkOLGbVm1M435BtU+3WA9KcIJhhOp4oBoWsypEIXOYPu/652dAfgIOzUYh1g0MbvV51xd23idS1fvoOI8q2RuvLJiB3hQogtfV0E/UkYMbzP4hUQK3ES1GoONpZ9RgG03P+zQjiFdvJsc+SBecUhXiGRhbtVdU07STeo5lJEZspuGXgGsYQAnL62BB54QF0TI0V5WZh7uyzNveCk0AF2UujoHJrnZQLv3fvzkAN1uDA6y+uEZ+ziYgDd+mRAf1JNEfoXiHfA5Fcvj8xi/tjFKiAhLKs+xkVFYunQ0aJRi00N3IX6CBodORbL422yjv5BiTmA/OMU5vuNmrie5gklMJx+a+
 0IVJ5VNi
 gLj6t1mSSU/P504u6s3KMS5Mm1mlQKMfhKFETlEFwzruQcUOUqYUHv52tMhZxFxsUEBnHoDeR022QwlfFllggFvQUs+A0+q9i96lU9iPiAynjFBsavx+D6+dUmck4Bccg0kEqvqKK+PF/RfiGvxu2beP8dbF+GJxYMaNolC7UxOG26kH4tFCu4sGLGoC9uV1w/RGiFxhPZ4wOsA/nQBlmrSxDl819AkQMrLv51QeuxaDpoH1wXOzejkPFOG30pOlEwosSEZocc4oGoeNA7hTZDjnpQDKhSnqK9J6OEXzo80S4VrApa4rlAmO2w3sdkQbaX/trvnaug5vJl9MlDs4yygLRCqk8N+UefvxbQGJzwqq7SV2u+FzxTtCJJe+f3I8JA4XKiNEReghSs9FPVy5sYzL4iuX7ZLG2qxKIf/CGd+aj+TZS/jbHxDi7cnrKe+SiJymbh5Rj1hDxFvDBQrqJ5vlM2VyrKYiReL7VuDp2yrekn9IDO4MfuMe54D4iyGwtwoCTLFhwoGPWupniI+qmOSx9Lx9feaGZ7hrVfc5TJJFhgq4eUwkyTiqy23MzyXYh3HrNL+0J5m4J/SAQEfvze0J36OyBHBEL+BX7lKXpLZ5/foht+3d52b4Jfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Wed, Dec 16, 2026 at 09:03:13PM +0100, David Hildenbrand (Arm) wrote:
> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
> 
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
> 
> Let's just stop on -EINTR even when ignoring errors.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/gup.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index c7fa85a4e71df..39eb0eb01b67e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>  		 */
>  		ret = populate_vma_page_range(vma, nstart, nend, &locked);
>  		if (ret < 0) {
> -			if (ignore_errors) {
> +			if (ignore_errors && ret != -EINTR) {
>  				ret = 0;
>  				continue;	/* continue at next VMA */
>  			}
> 
> -- 
> 2.56.1
> 
> 

-- 
Sincerely,
Yeoreum Yun

