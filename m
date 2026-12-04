Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16F56606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOHe2mq/
Received: by kanga.kvack.org (Postfix)
	id 403856B05BF; Fri,  4 Dec 2026 08:31:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B40D6B05C0; Fri,  4 Dec 2026 08:31:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F1846B05C1; Fri,  4 Dec 2026 08:31:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 13DD46B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:31:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3CC251203DA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:46 +0000 (UTC)
X-FDA: 85506388212.12.81B6647
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8CA9EC000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:44 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MOHe2mq/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796391104;
	b=vRCzpdOyE9fXzYzyRnioAhHPPobotooEeAbOdN7XOgG+aQNYuzF4yVr5ftlBnjw5eg/+YC
	FC5HLeET2stbLai9TRJeuro3fgD0NJXPHLuiDoeYC3SoB8YgwIznVo/eqq87PIxxtAFHsw
	mPUW9NpWJCgiLX06NtMuNXh+Z2YQgIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796391104;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k7BE5FOYGT+LL0M5zsoDqi7n1578EnKUxJ0mdnUVIl8=;
	b=XnE3FGCv8h0A3fo2EC/tjnUscYevPLf2W2uQScnLaRX2P2Uv6Iwlc1sKQJYuKqtndSsfYG
	voT1uRmWcubJGrmK81HTF1ba5jiCaXL8YydA4rsIrqxiV/iYQhkHm124uMJO80lCFrVHpA
	RDXVydAK2Bx2iQt6VjyW/N/GTXyc2KI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="MOHe2mq/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3B6246411;
	Fri,  4 Dec 2026 13:31:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F871F00A0A;
	Fri,  4 Dec 2026 13:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391103;
	bh=k7BE5FOYGT+LL0M5zsoDqi7n1578EnKUxJ0mdnUVIl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MOHe2mq/U0sf/OSMzdw/TC134gTBSyhLQ8RpThMNY6Bd/k4zgda+60lcA1FbCHysW
	 G9ndBq0FLPMkn8eNQrLZTaVAW2ejHXB9SVqdXTyhcYLyI6JWM6OO49GJ6lcGA/Qee7
	 aaRIHRvPUAFLnxfnFXX/fB+nvqBVpOzYgnuQtyc9XcInC2/LxKnsIhiTM+CUF53HNg
	 w2IdZkXMCTgV4POrzDYVVHzgNeYVbc8UnpGA5r4Gu0twqT/h1Y54tjNTZBVJ3fmKHZ
	 sQk0GIXn0U1/Kq0t5Pnk/VMOu+izpBpKyCUfVwFjoZK6Qt1RzoVc2UqQ8ZTANdKUE7
	 Og96FbGZsbwUw==
Message-ID: <sashiko-outbox-249871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] btrfs: sync the uptodate bitmap when attaching a
 data folio state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, "David Sterba" <dsterba@suse.com>
Cc: "Qu Wenruo" <quwenruo.btrfs@gmx.com>, "Chris Mason" <mason@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, "Brahmajit
 Das" <bdas@suse.de>, dsterba@suse.cz
In-Reply-To: <20261203133059.2193197-3-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
 <20261203133059.2193197-3-listout@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:31:42 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8CA9EC000D
X-Stat-Signature: dxaoej19prrp516fk9oa89znusrm4u3o
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796391104-479456
X-HE-Meta: U2FsdGVkX1+2C3E54ZAiCvHvbTvDTRb8Q7bQIuI5azzSdD9fFVVM4LVahbcAWI6CRBwebHKS0ZNBLw7tdLNcmlmwOl/G430rJ+66AcbKsqQBLe/tNaC0/r3KM1z/n7OO7Yciks71QLtQ6+fSDBN/UUXDqIikzJU5IJuln8fSIFHvQyID9pHH2DfhyrkVHc3xgvOxQW75cFP0yNtF8CWeZVJl5eEHqEgMgE0BtoYty26EKsZDRZ9cAFxjH6cIIV+V4ZkNaKdfNPYhMomFlnFOcUuQzPqMweF+geY/8b8N0+bP11kzDlqkRJ3VHL4XOWUeKgazWKOfPmDPKBmrXeyFDYDwF+nEZlCXqqd0dFQO2Dcc6d/YoIjOxLkh+bqrXeeGDHm6sScEtrMuoOOYwXr06OKsGlK40iKeCgRcapMtA4hwsIWgaC7vfkSWyjMV6viywPVrvXMhW75eNnbY31GIxi+tN5xZYUgT91bQ506Tbsz023/O+VXh9dCQEiNBDNvtbnTzu2+OOjPOZVo4j4Olitd9mhhEezFcgXWyqVdb4VJr9C0aYaaKMqI4iKJPR/GtojF97I1vFmYvztvUuQf1GtaPw5St3f5jf5JdOBAzaM5feOvTNmabTyWUcHcal/0NLWeI3k9qg2oOr0Erg8bEdsPeetu0M9zA7ZUjSieaY0LLv0kGz+CtJtecLmbNQbWfBtdzjGdb7EmK+IH+5ODsZy9HNYxs8wSmvAUYDKQcHo4Tu6T43A2AwxMLGUsiba+KtaQABXCqzR0k/ajTl8dzIodZXvM/XddNGh6JCEBPVpDdpG7jcnL8Dt8G+ImDrsJ3KlhnU2WzyT/KZ1Uihi3/soLpeUTZQjDJmMnOekpwtAQ7B3mEBDHNtjfFt6hb2MP/fe50hwZm5yR0cxZy41sxGMhMLK32gvKhCmsitW/Fdn+1/y6AMvkZRgDTImdC1Br0VAG4jRSu5SXIdtI1QfX
 zcFz9b9q
 xfQRHAwhHZPj28ccM48jQ7+RSC9gACEUqTBxQvqW+skPLylzCBds2MCnEBHwHbYX2dDr2XaXM3eYSscuMSKg18d+yEtocY2iYLSh3LSLQQBYvRDru0KSvn45FYl5Y0Vpfe+toLf5Is23qwtAJPiQLAsZT8exvkEVfn/zvIIy6se0VuwLt7VufXwZd8/scWdaDq+Y1VIwglCGyKsEX8+4uAXF5TqKYLpJkcZqukdgv813B6XcgN2eBuMZuKpSh7oRqdHCZxS6ECayhRJXlvupc7mowhF6zcpxCajLMue9p009/vaf3Me92250PMVH+7NtnYwcvmoWUjsftn/cx5DckglPwC8LiQG2ocmcPM1I2/gHgFiFGWrQZCdLvPptavWXzDTiJVwVKnX8F0b2Dr/9uvWQAGVaQJz7Y6CEl3X2GbQuYA30LHJKtgPoLigwlZkt5OYX3q41yDTr3dYmhLvdzI/Wj3DZ9js0XvuEzmu1wwHrBkcDeZUPDWeFK/xZ1/0OrbD4qnflPFO4RM3Fpwg1djQX1udTZrD1avZJ24yZn3bALQctzWGoT8/lz2RhdEc7t6YvIjx0tqMlh4FiC7utWOLMHR6Ht5yXUyC2Z2O9vdg6LmlGm7GjrYLO1YkSKKoSKjZPbIHvxG+m/4flYiQgJONW/Apn3S6S93Do8g/9TL35IlCPVDtzmMQ5Vp3DynVCktt5HonfxKhnbv9kEvYnrZAA7DSuEBN83IUGZj9x+FohFG/bm08CgspnJbaSkYegaK+ebc4+uVpK/MHEDOnrjqvExtltecu+mPD0SWa1yxt2AkjmmERZ65PEbJAx6KWGzyRAIsZdlVgCyeGDfRxRS5W5vYLotty1SVeazmMCmPFAvq5UcoFg4IvSlPSsOtqqq9XlthVnjB3p/p2kB0Pd7P5NwrDVCsda9HeBu92I1QoyQe97JmpOQja7eSiOUjQ15O9pDZIaho46R73O8lJkfbV310EOk
 tfIRyqN1
 xw8Uk8P5HnH5KnRDb9C5xiOM7uNSUftM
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
- [Low] btrfs: missing Fixes trailer for commit 32443de3382b on bug-fix
  commit
--

commit b3bb4956ce3e9cdfe71173ad7ce6b4ae18b1f506
Author: Brahmajit Das <bdas@suse.de>

> btrfs: sync the uptodate bitmap when attaching a data folio state
>
> A data folio can lose its private while it stays in the page cache, e.g.
> btrfs_release_folio() from a partial invalidation, or from a large folio
> split that then fails.  Such a folio was only released, not invalidated,
> so it can still be uptodate.
>
> When something calls set_folio_extent_mapped() on it again, such as
> prepare_one_folio(), btrfs_page_mkwrite() or btrfs_truncate_block(), a
> new btrfs_folio_state is attached with empty bitmaps, while PG_uptodate
> is still set on the folio.  Those callers see an uptodate folio, skip
> reading it, and only update the uptodate bits of their own range.  The
> other blocks are left marked not uptodate in the subpage bitmap.
>
> That can trip the ASSERT() in can_skip_one_ordered_range(), which
> expects the whole range up to the ordered extent end or folio end to be
> uptodate if its first block is.
>
> Fix it by setting the uptodate bitmap in btrfs_attach_folio_state() if
> the data folio is uptodate.  On the read path, private is attached
> before the folio is uptodate, so nothing changes there.
>
> Note: this was only build tested.
>
> This patch was written with the help of an AI coding assistant (Claude),
> following a review comment from Sashiko AI review.
>
> Signed-off-by: Brahmajit Das <bdas@suse.de>

[Severity: Low]
This fixes a bug in subpage data folio state re-attachment.  Should this
include:

  Fixes: 32443de3382b ("btrfs: introduce btrfs_subpage for data inodes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203133059.2193=
197-1-listout@listout.xyz?part=3D2

