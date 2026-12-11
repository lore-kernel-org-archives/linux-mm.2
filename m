Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5237606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRh/4Poj
Received: by kanga.kvack.org (Postfix)
	id 85CAA6B05BB; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 834636B05BC; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7222F6B05BE; Thu, 10 Dec 2026 22:26:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 512EA6B05BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:33 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 547A81608DA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:32 +0000 (UTC)
X-FDA: 85530264624.16.3BBBFC5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id AD30018000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:30 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bRh/4Poj";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959590;
	b=1TCO5s22i62jIoKpaxnSxtRY37W9p6+ti+v9gznMLJ8xWZM5dYNcwSSXDgrKc+yle4H9ww
	y6cSb8nYW02hL/7evFjA40NZ7fsKGa9lUH9r26j2ju4zReFZmHCtHiizMcSGl0yLAPG3pF
	HLUWvsd4GmS30ShWXEkTHQyiSPeAFCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959590;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l5OoeheXJAcbImh51K/3e/rtg/EkAy7N/CwP2lAS1Ck=;
	b=Lt73beICPaZQsSGQE1PPf2vHLcYilXBhLBU/n1xRzbKJGSJtVvR9L4LW8n1q2pET04jd7E
	rFV5ryFK7kbp5twW3Wv7prW/4GVrG0DSJPGxmM/w41A+2dOpL4sFjVx1KpQ5B8Xkbh1S2R
	cYiqY0ocK5lUg65PlWou4HLP/GhRNPg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="bRh/4Poj";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F9D9613F9;
	Fri, 11 Dec 2026 03:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1831F0092B;
	Fri, 11 Dec 2026 03:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959590;
	bh=l5OoeheXJAcbImh51K/3e/rtg/EkAy7N/CwP2lAS1Ck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bRh/4PojKLFjQwf7z5c+nZuWOHXwBXl/GJCT/KKdFJ6Pjuso9W7ahCxT2c+dCbcUJ
	 3nO0wVa81Gdt0IdVrTQBzQ2gArJJBfC+hpeltdEQyAP35UeFDzf20f44ySBAIoyxr2
	 ob0gFyXiTFX4BWjPd3pTgoO7KlU3K3aEBzLcOOrL8TOHBAaJtogkMd8ogmcy/M4Ibf
	 UewGjyRJLkWY8zAliAm2lltm3BmBOK66hCcFW4XHrpPjsC+yTlh/KrA/QylogB8YZZ
	 4cEFTc90AiL7YSWF5au+Pcr8sYa1XIL8e+DNm0hB2O+ed2pTi8tHqNipF8cGHJM9pp
	 fcSmHASv9RVNg==
Message-ID: <sashiko-outbox-262498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd
 for replacing in-use PMDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-15-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-15-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:29 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AD30018000E
X-Stat-Signature: owfztizpgjirwzet64khr98tpaagcj9k
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959590-326400
X-HE-Meta: U2FsdGVkX1+ZK2gSSvch8sSf9yqIDOdzDxfalEfMt2unfizsMhGojnYjiAsPg9enxAMnCx1e7PjtJPSf3w0iuKjgPO99TlEXCxLzHDWJhmIoFLEPRvacJUJ1w6TD4+oidk4PwL7VXsjFuzVKZuaOZzTDvcdXmxwH2IyOm7eSmw6x0RB7acrj3QvAg9iNWtgQjYA9rTNdUr0nah589rSXpMQmSxHjvnwvAPwRSB2qLOkZChSNyTp+LZcLVaLaZHd/JXdui7bYixbd/5bZIVqRJ1seFbsRuLq39QKd5cUxq8j8L8zVhAooUf9bSPGAwy6QYcA/tAjtGNSnXv6HJK8ZhnyC0dQ2QK0Qw7zpCawMDMOQFYydUYx57NkvkK6030Q+v8Qi+8clP8Jqp0NHXoX04gi3lO2fp6fNSTlkItK+xL3eMqsgrdnodmQzIdHkkjTajJ8zi2V5zi/PNP4rdbuE4R1prTU8grvs2e8soUpY+XmT+Bmt85bP9RllnIvnFJSqlu5esdSrU/Uumd0D0tvE1SHmL6Nct7R3deoGew11cQvZnIcMiRUW7gtafDr+u8n5AYidaDpUAiwCek8xtbQHqZRb8B0/pagreV8CA6qRZzmp/E2SQ4qvdX0mPCfyDOEFKJP3no7VUi/eywUUb1Vv7Pur88dk5LYLnfSYgj+TnAPvEvTdqghjKQapwWwvVd01aTMLQ/YVk05Nsahaen2SOJe/5iSOPfbEh91mGD3vHsn9TqoYEmEnqkNKJ6CuzEbWMSLO5GLMdmiEMRYuPPEyundd7dLqeZsY/9WPy9XGyIe7rfIXNX/9lHr+hI2oT5biBbi5hjV1XecP8IHhKqYCzhgDB1wuWoxct92l7WOBdUeWXvmEqGhXz6TBypT2bJu5FZf3nRnPQ+InagyMyFa63bzfsFigv0245PaghTiKlkq+UygEvFJQElZAzqBQ06hy8rInufLf1iASB3ag13+
 ZJD0+p5T
 +XkJBalNhwlIJJTh/yeB8heM0qFStet/q6ejd3yK4X/fxxCp/BiZ6sxBKvn9obBHwp7zJL3sUkeRkWnm499GZ6h2zjAvF9F8YWGchpjTGG4FV6fIBDiBjkoo08LZnQ1fcE30wQH0viTxQDivKbMIolKz6Qw5N0SF9bHOAAO+Ctf06VXvta0KDwXx5qUacOnemTLiqOCpR/h1MycuO9guP5SqF0jvZbQpBn2pr7g7z+eTPbOHJGfqrKg1u62IvKH8X/a4voJTaHnzEM/eJL8kym36rxdmxja4GAlmX7HTV96k975GJR1GfPkc0aYsMGxvOZyxfpF/AKdy9Ut5KZ1ewdHhaUEtqxG5cEWMu0Rdecmnc9sd/rdyzx5PQGPnfH9mT0hvJIJrYsMZEufJv8G1dAyVVl2t3ngmy8gJnR3sQialqAKU1yr4ttwtGqhK5wnlzIvVTp96ywiV81RYglk6LazRPregmxYvmNZ2IzQX/FLGUfYEcB16sD3ZAEq2ov1QN4MNiKoEGJAOfHTRgmJbNeOC4BdcDhYKlIgXM0QFmkpmcy9vA59rdqxIEc1qIey4BFEREEVjOy3eMJIPsGz3YHc0hO/MMUDYNc1x1huaxs55c0c6Fy+rjI1MZgPyVe9Qpob+eurarEv8lvnugspgf6JZXxttxPuXRngf4ykqg64JxlXJQaM2WWhcWUSjLnP6467ruPa0+Kdlqca9GDGXkh02XLHLQ6nn59eX+z+QxlcMz+PIu3+Ag2/ivzX11kHuQz0w0IOuDG+GppWLuCCUcvltcKEg30E9zF3ICELvQGZdt8icMtyVpX7pirxiUToLIj44932i89Zn59VeuYiwI0NTFYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: vmemmap_update_pmd() returns int despite maintainer void
  request
--

commit 728009f2f4fad9747b78ed5b17bc9b491bfb42bc
Author: James Houghton <jthoughton@google.com>

hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs

This commit introduces a vmemmap_update_pmd() helper for replacing in-use
leaf PMDs in the vmemmap, provides an arm64 override, and updates
vmemmap_split_pmd() to use it and handle failures.

> diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
> index 9174fa59bbc54..eb71141af306c 100644
> --- a/include/linux/pgalloc.h
> +++ b/include/linux/pgalloc.h

[ ... ]

> + * Return: 0 on success, or a negative error code if the PMD could not be
> + * updated, in which case it must be left unchanged.
> + */
> +static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
> +				     pte_t *pgtable)
> +{
> +	pmd_populate_kernel(&init_mm, pmdp, pgtable);
> +	return 0;
> +}

[Severity: Low]
As reported by Muchun Song on v3 [1], should vmemmap_update_pmd() return
void instead of int?

Muchun recommended returning void for the vmemmap update helpers to keep
HVO simpler and avoid unnecessary error-handling paths unless needed in
practice.  Keeping int extends the vmemmap_update_pte() pattern to the
arm64 override and adds failure handling in vmemmap_split_pmd().

[1] https://lore.kernel.org/r/4508589C-2E30-4DAB-9465-73121835D0D8@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D14

