Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFF91606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ5aHCPg
Received: by kanga.kvack.org (Postfix)
	id E93C76B05D8; Wed,  9 Dec 2026 04:38:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6BA56B05E2; Wed,  9 Dec 2026 04:38:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA8496B05E3; Wed,  9 Dec 2026 04:38:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 732386B05D8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:38:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C1B4940352
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:38:09 +0000 (UTC)
X-FDA: 85523943498.15.A027FD7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 15B67140008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:38:07 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJ5aHCPg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chao@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chao@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796809088;
	b=PkD25oDhs9txrCyTeOx8h2LJPJAgreSIe69LHpSljif7C9oomQ8rrjSd1dzBgnkdfqBTDD
	+JbYQRHlZv8hCtfI97nd5lZKtQ36seY8VqrOJHWWKulzJRaOY6oETwmJi5rrv3cjY/imhQ
	6QjmJY4MTd3y2w3wfxvbpuGGvVqlm7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796809088;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=;
	b=yvx/P7Rl0yUZmnP2P2Ig8uLboZh10/xjfiEwJQkIEA9v7uLMD3pvgN0r8Mrkfd8hnLxXUi
	DYInIOehzuxXLPhZFqotpvdIzUVdS/ejm9pxd/FxOhAeJ9j5Oau717xjhs9fptBNaiupuK
	H/CK3ZAY63V+jpWn6EEwQ3yv01e2zzE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HJ5aHCPg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chao@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chao@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A7E64453C;
	Wed,  9 Dec 2026 09:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB71F0092B;
	Wed,  9 Dec 2026 09:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809087;
	bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=HJ5aHCPgG2LhiERp2h+FGC8m68wIAm/M+BdE4R95mk6z1nCOVt7SAOE4kwjhqjgUa
	 O4ZGNe1ULCzJH+AAnUNBV7EfpWIVrSZVHs22e7TSuyshf1LD/NJNsHDtb/BgflN2Gh
	 qwopyBGypHWODBigJ2hIziSo12H5UuIcjoAYiIXOqOU7aEw7GZO8Fgq1GSrv6zU6SC
	 T4keTlacdjUSOWIEOInokbIMM4MRQlyuk6YAZKg2HbqMVWve0J/2PGDO1D6h/7wiO3
	 kuWMgOOU0Rb0XErSbBivW6VUp0qvRyLQf3l1QUss+sLDntn0Ux5eV+1ooFx0NWXPe7
	 rBfFsKODCX5fg==
Message-ID: <0c41d909-c549-4c74-a21b-18783bcce375@kernel.org>
Date: Wed, 9 Dec 2026 17:38:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, linux-mm@kvack.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] f2fs: let memory-failure remove poisoned page-cache
 folios
To: Kurt Lin <lylin1023@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 39xabgkzcj7n589km3rttb51j8x59417
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 15B67140008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796809087-352257
X-HE-Meta: U2FsdGVkX1+aRZ3ueyl07O/WJzmgS1d4nJnYXDGCXKyKYaqDOjJtQV1XRP6+3eSMKgwtVyMflyXMWptyWEJxfMdxC6cm4zwa39a3FknqDEsQ1m6PDDrUPhKPOHuFEW3dFCTp3CD9aWZzkgzaxrdBr5wtlNuAzXklmD7ZTW2Af1Ficb8Z3SOOQLchWU5lzTbMhlnsgszCqvjGXHJgra73fBIktr0WpSXVS+CtmzYdSJmI8bGU9LHodZzhvMD531zm7DT2YIiOOREtmH7dozc3gg5BX1Cr6bI4bMVLNtncZMdBsPEP1YLIZFAmuqfOChBydWyS2f+fAx9cymOfWkIDIhyyOYP4iZQGgmdtt5XqHE8pfKtUvHRE2YbIhTQoDnagN2fqUfJ2m02nwsr62zNqMi+0X4DNK/RmOFXm6+ItKD1F4fV2LC9kvlwv1zAsWin6v4Husf+1Jt4z18A0DbDNHB+2HHeve3ZTUpxUKS6BoaBdIe1kvaTkrZvmmBa9BKYs8HXHo+gLz9u87hq35qA2S1Mo9rYdEAngSE5m6Z2Bu9k+75M69DLU/fM6xFicMlCfC1bFspTeUn3t27Mt4CVnjhrJzUymLbf3eKdkFS/iKXBwg8uuUeTL6eGshcLsOJs8ZicLlFgjsL/AOgDU7dlmZqR1HItYDkXReIXaAiiSGbFHYfxUKLvmP9vloFnUbhKugGiFhWbSNcwzRf6MnkOHsquILLor4Ij6yL7161w0GfX3EKY/KzbU8uH2ky/w1jc/N4L0w82By+kOZpHazoX0VaCQBbo/z5yHCJ9zySK2dC7sK0i9BTot4d0nz/ueHX4t565mBaUzZyQkTtHf0hqbtYKiAKJnXrz2nu4bU9yNz7tIltwosrKwwWrtUNNbqM9ja1Z9iilZ63J66XgGcn4Z0+27RvyjRKOc0rfFmn3aAb9Zp2QjIyX9FRIk642Irc/rmp1r9siUmNbgth4QL2L
 QXAiUqiX
 oP6AP486CKAxN1vMw8Uda1Sbb0QlwNWPT0GpPW0+I61af9kuOehUkIhIqPaScjpkOWkcL6SuU16ygRx1bfOfo4tCSFifrxmlmyG0BDNkUX7hDbQ9g8zFg56g1gYx0fe37KdAKs/IP8f5vGxdW89YoX2DwVJJSLnLUU22NkiJDB3hqZdGPupc1DXMF5d/v/s2P9w5/rpFvULHWW+1EtDAu0+CQGH+KLNSXLW4PRgEFssnzNa3dhAyVo0sQHnlJocvyA9PnBx6wN+6j8gIUx/o3SJpKchVP2ns81WLq0FsAKOsp3GS2XqybEMw2KsjZMs+1YCsSzaE6BTfVzE3u/dzsOqSIifK4bJd52Gw7o9/HJ2fikUFa8Mig3XJ0BNeMkE33Zd1Dp6TRJhwurMkHGYpOUZ2a7/0LP6u9ntuqiISYPuzjPUHQouRzbi9DUbZgO3rPwrBrmO9aqp8VTX2Pnu1y5qaFcB143+MNA/nXAuqgf52MM9H1cUq7BrlXtn+NDvhkJXsq2AdGT8NqNEBxvz+NIHBAUhDsAe1GRy1ihIARjLXJ9pijIhtd2kFPefV/gKQohhINHHov6aWSr/jZRwa+CKtM6D3R8MCCpWrc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 01:15, Kurt Lin wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
> the page cache. read() keeps returning its contents without an error,
> and the next fsync() writes it back to disk before reporting -EIO. With
> a real memory error, the kernel keeps reading the poisoned memory.
> 
> Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
> xfs, btrfs and others do. The folio is then truncated at the time of
> the error, and f2fs_invalidate_folio() drops its dirty accounting:
> 
>   Memory failure: 0x742b: recovery action for dirty LRU page: Recovered
> 
> madvise() returns 0 and nothing is written back. fsync() still reports
> -EIO, and an atomic write with a poisoned page still fails to commit
> with -EIO and is rolled back.
> 
> Found and tested with the help of an AI coding assistant.
> 
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,

