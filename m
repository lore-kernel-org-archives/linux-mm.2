Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF8AB606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 18:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/C7BroW
Received: by kanga.kvack.org (Postfix)
	id 347366B05BE; Sat, 19 Dec 2026 13:10:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F7A36B05BF; Sat, 19 Dec 2026 13:10:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E6DB6B05C0; Sat, 19 Dec 2026 13:10:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E38326B05BE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:31 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 59CFB1C485A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:31 +0000 (UTC)
X-FDA: 85561522662.20.C19145E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id BCD851A0014
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="b/C7BroW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797703829;
	b=5UUS/NEZjyEsRy8ylfjRsGGog/jgQAbASbFK24gjfzBqYXA+YJO2QgXe+dgw20UzbH3gMv
	v35GT6fL6HdfO4FRq69jHz7fJyoRNdcB9y7eHOVIgRGUraqb7Fe03pt8dAIhgDY9O6s94n
	fIGyfK1Ll91P+Cm4X9AqN36EH/c4ETg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797703829;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pUbR7hyaPqZi/Fjf4NHCDdqEUCJYS408ASfdhqrT+Yw=;
	b=3Meek4pripsommBUiOQtSR6xRhBFNVg3fgGQDTi3qtMn225ic1pJJgWHkCXv965zO2QzbD
	prfiFKOq6JIrBNTKm9QqbPOipciVNIegbXJ8TZnYrYMb22cYB9njB7icp7usjgqmGNZB+Q
	zKhDKO2DvKULcTqg3xApW9gJt8kA48o=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="b/C7BroW";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7232360D3A;
	Sat, 19 Dec 2026 18:10:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DF61F000D9;
	Sat, 19 Dec 2026 18:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703828;
	bh=pUbR7hyaPqZi/Fjf4NHCDdqEUCJYS408ASfdhqrT+Yw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/C7BroWGe0CRLMVcvZUUw85TuJ3v+XZQMBulD9itNpgBDLAegrhtBXvB+R92rzdp
	 hKwb6Ltif5/cME56xBFlkGuDNPQcC/em6X+MJle8BiUgYYAxupWPM5JNYWABKePKg/
	 +swn81Lx9pKf8Q4yhxU7aN0wT8Gf1a8yRQDe533asv8m9/TEO/qjAcCGsCAwVe21gq
	 /KDAQaHZXloa/5jJcafyEB5Oq6Q90zKWdaZLnPBE+jTrpzGuMFr3OvC9EmIyy7KKFe
	 zWiHOisBgsyrI5pNiS2ZjjAoBtkcRbZO3YSfql6MXB6uXEWIi/lQ+P01hRPrnr+SsX
	 ds/a9/NkI0ovQ==
Message-ID: <sashiko-outbox-279754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-4-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-4-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:10:27 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: m1bqyapf7b9bayea59s93ye8yzeuuexw
X-Rspamd-Queue-Id: BCD851A0014
X-HE-Tag: 1797703829-244905
X-HE-Meta: U2FsdGVkX19l1GulEf0SVGZpc+n8D7LdsHNzsG9op+oEeVSTY9sq2bR9RvhP8X3TEntHM8gx9k1RMzUE+utN14CBklt/xL7Tb5D+gjnOGufIxxQJ0FVHfZ03B7OS3pcvpLYWBcgi2YndzJwCophzmT6a2tRicl2FzurHKKibxqfNFje7gRzOw5QjEk/mzktFhiNkOOXqh1tgLOjDabY7pRRde6IVHsQAr2WdKW4G1BCRdctvNkgLXjwXVBgpclcwn+ksNd2OUz2Q8a55QsCo21kS1x9v/k0film5kThAo3yG6W36dRJm8wHvi/fJvSy87rXj02Ioea+aeQge+boo4iit5GdepHpD7No1o82Cj8atm4NzdEg7LGtZVFGYLOUxk4cBQVW66WtDr7BXhtQG2+vn4pdXZtN78fHTcDnbRm2VSn9GmJBmlm5L/Ml+iRSapt6p6xzNg8GX+bMYkx5NFJT+LpCmOEgp85fVFx4oNWaZqjLmzTRd4BxOtYGrP4NNEBLnHHJ6SS9mtWZbMupxxR0H8nivVvE/GKIFCgATIUBWJC4ogaVZ1YG3DRcqVrCUd8Zfslr816KNP4tVIMOc46vKv1k1EGciQ5vjPN71GxYcwHT3fryGVO/4V49HNvIhTg4o4Kom67BsyijiAOlB/+RwwfKtRRIbzZxyzHJdzjaihuExNrRyBOcxDgdwsIkZSrRuwLgCtqtSy0AI133ud681XWVENDvqjz1CUUFYqRCocUjt+x3AlX9wKXp/oEwALDWzaEpfotZUZjMtD44iwhqedS8p2HL4RZzpl5T4sW6IYNqGfQEGxM360hNwsuxBeipWa7pHdkaT7DpopOBHqbZjVgi05/MJW5UcyErWQf3YNZ6tPbHpIF5ROmA0bYdeaBMPo7GLB1svVyJ7eJdjLGlZ3yo7cNbvyCGEEKGMTrc17LhTcntgNd5HZG2s/N9y4fiXdMyWh6oLljFVS0i
 2Y5B3ldP
 /HwKIyBld24AsytzGyOkW8M17fML1RPwCoAExfaXITIzBT2DFxEWWv3zr3va+vSDYmcmOyAEFo8eP7qQVsKbIj1GUnGlsiAeqTYlJ9MgxlVgWt7VU6hm3eLRkpQ7fTjEZLlMiV0OPC0UYXFY0RcW4S6flg6rluMF1OrdjoKO+agK/h7iWEc7jRQh/6Sbh9P02Kr9pspwoZd1btZMNQmmMZ7s5hkmWoMeNobpckf3gsUI15Ubs9h5A7LD5ZRsxRQ81EH9Px8k2pBYCq50Akze0sSheDKqtk0JVtAXel9SHRt04KKdw1cq3CKKMISQOdKPe/MH1NeAKeVfQKdFV7wkB095eMJhC/ATMZtMuzkhbJ1he3HyPm7O4n1WPIxhWuOM+4oieEJH5FDz7NctL8qYJFktje0GxfncxM0PVWXCukcSMuPmcnU7CuztKM/fWS5o6glhGzQEdPB38nwWjIlAgUJzeMOwl3b4+Pm7+FcphN3UWC/lvA36jW1pzaYAbEZ17XFgVbje7O6/jrqDFMMiDoA9xAhSTf4Ua/hEI+H+gHccKOYim1oj33vrbl/UPgnNgW0KX7RvLdWbyVbPSCUNmr76RQ0gHQA3g4I8JBnvF87+yfa1nsgIzJrxxTN2+yViII5TU18fVaAFXOTS7TMDId5wsmTtClwcU74MVnBnAUC2auax8Tbuv/KC8SrDKvery2Yi1OikcoM1QC93L2IuxRdwnDVvf/Kg+1DsFv4k/eecJcPLpqmPL15yF3EdxSle52jtOp68LToyJTEWX0Ti5t07m/eNQbboXaJg8FKSzNl64GFmtIRpUnKzgv2lMWp4PP+FP7TcmUGLJBotS5VC579/fuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ext2: unsigned underflow in ext2_find_entry() when
  ext2_last_byte() returns 0
--

commit 7d7be77dc532d40ea6fb2d8b374a0dfde6e22552
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ext2: fix 32-bit directory page offset arithmetic

This commit switches ext2_last_byte() to 64-bit loff_t arithmetic with a
zero clamp and updates ext2_readdir() to compute ctx->pos using
folio_pos(folio).

> diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
> index 5de32c221a83b..7bb97035a8959 100644
> --- a/fs/ext2/dir.c
> +++ b/fs/ext2/dir.c
> @@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *i=
node)
>  static unsigned
>  ext2_last_byte(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned last_byte =3D inode->i_size;
> +	loff_t last_byte =3D inode->i_size;
> =20
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <=3D 0)
> +		return 0;
>  	if (last_byte > PAGE_SIZE)
>  		last_byte =3D PAGE_SIZE;
>  	return last_byte;

[Severity: High]
Can returning 0 here cause an unsigned underflow in ext2_find_entry()?

Previously, when inode->i_size dropped to 0 for page_nr >=3D 1, the unsigned
subtraction in ext2_last_byte() wrapped and clamped to PAGE_SIZE.  Returning
0 now causes the 32-bit unsigned subtraction ext2_last_byte(dir, n) - reclen
in ext2_find_entry() to underflow:

fs/ext2/dir.c:ext2_find_entry() {
    ...
	de =3D (ext2_dirent *) kaddr;
	kaddr +=3D ext2_last_byte(dir, n) - reclen;
	while ((char *) de <=3D kaddr) {
    ...
	folio_release_kmap(*foliop, kaddr);
    ...
}

This is reachable when reconnect_one() calls ext2_get_parent() without
holding inode_lock and races with ext2_rmdir() on a multi-page directory
starting at n >=3D 1:

CPU0                                 CPU1
reconnect_one()
  ext2_get_parent()
    ext2_find_entry()
      npages =3D dir_pages(dir)
      n =3D ei->i_dir_start_lookup
                                     ext2_rmdir()
                                       inode->i_size =3D 0
      ext2_last_byte(dir, n) -> 0
      kaddr +=3D 0U - reclen           <-- unsigned underflow

On 64-bit kernels, 0U - reclen zero-extends to roughly +4 GiB, so the scan
loop reads out-of-bounds kernel memory until hitting a zero rec_len,
matching adjacent memory, or faulting.

On 32-bit highmem kernels, kaddr wraps into the preceding virtual page and
folio_release_kmap() passes that address to kunmap_local_indexed(), leaking
the kmap slot and migrate_disable state or clearing the wrong fixmap entry.

ext2_empty_dir() uses the same kaddr +=3D ext2_last_byte(inode, i) -
EXT2_DIR_REC_LEN(1) pattern, though its current callers hold inode_lock.

Skipping the loop when ext2_last_byte(dir, n) < reclen and passing the
original kaddr to folio_release_kmap() would avoid the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D3

