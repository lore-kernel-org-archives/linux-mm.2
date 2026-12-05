Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BF8B606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HE82+TTE
Received: by kanga.kvack.org (Postfix)
	id 9E6F66B05B2; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BEAC6B05B3; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FB7D6B05B4; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6611E6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DA952120316
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:56 +0000 (UTC)
X-FDA: 85509130392.02.DD63A16
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 54F81C0002
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HE82+TTE;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796456395;
	b=uIjyEGS775oOO8Cn4B5P6JxfiQJthnbUxByt4fOOnHYMBC7nODZ9jlsML1mezBi/xmB0hE
	pQuhjcLLbE/eKjaUbBDOFVpTcu9U27MW+rD53XsNZzSqqnOARQ2MtdoFnTiJTN/6bqiSRU
	4SSH4fhn8eNf4i4cBBrPQ1OhOhSrtSo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796456395;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Fa/5tmDubdxfM3ABBgSUSS6ojaDQ+mLBL93zV1Kon4=;
	b=N3J+qwmycnKePIBW6lJEpzucLhp3OEA0rmxbz3CwzgyJ1YYrV5uRlNrZUBKp+XHZKyL/VK
	eicWZXyA2Dj3mkG7Gqcshr5nQzLB0Ci9Rzz+KA8lVVBCxbzvSkhCU0BUM+RQNdk27y3Ysu
	RWSYI3I+ncl8lVTkrDhypZ3KdOg7uks=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HE82+TTE;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA283613EE;
	Sat,  5 Dec 2026 07:39:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB061F0092B;
	Sat,  5 Dec 2026 07:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456394;
	bh=0Fa/5tmDubdxfM3ABBgSUSS6ojaDQ+mLBL93zV1Kon4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HE82+TTEaI8g5F+Fa/EcEVtUOt9vI71sY0lByiuyVDNROWO4MHIQgrvlcZ22xXtl/
	 l3J9FBJ++Kkq2WgIPnqgeOwar4+VmqHHXKcLjbyfS5cMM6rsmn3y3NfIpp18fbbMh3
	 0BqNy+z56PYmcm40dEDd2eK45ITXJ8S3DRj5IjqHsjdSt+23vKv7fpm6g1XeuP3c2k
	 a0nUD0AfHqF5RHNeyJY+hx+4/wmFNA7SDcxII24YWS5Bi2DzrcJZ+DDZMs3hEGYvQ/
	 SvNFS9Fk0zaEFSEGt4Nb95szQE925/kQ6JMv7Cu8kJk/vxid4impbkD03YNZa9GMXH
	 +1ltArBNuNxjg==
Message-ID: <sashiko-outbox-251241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 7/7] NFSD: do not kick DONTCACHE writeback for a
 WRITE that NFSD syncs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Snitzer" <snitzer@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>
In-Reply-To: <6d449a5fa8ed7d1ed8bb997383ff8fae040e448b.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
 <6d449a5fa8ed7d1ed8bb997383ff8fae040e448b.1796367526.git.snitzer@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:39:54 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 54F81C0002
X-Stat-Signature: ufisiciocw66idtyiw81bdwss5mh1cf3
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796456395-425180
X-HE-Meta: U2FsdGVkX1/fMK7JSiQGcza7Qi8RrnH3gzwnHMvTcK5TfTyf1TCorPLMNLWFCkB8GWMaklAQPQGsD1IfSzK348eQriz5D84deVbPi0fu4Jp+qfxoxk7fRPWc0uFve0mfC8KGIbsCuEEIOkN5ndp3cad+hDKHZ0WgrYxxV+8jjucpIm5kXF62oetQsO0MEITtoS0s6w3barKdH6PdyigX8csdVnt+NlpPYNULuvanQieI9CBoMgIKhLaO5MTp8Mo8gbMNhh+VQeP5yWhldOoALM0sHMvQG6Gn2J/W5bMyohW2zBprvDD2sguM1bTNWMyPoF3QE2EBALvD8NenqqzpxZ2QkS8W5XAVnp5fz1zzXRptLdaxs1QJbGhMQIUhSfYL21piLsFG17idlfy395tuoF7+ZW3PgBPiM1GTMVbANseeZM06xZCEPz77xq/Xpn4WAUvSzmmOyUPH7zLYxL79ptWErjLShuUlTfV2wjQNfbNJvpN5LsoRqm/UKcgEFmf59bDyMrZWtiZqH8QZaiYqmYCKWUuIivrDkrNpNsp5VaDig/EMZxVA+YjZG0RLR0MDR6jnd4AiXQI0wWsg/nvV0KvOT8LKpG78HDDTYP+AFa/118zHtrWbWX76brC2kffxl2VhnIY3lJjFc1R4hPbgVZCnDxz4Li9XBQPOxtqXaFXTAvdwOujFH2gN+/qoCFCIueuO2WgLS/z1A6MeH8YwQUg0PP58JFLk2CNltj1K0EldHHCaywB2JZnBZl16qvYbTkq+C6NzaRQPebXVmpdXlf2SYtKL3TTx8+osy5/F/GOcgfbdOB4sXPJ2Fbxd4lUCRon1egjCaXxCi23ONBnN6c2Mv6eLLO5qXYsN1WWtA+rylItcDowJXRriFwfDe+ebERRPDwYJDPrjtaYKZVZbeiwglj488BgdFrv2TP875j+XTemMgyV5k28/TE2E9ahaa/Oi5yXShRrijSuHklf
 8URRGPl9
 C6TNYCLrc1XHrURj1HAg3nWI+CHR2JLYVgH8r+ACdyuDyrT8utPYtIrV5QI+tTYTVf6PL7QE2E7gyccDY3cIT2Bjuq1ccbZSzGpsO8dNLMln3CKyZwfYpNS5kYz2G3AH4opry+hr7Y0t2L1h+YffmbZ/onPR+kS4zAc6LVkBR06oNpH7jdMFlAeaf6Xi2dSpWPx8A/BxGbsd1VAnTIKe9SDgif9E/3KF04SjyM+pecMyKrm2TJwAOqLJylHE9r1BRvUQdLJAkL5DAINoMwGjhuatZ4AYbU2OiJI+Fsp4pwb+5/khLS2+r0f6HPhcaXsXaq8m8Jycfh4gAArKMJbodXsd03mr0wsX+IBo1yFlpP+8NToTQyhKZXESeB5d/mAwoQ8vPRrbF4YG5gIwPjYa8JVj5VxZy0Gr4wMf0Wv6Agl7PJvSgZ/oTK+/gn1jwaXE9bnemI0qpWt84IRbWmvyIOA89EgJBXI5qdXhxeyCl4ZgorakPi15WVqW/ttr9EL0AbE7V/mv04TtquzYwSkqj8vfs1TfsVZOc9OdDT4os3xPG04ElkRYXac9bXoKUZLUUbgmv/HMe/M6/IvnI/D32wmK/hpsALnkZ4eql/wcOzVl/JBW6eb4yElRHOhnho+XDza3oWamlvsma1soraC1g0wtO2wiY6qfAMMK9+WF4eF+THsxLRjYjBoTnrzEaXUKp7Onjycu7iVJ9w3vo/SMTzi3Rh3LI9CIrBTsnzO9Jw/bWt5j4FnhoSCXWI1gBtFEmiVwjMECugPMgE2jVUphWwrcF93topdzWkl5DqjMZOcrZytFPZjW6bg9Oxy96Oxi6XjwwuEhs7ag2sO8xeNUkZFq48A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] nfsd: nfsd-io-modes.rst overbroadly excludes non-iomap fs from
  sync no-kick
- [Low] nfsd: nfsd_direct_write() sets IOCB_DONTCACHE_NOKICK without
  IOCB_DONTCACHE
--

commit 03778400aa9b1b1cb98cb34dfd15e5c34e3cade8
Author: Mike Snitzer <snitzer@kernel.org>

NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs

This commit sets IOCB_DONTCACHE_NOKICK on segments of a split synchronous
WRITE in nfsd_direct_write() and documents how partial DONTCACHE edge
pages are retained and written back.

> diff --git a/Documentation/filesystems/nfs/nfsd-io-modes.rst b/Documentat=
ion/filesystems/nfs/nfsd-io-modes.rst
> index 28235eceb0c7d..b59fa6e3fd44a 100644
> --- a/Documentation/filesystems/nfs/nfsd-io-modes.rst
> +++ b/Documentation/filesystems/nfs/nfsd-io-modes.rst
> @@ -197,6 +197,22 @@ Misaligned WRITE:
>      above. Set it to N for a workload that reads back or rewrites what
>      it just wrote.
> =20
> +    The page holding a start or end segment is shared with the other
> +    WRITEs that cover the rest of the page, which may arrive before,
> +    after or at the same time, from any client. So that the later WRITEs
> +    to such a page do not have to read it back from disk, the page cache
> +    keeps a page that a DONTCACHE write covers only partially until a
> +    write completes it, and drops it once it is written back. A page
> +    that no other WRITE completes stays cached until it is reclaimed.
> +    The first and last pages of a WRITE that is not split are handled
> +    the same way. A split FILE_SYNC or DATA_SYNC WRITE does not kick
> +    DONTCACHE writeback for its buffered segments: its own sync writes
> +    them back.
> +
> +    None of this applies when the start and end segments are normal
> +    buffered IO, or for a filesystem that does not use iomap for
> +    buffered writes.

[Severity: Low]
Does "None of this applies ... for a filesystem that does not use iomap
for buffered writes" overstate the scope for the last sentence of the
preceding paragraph?

generic_write_sync() honors IOCB_DONTCACHE_NOKICK regardless of iomap, so
non-iomap FOP_DONTCACHE filesystems such as ext4 (on its
generic_perform_write() path) or NFS re-exports still skip the DONTCACHE
writeback kick on split FILE_SYNC and DATA_SYNC WRITEs.

Only the partial edge-page retention is iomap-specific.

[ ... ]

> diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
> index a990c76dce0fc..67f4d3c7faaff 100644
> --- a/fs/nfsd/vfs.c
> +++ b/fs/nfsd/vfs.c

[ ... ]

> @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct sv=
c_fh *fhp,
>  	*cnt =3D 0;
>  	for (i =3D 0; i < nsegs; i++) {
>  		kiocb->ki_flags =3D segments[i].flags & ~sync_flags;
> +		if (sync_flags)
> +			kiocb->ki_flags |=3D IOCB_DONTCACHE_NOKICK;

[Severity: Low]
Should IOCB_DONTCACHE_NOKICK only be set when kiocb->ki_flags also has
IOCB_DONTCACHE?

In nfsd_write_dio_iters_init(), IOCB_DONTCACHE is unset when the exported
filesystem lacks FOP_DONTCACHE (such as f2fs) or on buffered edge segments
when nfsd_direct_misaligned_dontcache is disabled.

Setting IOCB_DONTCACHE_NOKICK alone violates its documented pairing in
include/linux/fs.h and causes tracepoints using TRACE_IOCB_STRINGS (such
as iomap_dio_rw_begin) to log DONTCACHE_NOKICK on non-DONTCACHE writes.
Checking sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796367526.gi=
t.snitzer@kernel.org?part=3D7

