Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 704A9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l71baQJ4
Received: by kanga.kvack.org (Postfix)
	id 8D5226B05B3; Tue, 15 Dec 2026 15:17:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AC926B05B6; Tue, 15 Dec 2026 15:17:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E9776B05B7; Tue, 15 Dec 2026 15:17:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 26FA66B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:17:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BE04D407B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:24 +0000 (UTC)
X-FDA: 85547327208.13.B639AC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0FC784000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:22 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l71baQJ4;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797365843;
	b=eQ9+6q9IL+Q75y0+6c4i7NjvEZ5k5rg1Jt2GbaZu5B3ddGP8PLBBSU86k3pVw05Qp7OOcd
	MnbhGeJ+uMCyG9FHQzP5k3jmedMYopmfUdRPeeO66LpgDdBegCh9JjQObYOh1kFDi5DKN0
	tVwzl1w73QH0X6LcVo40D6EF9Wc9PSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797365843;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4mVCgL+Q1Zg5hj51Io67RhgDp8k1jPTr+YDPm5uhCVI=;
	b=dGumimx20KxEE7NmasIkBjAdat7C5VBQDzkjJ512JsAMqlZL9QgwdnGILd6LDirP3MQ6ny
	Oh0jWhWhdDXY/js1NCMGPRznvhCgr+luVfK/8ez3NCtb4gqqPA6u3TSOFjHJYbBC8JS73+
	i+yOTm2WGAbIVPaS1ZRt6gmfoPMqXl0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l71baQJ4;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED88A43562;
	Tue, 15 Dec 2026 20:17:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119401F00936;
	Tue, 15 Dec 2026 20:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365841;
	bh=4mVCgL+Q1Zg5hj51Io67RhgDp8k1jPTr+YDPm5uhCVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l71baQJ4h70lgkx/VHsWNsEf9GULVMVW31joSKYCtB1ZE1az3HNqroHBnRqsCxEj/
	 mgz2uZhNTneiYR4+TO/F5CbLWSGfyzE7DpqImfGyh9RqguAKU76EnH/XJM9517Ue/5
	 d9/jO6OM31qZuaPsJkwpAMMPhuDAUW9LdpGpn3wZZb1WNAYrCMJPa/76i7GUu/inh7
	 E59/FjDDDdUSSQs9al81LPQ2ZCRziNrPMJ6vEgDerpun/zav6x6ZHoPtZrehH39pIL
	 rOsUYbFPKYmS2/g11WhObbDbR0mfqF58UBUW2yNlqhyN+M1pWPqNlZgwLLZYLZmMiC
	 EI2D9k3is59eA==
Message-ID: <sashiko-outbox-271431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mm/hugetlb: don't map page cache folios beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Rik
 van Riel" <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn" <jannh@google.com>, "Lance
 Yang" <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, "Chris Mason" <mason@kernel.org>, "Jose A. Perez de
 Azpillaga" <azpijr@gmail.com>, "David Carlier" <devnexen@gmail.com>, "Jin
 Huang" <studyjinhuang@gmail.com>, "Mike Rapoport" <rppt@kernel.org>, "Peter
 Xu" <peterx@redhat.com>, "Axel Rasmussen" <axelrasmussen@google.com>
In-Reply-To: <20261214-hugetlb_private_truncate-v1-3-15536421e57f@kernel.org>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
 <20261214-hugetlb_private_truncate-v1-3-15536421e57f@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:17:20 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0FC784000E
X-Stat-Signature: gc4n8c5a15m7g3r3nu137n9i7x793dca
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797365842-871983
X-HE-Meta: U2FsdGVkX18PQF8xLV1PDzw/rszgTqLGtTF3zkxq2885YO8fa9H+R7sUNfw3OrdfTwz848vxaqgf1ntB4vpyPmQxVWQo5Z6b1Zxaky8MAWWznSYa1Wj+Yzu8uysGgSfN5wkK9k/NCpsDi9dkKbGS4nfFzjDMT6SdJ2Uy97Ie+iiRFQJaf6Xj7VJD5rnHkV2Kft1bRNK53MUOm7KH98tgTNCltvltUrEO2QoaDprKGMsX8dF07+VvcRo0Kbql8UeVzEMIh/B9EjlcBqTJmG7BSsyEsJwdbUQxFS9hWGI9TBjpWuf5zA4ASHw1LBOQSxQ6P8vgFWJhpXmmfnIPR9gYIDou5ar5PfbLsbif1wRR7LTSCcfQxIbGBItd7t5AiBeqZcopVKpbAV4FwoVnae3txmLdwA2yeAW4E2o+mH+Np6JR1X/Wp0a3Lb9OybgpFaugpghFB+1x3Vk6ezuRjVVW/xI1v38SAQE3n46cwu4zul1KeI6rwbMh8GL7O6lsNjKRsXBYLpaHav+vFt02G0OhsWGlwAQChW+e8ZOakqABV3vW7erEX7A2iw6EbpQHtaJJtidz4xKgVu+Bh+5oehy77s00Of4xsJkM9kQE6lZsb9yzr24WMytNjdgsdeXUdcWGaTKb+z5V3RibFaWgbykRg7NY+/VPodrm0Y+OMPwjvVA97rQFXo0jmX9GCrM6ZOkCSmtXeB+YnApz0G1Tp55iyRGFqEr9Vo9+2MTRf3ihPcnuxqGWiatiBQMsy2Um5XLiHnNSu1J09+snItDoI3ragSNasLMk9HUT6sfgIb1c+BupEsSfP0LtRE19IC4a5AgJjykNQY5DoUV4AGj5THQrHfA+iuWWJQavbVkMuPBQkBcxWRoN/5+tvj+y6qzZ4e+nalqwyt1oFbdNsMWDOM/pqd+s6yPoabPli4jmCd8M0APFfQXCmKhjkEhtM+Kf/3jg8M1WFBVMR4uGGzCChWm
 qxQ2nB/Z
 os9baYSpduEoVln1Es316EAuEe4WJ3zCC39Wqea5RgnG+KK+ts598bpQK9DXPuR+3f1GDi/BzexBpdlJyVXuE5e4YEr/Zq+oqNNQtKRDZddrqXZ4zWlJWXTy709fWL0m62drinG1990IfKGnr9l9MQOvBkBmrrt8Auzn1q57yQHxQXIhZnIPJ1B6Sw+Ytw9xkdeSoxFWsE/jN6kiYNgE7ADOfL0r1RVpab1ROfd4NwwHmPif2Nz4GglEImcs0bYx2IAZfjkMz2QgoKKs+OOjkJqqQXTwRhdFKSA1ljTyyCHMzp55vojJ5WJHpX4xNmq8doF+klTmVGlW9q+xZ9MkiX61MSb0X4oS2OsnV2+s6T8X8r7jOebWXf/4+tmNMlKXC7P43UtcDi3QvSZUpvESzy7dJF09p7b+Z+m7n6fZn7SStSZlbEtMWszf4wFCEfwrfbSHA5G1xkPYo4VXAP92Es2TFfoNzOZm/vH9lOMHYnx6h2L0INh+m1Rhs67CNnBUSjewT9sHIySM1nc9cuvKm/wrbHtXjtRjozP2CJJn+XHanZ+EX3/XAxMMhf4cGqpKO92NModh0lBA881Bldax3HIMsUqO40zn3eVovIRJmuriNzH+ZWni5Np52tetay52Y7kP3uzpnd4DInReCDzJBHwDt9FBVq/9GA3Ao5Zdc9gPxa0LXbyhGq8Br4iGcluL9Jwm5/fd4b27xMtq+fAgTzUX+geLeqDYwqNBEVAeIasoy2/MCM76sWLbwRmKtU69dzxlhMSyRnsbG7DAh8JysAEoPVAzC2nPi+CXOGUl6Zh53YuNXa78byRtCWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/hugetlb: unnecessary invalidate_lock in shared
  UFFDIO_CONTINUE
--

commit e967d0284edbc788076c754bdd0090f6c98fb633
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: don't map page cache folios beyond EOF

This commit checks EOF after looking up page cache folios in
hugetlb_no_page() and hugetlb_mfill_atomic_pte(), and acquires
mapping->invalidate_lock in shared mode during UFFDIO_CONTINUE.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 6eecafe953438..8f8397bde078b 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -6642,20 +6646,19 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  	pte_t dst_ptep;
> =20
>  	/*
> -	 * Check EOF and keep truncation out until we mapped the new folio or
> +	 * Check EOF and keep truncation out until we mapped the folio or
>  	 * installed the poison marker: truncation unmaps or removes it
> -	 * afterwards.
> +	 * afterwards. UFFDIO_CONTINUE checks EOF after looking up the folio.
>  	 */
> -	if (!is_continue) {
> -		filemap_invalidate_lock_shared(mapping);
> -		if (!hugetlb_pgoff_valid(mapping, idx, /* partial=3D */ false)) {
> -			if (*foliop) {
> -				folio_put(*foliop);
> -				*foliop =3D NULL;
> -			}
> -			ret =3D -EFAULT;
> -			goto out;
> +	filemap_invalidate_lock_shared(mapping);
> +	if (!is_continue &&
> +	    !hugetlb_pgoff_valid(mapping, idx, /* partial=3D */ false)) {
> +		if (*foliop) {
> +			folio_put(*foliop);
> +			*foliop =3D NULL;
>  		}
> +		ret =3D -EFAULT;
> +		goto out;
>  	}

[Severity: Medium]
Does UFFDIO_CONTINUE need mapping->invalidate_lock for VM_MAYSHARE
mappings?

mfill_atomic_hugetlb() calls hugetlb_mfill_atomic_pte() per hugepage.
Taking mapping->invalidate_lock unconditionally bounces the shared inode
lock cacheline across concurrent UFFDIO_CONTINUE callers and stalls them
on unrelated offsets behind exclusive writers like hugetlbfs_punch_hole().

For VM_MAYSHARE mappings, hugetlb_wp() never CoWs an anonymous folio, and
racing truncation unmaps the folio in remove_inode_single_folio() under
the fault mutex and folio_lock(), which is why hugetlb_fault() skips
invalidate_lock via hugetlb_private_invalidate_lock().

Guarding the lock with !is_continue || !(dst_vma->vm_flags & VM_MAYSHARE)
would avoid the contention regression on shared UFFDIO_CONTINUE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hugetlb_pr=
ivate_truncate-v1-0-15536421e57f@kernel.org?part=3D3

