Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63AAC606A33D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRh0lTOt
Received: by kanga.kvack.org (Postfix)
	id 0DFDA6B00EF; Thu,  3 Dec 2026 01:04:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B6F36B05B1; Thu,  3 Dec 2026 01:04:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F35C76B05B2; Thu,  3 Dec 2026 01:04:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 688FF6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:04:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C9DCAA05E2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:04:25 +0000 (UTC)
X-FDA: 85501632090.11.9263D36
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id E881D180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRh0lTOt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796277864;
	b=w1IFLY2petq5oya+o3qhtpqpMcoH9/OFMedP1hNSEWsfZ3bbEN62wkBMKeB5hOUvjtTt10
	exB0tKpjdisYtsNOuFKWPSDsmO8FCzbUl6gGqAFV2ecQPoZeoFZggPNcXV7GxIwNa16MnS
	0vpgZrzkq8WQNDXD5xKZuZQGvar4HLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796277864;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	b=uLWkltajvq88l/VwkpwMYVu8LhigQp77zqoWW4mP21VgWZAMDblC3BpzdO2TAAo+Rn4sMA
	RM4AJQG82MHUibYGf1JGZVX3Qq2RLClwlzAj0geo716Ybm6vjjZxUXqMFFT+jQraXv/D/F
	Q9tEEMU7vIXennGuOXaguUp0Lb0NMr0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LRh0lTOt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EDB042477
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018951F00893
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796277863;
	bh=JRQeo2fAnVKdgy4mq9CFsx+mJy+QLFPYXJdMY12tn1Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LRh0lTOtQIwgfczyNwec+xht6cby8+b0ri2oB38airt4MtqeX/MgUeC3NJPEFCpEx
	 0yoxjD+HY431AYYEEweQ8HDOhmV7gdm/0A29qJTkbLG9+j95YKb0XjuzixXRRM2nE0
	 YAzht0VHYhsksuXWfco50th+mbVLO9EihglYLzqOVv5c60pXWspBvrLWgooYqx0aRS
	 uOgPRj/sWqgZJXn8jGP5qAmfmL9rIVhY12s5MSlRmZsc7fg6BeQjqiVz0b0E8iFAlQ
	 IyHcttSvTRBxSRoN+ZXudHt11dYJh5o4N+zAkDb8vllemrxzkH7yuz6ngadG19NMMQ
	 i5618HvHyukng==
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d7db40bbso714416d6.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 22:04:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiCPjkP/qvYB45Pk7Y/VJii46iKAF8o6OjBNfT2N7ObYOb5tZzxjYOVyYeQSfbzIJlYLZBtZtFVQ==@kvack.org
X-Gm-Message-State: APuU4Z8tYbFgmr3/fFbJe6MMSrfYC3/u5XxGSeQTmE3GpEidp5FkwMmP
	pe1K4bB5r/wfAQzYqOZTMT4QXJjHHz3ye2INQgtYzqUN1j4+yjkcoF8Zc4GQyVDmSlizgI2trAN
	cLzA4UZbal27stytT2TUaJzYfKErtIb4=
X-Received: by 2002:a05:6214:84cf:b0:91c:74be:97ad with SMTP id
 6a1803df08f44-92134aa5b46mr712046166d6.44.1796277862448; Wed, 02 Dec 2026
 22:04:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202200056.3555477-1-elkin@google.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 14:04:10 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rkGnrSQeI0ka5_mrah6n6NYs5rNbi3sTpLjlthcSHgJeXNFanOKQvPr9Y
Message-ID: <CAGsJ_4ykOo5KK0zHffUrRgXryOk3an3R8rA_ZKque4yqOOjs4Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: uaixxwqhj6igc9b5m3g6btiourzrrc9p
X-Rspamd-Queue-Id: E881D180003
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796277863-800267
X-HE-Meta: U2FsdGVkX1/OpmFSAd+QTJdM2IuiPmE6E+epVSZJCalxPcwb9O8IFWW7V8G4cMPu3zkeo3FOCiGJyeM5rQR2hPLxoZwTHwQ6+ps41dVzt26LsIwGrx7up8fvOfVqj+ZBOWZi7rkgeDagN9fHXqODMHKoCznx8KIj4DOM8fyfXfZWq4wrASO1tqZXD1iRBjPBPxm9cdpAtn0S+qrzHFXApsHgCBJHHiKmSoithiI1Q2Nh2d2lvoRB5SMFzc4UHAaDlocMKJDndwPK70rwMdqCCeBjtPGctEiWr9JFgZsNGZAEu1sh049ualBpvKiI4Rr4G+H64ab6bAEWm+CEZ49nJ640pZCy6eLb37y6TNNy7GkSENRHpK0u8bdQIlfO7Qr8Z9EbL3uzPzrbSDmI6gGq923AtXJz7Ivwzd6AyfHfhPVkrIYhdT1QW8yVTlODhRUm0bIFxCWXW6Ymjhqijo0Ote4XS2oNAoDyGfWb/bQmpBvkF6JoXGIv7VnD/ZoXnFUgT1JZvXga5Y0sknFeOzZhfaicisGVdGFKCcUSE35y3AWX9TuKf6ZsRQ59kccG1Kj9u8GRW47ZKa+opfneYwNcKVksDYSic7MS/5o3lVA58yfyRiHJoULkvQC2+UOmgBexjoWilMe+vV1eImruL5Cg4vYLV0GnQeqhy8ghy7S+tTRJKzJjrwC3lEbNmF9OpHJtn+45svK/tSu7dkuNJ699k7BVJHLXDC7EmoQBEol+xFs68JPEqIY3lOEeGLG8uGwpYea1RyTxZ2hAkG3YlVwrd3UawGX6X1x/HRpc3t9BvLRdXvtpBhlAoK4Bz2oTFurKfbmyP2CMrl3qQSKS1vS1cCpvVRNvjhAGv/5MVol7E14OTypjq+8FAvcjvZehUNs7cFYUXsovTP2YYXclJM4ScTWgc8N6nSQ4z+24RLw5eriRyATubBJN5nSyAfX+kSTKtLK/0S07Ky1cho0Pch9
 z+bIPi9H
 1HVm7uCmV8HMpqcwMP+63Pnu6zHEDWZggoqzQDdcBmNnl5PtA07hdmLR7TzIdwmtFrSBQOvFZUAYEwfz4z+ez3hRYBc3jY09HyjkOH+sbOD7gsBW5Wx0XJ3gJ225hY2zOLITC8gyCLYit5N4/eV89VtfmQXmPxXyxGqP9bxnieuObSKcRDT2/RWcFIcc8G4fkNMwudE0QMljcpittc3lf7MEwQmYMdeYUblPXIA7It7FrDxWFvAHrb92H+a58w1X25tFlZUbeTC1hUpCnSpivst+c9k6XJ/+frh0ZqxzGjd8e+BJ3qwWsxG1XQKbRNS0pCdjViuFqo9TKXOPFacPtkvZgLFbIhfTqV+G5/As6qrQQljCeCTICZGCoWkDLbVnJ98sIfNlL8vK2D0dt/qpQLbRo+iUDMBXqWCcnytb2oODyXOqsc+ltQ9ehobYDSdlqDQlo0YuPp7Fa94g6bZAmxIj/EdWgfA0weGfZv2X0i4WWV0vMzmUOIEqEX+G1gJH6lQm3fv2f65+t03GsSwTHhh8mecp2gL84uuMzijIfXMfsrofLXaLXkAo9B1TmOUs58OBPALRYU6p96PnyfXooG8MVnyZzAHmkWmUw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 4:01=E2=80=AFAM Elkin Cruz <elkin@google.com> wrote:
>
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
>
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <=3D vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <=3D vma->vm_end in insert_pud().
>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

