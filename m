Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EDB6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=slEX4gDP
Received: by kanga.kvack.org (Postfix)
	id 169B46B07B9; Thu, 10 Dec 2026 06:55:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 144C56B07BB; Thu, 10 Dec 2026 06:55:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 057516B07BC; Thu, 10 Dec 2026 06:55:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DECE66B07B9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:55:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6C899A070C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:40 +0000 (UTC)
X-FDA: 85527918840.07.5C93F83
Received: from mta0.migadu.com (out-52.mta0.migadu.com [91.218.175.52])
	by imf06.hostedemail.com (Postfix) with ESMTP id 66019180005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:55:38 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=slEX4gDP;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.52 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903738;
	b=yuSQTzswow3Cdw0Y7j62dNcbOeHu+54L+cJnwpDzwxLIXGdvKxqnBP2cEyW1BNQOr9A955
	RABRwm1rgKB76f3FW2ydlQxoZFTQlnoQk2HhCl+oZy39PaeGL3kWVRgceTESltowGpdcmw
	cwfBzaYhLJIcQBWLDFpNJcRh9vQlpCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D8a9mtSBPiEfSOGwhsk6qUXXC9HYnuo8Nci0KuP1ngU=;
	b=lOACiIjyCftEbl6tVs8cUoMid48LQt8at/wCGzoylKhyJihlbGqe0TIgFOPRTRNI/f+lcn
	4XiZ/VrZXITPG8LdhpMXKPqVcTtpHJyhJ6H74FQBoS5JZ0zLUnIGzmIspVfnrKFNOChCpu
	HB/Z8fFGeiWc/gIFAiikWBYSnB2+/ac=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=slEX4gDP;
	spf=pass (imf06.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.52 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zYz3y9fozTnbJvdWSzePyLNuAmcJCVC0wFVTEIUjpjY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796903737; v=1; x=1797508537;
 b=slEX4gDPSe9aATxfzZt9gc9WnrR5odgUD+H9gV+CWgFzIfXnqAbgtzAz5Pgokz2UEZWEwMWV
 L7F7GdAiWIvMuNZzdOmwGHY4YpeZgbb+A5jyKq/MPxKWEJEatRrxrXF/veHSGca/S7977v4pyHn
 y5m9vGmLybVGHSbvj3Hthjpc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 19fe10f27373307e;
	Thu, 10 Dec 2026 11:55:32 +0000
X-Mizu-Trace-ID: 19fe10f27373307e
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode
 tracepoint
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 19:55:16 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Hongbo Li <lihongbo22@huawei.com>,
 Christian Brauner <brauner@kernel.org>,
 linux-mm@kvack.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
To: Jin Huang <studyjinhuang@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: x5xc498u9boiebh83i9kja7izbq3inqa
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 66019180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796903738-490278
X-HE-Meta: U2FsdGVkX1+Y3Dt4AhKMYDbmzwf2beOIXJzmfJL8wohjXX3vvOZpCKBgX0t6vbbrQoRz/CPPhsnSgZEZyHZnUpNFqGjkA/cvmNZtvPUEapOb7zwOviaDcFo2fK2utBUkuotBDBky0bVGozpQYL8KZvpWHuKgyERI2e2s7Oljp49ToLOkC1BdNiOiPHBNQ347bh2dxE+pOYJYlzIB9Tm8UMFcHQ5T63ia8a9xYGUOsIBfQmusMoK2AbFX17V/VowvOrI6+bJtqHz42nrbOaUOYcuhf6DXIfbGis/2qlN4NccufDpyrZO874AAzrA7E3XsldkiwS03Z4H8OEs2QZQgSsp9cd+Km2U7UETqm66lu4cJK89D7nrwb1eCECJgCwwxAZTuhyYVg3wfDFO8YCQqn4OGamX+K0r+mmFUMn24TF5D6KDQurmykoSFuAGyrg9lwCtJ5njzlyIk8sXlL5EaTuWGp8VBTx939+C0XmxuvS8/Ct7OzYSeabVa5Y1B7MTREP8OA0IqpPhskGNcJkYmdEtxc268IG14EbOR5hDSeJBA2XVYRA+LfLOSK/5ziVI9PuL4ftczq/1UOkdijtC6IrC+iwP3DP8dHRHvnMgYPQRfdmx7KMOBwczXvUaaAImHK7bLHFfSebSrBEEt7VtmDFdzaGiHz0tCEctAlkFjYID13EgmdWBZnvG6lZmkij2Eg/OtELLvSl+SxpM12eVq9apRtympi7c0246bgkYsCA+ArzWgujs49MhvcmSzd5yOAZfM5TfUDrq30HPk7YXoG86ouhdaKkWzeqURKVNukGnMBhwi97c93clnKH8z0Ujq9aCg4Wh4JLf7wojh2pkUf6EIRYS2GhxyUG3zZxPIEOAToERczh0POKaYvEzUThMSbZ4OlFWZf/HNP4KrMCsqMswSQB33WaW/y6sU0rhgMNo3zDz0S6ZCeXEx9eQGYlcQoSVNAPbjYmaqXh0SRRv
 7r9KS4UN
 WWW1yz8QwlVhzdjCSEEKfT+exK4rh3z1Y9GcxCVFnwSfIErHZ5+znSR6xKTL/z46RW55crFkE9VBwCOdflaPX1DoFfBEl2CPjFHRdrvoOTL9NMn8xkDs9G2Fwzw9/rqrp0BtK/sK6J6itHL0YW/UacQoahdVF/f7Yuwt0v7UKpk/MksuMLC1w0kxKJw0MThl7IFn/YkOLpKIzMmAZT+IqRIEWkdwOu7Xie7VIcrm4kVvYjUx4kF23N7ELc3v8CpVcLdAngwa731h3KFAZ1R6xPihp+3b8br4oJA+N1wjOnf6l3jfi++gS3HW8DX81R6ztdrW8NVawZGErsM4QUnQQS+ZkRoXtLg8P0TxJDTJArHFR6L+xVeQAKgc21P2UhQ1VAk6+b/qJ0tRaRfTOO2b3X/vjeiNMZHSVXWlZwfT999QGGHcnF3AO97u6023s4APOI2s95X+kp+iuhOnB68L1hHQ8xVxwRfwHUee8zs1wYPIHnJsnsdiqTdoOpUpNxdCeWyHmURuZsyZaAhvL/wuQxKRYeZMMNkzwJ3lVJBXXcN0ZNgnk9vO5qct/2pSmn4Y7i24Zze4GAlY0mwuBRruJjY1Pp1KCS6Vc1xubC7iB86qmc+6r77tMx5XqTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 19:19, Jin Huang <studyjinhuang@gmail.com> wrote:
>=20
> If security_inode_alloc() fails in inode_init_always(), e.g. because
> the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> has set i_mode yet: hugetlbfs_get_inode() sets it only after
> new_inode() returns, and inode_init_always() does not reset it.  The
> event thus reports the mode of the hugetlbfs inode that last used the
> slab object, next to ino 0:
>=20
>  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 =
...
>=20
> Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
>=20
> Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs =
functions.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
> Cc: stable@vger.kernel.org

When to Add Cc: stable?

Must fix a real and critical bug: For example, causing oops, hangs, data
corruption, genuine security issues, build errors, or hardware quirks,
among others.

This fix doesn't meet the requirements for CC Stable since it's just a =
debug
info.

> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> ---
>=20
> Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
> guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
> 0751 are freed, failslab fails the next lsm_inode_cache allocation of
> the test task (cache-filter, task-filter, ignore-gfp-wait=3DN), so the
> following file creation fails with ENOSPC.  The event reported
> "ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
> The normal create/remove path still records the right modes, and the
> hugetlb mm selftests and the memfd hugetlbfs tests pass.
>=20
> On this path the event also records stale seals.  "hugetlbfs: zero all
> hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, =
fixes
> those but leaves i_mode stale.  Both patches add a line at the same =
spot
> in hugetlbfs_alloc_inode(); with both lines kept, the same test on
> mm-unstable reports "ino 0 mode 00 ... seals 0".
>=20
> [1] =
https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel=
.org
>=20
> Tool use: the analysis of the report, the fix, this changelog and the
> tests above were done with an AI coding assistant (Claude Opus 5.5 in
> Claude Code).

Using AI tools is not a problem at all. Please make sure to check this =
before
sending it.

>=20
> fs/hugetlbfs/inode.c | 1 +
> 1 file changed, 1 insertion(+)
>=20
> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index f83c85caf874..7425aa662390 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c
> @@ -1194,6 +1194,7 @@ static struct inode =
*hugetlbfs_alloc_inode(struct super_block *sb)
> 		hugetlbfs_inc_free_inodes(sbinfo);
> 		return NULL;
> 	}
> + 	p->vfs_inode.i_mode =3D 0;

LGTM.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

> 	return &p->vfs_inode;
> }
>=20
> --=20
> 2.43.0
>=20


