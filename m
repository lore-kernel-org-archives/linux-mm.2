Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A019606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gpd32ugX
Received: by kanga.kvack.org (Postfix)
	id 70EAA6B05C3; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E6856B05C4; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5FC026B05C5; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3A2D76B05C3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BA4C180BAE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:29 +0000 (UTC)
X-FDA: 85519859418.19.035DA46
Received: from mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7A9F6160006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gpd32ugX;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711848;
	b=d8McBfwuPC49xh+PpZI+mg58NQQimQYUHGEeppDQdhouh8/dMsS1CR3ldXvUQXHfuQts/q
	sJjFd+bNekWROUnWOCNXctVn6LhOyAcM8ABiEefwvliuM+iuDncgRBRFcJtgRy2S45wGpa
	UbK9t6VNaqYrvhVJGL8+RAGMvFN2BUk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711848;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=;
	b=fE9tYe78JOuBtRGkEBHL1YEMH6ACgBGExaJYZAFTsdrLpdcN0SOlTv4zzw6Q9WqQnHiRdw
	+HmUSpJNIOSp7JXhLN3xOj2w8sCFCiFHlM987Oer1yDvjxl6RNzRI+sI59+mewcIT624d8
	F3AOWR9tIgMtjk2Pw0H+XgvyQGzd2T4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gpd32ugX;
	spf=pass (imf08.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.41 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zaiKp96k//YKXfrJnSzEQlnjOBnxzft3i7W2oxpdh18=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711846; v=1; x=1797316646;
 b=gpd32ugXbl8pPB7I+hAivoMr4dFYYVI7SSBllgpEvowhXi/t7XkyhAGpNl0nKUF8dQzVz7LJ
 KAlcXKlLDPcHw1RdoqRJmAtaW2zIrDrLhvg3kEBk+AZatPa0YZI4oJKZ7XRAl309JOj3qcX7N7J
 rXqhB00o1gu+EkYdR8nLY+ds=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f9e09a51913f81af;
	Tue, 08 Dec 2026 06:37:25 +0000
X-Mizu-Trace-ID: f9e09a51913f81af
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axd2FNBrnj0e2zS3@chrisdown.name>
Date: Tue, 8 Dec 2026 14:37:08 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 sashiko-reviews@lists.linux.dev,
 Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org,
 Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>,
 Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>,
 kernel-team@meta.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7A9F6160006
X-Rspam-User:
X-Stat-Signature: ayden1634sdeqnft4569mgok4zoft819
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711847-51315
X-HE-Meta: U2FsdGVkX1+yb6P+KczKEb+Epu7w11Gk5O376akrIKKll0aySGgtxDENmjWTnNdctn/sc6hd6VFZ0f3wrHpSyxxhNWS6JmXOMfveraD1svDap6FmmZzqzIwPMpUOEQ0EuCaBttM2FjLNzXe7xL8Ke3Gw+l3F9I9xaXIU3VM8c3ChWWb/EtRJgRkDnTmysQK3nz1tSrdQOqX61jVOJ6DV5k7qKSE7f7qnqjlbTIVxscZP0wXT8tf0oodOESX9qaKHKdbkEtT0NKEOTI2sJm4FCk6LPRlkwrkYhqLSGevHqskoqode0442Ct0IfpY7+kCJ7O65i8lUeploL9UPEy2X9gQQRI9OwvPAbNOwdktz10KwVhAcSVpHqUjG546wJXZWU5XvSkUe2T88WuVt2v1f3iurUX1U2+TydHlDHQ0EXB2YT8adtcPBuxWtEnH5ZyJd/hTG9tglQrM5ux0EyfKl4k9b9IMXabfofc51eRN5to7jG6K8iTH72KE5Z/fDgdc6kVCTiM/iUK5kNy9q77JEerzDbD/yY+37a4N1AoOR+mWth5nC7+n9hUW8Cporb3QINXhiROlancITDRKFIP/zWGdZgBRGSr+NdQY61XTBFvzNk+wogBTtu/hnW2Kjp0OVzBU760q7t5bqav0OeE90Q2wTUEiBUS1wqI/4Tq5h7KduoIT95uDohpqGVkGvuYN9zoBZq07uzHdm+hiu+35NcP1mEEUFAd6u4Li4LI/UPJDHoJK4MHuhVQJnnRsaKtEDbBJ9C9ZINEWFZzHL5nVCUr+ctwE3lln0xUwi7ltX5MjWOJyxWk2mSPNRPOPbNhKfkUgR7lUVHm6KV0t+8Vjfoy/3pCHO9TDpjYnR6moniyrY1dYu1twuWptFcV2HpcAGfX2t/uv3EqH9ezG+PKa4f0BY4cjK1ex65PEO2IdITTcjkC3a7XWLdrB7qwHANd4Q+beq/S520EYxjXYuwZL
 JNsP4+7r
 5XT6Qt2WkS591Qk3ocpataNn6epCq5jkKCjFJzEdxbI6ReCRcNDKb5sQhxEz0ZfEIAdesft2A9m2jIGLa8+vJ/eeE5JgV4cNTA75BRbNTaAn1oiIwYm5mE560Czj/FpvCHLsrhEp5q4BxHcOJ77uMGHTgGx8c6WNtx/M2rZjeuCwI00ZsQ85bMLAvS8x2PxxXQTddVD8wt5b0DMJIcdD3Vu2i3CMvgTClEJ/Rz79cX1RnziedLeftivJqcy/DnpxVVzoX8pv/6/4cGFHQcvkqgRYsdZpTIwSNb09/lwHGkI+qb7ye0GEpZj7MrjNQpFKDlWPWGDddjdZcHaVAtzJJZv43I9sbqywMJoxIi86BVJX0nxQ+zu+3nOTqnN8UErqpNUPQ4mqEw9Q3iMLf/49hzLPu4BbMoDcJ2kxuDKWxPq2+ZmbDxgmpFrMHWK7yxVLSjReiVUOiALx2plvl0roJBteeKmJY2cq9dnDl8BFekQ4UE3z6XyPhR5v6zpF6S17o1cH7mEZhNOFvLEvb+xrdOtSoe5z/Jv1yuqv6CxkNigKzh/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 11:14, Chris Down <chris@chrisdown.name> wrote:
>=20
> sashiko-bot@kernel.org writes:
>> For hugetlb_cma, cma_alloc_mem() searches bottom-up from SZ_4G with =
size
>> covering the whole per-node CMA area (tens to hundreds of GiB) and =
align
>> as small as 32 MiB on arm64 4K without PUD section support, which can
>> result in over ten thousand full memblock rescans per node at boot.
>=20
> Unless I'm misunderstanding, that doesn't sound right. arm64 with 4K =
pages
> always has PUD sections, and on both architectures that support KHO =
the
> gigantic page size that hugetlb_cma aligns to is at least 1 GiB. So =
it's

Hi Chris,

Of course, I'm not entirely familiar with the KHO; I'm just sharing a =
piece
of information based on what I know. The arm64 platform supports a 32M
gigantic page. Because arm64 supports contiguous bits. I'm not sure if =
Sashiko
is talking about the issue in this kind of scenario.

Thanks

> about one retry per GiB of the area and the bootmem it overlaps, which =
I
> don't think is worth changing kho_bootmem_overlap() to return the area =
it
> found. Or what am I missing?
>=20
>> Also, both the comment above and the commit message state that =
retries
>> scale with the overlap or bootmem size divided by align, whereas they
>> actually scale with (size + bootmem_size) / align.
>=20
> This one is right though.


