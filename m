Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC834606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2fgdVDa
Received: by kanga.kvack.org (Postfix)
	id 6BCB66B05B1; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 693966B05B3; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 583346B05B9; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 29A6D6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:05:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BEAE340B19
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:55 +0000 (UTC)
X-FDA: 85519477470.22.6D28D07
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 25C65C0008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:05:54 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O2fgdVDa;
	spf=pass (imf22.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796702754;
	b=gAC5th5h2si8NVTiy9aAJff0YaETP0MVP3gHBUg3eodsclPotbcc43vI5R1ZDJeGBIoXqV
	OcEwns5QXlUyG9iCU4YMp/0iC/Ckqwv2k9qxDooRKYg/Kzcpu+RphVPL4GLF2cPMyHEQnt
	3kqb2Q1aVMYxLMnVmI9h0kHylEYgDPo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=vJZ+1gTlGc9xt+ecihTzYZrGe/y3YNRrPFXPKOnyrso=;
	b=APFni2ejhRTGbPWiOSSvphGueB3NXjEzRHbqiFbpVkmtJL5szaTWiV9zYEg0Grb5aM29eQ
	AoTJwxKs3Ju0/vSdhudMV6T2j183X9rF0cAywmwISLwS8h5189Pqk6T25vDECUjxvkH87o
	tr5GRsxKUkpTGIZygwt75V1pZZvkdN8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O2fgdVDa;
	spf=pass (imf22.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EF7D41225;
	Tue,  8 Dec 2026 04:05:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80E51F0092B;
	Tue,  8 Dec 2026 04:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796702753;
	bh=vJZ+1gTlGc9xt+ecihTzYZrGe/y3YNRrPFXPKOnyrso=;
	h=From:To:Cc:Subject:Date;
	b=O2fgdVDaqnMt0my5ug9UoQnusvnJceIv6R/B3Lo4CXDf+G4bjg3NISBiYHGbpUTU5
	 gD/QrTfDu5cGRPh1bZ/vu9hPy7sC1rHtCOly5GqGJfQvClLXOVo8+GA0tezo6pga/j
	 hp2KNJ+rHGoQWBP1MBuSmROzbQ8iJP7D1GqRPhdef9uG3hX4KphQ71MTggClzNs4mj
	 lm+EK/rSmMjGU4P2bS++D0RuE3FTEYMv3ov9+BFoWMbr6HpYdYtasx4R23AissuD3r
	 VwXjv9rwzxGbJvczZAkoqJyBwQrbFqUEYJXabPxG590PaTmoORTGfSQetiNpI445wd
	 4OTaEjpVJe3+w==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip redundant DONTCACHE kicks
Date: Mon,  7 Dec 2026 23:05:41 -0500
Message-ID: <20261208040551.94273-1-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 25C65C0008
X-Rspamd-Server: rspam03
X-Stat-Signature: tz7fsxneuko6cm6pgq3pfygd4u37z9pw
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796702754-326957
X-HE-Meta: U2FsdGVkX19Et6vI8+n4GEv4/X0cbkwyfXCPepiELWcj3XAUuqsUKPbPv5fqDcGYT2mcfv4JRFh+sWRGnL/KFks0LpsQCQX+mJ/gYgA417orUQBRelFAe/dK7hAdO1ArvIl2jwizdg40EUeGk/5wll0+hZ3epOboF+cDqxaMA4EiS6+tTWACBWrECoVU4zTJdBGYNKXtdB0XkUnMWmDQrl/NKsEtsO3hbY1kd8fLr6H2pj9XpjhLUAgBcw2bBQjUMkY9rYDP2rfiDbCYYhkbXwTO2w52RjV0pP72ahrNtkG6pMRFp1zAOn+xQoGUdSl3LwDgM9M/ueqzhGudTKM2teI7dN+Obb5K6V48e7AlURF3kADEiw8C6mxohmy0qTB5rywYTDzkjYfRU1S5pydrDCJqiKOPMwTrvgqCOhgN4WXQlhpxGVxPPbc9YMO6HAaw2nNACv2Ua3cwnWuP+gtayyYRzHcry+LMhZrDxSan2Ut1GwHrJMJ7+4F4dIhUXuEYkH9ntN+HtTgbd5x8sLNng/qiv1+EJRxVu1A9CbgnwuPdHWIL+zC14DLOkr6BTkis7jOdEJttZD5Db3BPu8LqU0XeA2/5PtqpmI2xr3O5ZRpqlfoEst/eoOxt4nO8GRem60pPz3anwHmfzu/MkQr+HAst4Tt7HCDrEz1LgSr/C0aW9UFlVm17HIhFD8Sh/zsNnj+I4o6Zx9O/p84x9vkSg/UsxeCTEgt/pRNaY9BQE1zzDklDPXzMj0ly+Sy19LnPQLgE3A+/O3E0B5+++g/+vFgUOv+KD9ynBt6mCTXqXdOT2PcgPBJjRQFiSY1C2N5NEjySeEWxPBFSDGkkonfxA1m3GqwHIXsxu8Vb2OD1QQTyrfBQtbjpE6KlahALxTg5oWgWpyOm2vnRyvCypYm0Xp6t7DGz6VjBouHKIyW7zs4g/3e5/OilJZ4gLlxCnRxa3uG1C6mcmNHCAvxD5Ov
 PhLtqte6
 poxHhowhbccwSzuGH/nPyOcSbQu6pBxmIz/s59tiTVqXeixK1GD+rQzh7S/fiIYbPsN33QD0Vn2cfYE5AGDm9u2SiSPI6y91BPnFFkYfq+zhqUXDJ3fH7SUzPo310cNJ3DGMIxesK3h8N4dtuq919ho1l4h8DN/dpqtqsOypPLgZ+G42koStpomd1nJyQw8pWrR+8D7D6tA8Z3nTqf3XRYpcGDe2IwhjFbTnl8UrRrQlzpq+NXrzTKYkcFKdW2o5C7/xs6eBaVANow9NEDoI4EyESnlPLXZiEOspyfxGSzscjK1SBtQkbiNWcUh7CBFAjTQwDGY62oMMkh6tRlBMeheCEatxLGEMtUrZ79D9Tb3RDONLtkZNN/SBQi+EFALVoHCyTQzq2YNP5tAc38emzDFdAW7V5tb9UyOkBeuiBXybq3TnQUqeNtB846d8P783eVeMV3iNdcXiI8owt65mYOuGNUeh9QN14PnBDwEIhAvl2MbbiEPuVOhQ59goLagVrwnjl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

These five patches are the fixes from the DONTCACHE series: v13 1/7,
2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
keeps partially written folios for subsequent writes, is held back for
more work.

- 1/5 moves code into a helper, with no functional change.
- 2/5 fixes 88d6f128d06d ("mm: track DONTCACHE dirty pages per
  bdi_writeback"), in v7.3.  A cached lookup could subtract a folio
  that WB_DONTCACHE_DIRTY never counted, or subtract it twice.  Once
  the counter is negative, the DONTCACHE writeback kick writes nothing.
- 3/5 reports WB_DONTCACHE_DIRTY in the bdi debugfs stats.
- 4/5 adds IOCB_DONTCACHE_NOKICK: a writer that syncs the range itself
  does not kick DONTCACHE writeback.
- 5/5 makes NFSD set it for a split FILE_SYNC or DATA_SYNC WRITE.  NFSD
  takes IOCB_DSYNC off each segment and syncs the whole WRITE once.  So
  each buffered segment kicked writeback for folios that NFSD's own sync
  was about to write.

Merging: 1/5 to 4/5 apply cleanly to each of these mm branches:

  mm-unstable  22fab53b81ff ("percpu: skip sidelined slot in pcpu_balance_populated()")
  mm-new       6855c02e7d65 ("mm/memory-failure: don't leave a filtered HugeTLB page poisoned")
  mm-stable    6cce17ffe54a ("Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging")

5/5 needs the NFSD direct-mode changes that are in cel/nfsd-testing.
The five patches apply to cel/nfsd-testing at 02b8b9287718 ("NFSD:
Raise the DRC's maximum cached reply size to 512 bytes").  Each patch
builds there with W=1 with no warnings.

Changes since v13:
- Only the fixes; v13 4/7 and 5/7 are held back.
- The NOKICK pair, v13 6/7 and 7/7, is now 4/5 and 5/5.
- 3/5 drops its Fixes: tag: it adds observability, it fixes nothing
  (sashiko, https://lore.kernel.org/r/sashiko-outbox-251237@kernel.org).
- 5/5 sets IOCB_DONTCACHE_NOKICK only with IOCB_DONTCACHE (sashiko,
  https://lore.kernel.org/r/sashiko-outbox-251241@kernel.org).
- The messages of 4/5 and 5/5 are shorter.

A narrow window remains in 2/5 (sashiko,
https://lore.kernel.org/r/sashiko-outbox-251236@kernel.org).  Some
dirtiers do not take the folio lock: mark_buffer_dirty(), or the zap of
a page table entry.  Such a dirtier sets PG_dirty before it counts the
folio.  If writeback cleans the folio in that window, it keeps the dirty
tag.  A cached lookup then finds PG_dirty and the tag, and subtracts a
folio that is not counted.  v7.3 subtracts on PG_dirty alone, without
the folio lock, so 2/5 still removes most of the drift.  Closing the
window needs a different rule, such as clearing dropbehind only on a
clean folio.  That changes what a cached lookup does to a dirty
DONTCACHE folio, so it can follow separately.

v13: https://lore.kernel.org/linux-nfs/cover.1796367526.git.snitzer@kernel.org/

Thanks,
Mike

Mike Snitzer (5):
  mm: move clearing the dropbehind flag of a found folio into a helper
  mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
  mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
  fs: let a DONTCACHE writer that syncs the range itself skip the kick
  NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs

 .../filesystems/nfs/nfsd-io-modes.rst         |  3 ++
 fs/nfsd/vfs.c                                 |  5 +-
 include/linux/fs.h                            |  8 +++-
 mm/backing-dev.c                              |  6 +++
 mm/filemap.c                                  | 47 ++++++++++++++-----
 5 files changed, 53 insertions(+), 16 deletions(-)


base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
-- 
2.52.0


