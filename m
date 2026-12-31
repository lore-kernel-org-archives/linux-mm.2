Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5420606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 10:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCqOWtM2
Received: by kanga.kvack.org (Postfix)
	id 905C06B05B4; Thu, 31 Dec 2026 05:54:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AFEE6B05B5; Thu, 31 Dec 2026 05:54:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C5566B05B6; Thu, 31 Dec 2026 05:54:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DFE2C6B05B4
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 05:54:56 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 70120C0253
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:54:55 +0000 (UTC)
X-FDA: 85603970550.04.F8D0023
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id AE314100002
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:54:53 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCqOWtM2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798714493;
	b=GC7+HOh5C2se2S+5oAfNMjRWJT9huD9+aD7vjV5fY7WbUe5aJy5Fevaf0QfB4VaxVKTAdf
	CQ2Dskqk7AOhrYJyKZ4Kgg9U3pyk5lpa6lsfFkGF7+A35DQfFHUnJEPn/yHoW2UWTWzitI
	FVgHseIODPQeqvETmCNuQK42Yk90I/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798714493;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KaMkHkjq9IIms+9KGnU1Y58CWxWvcHkRqDtBh2IpHa4=;
	b=niQCyDbbVdFqk3I2Qki0iPF0j0e07pBH6q78x4kMpaEKWOOApg4y4cjZQ02of9kftx2+AN
	YkLfoX5vmHhH/x+6KQu2lHwnY1iZJIpBO3X6l3y7A0bYirR1SU1IumH+kjR5gO4xNy5p7v
	9OanwH/dPMDNdtR45AOFNKmGNhYI0jk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jCqOWtM2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 956FB40422;
	Thu, 31 Dec 2026 10:54:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2B71F000DA;
	Thu, 31 Dec 2026 10:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714492;
	bh=KaMkHkjq9IIms+9KGnU1Y58CWxWvcHkRqDtBh2IpHa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCqOWtM2zKzCNKF8/hb9vRND8XKN/DxTu3rIekKDP/ilyoNBtHs0lk5W0Cfvw99vd
	 nCh+m3jIgN1qSCrqd1qFSVimzuKUBk9DWVEReQVc8oliAWdx4O5/qINTAiDB9V+Jml
	 me+PKcSarYrtGOEOD6j9CkxTZcCPSeOVHgThzZBlIfS/XBV7uIb1q0PiY+URDhk4Of
	 t47PbYBzKzjdDs63gBpPFHVainKirtGZVjkArTAmE8AKbn/jdRz3HAV1ikOSDkQAN0
	 4uI39iWUFkKCZh9n8RNaw3/C4p0IMs0GJtjq5j4b4c3aezTOfKsX+zUdmZwutc4url
	 UpmRb7hWMn+RQ==
Message-ID: <sashiko-outbox-293872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Reply-To: sashiko-reviews@lists.linux.dev
To: Jelasin <captainai@foxmail.com>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Jan Kara" <jack@suse.cz>, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 10:54:51 +0000
X-Stat-Signature: a3xc7xdwrj9cd31jidzh13wkbo64wy5c
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AE314100002
X-HE-Tag: 1798714493-788891
X-HE-Meta: U2FsdGVkX1+Cn5mCafqMUCG/3afX2zhcTuwYRPJ6SheI78gQKecSaCJB5J2jScbcXzATKnjcaPk5XHQJENX5sMGLHhrmhylPey4kwSmcUML2zEaDC0mGsstOzNsjGKBOVK/ugXQURLN9K0xQx5jKVLz2RucTPPJ+46oB549dm7G1KJH4/XJQmu2HlOAvYQTAwUNQIUy+6vyrDW5mner8bNOQTSUPkLc088jZyk5TfAT7b+iMZlilQ8yHRNnB6MH1BTyc1nSOhAUYBWkPS5hrPG5Oif+DGPuS1RYe7jnVjYlM8F4A5rVofv/Qpw2BU98Tn6KX7ODW9GMe8CCFMhX1gIUBE4wK/kwmNyBAdq9wC1fwlgH1V9GsxVnK+7IGwkcqeUWHrENymri+OuA2rgVv3AwfEE8MQaI0VophUZeknevG/P2VymWyI18F+3nF+4Adp7v3FOosFioG5Ejhv5q+Ibn51HCGHlGUhGMhmPMADXkBEx7QhQ+KFAzu3zSD+UT76slz8VIKitXdN4Er9pZhZTlbF8dRlKI1RQzg+reFvLzIABBIKn/1mwHrQd6wKyY1svE0V2VnMj7XT/PS37Y3ub7tVGvoR6oejHB0aA7ukfh+Ffi2WjmSz9qqUjkx8Lh8+K7K0RwOTSSY9DSLr43MK8Yrd90OKcDUbiEbNnzK4Wmt4Hgwz+LSUFcumdzpGao+DO0Y+tM6qWcH1l4lM/xpz2qhVXbMNDaJmHzCqauJtNp90wjsiPFV4yKMX+gxoIQrvSQB4g8u+SXXp/Wcss8jBnMw94UWISdfnw49UIJe2axtUM+/yXi47mv4aTZbqmwcpBZ5x4WjDqqV+xqyFqWQClpuJjNWEgZslGesd4eVkSUru0of9MzZPQb7GD+NaTOcNDvg5h77Bi+isEV5gdIV0tKxHehkOZI/KLweRUq74jREjOFdbJ85QIDb9/ax3CBJQ+PdrzgJAHL+pYdUAHW
 WWUZHg04
 L98XX25di0ZE5hG1QmF/LUbXdtNE6VmWv9EU9w8WGHdspG/VlRG2abK2Vyol1oUGb3jRoo2JUOzSmgEzuug1U8RPiVFRPA4wM1DHy7S3SGfu5Nbf8guLIMDr/h4HcCn8T03bAmQy6YUjcK6FZnj3kqR+n2iGFABKFTR83m8lBAB5qSmzEMmlTXQ575N+MIZTLgpoWv0lEtdNyuDESt3qI5Hjn6T8rRrTsspKRu71BqWzji54wUjLM+yRRbmKduHw+UZ0HXRHXbzKyEJ360n3yY5i7FdHNspx604U6deoJ07As3F+WaoGjEXgV8NGOvgmIpaoJeXfMgcC7uqSQHwS2rsrDJDAZGpZG62nKnEBRMHhuh1sJQXwBX/mprALPtJlB/5NwIxQyPmy1S4ETBWleVTIo/h0cvpR9Z94e727grhwLu9c658eEnobVDpM77RRf88klLmfIpSw2H0A0f6lDDlw4bsROSWP92Jviq8i25Kulr0DnASblPkL6MKWRtf3rVcHFJtMMnNBu8gOhpjM5DreO7e6xGC3jIzcB6lJZZYy6SQGrpd+ZeqbM9z4tGZGH1pMEHIgwZRAPKK0SQqIX5x+2wO1MxskuwEovn6Lbl7byqTjfbrgUDV9Ci9Fcrm0X4ba+l+LQ3X5hlf/upix3f2pD1olHsGPf0vquEdNteyENy4D2/hr04IMcNmGGx+aGcr16+zP4ObaOHxtK6UGpJCsPoWHvKE8G8Q2UDlGcG3X9tYvunOhdQzKnhcYxdWNIiPXLlLBDXrw/bvQ/xmlk0ojTWVsG8M5CPADXbTosafsATta2cmZ6cCDeGZV95uz5FJgPSCNwmsTmD/o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/khugepaged: collapse_file() refcount race orphans pinned NFS
  folios
- [Medium] mm/khugepaged: unconditional xa_lock bounce in
  collapse_file()
--

commit c8c688db24c79d6ecdc6416c296b0dc6b8c2c109
Author: Jelasin <captainai@foxmail.com>

mm/khugepaged: fix bufferless folio left behind on collapse rollback

This commit moves the filemap_release_folio() call in collapse_file()
after try_to_unmap() and the folio refcount check, and adds
folio_has_attached_private(folio) to the expected reference count.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 964f78c3856ba..a3a2ecdba0eaa 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c

[ ... ]

> @@ -2431,13 +2425,17 @@ static enum scan_result collapse_file(struct mm_s=
truct *mm, unsigned long addr,
>  		 *  - we hold a pin on it;
>  		 *  - nr_pages reference from page cache;
>  		 *  - one from lru_isolate_folio;
> +		 * In addition, private data attached to the folio (e.g.,
> +		 * buffer_heads) holds one reference.
>  		 * If those are the only references, then any new usage
>  		 * of the folio will have to fetch it from the page
>  		 * cache. That requires locking the folio to handle
>  		 * truncate, so any new usage will be blocked until we
>  		 * unlock folio after collapse/during rollback.
>  		 */
> -		if (folio_ref_count(folio) !=3D 2 + folio_nr_pages(folio)) {
> +		if (folio_ref_count(folio) !=3D
> +		    2 + folio_nr_pages(folio) +
> +		    folio_has_attached_private(folio)) {

[Severity: High]
Can this refcount check race with asynchronous private-data detachment on
NFS and miss a live GUP pin?

NFS enables PMD-order large folios via mapping_set_large_folios(), so
regular NFS files enter collapse_file().  After an unstable NFS write
completes, the folio is clean and not under writeback, while folio->private
still holds an uncommitted nfs_page with a folio reference.

Unlike buffer-head filesystems, nfs_commit_release_pages() clears
folio->private and drops its folio ref without folio_lock() or
mapping->i_pages.xa_lock.  Since folio_ref_count() and
folio_has_attached_private() are unordered, a commit can mask a GUP pin:

CPU0                                    CPU1
collapse_file()                         nfs_commit_release_pages()
  folio_has_attached_private() -> 1
                                          nfs_inode_remove_request()
                                            folio->private =3D NULL
                                          nfs_unlock_and_release_request()
                                            ...
                                            nfs_clear_request()
                                              folio_put(folio)
  folio_ref_count() -> 2 + nr + 1  <-- masks GUP pin
  filemap_release_folio() -> true

Because collapse_file() does not recheck folio_ref_count(folio) =3D=3D
2 + folio_nr_pages(folio) after filemap_release_folio() succeeds, the
pinned folio is replaced in mapping->i_pages and orphaned with
folio->mapping =3D NULL, losing writes made through the GUP pin.

Even without a GUP pin, nfs_release_folio() returns true as soon as
folio->private is cleared, before nfs_clear_request() drops its ref.
Re-verifying folio_ref_count(folio) =3D=3D 2 + folio_nr_pages(folio) and
!folio_has_attached_private(folio) after release would close this race.

[ ... ]

> @@ -2465,6 +2463,23 @@ static enum scan_result collapse_file(struct mm_st=
ruct *mm, unsigned long addr,
>  			goto out_unlock;
>  		}
> =20
> +		/*
> +		 * Release filesystem private data (e.g., buffer_heads) only
> +		 * after verifying that the folio is unmapped and has no
> +		 * unexpected references. filemap_release_folio() may drop
> +		 * buffer_heads and clear the folio dirty bit, which is not
> +		 * reversible; doing that before try_to_unmap() and the
> +		 * refcount check can leave a bufferless folio in the page
> +		 * cache if we later have to roll back.
> +		 */
> +		xas_unlock_irq(&xas);
> +		if (!filemap_release_folio(folio, GFP_KERNEL)) {
> +			result =3D SCAN_PAGE_HAS_PRIVATE;
> +			folio_putback_lru(folio);
> +			goto out_unlock;
> +		}
> +		xas_lock_irq(&xas);

[Severity: Medium]
Does this unconditionally bounce mapping->i_pages.xa_lock on every folio
even when filemap_release_folio() is a no-op?

When !folio_needs_release(folio) (all shmem collapses and file folios
without private data or AS_RELEASE_ALWAYS), filemap_release_folio() is a
no-op.  This doubles the per-folio IRQ-disabling xa_lock cycles in
collapse_file() and adds a redundant relock on the final loop iteration.

Guarding the unlock, filemap_release_folio(), and relock with
if (folio_needs_release(folio)) avoids the extra lock contention during
madvise(MADV_COLLAPSE) and khugepaged scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E69EE4DA422=
DCF54D489253ACCCEB3EE880A@qq.com?part=3D1

