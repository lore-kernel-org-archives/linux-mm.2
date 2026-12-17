Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F11F606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=LFtzqEet
Received: by kanga.kvack.org (Postfix)
	id E28B36B05B4; Thu, 17 Dec 2026 00:09:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD93B6B05B5; Thu, 17 Dec 2026 00:09:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC7726B05B6; Thu, 17 Dec 2026 00:09:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4BD86B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:09:13 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 264E4801F4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:09:13 +0000 (UTC)
X-FDA: 85552296186.20.032942B
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3941240011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:09:11 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=LFtzqEet;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797484151;
	b=GekJyCigkgef0uEuXSkv5RBTOI3nC2RE+M0NSPAP1x55tZiFyRt/CPV5tor/IzQfyVn1XS
	wcD/CwamvAVQhmAQHn3Lgo45Cet6Tbdp3GdMYk+QOhcwU0w6G4cJveFcvlquOOB38KUBc+
	wbXPUnwsNrwnZSbm76yFIqNfMAlJcZo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797484151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
	b=jpkc0AiCzngdGkD3r0L00cvMgOOLrum0t2TneXCozhSL2LkhnPF5ELwfDnIa1fAgXeNoHH
	XHL1I4GM7HD6u6aYqfnWYBszwrwbMsXijIXL38ZRWqoiuQ5xZ99j0f47jPwVo7UfkXEXLH
	rNAwjXNchIxB10Zg2hkOPLw82G9fXK4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=LFtzqEet;
	spf=pass (imf07.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b098d8ce5so24278085a.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797484150; x=1798088950; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=LFtzqEetQfStpL0u2W5/fN+lV132wyqKlWMcIhniZxKrDUtBiHt6c96PiIXXo7W+Y1
         MvR2iL8I13zkChMxOGvrJvkKhOM+1M0SbFssQHHMAaaG8VZ7YI/r6lrO14SHMI6l4nw9
         5FO1VaiEst7srC9FfYj3nXRxH/HbDdMLHlUFGGS85A2EZjGM6gmh+9U3k4QvRuMwCF1G
         wjpcN0DGl9+QLnAZGA1nm0BxQWQNMSkLO5QfcmkRCFsnO+WGO3dTLPjLQSkcBxvwT4WB
         NynR43VwSUQHgeJLIR230rUUeLEGHKi5DemaItzAD9Ox7SIfN74ZFoNmdxv+y6E5JwDa
         ja+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484150; x=1798088950;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6EBWTAmh34EI9bmXy780Q8vbCnE0/abTB6Q02wbSmJw=;
        b=jg+ppLlULJWvMIAlB+74sUDbHUAViQ8euSqzwEM3GKOqn8UZiN38eM5xNRkdzLxSIL
         0W/jliU73jFSa4aiOFHKkUg1SGxaLhgalWDdya1QsvWkWH3zIYhaghSBXgF4cyb78qjb
         yoZIBUYDBCTequsbzjHY7emK9+KvImuNAdkXOMvq1Mf1rl50ADNPfD5jRtzd/9/341Eo
         PRH1zJhdcKk0+6yzDUG1CvaPiWuxZXJDtzA6ADc06Qkaif/N3nRzvhjIJ5P9uhHxuZF1
         wFb/bE3c4AqxTYgpWBfq5Dr9hfCiFfBrOUlthKnLQFPMeg+Y4DmCDSras0b7MK8Hgg6h
         yXFQ==
X-Forwarded-Encrypted: i=1; AL+hErG+INPSyjz5FRa4EM5yonkPSPMGY3DKzbyRPX+Jpo+Dbp2BxiwuyjEglwSt+P3FAUjk8x9Rq2RhZA==@kvack.org
X-Gm-Message-State: AB4q+uHM5LeZ2I3HDDITa8okTJ7EOcKtvuU170c+INAbqr3vrrH+0kOF
	SEZYRdhlsT+rvoCzP+2zOwqmEAuyhxlCxfVOgQI0b/HCgx/g2XAoQdy8OFeXZVy5TY0=
X-Gm-Gg: AZFdTZd8Fafxu7m1qe6Fv7cTjcFTBGblAFESvz4n2CT8lSiKAhPiFJy63293sdeEhN4
	loaLFZLyjYwWDrgdbWgGpgHFh8XyTMYpl2sBXE5Bit2hY4VL61k6OdaYtcLLhOvLPAj7mp5GwBU
	3TFOqWvHdIx1NTWN9kJwc+sHcj/I/SEIwJ6hKJ8mz5+NE1+XOcEESzt2eayxmfPOs95VZsCmFtz
	ZSVXb47hJ5VFeUVgYC0dC3z9x0QM3vNCYTZ4w8IN1a6MudGfc/x6h/qFxzvD0cJdB9lzWghT+0j
	rTLdCt8POgvh/NSicumrRoQwYC3hJEZpf7XByw6aB7EneSzvxleZqHs/cKF5q3DSPHT8NqY1VhW
	C56RSUgTRbPLYVljh7q/+zmfye2SnmoFsfSevClCNRfnjoGaoC22CW6bXJVmYyq0NX2S2n0yKbL
	X07p2JdT5Nd+n3D2DJtGTQ+QzpGOvXZ/Kmxbj5kfQgBapw2x6sGpp22dW6+fpwfHhcC3cuPR5BV
	NzMBq76Y2XEoCRQiV1RTUKCoqJsHdAwuE6G4P3EasriAJwGmw0Kp5LxNPLyulrSF91YZULGZHNw
	2n99pKUhzuLskFtyfONCYFGhKmkSODhWRE5LCTN6wOitZ1vadVeTyy4+/AhqWLvyVG7d+2KGFem
	bT20sAsgNgfwUW7ukGQXmL0dC1Q4=
X-Received: by 2002:a05:620a:2308:20b0:949:6193:acc2 with SMTP id af79cd13be357-94f129afadcmr71206685a.69.1797484150264;
        Wed, 16 Dec 2026 21:09:10 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f5a6ac2sm335844985a.42.2026.12.16.21.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:09:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 21/28] mm/memory: fix marker drops in
 unmap_mapping_folio()
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-21-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 00:09:08 -0500
Message-Id: <179748414845.2329398.6883312153432095563.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3941240011
X-Rspam-User:
X-Stat-Signature: kna6g73b4t6uoo753kpb1uijx4hwhbdh
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797484151-324797
X-HE-Meta: U2FsdGVkX19mj0O/zI7oscY6ghQdvP+P5UGYn+czrObadRU/zpNDSI2B9tGIjpJYWhj5bF5ROyErRsbV+q5TMNlNGa7MROVfCKRrWxWa+seafoDrr7jlBFC4igW24Ls0Pc5GT1yBNqREcRlTh+36qI4VVjQjS8p5VfGwLcREQAJZSWsC2li2Lx6NizlgyThLN/wS2uQwWJNYH51fLzj63FMITQRKxp9/JjR4DsikCjUsYo2rrBYv/YJCEceo0UUKEQYJMGeDShzHGFGpGLv7x5XszpUKY0n8uTG/WpRnNM0HNLNC5eMYPLi7zFQzR/Gs3hX1UPEtgajBk+Y68Y207EgETnMKsTXHHSZNqOie7T3TG2f1pe4vgB0vNMIyMkdRoEjHXNP/kzLI3GrHFlTH7t92IIPaYaNsglOr4v+OYrYxb/RuMiBUDgskac/i9aCFu60LtF3lWHs+ykk8kPro/A0wzcHjdnA4jBQ7aodWiYMqqhmIULSZ5oKttbbJcDaAumuSDQ4FflhkbF9H9ycCxwOdNSefKxd6JPx7Au85Z/MzvvjsuUaTIHv2rPjYk4ahApSrj3Ehf/owPEuL8TBs4VhZEC6XXQkgGcEDWRKynLCm502VOxQZO5w109UNdsd3wpg63eqNMg4kVHkSB9JIKtWzGUnW92IwggT7PtkPuQXQzazK5FUwA7A1b9hyNCP5evjV97myLUKmGVQSoJIzsdq1rifLO8XXvUUFIFWTlFLzyW0sfnmYRtHEpCqi5ydzuhlzfyBpuK93RHsmAQhuBiVyC7VzNa8pNytKFhNO4zX7s7hAmYO79E6HMsvIBKpO6GrMM/hU9mnRlQtW2JbVdPy7hMLMhG3mUzQNOzejOkhZdExwGZljANca/CB3M7iCae6OvXiV247xChHeTlH+F5DEPqJh9e5cxdTynr29DUHcLpw8KKtgjODdeeVbP/ZM3hceC1v370Y2pgd3cmA
 f7X1kINT
 qgX85p7hcr3fIWpaMAGHw//vLUKMuvDdjT4qE6PMIQMhRwncaGYRwsrvUTREXwUQ+S2EcegtOTME6MZWOVJIoGFo6hRhf2DmM5oM7q/UIBDlrrWSE9UxEzTd4tT2eRZridh+KL6Jua0DbTCfg6v/Bfj4ZfKmOT/vwpW84h8p7Y6wINuLmJssjmuhtCkuZL9EwU1B2+aVaHFUSM+AmqGW7b64qIrBdY75SYzO56seXkgRDl4uv7N9aKYrN2I72BPZBbcrn8Yi7fUgwg+zDMwWik0KHWilQr6AtXRFbbB0kd1vf3A95ggq1O19YpGypoZnFYExSfpT5v85azrGHK8UQWSdRUUOa4gEO4wbAmj4B7lqGImWhz5yeI1MUeSDFyZRh9XqxjPipZJ/u66iybWBYr3o0Zj4RuHXsu278AZ/ugtplWdSM8lfsJndFVWG65UglwTQraOq4oby7xhGir4lh/LmDF4U38MjwpN+kqLHoiy82npCs0uioFw66MYux6F5IMFAnH1lhdcw8VW99kaEy+f+BQFgtzfn7+m4Q3gwnJqZPPdFe+JWK9coIApySgO3ATClV/HdenGSHXvwjEHvH2mPyGNRCi0WGYpi2P2DdAxxCoZBf2Z3OcSvvIM90M+Tps9JJTtUWyIKInA8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> Guard markers belong to the VMA, so we must only drop them when unmapping
> the VMA. In contrast, uffd-wp markers of file-backed memory must persist
> until a page gets truncated.
> 
> However, unmap_mapping_folio() currently sets ZAP_FLAG_DROP_MARKER and
> ends up dropping both, which is wrong. As it is used when truncating and
> invalidating folios that are still mapped, we can silently remove guard
> regions, and when invalidating, also uffd-wp protection.
> 
> Reproduced by mapping the first page of a loop device twice, faulting it
> in through one mapping and installing a guard region in the other:
> BLKDISCARD on the loop device removes the guard region.
> 
> Let's fix it by splitting ZAP_FLAG_DROP_MARKER into ZAP_FLAG_DROP_UFFD_WP
> and ZAP_FLAG_DROP_GUARD, and only dropping uffd-wp markers when
> truncating, using the new unmap_mapping_folio_for_truncate().
> 
> To reduce churn, keep ZAP_FLAG_DROP_MARKER for unmapping the VMA and in
> hugetlb. For hugetlb this is fine, as it does not support guard regions.
> 
> This has low urgency, but as it can silently remove guard regions, do
> CC stable.
> 
> Fixes: 999dad824c39 ("mm/shmem: persist uffd-wp bit across zapping for file-backed")
> Fixes: f807123d578d ("mm: allow guard regions in file-backed and read-only mappings")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

reproduced and validated the fix, though there are pieces of the zap
code here i'm unfamiliar with so will circle back around with an R-b
later.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

