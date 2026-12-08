Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AE53606CFCC
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APtUFop2
Received: by kanga.kvack.org (Postfix)
	id B8D4B6B05B5; Tue,  8 Dec 2026 12:46:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3E7C6B05B7; Tue,  8 Dec 2026 12:46:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A55256B05B8; Tue,  8 Dec 2026 12:46:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7C1D86B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:46:24 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0657FC012F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:46:24 +0000 (UTC)
X-FDA: 85521545088.21.A6B27FE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4CF74C0015
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:46:22 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=APtUFop2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796751982;
	b=dgVB9h9obZLZ5AmCaJT9TWTzyWnV1Dt0Hb3G7rqEHIAYcS5V6jejYuX5GQEY6H2mY5sJHM
	ggSYuuQkZ2hoqsRnv0LfrfYutVTq2uXKVNBpqoNM/NTl+Ufd+syJSu1otpuoPajdBi3Mdc
	thvnMTNZIqSXTybrNAoOI7LzStGRKyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796751982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xOVh8BebMV8aaIKYluSONLW8wyZix34KoSycGDqisAo=;
	b=wkBBhXsjUYEqMniFCZbKT6UvtpGeN6fTCL34iwmCnntMBUqkpKJKKXV+xtTQYNIe2Zgg2s
	jOym/q0kcLqWKU789XBMLU275lhTA8+mby+72uC/+WpcuXKuAf1MqbMcXH4+RVJZh5ytYC
	6zDe546/X+6Q53F5pPI4fZwA/6xOq2A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=APtUFop2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BE14441B4;
	Tue,  8 Dec 2026 17:46:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8F81F00A06;
	Tue,  8 Dec 2026 17:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751981;
	bh=xOVh8BebMV8aaIKYluSONLW8wyZix34KoSycGDqisAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=APtUFop2QBZBiuURYnYGwS5WU9Kzlm3fiR/AePRUNfrSMTHF5DXR1+9UJiJ9235V5
	 ShjoUOVmmW/8T4ZWEVUB0UdRRhCo2eexed7TyY8jtCferGW7Nej/Rvw8Q8NAxye/g5
	 Fi1rAzQo3qaT2C3ppvRGXxyzJgfkEOvjlQFizQURJaYov9pFZVj7RlWx6M0C7SdKRg
	 K900B3Z+rnqX0Fxsn5L/3EN51yrQozBkKvyic0XYnwXiBNBKb4jcuVALSP+/lX3nPw
	 rZd1eX22uvcSPMWhqaepmkHMO5KZT8786XnxriSpPJ4K5ck4PGDOyohptzOfuXgpNX
	 RFUWr/E9aaByQ==
Date: Tue, 8 Dec 2026 19:46:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
Message-ID: <w70kCZ1GO7HQGFn@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
 <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
 <20261205090949.5bae6070d8a30e7da4617535@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205090949.5bae6070d8a30e7da4617535@linux-foundation.org>
X-TUID: e1YFVg2xW1OM
X-Rspamd-Queue-Id: 4CF74C0015
X-Stat-Signature: 9haozmmpdb7kgjnkjnpg37mz69y8jbea
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796751982-782433
X-HE-Meta: U2FsdGVkX18q6DLSNrfnfYscwG0EXw8w3wtFbmTDD206GXgxbUrTA/aYksyTqfAC7HYqfAi39/wG3kdpB1loPEAoOhjuvw/vF0+NRAJ61KCmXRWnvFpd0q8f0P5zVtM3Kcnu0TCR7cuA1/x0ZEdUvcCyty/g20lIZ5YVQGrXYh2gbP8B7DzHHhCX/YtOzeLqToj6mog+gMwwjnHignKekltok270S22RKIhaA5uedSi4aWJO5Wu4YBP5iz64HTtlw3ttqdqtRejKhOFDkp7qravymPUlPqj57Q+YZr1t5YY1tWvChn61qP/Uywshxf0P0WUCmFEELDDek/5UGKtj1NcJZHupQ5YjmyvixLNwvJEb5waQnyVwdhukgYs9JkOVxSTy2zRIVtRm9nla2mZVmgeUbHEpm9XX9nJWi2K2KKN2Xu/uBPWJG1WabECiYKlrQDQ+9kVcyRH6q2cGa/YFVZWlMdhJpL7ES3X/Wyv3NSS7ZOQReLWKXatAhiJXYNd/roaA0r8sOtqfB6gYDpqjKAdJm+lDIKTh5/X+lSJlEsBC87HVFX9ljrKGg1D1Oh+ETC5SXOazIj4G+OlgFN2YU2NGrfdD4LGhlmYpmPEbnUmZ1cGy4M3c/DmyaBATZFXy+eXo+oIAhQhBHNFxAKmkE+edBwZO5AjC+MDm1r6Wx7ghkqq+tOcU94d9sOZnrJBjudovjW3FnxLna/dfHurr7a64MpPzYw7LoIVz1cSjS+3JlHrOMWKf6KHihOudVEPBI0ZJxvb7iGa7j/OA9Rxom1EdkJPvqmK909jM8ifKCgxBLbXuYOrZ6WoudK7vILz2bz35UqxsV4b4ykwIp6SX0c6MwEqnnqHQHi80pCOOuJ0OxYftI3bs2t6neoMvxa8/jnaKzIegCJwOyk0Dy5FZQx+a4V2xMEFB9RjHZ8PmbVKaUXLRveMdyfdiYSwBj4v0W1CJqwtyaeHUvKGtTeg
 CJv9Exc0
 2Etdy+slCxJwkVdyEs1i0AtcycNpJfyiQdqEEeAX+nOtv5L2UoetG1Y+yZCxxu14du9ufQaSH0OeyxaIEwS+YiDeJytzx/k/cr+B1chwhDITvtNr+Kiv7oRNKKq9V5JUHNjYmAwtZiwB8lMQN2v+Mwrv0JCi3a7UMTps9ge9VfDgJocrAzSpDHdxh+fHNzO5FQsk1xA86+kp58y+4K6qs0iSdgIgM35E9FFszpJtZ/U5VEg35cdtFRKMU1mgB4hudn1238PyvtiCiI5CrqMweKjuOPLUlq1Iwyi8rkNeRkWMP3q/pZG0as56n30xbnDTowGjW4uaB+8iURRAkxAUt23s72XuqjTkQyy3kwsWV+3qGEwwxt3wd3pFtGxcmlgaaYDG1N2a+KVV7qM/nESJ3RnEa9EfbXOaMcKe3mn50tM65NKxkcLXlqiu6bX0WLmtWn9ivCDFxtrMFeGyz4JvaV/eoTKmNHbI6ygat7dtWQay1pbLNF8VxwNY1ZWeMXojQ6Cb59kwmwt48VJWbDgz0GGSz2BK+bIHCxzzo1vkm++h6TC8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 09:09:49AM -0800, Andrew Morton wrote:
> On Thu, 03 Dec 2026 19:15:24 +0200 "Mike Rapoport (Microsoft)" <rppt@kernel.org> wrote:
> 
> > uffd_test_ctx_init() returns on errors without unmapping the test areas
> > it has already allocated, and userfaultfd_open() leaves the userfaultfd
> > open when UFFDIO_API fails.
> 
> testbot hit a leak after fault-injecting an mmap failure.  How does
> this -fix look?

> --- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix
> +++ a/tools/testing/selftests/mm/uffd-common.c
> @@ -90,21 +90,29 @@ static int hugetlb_allocate_area(uffd_gl
>         void *area_alias = NULL;
>         char **alloc_area_alias;
>         int mem_fd = uffd_mem_fd_create(size * 2, true);
> +       int ret;
> 
>         *alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
>                            (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
>                            (is_src ? 0 : MAP_NORESERVE),
>                            mem_fd, offset);
>         if (*alloc_area == MAP_FAILED) {
> +               ret = -errno;
>                 *alloc_area = NULL;
> -               return -errno;
> +               close(mem_fd);
> +               return ret;
>         }
> 
>         if (gopts->map_shared) {
>                 area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
>                                   MAP_SHARED, mem_fd, offset);
> -               if (area_alias == MAP_FAILED)
> -                       return -errno;
> +               if (area_alias == MAP_FAILED) {
> +                       ret = -errno;
> +                       munmap(*alloc_area, size);
> +                       *alloc_area = NULL;
> +                       close(mem_fd);
> +                       return ret;
> +               }
>         }

I'd prefer goto err_<cleanup> rather than cleaning up inside if (err):

diff --git a/tools/testing/selftests/mm/uffd-common.c b/tools/testing/selftests/mm/uffd-common.c
index 82af2b2964b23..6b4db5a1c588e 100644
--- a/tools/testing/selftests/mm/uffd-common.c
+++ b/tools/testing/selftests/mm/uffd-common.c
@@ -90,21 +90,24 @@ static int hugetlb_allocate_area(uffd_global_test_opts_t *gopts, void **alloc_ar
 	void *area_alias = NULL;
 	char **alloc_area_alias;
 	int mem_fd = uffd_mem_fd_create(size * 2, true);
+	int ret;
 
 	*alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
 			   (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
 			   (is_src ? 0 : MAP_NORESERVE),
 			   mem_fd, offset);
 	if (*alloc_area == MAP_FAILED) {
-		*alloc_area = NULL;
-		return -errno;
+		ret = -errno;
+		goto err_close;
 	}
 
 	if (gopts->map_shared) {
 		area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
 				  MAP_SHARED, mem_fd, offset);
-		if (area_alias == MAP_FAILED)
-			return -errno;
+		if (area_alias == MAP_FAILED) {
+			ret = -errno;
+			goto err_unmap;
+		}
 	}
 
 	if (is_src) {
@@ -117,6 +120,13 @@ static int hugetlb_allocate_area(uffd_global_test_opts_t *gopts, void **alloc_ar
 
 	close(mem_fd);
 	return 0;
+
+err_unmap:
+	munmap(*alloc_area, size);
+err_close:
+	*alloc_area = NULL;
+	close(mem_fd);
+	return ret;
 }
 
 static void hugetlb_alias_mapping(uffd_global_test_opts_t *gopts, __u64 *start,
@@ -341,7 +351,7 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);

-- 
Sincerely yours,
Mike.

