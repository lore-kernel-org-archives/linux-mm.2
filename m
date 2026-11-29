Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61B58606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcmXaEfL
Received: by kanga.kvack.org (Postfix)
	id 5C1586B05C4; Sun, 29 Nov 2026 13:28:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 599296B05C5; Sun, 29 Nov 2026 13:28:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D5BD6B05C6; Sun, 29 Nov 2026 13:28:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2756B6B05C4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:28:37 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 90AE3A08CA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:28:36 +0000 (UTC)
X-FDA: 85488992232.11.B4CE98C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id D8FF610000F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:28:34 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcmXaEfL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976915;
	b=QlctIjWWhOEHPBoGsUmST3iMfv1lRiCBv7Bat1MQQKuppwwpsQx4X+jQJsSm6JELHUUqUD
	YAbBXsVmeUvLDrC5Wi1OvKhmEVAqe4Ho8oUyw+DlGEmQKkI9NK9KCxO5B04T43rQidvw7A
	9Us8TyO0C0hVzty1ToXOkgh+lphbxkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976915;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W5YcOtAwesC4xZYPwgGzk7XNl1VKi9Ili0deBo8Xn7k=;
	b=ns/1RyGnETcDBwF8FwqnpoFxIKiTmyF30Wjl8tdn7+V3ijHOaVIi0laYLgyQMOHNpwLzHq
	6h6Jk02EoORq7VsG1UP31pJAVmR5HcprDEGLZJXzh/8bTgALVBB24J3K8udQnH8oDJstkx
	n4s80h8aAa3fKFCSfoABGrPSwctpsLg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcmXaEfL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21922611C4;
	Sun, 29 Nov 2026 18:28:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277FD1F00896;
	Sun, 29 Nov 2026 18:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795976913;
	bh=W5YcOtAwesC4xZYPwgGzk7XNl1VKi9Ili0deBo8Xn7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DcmXaEfLh2EHL1zVSskmsBEzr2EBuSkk/ZduYVHLfRagEyMJrXTLy74KsIMMkg9w+
	 byQA2AT6Yh92eHwdrRT0zBTB9rXvzYEJqb5jNKC68sYkyWxxXRGAl3/kadbG2ZDdU8
	 VOGJLfHojHTZ9BHRGNiNJgBiqO/J8UmBK2VpI7KO+TfRbxfeEZo1t6cu9+xvZzr5vE
	 2cJyVHsyTakLkaHOdcLsPdSyCtS06XBrcpECDpqWVpT96xAt3J+Nlsh4DwmpmyJRaY
	 7mHrHax5BbjTcEBUYFoTzESpQUdLspcdCvSs6LJ5qioqT0/MpevsnOhtUACMOOPchU
	 W7CdUHrtC6e9g==
Message-ID: <sashiko-outbox-239902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved
 after kexec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, kexec@lists.infradead.org, linux-mm@kvack.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 18:28:32 +0000
X-Rspamd-Queue-Id: D8FF610000F
X-Stat-Signature: dtz9n16fn8994xxghkqzsuwcj53wm5fr
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795976914-941602
X-HE-Meta: U2FsdGVkX192jmgiYoI8xSp8YpsrbxBormawSB1PGN1VZx0LDcP+Q7jXPoz774sQiQZNOGsgnRH2J2e8z181gRdauU8ZQ1Q9G84PQdt2bicNt8LVB+e4tJ0+lZW1opGLprPVCuLcrLIviTsMc1gCXTaCv3YZRnZEKs27ZDVBpAHHCKVtKi75RZye9ESQ3aouHrtDYiiJ1jKf0Cl4QmZmVmLCV94LZSWD7LEnrSLIZuwSCO/HEAnn7EGG13tCz1/XUA2GUZz8Bx7qkuzrla6vJmxodxLtWQBGB9XVNjaYHM2PNOcbY2YM7Z3ajxzeUMRQDbj4SMfJFqoB2/NtlfQlFoTnNGoI86CJqACjC/okia5mSYvdzeSdhZQGhAXzmdxmpx+36ZPhfEeTtuwHtvtjZuFVdhmUx5Fh+G5/ceny97JPuVhyVWPvH9v8Hcco/3qdgrKQ5+ZCT26gDtAESMod+ikPrm6DCmZtkibTuTOd4nh+DxpkUkNH7dfYqCgQ6Ke+o05cn4JVUJ8T1TioR1WNVoDV7ToolQcmwf8w+dkwJUWuAMir2uYqF13JED6LJlselaQ/HjMrV2mFg89cM/cSA9GiD+hTWH69VQhXpDhuXGA77689lTbeCNG47pj10hcQ/vUU8PUdJ4B7jIo+AUV5rgpPhgux7y8wCtsngBB0e/FOsn2cItJie3vQ+s5+XhR9GLDEdgpSA2FfG2E74lUoBbugA60zl9BI6Dw8Tn1ArHhTfs0+oNceKBPb7ZHvRNUygzPvnoKvcCCSkjofdiiffmXMaqQcWwDSEowvm3T8FfmjWtwo5aWtusIqFBiZeqo+aBScwaZSPQ2BvxbmOlCoyrFcojOFYH32I91PLvMDvIoaHPtOHABDvaUUhqhgn/t55b1cJvFglpuGXPYsyf/fO92gU1rxms8z5TuHHbYMDpGRh87MpU2cMUniLG3TVyrPmrNaAlIVDHYYMaKCIi/
 xNFK9ulZ
 QcrCAZ9csXjo1WLubnsEEZ7urTdt6soXHIuClPzPnDUvyC3zBrx9Wpz3jWehpmAt0SN5oxwh4tKCgUN9gEn1s47eUNUE5ri3yupe1LKjZtXpscU2XKx8Q3a8ToIa/nqjA4Y9dOXvXmZuhqZ7RXnKrwvZbKUaK4w6V1gTom2XUBndo6CcutHNLIuyWaN894EDYW2VM5acsq08r1qwFCYLCR/G3TMWOokqHKJlxll64Nu5NBNgtj17EjIwKR3LYYQuKq5zdY+iQqvMf8mFNGRClYuAEo3FWqxkP9R4hVL6KxzWCymdHRCCUnOeI1w5mUNcliiWIz2BImAjewL66FS1UwyzcgzoXQQ78m0/G5/Tr0IrMSq/lt7HHTCEcUGzuft8fiyWVV0xf3ml8bABEs07QwMhP6wyNGGS20Ne46sPliST6frmz8WUoI32ZbimGtjFoivR2cH4SIr1xY3+TeAgLMbBtdYrIj7edAbMAmaNEZ4YemLd8EXlx/iwggPmm4joLCr9v9K3z+Q3arfzFtS5MQyZz6TFlTIZAWHmeQgy/q4sNp6qevwZWZwFU7P6YNg5etcd+VuBBZbFYEKUc2ffocf69ezT319lGhWKj5G6moFyGzJA48F4jtgN4JAo9nYWcB1XO4LgW+FzovQ3aPCH8epS4aoT8E2HSk+CHdFsRYxu40F/bY6KSV94u4xzwXYcocf/zGKRGd6kL1/SlFZBZhnFvfHN8ZxAtDhCx1gaGadFrNe+B5l4L3WnaMpJV0VF47nZEKIXjHkGqV8jTAf/5frSPGjFqJPBjD1baHX6/TQop/fcN+81mvEtnt6F6lsLwtDzXA2Qo1W7M4215q/gKhQ4WcpVIM7HObS6VLrG1ZCBnD67U25oBvl+hZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailer for metadata page leak in
  kho_in_kexec_metadata()
--

commit 7e9850ca466f4abcb7e3445a206026f7ef5a38d7
Author: Chris Down <chris@chrisdown.name>

> kho: Reclaim the metadata page left reserved after kexec
>
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
>
> Free it with kho_restore_free() once copying is complete.
>
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a metadata page leak in kho_in_kexec_metadata().  Should it
include:

  Fixes: 76aa46b9e404 ("kho: kexec-metadata: track previous kernel chain")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1795857773.gi=
t.chris@chrisdown.name?part=3D1

