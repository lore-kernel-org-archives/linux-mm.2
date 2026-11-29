Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92790606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 12:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=dIDUdSZm
Received: by kanga.kvack.org (Postfix)
	id 929BF6B05B0; Sun, 29 Nov 2026 07:44:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DAF46B05B1; Sun, 29 Nov 2026 07:44:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C8A86B05B2; Sun, 29 Nov 2026 07:44:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1C3B06B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:44:45 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 61FF6A0538
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:44:44 +0000 (UTC)
X-FDA: 85488125688.01.74B3C13
Received: from outbound.pv.icloud.com (pv-2005e-snip4-3.eps.apple.com [57.103.66.134])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5CAD420004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:44:42 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=icloud.com header.s=1a1hai header.b=dIDUdSZm;
	dmarc=pass (policy=quarantine) header.from=icloud.com;
	spf=pass (imf03.hostedemail.com: domain of zippermonkey@icloud.com designates 57.103.66.134 as permitted sender) smtp.mailfrom=zippermonkey@icloud.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795956282;
	b=5npnZhfivznl7WFWKgLGZDrdRcwzfRF8+rp/yjsE3nBbJtOs+wlEU0RljrfIDC5qFKvqaj
	NuxG+zUfwKuasCt+IlExo/K2LP69Vfd+MFpGiSPxguRtODQhs4INklkUZ5G1WScAyhfLSn
	CMyQaqvWi2KoRaXDt6x7KXM7K/W3lm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795956282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u6cPYL5QLKiHNc1Q+sams+zWMi81f9S6+RXyKGefoN4=;
	b=uW5FNUayfxW+/zHKGmczkUMqJCzhzDqFtvmtI+nQX7MN3U8NsoV8UfDu+VeetZdYtv1yOz
	+xSfbkEe9Sum7d3PCI6VihCELdmFMyKdZ4D/O3R6b4lQreRiwzsCSRQak7SY/V+CnSsROv
	7RiBX5GrtQl51gJUxhrnKZxGon2Q32c=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=icloud.com header.s=1a1hai header.b=dIDUdSZm;
	dmarc=pass (policy=quarantine) header.from=icloud.com;
	spf=pass (imf03.hostedemail.com: domain of zippermonkey@icloud.com designates 57.103.66.134 as permitted sender) smtp.mailfrom=zippermonkey@icloud.com
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-0 (Postfix) with ESMTPS id D3E651800368;
	Sun, 29 Nov 2026 12:44:32 +0000 (UTC)
X-ICL-RepId: 01a22755-ee5a-7d89-bb39-7ecadb4d5b61
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1795956281; x=1827492281; bh=u6cPYL5QLKiHNc1Q+sams+zWMi81f9S6+RXyKGefoN4=; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:x-icloud-hme; b=dIDUdSZm4Mg4PoUz+qvnh8f/ga5xLyHtNpmP/SiZz/MZKLzUBP+kZw7kh631BsdGqoUbWPUaEznU69dvTt1DlwvR1s64GrnNVHzGxOMbajd+tTuNDuAIbZ3Qj0gvFweAnyOjkE4kNqqMY2XjZOdaKUGEKdNyEREqnaauivR82QIsiItildf9zoeqNwGfnwJ4Bf57TQMMYDgYZAd7qgf75fau4Kc0Mvf19+CwmPyo1rzkOMIKpCfSPqsPJ2YKashcgLS/4qF2hie124I3jMRL0+toTbxfQktOFkNx/VRWRXrizpxQ/CtjxT6rT4UjC/C5Kg7Q/qWhwnlu8rqzaG1skQ==
Received: from lima-kernel-dev (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-20-percent-0 (Postfix) with ESMTPSA id 608571800173;
	Sun, 29 Nov 2026 12:44:19 +0000 (UTC)
Date: Sun, 29 Nov 2026 20:44:13 +0800
From: Zhang Peng <zippermonkey@icloud.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Cenk =?utf-8?Q?Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
	Mel Gorman <mgorman@suse.de>, Sasha Levin <sasha.levin@oracle.com>, 
	Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Hugh Dickins <hughd@google.com>, Axel Rasmussen <axelrasmussen@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after
 the deferred TLB flush
Message-ID: <awwcTWEJ1-XHj4mP@lima-kernel-dev>
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
 <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
 <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX2NxKa6CNAWDo
 EV97DmLYSDE4oDx81Wnst7OMnczILm8idje6wv/manGemdwrB7mlVfzfIG88rTr8Pq8WTKGuzPz
 lqYo+P3/Kc25H12tBef8ssrHO6bh73fFXbIK4YhpEKA+V7sV8Z9ubyJCkiG2DgYWheoGDBvEOVM
 RKWdpU76Va6oxpJxwHXI8Q+YqRy0J2zJ880w5GZ9qGehRmOee9nQKQIdeCesmND1IUYsPNn4Tmx
 nxVVUBMx2vx0wHQ6yzTuvScCr5EEU6XLwR9UHfgCIGhvbgJwkhZaVPcxBLRnpGkoXyZ3XCPk7R7
 WPLpQptdtd1G0u/vqDEdr8TziEmRHav/WfHdWMAGdJPOw7N6VQ8MrGPGe3HIak=
X-Proofpoint-GUID: VUQW6M4wrO-qwcrhcQWgCkLE1CnBL0Yz
X-Authority-Info-Out: v=2.4 cv=OaYNnRTY c=1 sm=1 tr=0 ts=6b0c1e36
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10
 a=x7bEGLp0ZPQA:10 a=YE32fvk_ji8A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=51JdnUhQRHFq8RItG6ly:22 a=097KKwwrKN4cL0VgThEZ:22 a=DvyWIksCyp_UTWZjF88A:9
 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: VUQW6M4wrO-qwcrhcQWgCkLE1CnBL0Yz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MCBTYWx0ZWRfX8AlbCihrDiiM
 H/QlJdK8+0Z1VYMVYY23FXTW4hyY50fqo29nQTWtVR0tX8WZkQ47lGoblwOkgg+pOCO9+j8u+N3
 dABcOkgYzXmijoF7EXuI5HWr63Vso8A=
X-JNJ: AAAAAAABuJT6F5+C1+6fX7W3MnD2U3YbHaZ26uNr1+Gph/QFlXLy8l/6asxUfNOQ3VQ3DW
 OHLQdjB12VoFhkwKWVF4hdVRrAe0UnI3Cq2nqOvwUVvL7rmj5xfMteikfo16ICEckS4Rr2
 ULNsHBh9JEedDpK0TFjsbfvUuuDvTkpA9A0SJ047q/IFFX74s2pUbdG+N/Og91IzXzPuHa
 uVmFYyj8hCFaMJ8+QtuE/T58x/NT8SzNLE/Zk3tX2lDH0o0JJ25PjwuWPk2vzSXaMuAIKU
 MnuN0KnewZNfWKAyrFBcqdFZ9vCV+gVH0MFAnDTpLd/Fids5LhQUu7lKKfrlnOPZrPh6fJ
 LZQGwwVl0KlT59oStAbHBxizC7Dut5izlMPAJOzyOAIc7X2aJRXY5RcWhOCorCuunN2uQt
 yYxWI3e++66wQBVYwLcvTESzM4GwuOWocydGfmq2pmlJBAk2+i/m2iptJPu6fysR6dmKEH
 KZunI2MTsQ9zaAhXboZVIEoI4HgJXtAPksUoF7YpcrpzgdvucKeLKHeQ+320REgoPRVySN
 d3AnhKnnRqRdtRhk5ob4voc0GgF/pnPILKad3y+3QglJpNCY7MOccvlb9JXnu1k4T2/eNW
 JdjSJXFYS00/AH3XQ9HruKs/2B9WvEa+i7F2fe4NhPOVX8wV7FC72mjRlErcWQifueykTM
 ZZXZCwj2rWuWzKWtrJlpDhTPTSgMeLQPFxD+KBTVlaj82yiuAtY7bxxxlkKpnRVHYfXzbr
 iIfcJ1OnaRlYVBpL89Q7PyMqOhhIbC+JO5HaYjqJ7USBtjbGewW3Nxqq0Aai9Ty7b0TDwZ
 75m6lQTL7pkvUzMJDK0iRdDKKdtK0CnQB06snie4YNf3jVg/UOpD2Z0bwjy0MzjHqtKj4j
 bu7V1f5SuXe4HNsfu5EMGUsIweRphD90T2n7Hlykmbp5u00x9viJ639JnVROHIoK3uRNSy
 4ZAliiK9VQy/nqY7b/++hsHVdC6aNivqwOs+YP17cMBbiAYMXHo5Fb5f+WZf9b6ht/lDNq
 UO1EgHJvPHf9sLjBNsCAB2pE9sHa78RYG9BQ7uL/qFmY3FKvIkVPz86X+yYP6jJoySsO+f
 R1EbKK1MORlfWrlEXpKPQcCMXdG0AOdj27mgMVCN0LMLUyKfotCSTbnitiFI4qD/ClqWJI
 m/AVF8KonSi59VOv3O9/U1RbchxeLZ5hWhlaHbqnvSai9AUAVu9ZnJ/9e+YR5TMEML1zv+
 Hhw9dNTXDaMaNxIenN6Vt2qQhYQqAN+/Bbcf0PfJ56ww48zQjtyDDQOkwKd+gC88n517x/
 BGPF+l+CKecgJEnTxafymcghY7eBedaQqX90t35+H7vK0dpN/CgrTkSGm9i42K6ujlmoe7
 pkTZFuOA0dmK3If61UEXo59pKEd2pBY/CRBtxNaTdoretbl7ds0wEAOy1SGZZF684w8DjI
 fn+KOGZ9qXbALpt3ev9iUq8AiH+86J1DCSBad8fzb4Qvq1T9c3Njb30jAqA+AwiRVowU9x
 1bdTNFVg6by+aIN7KZeSB4TZxyLEGLty+UaAhAr6HxXGoIAlx4m7Ki6IdrClRgJH/ymLkJ
 BCs35IQolK+7CzsNQMqtb9LEGxBsxHAapVAR7PNzBk/laLlADLHBPCsskNfE7LM9O4eQDf
 5sX6/Ss7AatyKxPoy8+iOp68okHZ+0Bgq8+2OiQVtyTFSYUSP/sLi2yiWd2J2D+an3l2+g
 QfXZCQQ/YpvuWBVDihzE5NxSkNUY4v+t6sV2QWAT3j4x9U6t+cpqZoXQWOzmBVBrw=
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5CAD420004
X-Rspam-User:
X-Stat-Signature: aqbp43dhjuehsn3fw8e6ow3wz3re1utt
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795956282-163454
X-HE-Meta: U2FsdGVkX1/GtBecQquv0rHOf1Xqy5BCHyH1+oUQNiB1YvVmAxI6gx3TfvAKwj508eQICg9k/93oqNkbCR8qHMmMrGKc13BgLAXi15a8dp9s8FawpoVECT1mNEz927e37Xff+lumeH6v2rI2EyFUVw6FpYhB4Em9HAfd12VL4lhIfCEEZHms0RehPuJjOI2Dz7Thh0+r9mZZKPOje//7mhgEubKBPji+oXgZw9HjChFuSZQ91g3AGIZhBg3tqA7NBxgLhD92AE34hLOcqt0ZGlWNlEoNZgN1iMW2b391zbK1DKImDgvr5ScZ6SLdI7FPYfHweVjlj5pBVd/Lm1nsyzCyRfIGMM0/TEhYdvyTrSIs9jn07q6hrnrjX52in5kvRCskP3uUY0Fes8lzEGL7ZEGItPWYatCTnaXOnPTDd48ExwNAHPO/HJVHXfDOortsg3pXKTYRWkSHKWIHbNomIJLj5uZDVEEHJD1+KXdgmp3Da6XLnTUts2LIRMzGtyoL8ZgAIoVQ499vfqNXhOGeTvUCL4nKxs+/ejDpWPS3iSmXdgoDJZaLERb9pmo/iBZajtrJzJaeOm7SxBijE9ZsxOHDdKCxJ02bgT5rDxPCVsBIG6Vug8lXqzG+rCATQBeIA9VBPSKD+QjK6rRqETJcmVGaseMXXCJ20gzlOeYpqMV8KDD3aGVPpS0mkbitt7T6Nxhy1k+FSfWTSxSqjNHZtrGfeAvwCrfhUwtDDjTSlsJOBkPrCi60CJewVZb7Yj03VYzAg2NQcw4XTVp5eRkn6GviQeGyAeO65+Qc0TEWnY7zdcWOxGkiNLWBLr2dCrB1jPO88K0DYBm+t2Rj77tOVzOxf7LClgmExWx6yyf96+lgoZ6LJ/6lQTRnwR83zJfkZgbaf2dGC+V9+z1o4FH2BmNKyKkjQ4bR1dQgm9uLZQSX2WhLITtc/iA7aLbs/AuDsTffa/di7GdCBwcet4M
 Ky260uWx
 DVTdrvoPnrK3c8m5Hib0B1ZQUyeqdgJa9diX35/Ml9SREOE6ux8vJrMrvSRr93nN2hoqNSzKNwEIu7ftH2Tov6FDTlY/ZyVkNsnyMttQ9Mhn4f9dJYIeEuQIVZt4x11OssEx6uj3zCJqWh8FRFg5DFB8bmJ/2Pa878HEYkx5+A90N0Yk/k9VkUNOgD2Ke+WjjDtG2g7n0+gOMBNBlZbE5MR+uOtJaoMsE0VaX5rFu06Acrjpmyr7mSwRG9DPoSQSNopbyu38eVOAGqEizzW8Osr5iy4ICgXC3bV5OnWlraBTAKs0mvQXPpBbLaOVyoGyGQr4FRk64VKcpS7i/oz4mQyKwsxYCfTjjSjVaENLCe3WVllQ4fgLM7+Ix7MgrmKsnAYdK7Z+ZdcOVGG8yASMMUDeCIAyGl8D5nYco5Q2ciwZVEgpuQlzDeRRil5dBAeUmsrmNZJKXODtuIn5zHSkg15UcWYtKWmVijCMqsFmgaiI3OwtxXoZxlTgpJs84KCpO4anRzze1WxUiWXAJk2wXeKnv4SOT9XSAdv/ukYFE3GwBJJRe91gq2WVuBkltw05hUHt8FBa1fRY6R+TvKZ9SVZhhA1Mcwmhh5huidV63Fxc5cjPHQrHDUx8zpY6RIF5kOhjTLT6Asm0u6lSi5yJldWlIIf7b1YStccVAO15T2g7tCv0ltuja/qgFX9l3DQK+ULrQsXPt+kZWkdqsYcPex+rLvZI0+OE7Qpzd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:30:19PM +0100, David Hildenbrand (Arm) wrote:
> Yes, please do cleanups on top once we have it fixed. This all needs to be
> separately cleanly into stages.

Thanks for working on this, David! I agree with getting the correctness issues
fixed first.

I'll rebase my previous cleanup patches on top of your series to separate the
reclaim stages more cleanly and reuse the folio checks where possible.

I'll also look into avoiding unnecessary folio unlock/relock operations and
evaluate the performance impact of keeping folios locked across the batch.

Hopefully, this will also make it easier to unify batching in the reclaim path
later.

Thanks,
Peng

