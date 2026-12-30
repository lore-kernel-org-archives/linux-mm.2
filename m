Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA7E8606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBhECNVn
Received: by kanga.kvack.org (Postfix)
	id D40A36B05B8; Wed, 30 Dec 2026 03:03:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D18386B05B9; Wed, 30 Dec 2026 03:03:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C569A6B05BA; Wed, 30 Dec 2026 03:03:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A15966B05B8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:08 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 175281C45D4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:08 +0000 (UTC)
X-FDA: 85599908856.13.FF167A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 67848180016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:06 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBhECNVn;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617786;
	b=on+Ll6KEo42PSHXdkH6a1Af6dHjgTxDId0rT6hvjXfM5uAwciKRSO974oYs0KYs74eLu65
	zwAjnnCspbPwvB82WRoaT1nu9/jdHEO4StNT+JQSgJcpTrDRkDRW5MDC4HACUD8tsmiqI8
	nD+fbwADHvZfdP+PEWYTTyBKgQDIFjY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iEQhSe5WmbuSd6gKA2eNq/7xJiobDbh4u2GQ90c3pz0=;
	b=gM544LXnEqEKz7WHVDM/yzl69f1dfkV1KpIO8b2PL9SV6vVM5AIT5z53ItHpkdGaKv2Wp1
	qxQxzKEFmsPbDpggZAbHFFVcmnkXxZeBOtzo55Eh6nzG5HF5axlhIAPJ9jnHGX+gVf5h3N
	izB46VMKsAUPGERARlwT00YUqpHalZY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBhECNVn;
	spf=pass (imf16.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB4DC40A1E;
	Wed, 30 Dec 2026 08:03:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35491F000DB;
	Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617785;
	bh=iEQhSe5WmbuSd6gKA2eNq/7xJiobDbh4u2GQ90c3pz0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lBhECNVnyQFzaLQAw3vSahUGrppjIvuBf+Qu5W/+hLkaVLX0w1l2fFN30KGkgLRpi
	 XpC3WJyUMiWzQbTfdTOyXfy9SLw5Adgi6a2YfO8FifmXoLO9ToDH03ERjLMCZMPjHj
	 /zKpzmGoCd93DZZeErZeqpKLLaBc+ttM0K19oX0ZMFJeqYpAtzbkIZqoHNNIYMS+4O
	 SBTM/czySnEJf0D2cjieHUWOnXcu9hN1GKKOWgpKluzCK0CiGnX8eQ5HqAZRamP49t
	 f41QjoKDImjoz7cdFWSwz1ZmgZpo4ldtLvNP2rdCjLbneJYOtyb22zf1K/BDvfG+P1
	 uJiNm+ZCKm+Ww==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before
 counting pages
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-5-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-5-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.9769484159773129082.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 849ygok815taipxcrto58wmym5915bgj
X-Rspam-User:
X-Rspamd-Queue-Id: 67848180016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798617786-908381
X-HE-Meta: U2FsdGVkX1/T/AxKwWd8eI0sHllb718doxpwfEkqs9GmG4hBko5j7/MnQbxxwiyJXjnEFUHUWIeB6RW73cpPuEVwQHVy6yGIoaWGtAPp+tZTMmLjaqL/P5pPJinTpgWAoYCj0PmUTqVQZniZiBEc6TcNRg3XRGC0FRgOh4xzDcg8L+7PI16rFHF+J6iyWB4G7G1aysnQYJDxfAolmzd24yQQivx7gh5nI/siUXkpJmi4fmWVK/3+wD+phdN7c9pwn+j3oJS9BoKBdKXRsYHEp9JbU1iz1RJeNU56SnHlLHFQ5Q640l35gLUNi0vrE6eQNhLO/z1JFJH9LYsB/W7U8AcGAZLGoaoB1d7W0TKorFXuHBE2POZ/Y5QwO7be36XGwoTF4fTltuxow5k6ZRM8cGrGtWdfN6BJG/TaE98yQMpnzdnAyFOJDFiAiohjwNYbUXWQoZT6BTqUhP4wo8tQVdLVuDVFJOxWsCCzMljxDPgynGgzEHhDW/9E9JlCie6GhnoquSfNHloNOTJFv368O0jmoz+2h1r/RfMIb/KevsBbv2QbbVn7e8r61oxAgJ9y+2B+sxtUOqL0/3ypOEOZ4W8GbxsqbRRILbK5bzoHn1uvjfEEikfwsL11NJJ9zWKt1iO3pg4of1UMSmZVHSB5xam/AfXPdMW8JPNTCVzOh3lCM01CbiM6rF+eD+kCb4eiUzgc2+lopnKysas8umclONADAbAukoha/qOouRM/UpGFyUAaAuE/Ugry2BuRSLaXWHz8UdtlTrrQNKAbboCgA6kjRDL8neZeTUWSTN5Arhtx8pqOySmQd6bjiupPOc0uaFj2M5Z/wqQbGuzt6Zj+/tbpuKf1nxUwoI4bc0xwMV9GjI+ngTB6OHQvcq6dfhQzYSzY4aip5YdHulubYfFpbQwNMZx7BWk1kOMtjkDeIqx6Y3XgfSrkNnxR8PckL8XRlRqHHwD8IN9KXdpxPeV
 nRCAo1i9
 cdRXyQYP/sUsOLjcNAaZbyzgiOxhBlWO4Yv6BMoqTF+63wvqjcyg9ClW02vR1UOmnUirA8EuG0OnfyEvtezcWIqA8Y3eRVxP2Y9ZhnyQ1/UQ7xREwxb/nLd/ek1v4bgfQEJ0S2yK2Zp+WbpqyHU7xKtMfOb3sGspGKwpZtbirV49Ah3o9a9/61AIEw+jyfB1NHwkjbwzfnA0z4uJ9BNd61D4U/+7heydJaYpYstCAC/Xd228RzyRZMIIeBl/ocSJKVu7KKZrQAFIboFcKSf+WHtOzCNcD9u+Dy4AV4VfadQwdXivx6oC0d/ffl160ysvYGj9jyjalfUcPjIjsQaXAr8Gfs9EM/qAFHw709iXnr5jXqky8dosRvRg8FBEnV9ZnG8ESywxIkj9AExZIAztWrZoXYfvJUd/NZw3rBRDZdKy0Bu77qB/mm2BP3/7YiShxn9smF64b9KH2oFNIB71IGSS6JYRt6Y98ASEJ2BS4BlJGtVXqpL1v+5FzExi0SwP+Mt/9KAejdPSKlk2UvIX9vBBN29mHdeewEcPp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> __early_ioremap() converts the rounded mapping size to an unsigned int
> page count before checking whether it fits in a fixmap slot. On a
> 64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
> one page truncates to one page. The caller receives a non-NULL pointer
> but only the first page is mapped.

How realistic it is to get an early_ioremap() request for 16 TiB plus
one page?

> Check the original byte count against the space left in the slot after
> accounting for the offset into the first page. This bounds both the
> addition used to round up the mapping size and the resulting page count.
> Reuse the same slot limit as copy_from_early_mem().
> 
> Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  mm/early_ioremap.c | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)

MM material? :)

-- 
Sincerely yours,
Mike.


