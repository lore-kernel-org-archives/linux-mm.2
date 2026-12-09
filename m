Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 851BC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=MJzegmkD
Received: by kanga.kvack.org (Postfix)
	id 841576B05B6; Wed,  9 Dec 2026 16:39:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 819246B05B7; Wed,  9 Dec 2026 16:39:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 755F66B05B8; Wed,  9 Dec 2026 16:39:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4FC0F6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:39:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DD513A043C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:39:40 +0000 (UTC)
X-FDA: 85525761720.09.02AD7AF
Received: from mail-200168.simplelogin.co (mail-200168.simplelogin.co [176.119.200.168])
	by imf24.hostedemail.com (Postfix) with ESMTP id 15B23180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:39:38 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=MJzegmkD;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf24.hostedemail.com: domain of sl.lmysyibrha2doobzge3donzmeazdkojxgyytsxi.bft5ap4x5ljjk@8alias.com designates 176.119.200.168 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobzge3donzmeazdkojxgyytsxi.bft5ap4x5ljjk@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796852379;
	b=I9BIBjQRPZfLQfVtkeF7luC5drU9mwN+Z6B1mmrDj3ioUO37GL7mwEz2G3tpMvMtDFuTiz
	O9myhwuAbkTzxtCyI2a8Rho5IAEK/y80NwvIk06WiqyPLi5hxWlU33k3cCbxXVJtoYCKBN
	suaFLIaY8+YQSzYYMkx7T8OuCQsvzbE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	b=d6kq7GAgPcOK4nH70OY5s091HYaed4NrLfe/FyKmvg68bMVBS616sl4cOUpqchMVDU202t
	zJe1qNV4/cA3er+6/xOG5Syhz2e2T+YL3oE7wruCAqkDJDjSLtbIF/AuHKhJmTYAJLEiSK
	4k1RKanzdhL8KsIpSXlg1yI0Sv/HEp4=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=MJzegmkD;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf24.hostedemail.com: domain of sl.lmysyibrha2doobzge3donzmeazdkojxgyytsxi.bft5ap4x5ljjk@8alias.com designates 176.119.200.168 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobzge3donzmeazdkojxgyytsxi.bft5ap4x5ljjk@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852377;
	cv=none; b=wqE/iPdpnQoOi7dYkjstl3ru64BThKy+MupydayrwU4I6vKopJNEtd4S5pQvDlM9rYAciD6hDsp6Kr5bgkqHWcx5RQ+dF3+PQzMo6Fg64iAvoevKLJViyQv5xoZFWlYJSD2s5JQqbupDVpTj9JrbbrGYly/Pft/1l6ZFubxxswfviyOZAhwsdvst46QddPNFVH6j/7Kyl+B39GBgonRWqRiAET59rMHrYWgb4aPxkobBiy5SWbXQHQQUzH6MxFAWKPx6eDnWN6wgyuO4v+4blAn/g6A9gBK6uOqCw+8YRA/zHrWKl90X0upeZD8BJv8swlM7uWIuW/NLP07tVLinBw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852377; c=relaxed/simple;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=q+aS7xdJ1qwuMvCZuTjPSs6eSc77UlpNEaB4SDQnu+FYJDfWojYQJw9c8PJwL6be5hmeW6G1oNlnN/P2uG5Taf+jTVCmr7fch1n553fOPvCLb/s/i1jlhZpJ0WleA3zgD9FKnf58hTZlDCFj7w5T6dmuQ/unQFXp4IO7PbUlhpSZbiWqBUuAre0ReYw9WuO+n3dwgkUUZiwBMiiRoIDJ8+XE0sKL4qJRxAFdcoxtubwbQ8KTUcebOGVB1ilkHE3d/Wxt0SbZzvZPVgGIeKIExzMInBunMHKsvk9ddn3EX7iyCljqK7VZekaDgFhfLidtHaZki1Pw0E9TDdefbYCqcA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	b=MJzegmkDzMrTiLlrRJHup6xQuEA43ckYTPF74IVMqRJ0VeNbvDZm4xtNa4fQ/12mqu3zWr
	NZs/pFqWE5jr1JwKXvO73N4vtYNREwbV1qNYf8Rlr/AgO3YwDcys3N5Lok+odFThcW87Aj
	gQlXKBIoWL9yJ+5H3UuNM3OErFMPPA4=
Date: Wed, 09 Dec 2026 21:39:25 +0000
Subject: [PATCH RESEND 6.12.y 2/2] mm/early_ioremap: Sign-extend PAGE_MASK
 when aligning the physical address
In-Reply-To: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179685237532.6.643451226334241850.1847891663@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847891677
X-SimpleLogin-Want-Signing: yes
X-Stat-Signature: xh34co9d6of99bqizciio4rs7b1xwjkj
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 15B23180003
X-HE-Tag: 1796852378-216349
X-HE-Meta: U2FsdGVkX18fDEmj6r+d8Bw/6+XE2BHjWelLtvH7CPU3ND4x06Upkcq0wNrBrSj3Sz2aZ7xP9/PlH38YHmBg4M2fyGQn6qgYGJzePWE2ODfDvMYcvunNDm53EWcvViBW6QHk8VVEpX7FhT4zM4rBSOOEpFNMbR8k4HbLK/S/4psh6CG7A5ZYMmiZS5CZ8NcH/w9vK4qn4PvTTyZR6bHswlO0NdiBbDmzyGRLicvfZXiuIUkFSma7RM4x5FaAifD+WczWp6Hfrz6/ahQO5Wh+Ksz58GINZiEoogJno2aowD2LtLmiuFyaWnVO+V+bUsNS7aY95AXOcdUii0CQgKxXf7/vRSgw6iYF4waVMaCF8ldDnb5DG26xL9OrKpGQUzYeffy1CtRdQ/1iIm5x7izFgQxLy+n2Ad25+i4u8N9v9EI/MT4D5Le3hwL0rvsym8uUUNQ5faRJljdLLOTgfZxK4JKI+SLODNxK/1cDkVQj5EJgAjIPuCbdOf6e4wehZZ7qP3m8Sg9yy1tnG06cV3Ct+Pjqw3Ju7mIpoVgxogQW4mIvKNeFD+U8KX8+q3oXnBBwbGG9Mfyzgxhzo6CynZ8WhEoW0GmisFIGpXIqEgWNPtwtg275ck4o8BxySvM+xrbDwVrzuQY3Yn5tW+ZzBLwIwBWdeXrdjBWv6jNWPOpSzncuNxzHm2hbMZmeLVPEyygTPZaCZ/CiOz0kqHSgp1uw16NOCodB7KRn1o9miRu4VvZ7OMeYp9zLIEVdcc7pufK2GNIQlZq2Uy68WiAVyNpHNoMHl62DF6lmHZpVSYYhMICMpV874++bjfS13O+Kunyv7A6qz5Z8lEhoh3lb+ryXB/ASZp9mJsvrKSjXzzutLv6sWk75x5TW82rGQea2oWTwoPk7p4SLL95U2SSuQKvg3xRFWEEC7JapO9JdpG6pB6rrHNQxXClpOCjqMLbNhTb9x6oki/ggk+QUDcUqwnA
 qjwX8Xqc
 lElHnH80aTUHH0lQ3KITakccd04IWJGUBGFI6Cx/Hd4VHjj0apn4JU7A7tqBO9UzbioiuUJ5O5Z1N0oqAbd2SvUG+69+CUd5vnoYN+rIwAEnNsnWiAfQTuapq5nHpv2XuwuW4yIWm6n17oSOCjd8fmTsAaSGCzYIDdbgrQL8/QkLPbmmtKZ75qRWNvslACI254Jg4poiqdwI3Jq8hg9JEtmw56jeA0oPis552njhbvXZoA2ex/V0U+wSMxGSHzL5weKShq+H55RS/2s/PlFmnQ/NHWjszNtF4QagOwbgG/3/yvEhzuzIYLot0ZuMbRUbe9oXC58HbrcgVlmqQEiXooS4qLv78LsLjb2dS1CWUn3MQWbwbqaDdMU12YbzU9uofeGuLhd0eq/8lSstcmZh1/hDGFiJ8Am2ztl3oxrzmA1smrYbFn5UVd7yi/Z7MnsCm5HhGRq1RK8NHl6NPdEJBE/7PoPVtvcT0HNBH12Ra/b8vVdqr0H2ds6v1Tra7JTp+KqhchnhIn7aKXcYxFFaG+4BiQrr9JGmkSZ4b50JmzEztOCEbpKlewevn/CDF8vCxXH+sqPN3ucre+MaUqOvaUzsjD/JP+zeB9rcHkvHFLL38/huyHhWk71yTgx2dsvD6kp44I6mxMiKUg8kugI8LDQ+LSwou/XUWC1mbBcI8WB+GxrUs0GY8jh2bWss4P4yxWqHJUZxWIkqOK7ukSF9ysh34Z37VaT9/4OogNt0jXMgTpGV2k2Orlu1Xwu4Wygc4ok+NJS/ypJ3omgh6Ad+keZsrZ9YphanXkigvrJ4Mr43hjJtjxZf++ntUURzmwfTu+skpiVmiGaafZSfDTMOmleoSIw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

[ Stable-only fix: mainline is not affected since v6.13, see below. ]

On 32-bit kernels with a 64-bit phys_addr_t and an unsigned long
PAGE_MASK, which in this tree is x86-32 with PAE, __early_ioremap()

=09phys_addr &=3D PAGE_MASK;

clears bits 32-63, so early_ioremap() and early_memremap() of anything
above 4 GiB map the alias at the low 32 bits instead. Cast PAGE_MASK
to signed long so it sign-extends.

Mainline lost the bug when commit efe8419ae78d ("vdso: Introduce
vdso/page.h") and commit d4a65302dd84 ("vdso: Change PAGE_MASK to
signed on all 32-bit architectures") made PAGE_MASK signed on 32-bit.
Those rework PAGE_MASK for every architecture, so they are not
backported.

Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
Assisted-by: LLM
Signed-off-by: Radek Marci=C5=88a <github.unusual340@8alias.com>
---
 mm/early_ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index ce06b2884789..ba0acdb72396 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -129,7 +129,7 @@ __early_ioremap(resource_size_t phys_addr, unsigned lon=
g size, pgprot_t prot)
 =09 * Mappings have to be page-aligned
 =09 */
 =09offset =3D offset_in_page(phys_addr);
-=09phys_addr &=3D PAGE_MASK;
+=09phys_addr &=3D (signed long)PAGE_MASK;
 =09size =3D PAGE_ALIGN(last_addr + 1) - phys_addr;
=20
 =09/*
--=20
2.56.1




