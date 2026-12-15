Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1C44606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=oi2n36av
Received: by kanga.kvack.org (Postfix)
	id B159B6B00EF; Tue, 15 Dec 2026 16:21:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE6486B05B1; Tue, 15 Dec 2026 16:21:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FC256B05B2; Tue, 15 Dec 2026 16:21:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6D1826B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:21:18 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2029C40E6F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:21:17 +0000 (UTC)
X-FDA: 85547488194.07.763ABE2
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf25.hostedemail.com (Postfix) with ESMTP id B541FA000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:21:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="oi2n36 a";
	spf=pass (imf25.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797369675;
	b=rJGa+UqgTaHOsnd08MNdQWsee1m8iQjrTytB0vAAUqKAxzjraF0KrYEWfwaqb3iFgbVzxh
	OgLH9ZRYewDg/Ysxam57b61pq5QTwLyX1Ca9gR+EobHt377FteMUeptadB/Md8SOyg2OSI
	NmG5AaSvQ5OUX6x9jhHa8uVJGEqzeJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797369675;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kUwPWcusze+zEgebUECjk9vP62ZVbeULqTHS4sVj99o=;
	b=KsQiHgGcbg47Z3gT51zadQJGT6veS9EIViu1rGMUZkBT99vi0HH4A7ueqnA/vUk9zjv7i+
	7dYa5bo4tP9CvuK7iiKMkNSZRqImxReagQle2Q0ych4WRMVx84YFo1DyLzVAc7ORU+HG0t
	lpL4RgvacB+B9z4kX7s5hkdPaQfiTFE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="oi2n36 a";
	spf=pass (imf25.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=kUwPWcusze+zEgebUECjk9vP62ZVbeULqTHS4sVj99o=; b=oi2n36
	avax0DjAGxEEDmQwf0ulYB7rQmOgFd1N/TTC9CoGy4dAU8LYBLImPHCBo5IQxRC3Lu44h3XRbjCKD
	Ur/QxUX23v4bR2+oNLwIUdbmgD4Y7yIgPB+NPD5du9uLAs+RtuiKAbm8mvlSyiS4j6iV6zh2HITAo
	iSGTxhgHydq3XhWvlG8CXMIxLfHfEqalG5WFf+05nKDmpWInU47vipGBvB6xVzP+1wtHmvv8pCXH3
	uDy0VgeYe70HXNSQaj9EEcXNdVJ2LJMHRMyOKGnwo5/KefDNPst+iIXccOkFeCr4s9FkT6GIiySk+
	mGy9JKmw7S6sbG2yRl/OIUG1ZgSw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1wwo1u-00000000AEK-3nRr;
	Tue, 15 Dec 2026 21:20:31 +0000
Message-ID: <dc18dab1d9bbfac039384fd62188580aabc23a54.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/hugetlb: serialize private faults with truncation
From: Rik van Riel <riel@surriel.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, Muchun Song	
 <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, Andrew Morton	
 <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry
 Yoo <harry@kernel.org>,  Jann Horn <jannh@google.com>, Lance Yang
 <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>, "Jose A. Perez de
 Azpillaga" <azpijr@gmail.com>, David Carlier <devnexen@gmail.com>, Jin
 Huang <studyjinhuang@gmail.com>,  Mike Rapoport <rppt@kernel.org>, Peter Xu
 <peterx@redhat.com>, Axel Rasmussen <axelrasmussen@google.com>
Date: Tue, 15 Dec 2026 16:20:31 -0500
In-Reply-To: <20261214-hugetlb_private_truncate-v1-1-15536421e57f@kernel.org>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
	 <20261214-hugetlb_private_truncate-v1-1-15536421e57f@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B541FA000B
X-Stat-Signature: g7hbycd3x3srmjzg8rkoxibzuj7xi19o
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797369673-133587
X-HE-Meta: U2FsdGVkX19YWpHYE5kbvm+DRUAsNfIk0ZDVxI9pRV9llAR1OgsQneWfd2Z9Fl5T+pu2A5aKKEnz4DyYvLHoi0B2C5FtcD9buQPtow2SrRu4vWE03mtaiopqbpqZ+NzV3B590ylRJuwNEHtEe/Hw9u61xMkC+548VJdGMB0MEjnpCAxJhOWOsluTzICkl0sspvCbUIRAn/p+8dyQQ0/VD/ImmsGA5C/HUU8uaMW8v4UR3fw3b/qk2B17ieq9W3rApVhIO1aWbszMUZQCDlRsOtAE19q1SaatYwk8AJUVGLRaISfGT6mt81yorQiV2ELFHDZ8H+LoChq2ABibHhko8nYGDdpvXCTUi3RHjaOCoz5M1YZdiISeSr3oCynEja8WXb8RF/YXcWFykgH62lZsRg8MNdUKEF+0sD/kSi21CgmSa5ip5jZdK26rHc8mJZVpqVs4y63/yRLF9Qt4WUtWB2HjMxLnUMfhMMxHDyrrT3Fu9LJR+X7dpv/KpQtvp1z8T2+4Sthz0D7j/zXkWj5gtYDEsiG5KF3Q9Vmh3Q6OfKwCrSMu3kNHyVD40H8Z4dpDxfSti21qXqFioI4ma1Fjwcj4MP9ou7PYaBzhSzllm07yDCbcDKie/TXDpIhddCG7L9IcjDOh6jh953uxz36oSdpstIRNuJOIm8/eT12eM2ul9hQq8qJ0JpWd2EZ7p/uqAhxercf1bjMDDgzDzO208TWQ31C/5ULGYIf/9yiyrprwZElFHk6miC1AnHlEjEsEeeSDtY5Xve1L3wVr6gM0/vjrW5TEF7R2A0f2bn4GzPvWLLJZiyLteBKs0J9AWlG3PZKa1rtXAnUe6OzbNKmBuyq3laYYazPT2AYPqLNd3SKQCXpnO/FmBA0HwENnFgEyo++U9Zze6LsJnYhudGXzt6/9FbH24E2LZeJjxigd5SznyI+Jx2RDhkyyNQEyYlq99B7duSX1oavywXY//62
 Y3FAsGFr
 nWLwygiL7TDztOicI81PF9SNc/QkILUkDWZCw7AouXG97nvBCopo2YNFhe71JWNKhMyuvNIIVdqTGuDVya8gL1R4wnoQ50nHDPUL1ikLIGHtxJlXxCo+faRubk2d6p+EFej6IFNV+Rz3F9j5KyqjkdkYU2eZFzSxdHPDUL0Rv5fGbcvCetvLJY8UFeXrquSBf4xKth8Ls79RSeERrMnbGRE/7v04LVOe79XQi0PXtClAK4VlknVbJYuHJz4lt/ZKlO+iiUlRh1k88gOFzVYLlYHAszYj8vk2pZGtNqNhdccvA3GDUr1vpzDrMeamds+urdGSEsAWhgA39hxU4Ah6/wo+L6dZJRMfHJfI9Zfnxisuk7QdglxGl5wm/yKnj5nJFg1Bwym5xPIgzutNELZM5qGUxx7uDW3BYKI1yUQA8s6W6FL2FQDE7j6igYitCEybokPnKvjlOLRO2LQ57k+B+f2aywo1zD9k1JLRntIgquyq1IoZtRZ7b7EakWxjwUeFsjUv/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 21:16 +0100, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a MAP_PRIVATE hugetlb mapping at an index
> without a page cache folio, hugetlb_no_page() checks that the index
> is
> not beyond EOF, allocates a new anonymous folio and maps it.
> Truncation
> first updates i_size under the invalidate lock, and then unmaps the
> truncated range from all VMAs.
>=20
> For page cache folios, we recently started rechecking EOF under
> filemap_invalidate_lock_shared() to handle exactly that.
>=20
> However, nothing serializes the allocation of anonymous folios with
> truncation: if truncation unmaps the range after we checked EOF, but
> before we mapped the new folio, the folio stays mapped beyond EOF.
>=20
> Consequently, accessing the truncated range does not raise SIGBUS,
> and
> the process keeps the folio mapped until it unmaps it.
>=20
> Reproduced by artificially delaying hugetlb_no_page() before
> allocating
> the folio, while another thread truncates the file: the page beyond
> EOF
> stays mapped.
>=20
> Let's fix it by holding the invalidate lock in read mode during
> faults in
> private mappings, and by holding it in write mode while truncation
> and hole
> punching unmap the range from all VMAs.
>=20
> Faults in private mappings now always take the invalidate lock in
> read
> mode, even if the folio is already mapped, and might have to wait for
> a
> concurrent truncation or hole punch. Which seems to be the right
> thing to
> do: VMAs that own their reservations already take the resv_map lock
> in
> read mode during every fault, so the additional overhead should be
> small.
>=20
> While at it, move the i_mmap locking and the mapping_mapped() check
> from
> the callers into hugetlb_vmdelete_list().
>=20
> Note that we could now move the invalidate locking into
> hugetlb_vmdelete_list() as well: truncation does not have to update
> i_size and unmap in the same critical section, as faults check EOF
> under
> the invalidate lock.
>=20
> Further, we could take the invalidate lock in hugetlb_fault() for
> faults
> in shared mappings as well, which would simplify hugetlb_no_page().
> However, all faults in shared mappings would then take the invalidate
> lock, even if the folio is already in the page cache, which regular
> filesystems avoid for scalability reasons.
>=20
> Let's leave these cleanups for later.
>=20
> This has low urgency, as it requires racing a page fault in a private
> mapping with truncation. No need to CC stable.
>=20
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for
> fault/truncation races")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

