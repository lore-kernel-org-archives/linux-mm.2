Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F537606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=K7jFIbVO
Received: by kanga.kvack.org (Postfix)
	id 3D9AE6B00EF; Sat, 12 Dec 2026 12:40:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38AF56B05B1; Sat, 12 Dec 2026 12:40:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A0F86B05B2; Sat, 12 Dec 2026 12:40:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08B3E6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:40:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8FE4880CD6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:40:12 +0000 (UTC)
X-FDA: 85536044664.21.9E0E975
Received: from out-utut-a196.jellyfish.systems (out-utut-a196.jellyfish.systems [198.177.127.196])
	by imf02.hostedemail.com (Postfix) with ESMTP id B22BF8000C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:40:10 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=K7jFIbVO;
	spf=pass (imf02.hostedemail.com: domain of hi@tychen.cc designates 198.177.127.196 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797097211;
	b=pxU2X0G7fcE/RfDVY7hGIacpGotXBmRlmFv1L1xtSGo791d2bepXTT+FwBhxA9fB0cHROQ
	UuuSQOqnfvG+vQn7x+4Q9TJmn8AFhgb7puHjGN7XKU/6EYCp5PmMaKbZ//bt/bXaMONt0z
	4o9gidFkNvf7WM0sOpVAnDYS2jLVTyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797097211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	b=nyHUttcoYxno4jksrdwnHwNr4fX0Kru38MRkzv8sBewhWYRJh9/BJRzhbUoo2zJUzLcCZm
	otli9OyNv5VTZLAv1Cawgfo75V46ssQW71j22FYalPosBnBar3UswIjHpoe4GzaT3ePLOA
	FAA4GTBMWepp4asvSfFLK6uUNyJmhf8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=K7jFIbVO;
	spf=pass (imf02.hostedemail.com: domain of hi@tychen.cc designates 198.177.127.196 as permitted sender) smtp.mailfrom=hi@tychen.cc;
	dmarc=pass (policy=none) header.from=tychen.cc
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmtxK6zqpz8sWP;
	Sat, 12 Dec 2026 17:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097192;
	bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	h=From:To:Cc:Subject:Date:From;
	b=K7jFIbVONVXAIExl0uWFW3osWWMDkeu5CT+3dUJun94OpUodo7C880nWhYAnYF49f
	 lzxgLZ9q7pVtu5jCneAhAegFZ1hJVE80PKPS8XPCbZjETr8lAEIyF6aACsK5uGE7RO
	 jYtCE/mAf7tohafLSEGxoAyRP1lVp+L+DoVw2kDLZNGYOpwns0ZFaV4yYWrA29wjCh
	 Dgh9CNvqpJQtfS/FEqLDwJ6e6+/KVCCdHKaU3EolTSTVhxWSiTjq4oqfOziOAqhwX3
	 Y9YvJwEx0VyWzBBn1N3t1WpOCAsc0wJd0bX3UrFQpaJsSAyIJWEegh1EBIllt4m7vc
	 8f3Wx7P4Hm3rQ==
From: Tianyi Chen <hi@tychen.cc>
To: Kiryl Shutsemau <kas@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
    linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
    linux-mm@kvack.org, hi@tychen.cc
Subject: iomap: testing XFS writeback with one mapped page per folio
Date: Sun, 13 Dec 2026 02:39:31 +0900
Message-ID: <179709717144.803298.3583276321057894681@tychen.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B22BF8000C
X-Rspam-User:
X-Stat-Signature: o61jo1fiqh7yxw5sudj89o3ir4k3exj7
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797097210-995674
X-HE-Meta: U2FsdGVkX19gL4ezf17zdR/rsIqrSjGTgz3Mk8A998H2JIuD7bd8+8vTYQMYFqEqzljhaXkcs8AM2Qlr1/xVzOGPKsRiq6pUlQc95nEER+NQb0IPD8ZJKa/DGonesHtj6K/86Wv4YjJ8hqHUMjeLL5tEOMyl0d7rz1Y5QHf4nJIm7o/75jnhwFv3PtZX54aIVwNGCIQ2PkRH3zKKlLtHM5F5mbHv81g0YaLTiKVtTdjYKw1EBPszX0At2PZxbC1AgXj45gcFVgAg7tMNYFbLw2GiVbaDj5+X4Wp4Y9Z3vbWbfgi32MYOipNaSgtZ91ZusT+KvDYj0ttTQVH0pyhOV7hbs89VeKVKFSCWmqRg/qDEHXKdwqfaETPo/u68bL9Fnohgj04IvpvNxHZtNgFYyuAkbTE+r7HCLh94aProgkNCSkOCiP+TI+mHZI8tmXD/fleVm2P68+bXrf422hhR3D9PuUvXuzw6AzoXFAoTFGz4ERIqpmKM9QnNv5aefav09af+QIFOkBgGVxJlVidJCVNosxJ5Ueb2x/PsWIZf10mbUz/fXer1quzHAocYfByoEBplOjyq/1NQjGZrsLnoNaByfRAU81TepJU4rdgycrJDk7e4ryspYbk9FLePgBE+w7/4ek6TJpg3m1CQC0fAU/epLaoRoeTzS3URRjudmZe++J9tpI8+ybBiEcDNnMGznYYAa7MJhJ2RDTVMjhEnOh7ds39qap4Ihhs0kJ9nWcHt3rhjLD/Uy+4oPwkg9Ir9J+k9YFSTfcfEZOs0Rzs96l4mCDR7o0U+3c5voMDu4+GFZSvg/tEIMJ+T3qjZDhGm+no/L2DyZBNLEWPhnd7loVuyPjA5KLoyg3IPxwb7FeeICT2L0IMKWuZ3Pj7pzFyLVFmz7x2j0UWu/12rOqOB8v4EXUAfjfmbUC4BaTi24og1D70CdjNNvdnEUrKjfXg5gjxNbCHbLenPUbtQEB4
 I/R/If64
 VG3s8MZyDoMKFZh4njQdUIslKOHV4eXTctrXpQM5dJKO1twfl3ZK1jibY2Txpd53rbd34MGsvd+f0rmBYcIT13Rpfo3/B69XdRBtt8tUb6vvmwsxWGFYJEQUUkSJITuX6qHPbb+IGAh7qYLHTcDNQ5zfxreZGxUx6GIhiFh4/oek+OcY9+qcpZk9vrKLhxZSkNytAa7oAH4ZEFe/frIjweatQ/F/7z6ke+uYciFjbNR9hoemQXaGtrHVWEURtzH41j2DK9xCPgci0V48hu+w/KMW05+sIPB55d7tcVAW7UXIJpAOH6TNW/tqlH5c1FWFD0dxk/Q/7w1porsSUr87BTqzidjXxKtKx7nNhZ2jNECRDoqRCp8JJ09IE/SCHmNOaHPDwuSbF6XHAuZyfz78GpEJcme6iFX9r/PIebFBtrcnV+JD/vBaMRqzLCGcsaEDA8NN0i2IonPRkXa5+9IDxZWysO2P5VZFV45Mc9A1zlu3sxz5I+YMe0AEyhJg8UilEwACWJaRgrBeTCI/1e5PkNWzUKGotsHgommbxLObNmxC7dHovk7Cet7TzcyfpD1/L6zmwpdEtCpV46bNpGuXXoXOYjWInY8OWRIn8PqIVJV6jHMCl4EqbiZPqrrTimZZfPOjw7qlwlg8uc8s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kiryl,

I tried a variation on your XFS test [1]. Even when I mapped just
the 4 KiB page I was going to touch, a one-byte store still led to
256 KiB of writeback per folio.

On v7.4-rc6 (x86-64, 4 KiB XFS blocks), I overwrote one byte in
each of 224 folios and called fdatasync(). The file data written
was the same across three boots:

    pwrite()                         896 KiB
    MAP_SHARED, one 56 MiB VMA        56 MiB
    MAP_SHARED, 224 x 4 KiB VMAs      56 MiB

I warmed each file with sequential reads (256 KiB readahead) and
checked that all 224 folios were order 6. Both mmap cases used
MADV_NOHUGEPAGE. I matched block_rq_complete events to the file's
extents with FIEMAP.

With per-page ->page_mkwrite() [2], would you expect both mmap
cases to get down to 896 KiB, or only the one where the adjacent
pages can't be mapped writable?

Thanks,
Tianyi

[1] https://lore.kernel.org/r/20260903182943.662461-1-kirill@shutemov.name/
[2] https://lore.kernel.org/r/auCqlqe97AMeqKHY@thinkstation/

