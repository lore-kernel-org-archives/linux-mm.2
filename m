Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F922606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=HR5abTaH
Received: by kanga.kvack.org (Postfix)
	id 99FA66B05B4; Wed,  9 Dec 2026 16:39:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 977F76B05B5; Wed,  9 Dec 2026 16:39:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88E8A6B05B6; Wed,  9 Dec 2026 16:39:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4D91D6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:39:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D16C4A80E7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:39:27 +0000 (UTC)
X-FDA: 85525761174.22.A6AE43C
Received: from mail-200162.simplelogin.co (mail-200162.simplelogin.co [176.119.200.162])
	by imf15.hostedemail.com (Postfix) with ESMTP id E9A17A0013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:39:25 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=HR5abTaH;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf15.hostedemail.com: domain of sl.lmysyibrha2doobzgezdmnjmeazdkojxgyytsxi.eam3kq4mlxe7w@8alias.com designates 176.119.200.162 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobzgezdmnjmeazdkojxgyytsxi.eam3kq4mlxe7w@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796852366;
	b=HNuk5IRfSAGifXmzaoREHsUAQeIM0cd4JZLUFy/GuqSU1FMo0vyCHlNMHwG02Yc28eOsuR
	41yV8XPw8fax7pBXMxrNeVIZBbMdikCm5mCCFyl3MgoyAdrMfhybgzBw+SQ1s5NmvdQfOB
	1gDJ9tC7zNHsD9+Ly6CK0v2QUHEtZCI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852366;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=TGh5HyRxn7V1C5d2XdZgkiP2IzIo2q65ESdMofUjl5e6Zv/AwAdRSW0MeDkgCVDyQGLIa4
	W+Vzb7pf1QJAYD0ZQw9PAyojLSUUE7Em6tPa7tFgrT35LRNkwu2aD6K+KBkXd0Ujg6FbQa
	FlX/PtIK5M6us9yZhWtmAZDqiVS2WC0=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=HR5abTaH;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	spf=pass (imf15.hostedemail.com: domain of sl.lmysyibrha2doobzgezdmnjmeazdkojxgyytsxi.eam3kq4mlxe7w@8alias.com designates 176.119.200.162 as permitted sender) smtp.mailfrom=sl.lmysyibrha2doobzgezdmnjmeazdkojxgyytsxi.eam3kq4mlxe7w@8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852363;
	cv=none; b=JUAAosmIDNlCNq9WPylcyUFklVYtEjMZAK+gAiM9rxZSuZWjGNjwcyrsIeefv3cEvvoEd96n/xJdjyt+ciHlnoX/n7gG0cyqLssD6tmN8tIXxOvv0LTxS5dLByItrk70XH8lKE/R0PqQgN1PADtdj4mV74Hilp3nCoWFi6QMyPgu2mP+wd0BjeT5XILxn8YmXuRx4VrHMD0g8KlS1PhOMJUjdnkhPCoCK9Uw2By/7j+cCJde2kgCFvEnAej2qzaaglZa1O+K1P4rhGnTG9c2dape4DPzAzHF5mArXOV53G1xc4aah97BO8aHhD4BbYhEEkhAoxC7tcJDIVbAVx96tw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852363; c=relaxed/simple;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=UNbArLFpPp0tqAOwC54Qo4micbz9x+rWHNf1mYvitLNNlBmpLXfhPGpNtkCvli3XahPbxsrdpKHvgk/GymJE7BF89UEeQ1zVT1PmdQvjSVr0MFtbZb4vCYCpJIde2iPTwg9d8albSmO5L+0uJyYB9mncVrc8TtRe4KiwOrPRce123uXRwgziSRZboG+7QqSN6SAvR+YvSWOAtDPq0iOn2XBDkYG4dL5s8iaxZBwoM8s7cfHoPcWRlBxMVCIxVNlGZIz1WZfj3ThgUAsJxIEkAux+BCBiKyljC2MYGY0FDjUTPrtKyYeNnS/Wk08UboJvjWADBYBwz8VHk1+akdbXLA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852363;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=HR5abTaHKuVXOjEWp6TvnEQ64yFuDlhLm24gxDo6Lhn9DU9nI5ZWwxOOtzygtNSGY/BRlq
	tc3qBdU4t1+Z8oE1KuRyzzK+TuBCLJbbEqX54UpDuEZzpIdTX2Yrr0hFx4Y0YyxeQ5LWbn
	JdrlDG/iyt64ZudSqzZ4y62Mwn4rvuU=
Date: Wed, 09 Dec 2026 21:39:14 +0000
Subject: [PATCH RESEND 6.12.y 1/2] x86/ioremap: Sign-extend PAGE_MASK when
 aligning the physical address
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
Message-ID: <179685235968.7.2957432771086903781.1847891231@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847891265
X-SimpleLogin-Want-Signing: yes
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E9A17A0013
X-Stat-Signature: rk3b6ytxqp4ekfq5cmtbt7j44pfek175
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796852365-32689
X-HE-Meta: U2FsdGVkX1/NC2rodwX2uXpCVhNIBYe9xw7SLe9els3aw61Fw2NMPUHnFR5/cb1QxF4B7fajo7vmUxoDC5J1mrkUfrkQbbevtaOKlyjG4LgLymhcXA/C/xlOp1hoO/a9GbYoPtZ4+4+59f4K0o2O6zDlpdoLEIp00brrY4wv3STgVhHtGSu3U3Ioz9CzlyMCgQNeqdZZoqjtBEkcsfpkqUL8VwRZEfAyRWAIaVP6wJ1s+4jCjhKAjjs7UXpMx/6Z2HMmJUFUaiky+Sem9c4xyDy9W7qpyIGY7eaTzfJeTlML5pbySJVDEZjPTEoBMLonSscWlJjYUkBq3kmTcWUubfR2vUyaPazVsxb1jn9FL3asWbgYki9xPOjcetDVJXCvI83aXkKG/f3mPyyH1RpTBS75wfKNnmcB3xJLwwaNi4X/evbV1l9GJqe+0/JoQiyCiIlirohXvNRbUQJfFx6xpDGan5Q4eJidr+JVuAK/zMgQF/eU5//AND18fNVU22nu/qBIDvUZmlJ5P6eT5PlmQkww9Y/mZYRpd/fb2mI99pTPUcj3phSApJBLoxfzbjyNPVdsaq5Du+dBqbsyFkCKj2kAYZLwLkGLllfMCnQaela70WZJG4NCIUAn/9oror5xsrWpXV0ox9l8D3cQcrgXsGt1/0jpkrzkCwdH7cQkwEhQQL6nXylfm8BH0jArMFtJ3f/WaVgZK3Bo22ndlr4o6GPhMuljY5QX6EciQ8DMX2cKvO7/sIyNdjqvTqGXNJDAWjsQgvmQIEdhBYuhABifY6UhF8Id+armN8irf5RV8b94nen1/iuLUvZliQFSVM2696eLHbYewT2uRA5AJbHKomXxC9XAhHAYrrQM3eEFfjWdn2p6+fZwiNuQo/fKuXEPQEMLSPDgtnCljNfXZbW+NWEucAEXn+H5gbf44HVT9utQz8Tjjh7u6PQKJC9CGc7rNLdckpx6+XwTW4GllLH
 VHsqaWKy
 DAcsOq0dgMtbHfuUq1LOLInSAtnUSW74yqCLDQGQbhZCkIwRUV8xXnsRNQHZSuQ8va3wOjsgwWs3qUXGleLjcDFWpMOPjONx40c40Z6SmIvz2XpUBr2qdW3URAyMg9c3Wdq4pg6iSJsrFP/XoJxWnF/qE9lG33IVvGPvenRPi1Qu8h57DpCX/L/xUOU0ZKyp9aanGOVttHU+vegfZc6yBQ2wXH9T23vA8ZptJ02oJMr4OYMNXkvOXg/o0BkvnKSs/I+gl77chK/IBw/AQls3CSCChxKqVTSzJAFeGcxdBMq0DEye9dN0cFG4GvobyKZ1ASLlUKnkJYCdXCBPcMgSUxUcVgAAHL8EYv8bLxLkwHEeZdNBqdGbRYqqGZTFHikAy0nNqhpm9Gq0eDjCQJlkhtk0Pj06VQQkd6GnXMQiYS9EYJ34WQcRaDyhZyveIlNK51I/g+AB7rOS5Lb5vK2CTojjdLWMhfMBfwL2gO5i+ECCliiwnLEbwhBMsimVP0UrLY1Bbg746VXipgdcULCDYk+6oZSUfgRP0XApiryo6D2YTWHU5lEqLchvtSPnDpcmVyHSBd4OL0s9DxBkHcrQAHwGONqx+a6ziByk3XOAQOkOp/k8bz9J8nmVBt7q+CUhMUddQDAGe5Su6A8wvd4ZeQJxWspaBlkCok5jzDouoOkmJBmmfkDVGgc6DTOE9Hgk1LHvkV2E6jke2ix2LmOTxhSiCxfkxY4FXDr3zavsj3vL/MG6o1i6fmdmwzY2K3/XD1KzTUmhaF7Q9auurMErUkb2LYsrW4fBwlrqZf4LlkJ7rACvZ2AISE+FqQ0monMvWpUfVTCzD3mHNi3vMC04CZ3r93A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

[ Stable-only fix: mainline is not affected since v6.13, see below. ]

On x86-32 with PAE, resource_size_t is 64-bit but PAGE_MASK is an
unsigned long, so in __ioremap_caller()

=09phys_addr &=3D PAGE_MASK;

clears bits 32-63 and ioremap() of anything above 4 GiB maps the alias
at the low 32 bits instead. The RAM check runs earlier on the original
address, so the alias is mapped even when it is system RAM, and the
caller's MMIO writes land there.

Commit ffa71f33a820 ("x86, ioremap: Fix incorrect physical address
handling in PAE mode") fixed this by masking with PHYSICAL_PAGE_MASK,
which casts PAGE_MASK to signed long. Commit 4dbd6a3e90e0 ("x86/ioremap:
Fix page aligned size calculation in __ioremap_caller()") reintroduced
the plain PAGE_MASK to compute the size before the high bits are masked
off. Cast it the same way here.

Mainline lost the bug when commit efe8419ae78d ("vdso: Introduce
vdso/page.h") and commit d4a65302dd84 ("vdso: Change PAGE_MASK to
signed on all 32-bit architectures") made PAGE_MASK signed on 32-bit.
Those rework PAGE_MASK for every architecture, so they are not
backported.

Fixes: 4dbd6a3e90e0 ("x86/ioremap: Fix page aligned size calculation in __i=
oremap_caller()")
Assisted-by: LLM
Signed-off-by: Radek Marci=C5=88a <github.unusual340@8alias.com>
---
 arch/x86/mm/ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/mm/ioremap.c b/arch/x86/mm/ioremap.c
index 8d29163568a7..14529884671e 100644
--- a/arch/x86/mm/ioremap.c
+++ b/arch/x86/mm/ioremap.c
@@ -223,7 +223,7 @@ __ioremap_caller(resource_size_t phys_addr, unsigned lo=
ng size,
 =09 * Mappings have to be page-aligned
 =09 */
 =09offset =3D phys_addr & ~PAGE_MASK;
-=09phys_addr &=3D PAGE_MASK;
+=09phys_addr &=3D (signed long)PAGE_MASK;
 =09size =3D PAGE_ALIGN(last_addr+1) - phys_addr;
=20
 =09/*
--=20
2.56.1




