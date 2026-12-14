Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C62A606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXI3o9iL
Received: by kanga.kvack.org (Postfix)
	id 8B14A6B05BC; Mon, 14 Dec 2026 17:35:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 886AB6B05BD; Mon, 14 Dec 2026 17:35:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C3D36B05BE; Mon, 14 Dec 2026 17:35:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 537C96B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:35:33 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7DF9A85FB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:35:32 +0000 (UTC)
X-FDA: 85544046504.08.E6A8F3E
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf28.hostedemail.com (Postfix) with ESMTP id 968CBC0018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:35:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=iXI3o9iL;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287730;
	b=WugTRsnzsBggqLkd8WCA0vLdTTCeRaOXVknAgxqpoRmkEltS+BojBB7+iMSsbtAWtkl4ma
	h5YqJgkoSP/HIv+MO5wPSNyKJcTm5A8VL0DesBNT0+00b7QfOZAdgZ0yYx0uqIiXrKoBWs
	X4SPmgtQ2iTNwgHXYQInaMR71be36IU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287730;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GKv/GuUTUHJGesynyWd13l6FZCRq80KgP/8chA+f1j0=;
	b=ddiwRbjqroHf0jGpdTuOi4PCi+0Oaiii2VKjDTLu1V4TI7QyHsgLpBQZYNd1RBIMr+ACvV
	6v4GjOFyC642SQ25X2iuCoHYprM3uV3n31WeDS0zbNh3FbxtI+lXJqdUaV2CLKWOnF/j4m
	PJ4Sj/ApytjOJSIJBnc1gxjpDhBkay0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=iXI3o9iL;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf28.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=GKv/GuUTUHJGesynyWd13l6FZCRq80KgP/8chA+f1j0=; b=iXI3o9iLaausrSD+B0FtqlQ3Rw
	H0yhvlm8TPkJPWGwU/0Nt5kYg47bhDMRI9kGZWlFQ0KP4My9DOhBb3PB8sfkEXgLfiz+B9+/SQWHi
	MN0s6UrZpWKPipmwInv/L1cezzV4sfs2FXNW2N083+EaUe5ZZVi855T2VPD0uGVU2DlFMdMTVYcMn
	TbXHN7DKDXPpOm7ZcfH4kR5ROsS6LZFZl1o9sfLeeFRpRne27Ezhvb1RcKyZBPV1Vb+os6Bb5txxf
	pnDg8ufJljfrwJgIQjgwo8IwDLs5r0Opncmq+SuXoangYBl+jF6eiiaT1nK1UwoQeRCWYS1cBbJPw
	9g6rS7ZQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdk-000000094YS-44dv;
	Mon, 14 Dec 2026 22:35:29 +0000
Date: Mon, 14 Dec 2026 17:35:26 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, 
	Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Message-ID: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-3-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214174009.95841-3-ekffu200098@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: s1jspmjewzuaad4tx3bquqw8ixt3dkng
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 968CBC0018
X-HE-Tag: 1797287730-995079
X-HE-Meta: U2FsdGVkX1/Tl7J/ywQm5YLb79nCns65uh5T/hA5ynAfzfGq7apuDQeK6clS/u2MgHu/VxXA6S2r8qGt1hbbWedRUYNIzrWikuBvPNOXOnAuktbzYks84xrfJQSzQrklISdq4FU1AB+g31WfpO/lYFKDwWqYEw1XVC9u+drdWaqd8FYHCdQoTKvS2mOEHjHA1/Tzd32BO7R03QZoUgn00wLJBjLkdMo80f8HaJnoEE19MFHIE/yjOou35fGSHxHdhr67n1q1x1QRi2StkpfEJmuh+8KTtbsMNxA9aek6RbqYuwnxz2DOdfyNKYwvdHI6FbVnnLZ4EvGcSNv1nyE+xJFTV0Ew0yQJ2AZ9N+mTlFaurjaepKV7mwvHf+JLJWw2dg0Faf8xE91O8FT/yTbUEh4b5GFm4an84vzgFeKYsI5GAq5oSAWH90a5619eDMaV8scjcKqspriprNz8VANbNf/+u/CPSGUi2HGD8UVicCSFMZgyo6/KmmnORKR1oVp+48qc+faZWMI/MdNxhqEj7Zz3h9zVIipKVUxb1F23szPb7z+PH4k2ruccdHMabTrXhBxl6mT9P3DlFDdvEOBm8n9QDv7vG/ESSTybkKSLzhwrvULNA387PZgVCVvjUHPDylu+tevo8PTKLmJN01WK3PJoU3OPcim8g0+4WM2cq/2nChG2Lpx6sjUhaCxpbDANvPKNxq0s0BV7rIqZkk/nbbOuMOKL/aIcj7kdpUy1tKLE9vPY652eHs9OFf9f1pvu817UMqW+sDDlvt057AsmNn1P3xGSwqshCL05uyBSMD88jO/wZOwP+IZj57OpOF7kKSKB8y63zoZIJjrcotcrlZNSGkebaCzh50Hrdpa9Vr4Vjgmz/+5FziD3L/PLOJaBVadiLVmdV/JfilAF4eVNKBv4+5WsST268UzxA7TfH3Vp1STjnr6ZO6XQVcL+fiSFyF/ukakRwSpYPHsqkwl
 wz0iqFoM
 JIGf1mjsRxzNMNeE+SGjBiTFQeVQtP47+pJTE6reMy0lIuko6mipfrUm8DgBRUiU8lYS7uwd8uTdaRACjRbNcrZMjb5sLfUpsDRVidjT1AHitipxearN9AbBTi6oqeUKgz5m1+Maup7Kfd0TsNH+npAfWFDKUcOxEa+X2maHeirTA+KUKNsCZ0MSVrTh+W8t384myw0MA8r+Q2rcrEoh+VPMNEcu71HHZbqu+qqFuYN1idp3CXLf5FC6/TC1WFFD/cgm4xPUbAHAaSXBMLKAS275P+LBGCOXapKJD6lgCZgAZjUX73YIrpyTVTsgvgjmWXUOCPBZ9H3JLahHH91fAU3ue1qbKpxLZxhwpOznG+mY3gtRCgHHo0jVnU5hWEvDkKEzVb1JRLDQp8eZgT5243VHOS49lZ9YXMLvhuYayk4c/CCZ5zjJdgKW3ppCTRhw/6r1/sWVRHNKw0kA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> reserve_crashkernel_cma() prints the requested size, but the reserved
> area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> 
> For example, crashkernel=128M,cma on arm64 with 64K pages prints
> "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> 
> So print the size of the reserved area instead of the requested size.
> 
> Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

This just for a backport?

I think this conflicts on mm-new?

> ---
>  kernel/crash_reserve.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380c..84b8d31cfc55 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
>  			crashk_cma_ranges[crashk_cma_cnt].start +
>  			cma_get_size(res) - 1;
>  		++crashk_cma_cnt;
> -		reserved_size += request_size;
> +		reserved_size += cma_get_size(res);
>  	}
>  
>  	if (cma_size > reserved_size)
> -- 
> 2.53.0
> 

