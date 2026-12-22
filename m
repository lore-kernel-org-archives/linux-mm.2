Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B7AF606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 13:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KoxLdd2n
Received: by kanga.kvack.org (Postfix)
	id 40B096B05B0; Tue, 22 Dec 2026 08:16:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 394896B05B1; Tue, 22 Dec 2026 08:16:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25CC06B05B2; Tue, 22 Dec 2026 08:16:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AE48F6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:16:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A9FF81C4291
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:16:44 +0000 (UTC)
X-FDA: 85571668728.30.87065BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id CE83620014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:16:42 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KoxLdd2n;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797945403;
	b=F16dZaHA29mrzuvp/LqFubHkip2Jf0/YHB9AIwhzKggBYOW0sZ0SAAVbPog12DDMXuJ561
	Wb2TBVopojQGL8CWv9qMPzZNb0XSY+GITF+67J9mEcDcknmL2gfhJJMTHcNL7hZMtHjBqS
	Qmw4KyxPPHVits78VM8WJokF8XwzmX0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797945403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=;
	b=2RTduGDsRPQQ2K4Jsk3ObXl54Vxyd69Nx615RUi2HF+2Rc8YKLBl6PVDTIPTK5viGLb3Od
	73Q1AJpwZU6MAnZAeQG111AuKesFINYrFBAYmTeRhpYSsguTztbPVgED0rDyaikNkJWgkF
	28td8AT7t+PaCNxmcyqP5wPNGOKUq/k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KoxLdd2n;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D361A4039A;
	Tue, 22 Dec 2026 13:16:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C15F71F000D9;
	Tue, 22 Dec 2026 13:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945401;
	bh=nvmSBNDGOv6dzXaZX/SkqAnY9Ty+yzmc1MOmPB0iw7U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KoxLdd2nGVEZXln6XHm+O9ZOqtsukhM4YToUVkMa6dM5F9oD0mKdeIUsgmP5IBy96
	 z3fhrFG42xWaI1i8Wxsh7ULliO5RWGqliFhGwimuzLEbdGYayfWOsHkDQ4M3wZItV9
	 XKiRn1zbBsy6/Z8DfoWZtzKRRjR2tIUF1xYhr//Jb2VoKxc+B9TbkpIDmIijpDRnkq
	 Ayw16Drse8nDB2rk7+pbmvKEBajHOVfCCX4KAwP9GllF9+a5e74JSPRt3YDj4oXf2q
	 OAIb/mh4nuuJ+l3Jcrovnz7U0zhuZofdT+kDLry/O/dXRcac1/fbFFC6y1zeMaSl+e
	 kxuPAG2vuIMPg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree
 property name
From: Pasha Tatashin <tatashin@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
 linux-mm@kvack.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261222071055.597-1-kazuruuni@gmail.com>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
 <ayesLWYsZz_OB3H1@kernel.org> <20261222071055.597-1-kazuruuni@gmail.com>
Date: Tue, 22 Dec 2026 08:16:39 -0500
Message-Id: <179794539956.2593083.11726110912018451516.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=t2jqlMaw+YRWjFOJDjcrs37hZbcLTHeoMwSNnXOokb8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKng3WggxJrkXroIQZX1nf131QLFEeLudkbP9m
 Qmr64Lk+reJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCayp4NwAKCRC7dyhM23N6
 3rKpD/wJare7Cru2jr0L5siJmvX6iZJPOpJjtLNPj/GyVRpgheYSDYpAqoLNfythjEVaaN58shQ
 6ycLO6nwKHnIgl0PIGvzgX1DCw/E78RYlJtN3Q2BT/wMvL4S9DtS2JSCS+j8KulGtPcMBq5P2DT
 Fk8fD+2vXPjNXATPsnEEhQmq+6wvkH66BgdY7WhbRgYinP9YvXuuG7l8MmYQ4CKZ1JqvQ8+SKJt
 qLAxgh32otygun87ZUYoRrbpOlnt7xouMIwljOPP6LcdOKNZXnVTMMFE7eFfd4oD+s6g1ohTq5G
 4IAXY0GBZABCXXOxZvZLujXVZ135XIQneUeoi6sC6rrMQC4rVSvnVMc0jIf+WEG9qY6suc0qtmb
 Fe5lI66VkSq5S6zF1ivVF/hFiy2OvHnLA05Wq0uT4zubVbjcaxVXKmz0ShDCkAtSlXNztCzIVq9
 7ORX0vLzxvM+Z68jMw+ar4EFPFYjD/9pBNfrp8F5WF2y6szjEZ97qhdo6ALI+TGY+PzEloZYAkz
 LL3gl4UTbE5IA53vjZi11XVMJSHkcuSt1su2rLxi4K7ksMw/P3Yf86xtyd3Bg3kRugLGQcFJ08V
 JnxS3KtmHhs/nWS3y/YopLEyU0yZ7OGFDIk5gBysO1Hf4wadL6FbdnAsuDCKR5mVIUDJhslhsGE
 c9pcDBIqrHg2Jug==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: sbr57miq8ci7bh5r3rffrk1csc31d8dy
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CE83620014
X-HE-Tag: 1797945402-356726
X-HE-Meta: U2FsdGVkX19579OcyFy7G0HaqI2UGDf+DIHQQ38KVtoI+3GeIhtGQQMi0hHnjsbscQRq41Yymy0458CFwSAauy0HZzvRBrrewK1mgtpqdvUzGoB+qxqir2mQwseMtpsa0wsk5nlANAF1eo+AIJESQXtQFnT3kbpU/Ur6oj+j9vhZ4eAGB20LemOPUHZDMWdaYqfNWVzqyjRhARTN2eqp2Q4tBvqK3+Etu8tzPlBtx9APQycNrNaaoeZPHTtFHHCYTlbvqPcyF89krosCRvdzBZ5NYW2rsme+ktStWOrpCu20afgvZ7Pl/mcwuUw3vCyD5sFk5teyrRbq8h434SMYeHpdeZdbKW1v/Iwyy3sitqpfYsmE0g6ikxfN4fKA1lMgzEujSNoCy7g33mPOOA+g1koQhQB79AI9q44Lp7rD0NBFSAwTvDkIGFVw8fbigE2YTqMAqDp0laZr0WH/u48n13DI/BDZR8atHP2RIK1zRR5G3oIZiUxLHMmT69zgYABeNd8r0Z/9+61GqdFmE+4MIYa2/zPC29QGD3mlh38uHkK631wW7Oh172c/CV344iLCb/4+8CqR6fY6XsWaWGRJe79v4QHfEa1avNnwRZUvdA65dszuhxDD8nazoUAjuI8ZHsBMk7/dj33qK5APLr9KFCY58y2Oe1auh40hNgF3+hDD7jfWwjoOdadI1H4NkbiUDePMmZAYh2pOaRofGzMKrtLc8bD4ZA3Nd9UnOIdhfEQKcNWKa1ommPYG7OSl4hc+cfFRPZpUsoRI3ZXhlKLucBwvhhMO9LRnrKn1lJVjmklojtmZICnrP1+OBSwnPAFRevmmgrxMUqdY16dqfS85MsLWBxb9I5ajuUwJMlq2X8BCjNGQwlT27cM1UR4GH/9HHeWIRe0nuJoX5lgMx2Lc6WbDlmwwH7IlSWtehOrTdM49Lv1Mc3TTW2D3R7ZDEjQk2emO3YNaCcZBGYVdb24
 nPx4CTCw
 0f4wO+UNKUmg39rdwvGLRDQ5L1pbLzadzNw0y18Xoz+6m0818I8t2tNFmIVGQh0R7bDomVfyCB8sDll0riZ7l2HnThG2ckL/bvIfvuAHGliFO4n/Y++EVKmi9XWDStevtar/2eNuseJ6hlLKOCDBZWwtMnkA9FZ0+L4NRGlYtjVOo07l+OuupR7bEurjnRhtevAdMXF+KCeikic7A6YS0k1LO54mk4QF8caxqFitvfR2ZXmh1XDtfiNj0lkiFr03HhcWIvEsqz2i1+R403JXH23El2Bzun1vwaB3R7IRc83W4bhZdJjcIGmK/v+zjuW5E/I8XDyu+fMTmCNIARDS5ewJjz/G25R/L/pSGGfm+hYsFbvpW/GiehzPozeSgWu8aTU2Z+GC87a85TMnrwqrh8yNPqkeQNmOlyda5VdiaSGujRduk4rG1jFJnOpCaoiQuGLbX75e6BSgVGrZymQomQMZTnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-22 09:10:54+02:00, Seke Kazuru wrote:
> Hi Mike,
> 
> On Sun, Dec 20, 2026 at 12:21:33PM +0200, Mike Rapoport wrote:
> 
> > Please don't top-post on the Linux kernel mailing lists.
> 
> Sorry about that.
> 
> > https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/
> 
> Thanks.
> 
> > The renaming series should have bumped compatibility string, that's the
> > only fix required.
> 
> Agreed that the string should change. One thing on arm64: the
> compatible check is in kho_populate(), and early_init_dt_check_kho()
> returns before calling it when linux,kho-bootmem is missing. So with
> "kho-v5", an update from v7.3 on arm64 would still drop the handover
> with no message. On x86 the receiver would print "incompatible with
> 'kho-v5'".
> 
> Would a two-patch v2 be acceptable: bump KHO_FDT_COMPATIBLE to "kho-v5",
> and add a pr_warn() in early_init_dt_check_kho() when linux,kho-fdt is
> present without linux,kho-bootmem?

It sounds good, thanks!

-- 
Pasha


