Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A90A7606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cylh34Mz
Received: by kanga.kvack.org (Postfix)
	id AB0D56B05BA; Tue, 15 Dec 2026 07:50:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A61E26B05BB; Tue, 15 Dec 2026 07:50:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 950746B05BC; Tue, 15 Dec 2026 07:50:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2D85D6B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:50:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AE602C06CA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:49:55 +0000 (UTC)
X-FDA: 85546199550.29.263060D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 182881C0018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:49:53 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cylh34Mz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338994;
	b=wiNv/3SllwfKlAQ8I8ePYAqQXbKZt+DTD4uY132WSrlCSuvwHB3z81PnUhsaW5hB+ZVoRx
	T91JzZw/km8MfWQMgM2v9W222xmo11M4Ewsc3Wf1kIiXtgrG8MWP1EZABLXHLF+X0QjzoN
	qlYJCVRwEietWXZc7RfwIEXUFTFK2s4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338994;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bzzYRiSEUN+UpxvMo36JzgWsUGmM8VVsrHn8bEBgcfk=;
	b=PxxzfIFDvG9tYphgvGqaFIi2b9RJGtXzfMJaHUgSl3zDobBSn6xVPVbRMfax7IoTTmFhPu
	bHBHg5Ufysjw6beTpdt2ItM165I5psYkZGQBiu6Hn9AKLLkW5ELiJl037G5Yk0ppFrUnTY
	R+iNo1EKXN+DlbX4ArDo3t6pYXWIaE4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cylh34Mz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18BD744352;
	Tue, 15 Dec 2026 12:49:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B392F1F00936;
	Tue, 15 Dec 2026 12:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338993;
	bh=bzzYRiSEUN+UpxvMo36JzgWsUGmM8VVsrHn8bEBgcfk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cylh34MzdeW1C4kRLHBr5JBiHgHEDwlGLtoqQkx0Hn5rbjtJh96XyLICEmsA7taIt
	 DAti93wVqP/ALa8hNkHTJN0LB3XYVYZdP/GKT0RtrG8J3ehSYADyWdskCFUJRfMPe9
	 u8EzmpNWl/nNOj0E9k/voo3ZuBT75erxKpAx+xriIYxk/ZCbDlC6Z3zgVrPNc32lyy
	 j546ui5o//6SlYVUFD1yokYFUpY5wpeQOXni63hLKHIrgtBoCqL8kXG6bJpJHPBwuy
	 o4Ht6suUAoofaZ1F7wuHwIdbWIOFO1S3qEU+VQr7ZH6ADMopQcnderB0cgQq1fDNGH
	 n+VwRsCEI+DVQ==
Message-ID: <sashiko-outbox-270613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianyue Wu" <wujianyue000@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, muchun.song@linux.dev, osalvador@suse.de, david@kernel.org
In-Reply-To: <20261214124938.10926-1-wujianyue000@gmail.com>
References: <20261214124938.10926-1-wujianyue000@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:49:52 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: gb11me4cjb176xaxs9znrjaqcddasymz
X-Rspamd-Queue-Id: 182881C0018
X-HE-Tag: 1797338993-923327
X-HE-Meta: U2FsdGVkX1+SompN/fUzl5JRnOecpHz8K0ks6a181Ok7ThskpE9Y/rkeu80rbcLe1ohFIa0u8iO+jmGK8SDRL6uhokHGrCp5dPrHvQu1wj4e20aIlHz92BbP1yZcHTVYL9hD+ZKakrP4wSbGZf+G+HsB96VcUScd5DoUFH0EdXbIS1w0HtX1fZUJQFFlDqAM0NCegQw+7vH3TKOwLiyIMZX7w4eTNryVZJ7Kyw3itnO8+rTmfeuGmvt74wwITaW4eWWV0uhUa4mYFKzez2pj7HzKA6C+/TQVyxxIzUwZVTz8KBK+8iawgTzsObiJ83u/bKbJMtggCZWGaDPYZGkxYw6Gtn3Q4ZwgGMUi0qSOQZ8PGXjCZ3FPcPUB+ZbiXGHINypn5Vh9KoGtIaxQW2LQJDUL8TD6bhvHx5SSPyBb9ZhE4egQSWyMy5DmckGaYfArYaT+QP6BfcfXvV3PHnGtPJVWYY6GYHwCcX1KH+pEb+QODSgLVB2L6/t/M7roSDQR+9q7A0KcVXBDSHo5HVqiMFR0KqpIicoLxlBvtwHetPbWNM7igEiaHfRwVkFlWo9jH0w+DKkd37djgN4YZIceZuBeJg6tWVnkYtT6VwUBy4aydqrn1g4RE+ON3O4WmKAzrG7yIHjfjKCrnSo3wZnIlXjDeL/3DhILzBjkhTCt7/x25hdvmX//SNyra4hh0QrZYBiE8ntlkdUH+KUvgKzlMmlWoaZx6w2vgwUcHnERYMYHIInKMW1Lj/keAsE9VNyZT3Iwj9RoCAhcN9kRcgytBJVW0VbJtrYougobko4p4Q9Jjzx0DxomBX3pSR5DWfh0nqQebsp5VuOZWejVL7+SQSNXMcUcjIGQB9bmrBxXF1mRf8qyNePK1+93HxmfZZJKp5GlOzzB8xiB3TacY5D3PYhlqTpb2tT60zW/cbflJq2h5PLtjTlkCIzFBmF0vtACvprNsZywISpm/20yb6c
 Lby4TENZ
 daxnHcJamQexz+VJPrdNHsIMP6vo9tP0IADDxPsFA9xtlp6WVRCj9yHWRuPeCLpkCB82HSvLY8ThwCIe6KePkdQPFpM1EjMO9vL5ptchVcVxZvHZJ8nFi/aue8VVfFOaI1pEHBOrscoOiS4vdcFovpnzLL86lwk33xRIh+dHKS9WnCJBjPfhRwuwQTHt8IEKY2+Kpgc0T2AYKjAq6oOgf3sSAjFljk9mnuTyDil4rbQyTh4TgFyniSKyLMPJphkvUJdJn7W/Ba03kdtqUA/oXd70c4DkLYhK5mrU9z6xagQIq6A9Iea9tu8j8OkYf5IPU5DmkEnbtsKfNgiZwoyE/MqIPibN68GeVepOiNcIOQ+Ae5G9QIw1VMuPbXwwJCexMq2PA0KR4SCWpP7/iuX7ixaryVGsvnYml4kkO49J77636Js8vnzVWdOU+SYwa3nY3uelZ4tBSHA8e5WaNVO9PlhElcF32oJAdECGQSEhgepvj+3hiALRPYmv1/OoHQYKrB9lKyA0H5xgC/QWYzNNXgNo8L5rvoVIHAzwsxz+YzkuJnh79P7ufR2H7I1qWy9M/c/o1eOHAFyzW2CyfA315dLkyECaZGLttbRnvc1olKNf69uE0k4neapHrXorw7CDZzbmcZncnA6ALal6B1YS41DjoA7gRfAdQWpnTuSM+l5Vf1kOOzKC2HFeA2Exie5Q/ePRhHH41AAha8RLHp/exkYzZtXUCQ3iVilnwiIQjJ0jGYu+v2uH9tRbNR/0JWFbWcpfqSkh65rMYb7DK1MBcAkqLsqx1fp0ZE99UisHjD8DCG4fcUgnrLkKm78ois0pHRKXA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb: unnecessary exclusive i_mmap_lock_write() in fork
--

commit 4b46407c76d59949e284852fd48b9285adf0a0da
Author: Jianyue Wu <wujianyue000@gmail.com>

mm/hugetlb: fix HPAGE_RESV_UNMAPPED race during fork

This commit propagates HPAGE_RESV_UNMAPPED from src_vma to dst_vma under
i_mmap_lock_write() at the end of copy_hugetlb_page_range() for private
HugeTLB mappings.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 1247da08a90fb..2bbba957b10c2 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -5312,6 +5312,21 @@ int copy_hugetlb_page_range(struct mm_struct *dst,=
 struct mm_struct *src,
>  		hugetlb_vma_unlock_read(src_vma);
>  	}
> =20
> +	if (!ret && !vma_test(src_vma, VMA_MAYSHARE_BIT)) {
> +		struct address_space *mapping =3D src_vma->vm_file->f_mapping;
> +
> +		/*
> +		 * The reservation owner can unmap a source folio after
> +		 * hugetlb_dup_vma_private() and before the child PTE is
> +		 * installed, leaving the child VMA without the flag that
> +		 * makes faults fail.
> +		 */
> +		i_mmap_lock_write(mapping);
> +		if (is_vma_resv_set(src_vma, HPAGE_RESV_UNMAPPED))
> +			set_vma_resv_flags(dst_vma, HPAGE_RESV_UNMAPPED);
> +		i_mmap_unlock_write(mapping);
> +	}
> +
>  	return ret;
>  }

[Severity: Medium]
Does copy_hugetlb_page_range() need to take i_mmap_lock_write(mapping)
unconditionally for every private HugeTLB VMA?

unmap_ref_private() skips VMAs with HPAGE_RESV_OWNER set, which cannot
change on src_vma under dup_mmap()'s mmap write lock.  Skipping the lock
when src_vma has HPAGE_RESV_OWNER or dst_vma already has
HPAGE_RESV_UNMAPPED avoids it in the common parent-fork case.

Even for non-owner private VMAs, unmap_ref_private() takes
i_mmap_lock_write(mapping), so i_mmap_lock_read(mapping) suffices.
Because dup_mmap() already takes i_mmap_lock_write(mapping) per VMA, this
doubles exclusive traffic and blocks concurrent forks and huge_pmd_share().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214124938.1092=
6-1-wujianyue000@gmail.com?part=3D1

