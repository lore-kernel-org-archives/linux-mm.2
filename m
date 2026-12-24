Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A0C7606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kij66E5d
Received: by kanga.kvack.org (Postfix)
	id 003B16B00EF; Thu, 24 Dec 2026 08:18:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF6BB6B05B0; Thu, 24 Dec 2026 08:18:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0C646B05B2; Thu, 24 Dec 2026 08:18:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C874B6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:18:48 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2D2A8120B3B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:18:48 +0000 (UTC)
X-FDA: 85578931536.06.72F769B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7AAB0140013
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:18:46 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kij66E5d;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798118326;
	b=httdBWd0mNQL33ijbNv3f5sHgjeO2LN7SigOxUeHY6SwsoeDdBZkeEvRtRREnBlUMzdp5D
	sMnzu4WS/U37PzkVbkQr2g3tlSMUaeEaXtyWMXU4hyTpctELOVgNvq2lsfxc1G0g0ERXSo
	bgNjNKNJr1tjxTyklKVD7D/pD4XuXOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798118326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GzhrGiJFyDwu6KBJ3gCwVNGRn2I1V2PrUPn+0VzVj8g=;
	b=qqrYZ0smMpckyt1h119QQufQmTVPPlbjkV4/LHIsypjjrAxPonFC0J7NIbqhLQWmm/v7qK
	bl970C6lqlEFScJ9Q1udOMgWvVd7kLFwdhvl+J6GXobH6y1L4M4A2sd05bHUJDK5VxHVSo
	xR/yunt8pET97DfDpUicsvByK8hmFHQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Kij66E5d;
	spf=pass (imf23.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AB93446D9;
	Thu, 24 Dec 2026 13:18:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107461F000DA;
	Thu, 24 Dec 2026 13:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118325;
	bh=GzhrGiJFyDwu6KBJ3gCwVNGRn2I1V2PrUPn+0VzVj8g=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=Kij66E5dX/hUrZJyLB5wFBjfCm/a6EG2i5wI21xB22zLK+u/7keCT7abnOaLgIL28
	 g29r3VzUerVzdNFaUOgSy6h55Qhko71dcc2g5sH71NTTDJ2Ow81SZKzzGTYMORNRbz
	 leOpEVoRoFr5IFxmMvf0Gffw5itmz9XxlHx4cQhCAswa4O7XgyGSzmGiBKGrVPwkUQ
	 5ta7KiElnMtrd/NtjIkV5W++UGMfXrJoGd2wQwtZv+87N0IB5OlJm4TgWX/k/XY9RD
	 CBBurcl5a2L/CK2CJ60fLSPxaeCSC+E86ajWXhYHTpG7Nr0EeFSQSvlBzteqyLzbgR
	 3t7G+UMkF4Q7g==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 08:18:44 -0500
Message-Id: <DNSZQYKAH6H5.2FYIY4IF7VS9Y@kernel.org>
Cc: <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261223153030.2289743-1-tatashin@kernel.org>
 <ayz2OfFCVnN69LoM@kernel.org>
In-Reply-To: <ayz2OfFCVnN69LoM@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7AAB0140013
X-Rspam-User:
X-Stat-Signature: z684edbfk6r1hqnefhc8njeox3b3yjop
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798118326-957654
X-HE-Meta: U2FsdGVkX19jrgaVQoIOuBftlF2Pw7UzJ2Ci/BYpi5RTM8W5XLAopUBcmGit/95AQg9KkCZq7tKSVh/sfese9uQGy4jz3Bwbz43RmMle9IPFCjrzz/OONKbW6L7NXb/PqeUyIA6ZJVIc5xTqvrxLOTA4UVD3AMVBNNdN8sAxk3uoLmWlyh+ghrSXKVIBlmFBUiQ0HSqSFIvVKCYmGA+TUhbUP1522weVXGAPeZD1D8CIAIWLIRCDMBaRMQ9r9058UyGSGdNXYbX5zXE6V22sgQLtuDRmCuKIRIa/3vu+c33rww3qm7/02oGWEED5s3sTn4Z125gQQz+pqs6C4V/lkZLF/FVKq4ZocyavWF7H3hLD1AQr8Z1yjeiS/EPIgCeNgO/2HT5nwbi63rpOpeO3pX/GnkfrjGhoi9VejFK0Rofux1agEgWI5t32NDXbPb+RV8N3x76lCvtGFIicMPwQxAEpYH+yhl067BjjeecqPumd0Z1bPDTyXTMLscbEa4cbdiaBGLub5dUZaF/96JIpytpkhC+EdaeWJj5a6Dca2cBI2JceUfiIVAxDdlIrGCXhhHZdcLjzakCkY3jvqeWfk/giJQiSTAI7cWiG4QI/d7w2PFqt8ssSyD9bMsLCsjtjGR5i69PijSHmsYytROy78t418bgGD4v3ecs/bSiWaXIz7JX4pemQrny3S5wm717CiaDd61IUJNJA9BVkKPHi+Aq2Uo5ICHEpoTljWqhQ7qy3Cpx92sGckmCoJPHg6Gyeoa+JYbMSwMNUP5b5dW3dXe2bTB+x44D5o+r2F2fA72Hv3olzVAEI3fvdIOV4pHWtGguSXCHq78oUvvCX9Og8CTW35g+/hGS+m2nvaWfvKax0uRDKAhVO5LfnjwuPwTGYVNIk8VJyj/iC8asWnD99C4qbRtSN3KXxxz6iDQWNd1ZwdxRyesP/t2ih/5omnf5YolecwE+TMUHauKEu5Sb
 NOvskX3K
 oXYy9+kQZSbU5sdkNK8jdp+7euSAdWvH9nxGQRk5gdIVnYshGNZKX4p8K5d46mLRVjvPd+1dvlN/V6JTi4FASS/xv/wJf1CRxAz4ikxbmsuo69dh6IIFbLTRxVTbD7dXkbr1gyt2kLKAqg06dIIGffujWk9hL6yeGItBQ9CatfK3rcKXWzxe2jbw90Q8bZS4wsPcM/vLh3laKxJQxwo0nUwFAnO3t+uV3N+gzvgB9WdvQgAqh9cckxYA2aJojBAy+FnfGFUhWV/2FdsBHYgOruDeOgIdVBu3plUYyBTnpXz23VHk2JGohLNN5RSmbKGE/999fBi+VApZBb1sM2hNnNqyrzqJelVfC4S1Lu6CoJeCrCoqR2ySj9grxz6FsaV/2WTvrv8K3EAPawjSeapzgZKuFV/m6jFtXjTGIpgxa5asqHGbXtVt27lnGN8p7lbLDp6g60wjh6QUy0F59YqVXVYdxVnBOdk537Ln/v87am7g/O+3LMm5OYNIEyyhYKJSTGi/NIoC/X9wHVbqtkEKWhSFkknixysKe6KKf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 5:38 AM EST, Mike Rapoport wrote:
> Hi Pasha,
>
> On Wed, Dec 23, 2026 at 10:30:29AM -0500, Pasha Tatashin wrote:
>> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
>> KCSAN confirmed races with concurrent lseek() in both
>> memfd_luo_preserve() and memfd_luo_freeze().
>>=20
>> Drop the redundant snapshot in memfd_luo_preserve(), since
>> memfd_luo_freeze() always saves the position before handover.
>>=20
>> Userspace can still access the memfd during freeze. Taking f_pos_lock
>> would not exclude all position updates, as sendfile(), splice() and
>> copy_file_range() can update f_pos without taking that lock. Waiting
>> for the lock could also stall kexec behind an ongoing I/O operation.
>>=20
>> Use data_race(READ_ONCE()) to take a best-effort snapshot without
>> blocking or failing the update. Userspace must quiesce operations
>> that change the file position before freeze if it needs an exact
>> offset.
> =20
> I think it makes sense to add something along the lines of the last
> sentence to the docs.

Good idea,I will send v2 soon.

>
>> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
>> ---
>>  mm/memfd_luo.c | 9 +++------
>>  1 file changed, 3 insertions(+), 6 deletions(-)

--=20
Pasha

