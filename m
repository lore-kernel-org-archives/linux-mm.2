Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57B7C606A6AA
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2oV0Qwh
Received: by kanga.kvack.org (Postfix)
	id 7D1A26B0774; Thu, 10 Dec 2026 05:08:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A8816B0775; Thu, 10 Dec 2026 05:08:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E5DB6B0776; Thu, 10 Dec 2026 05:08:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 162776B0774
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:08:06 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A21271C2CF5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:08:05 +0000 (UTC)
X-FDA: 85527647730.25.A519AD0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 050841C0003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:08:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2oV0Qwh;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796897284;
	b=J0rrrym8oiVgoIn2CMFQNMkmSe+HogPc1RlL3yXaWkRUbt53vE+xB5mGuTc2HFtED2jlWJ
	F+E5w8GsDJBVF60w5mkCOACmZVjNPipsP8q+blSDrIZXerDbnSGdCPfSfsr0Uk5WOAOBuW
	AGg67BGuaVQ2SnDUaL0wJDY/XnAr0sk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796897284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nGRUKxEF3MlAFqhrRWsrkmQc6lU3AnGhBP6i8w9On7s=;
	b=5DL5zwz1msvmqQl0Ey6wuFqd7NKIDdQrIrc5PAs+A6XxbpcwySnKy1YOAUF4jxc1iDPrJq
	J0/oq5ZKgGCViP/rbATMLlyj4pM3H0KJ31npIuy2bad/POaK5/p4VI8rdTwSt3TOVjzH4d
	e0nfKURV+r0ucH+UnesAnzHYLV2rr6Y=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f2oV0Qwh;
	spf=pass (imf21.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B980B404DD;
	Thu, 10 Dec 2026 10:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E721F0092B;
	Thu, 10 Dec 2026 10:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897282;
	bh=nGRUKxEF3MlAFqhrRWsrkmQc6lU3AnGhBP6i8w9On7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f2oV0Qwhq3JvSGehIYjiAV9pzMuJhrHO9fRuxst82DPpEE/KISKAtnXYt+fN2e8vM
	 6rhR38noRCL1HK3cpZgmABk2kVzRn0+PN1E6njVi/VGS9FWoFZtShbtHAbI5Q7ATG0
	 pUvj9xSQDjuEVGq5/2vUyHLChm3jxzc9qYaqFuGH9xzhqNOF879pS4L+viDPLGs/HI
	 1ojRJN+ocuuYrh8xsqf8HyJIsSCY2uNsd3ghCirvqIMI5Va1kF55yQD3Dgtsb8PJh9
	 StP9ZRrNtdXkDPwG+ZTaA2f0zttZ5PaCLTs6UepFkV3H2adWpRvYz+ZTFIXrzEe1Ci
	 Et5hjru6vUG0w==
Date: Thu, 10 Dec 2026 11:07:58 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, 
	linux-mm@kvack.org, Mikhail Rudenko <xyzzy@yandex-team.ru>, 
	Andreas Gruenbacher <agruenba@redhat.com>
Subject: Re: [PATCH v5 0/8] fs: Deferred inode reclaim
Message-ID: <20261210-arztpraxen-grill-baugebiet-86f509769bbc@brauner>
References: <20261201105733.18997-1-jack@suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 050841C0003
X-Rspam-User:
X-Stat-Signature: oypo7rdnt71uyorqwkx7shsucrso8y6u
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796897283-744946
X-HE-Meta: U2FsdGVkX1+6YKh23PPv7AomD1yp69zaxMrBQWSUrOXRUbvJ5tOFoCma52aPy2tvgIffszV1Sl9wfZog05Bcs/emOh/POtdFnUzjJaIWkQUx/tD3aIbqsw7rTUt9VI6tYkC85rhAsJmmQDuCLMAW1YihleKGTaG+4HGDDQzaqyzaeTBef76yKi9PAw6LBIEf9P7cde5lQKB0o+jKFfdbE0inPDwXL4z3clb5FPb8IDT8U2Co3P94Vn+KZzN6I7jY0Fgk9IH7FNFwxaNIy6jOwLIeyhEQrjMDW03fApJ6aJC5z3BEv6ERbAl1TPpMLFHqLkZcIMetbp8H6XcphaIl4u5NoNSZqGnrt2QotmugEvKFczcRLY32uzElbdco9jQOeAcT+gPOBIR72biRr72iRl700uR11Ux3LX2MFuFJ+iLq3I4xLK1i4mwP1mKmoZ0VVcojpklpGTatVTYlUZXzqFEJNYyPL/2IipotzvpEDsnbLQSrsLA1fQk63HjFUjlVm0SvJF1COsBkJG/52C+LaCA4n2bggqDpkC89nWM7uer/dCZgSHfE3/dvZkmaLFSmktyuheTaLRxlRKDth9H1N0Lwe19Dc7/00gb6ha2Xr/I+BSE9NDHiCEYq1ZMaTQkQSYeLOjcUetc54GraZUfFSjeaZ0EFcLIjjAwLSny5X3Q0c6dtXxdFC4fXnQUDJb/qDJDCXRqfmPv+nAJuRkhT2Bng3Vl9zjQkCPOsb92bUxriCL5b9eb+EQTUX5QcHvpOZMlYCUkgLHViGX5lKcKtJOt7+cRVBAwXKQoBDBMzXUyCuM1A4lkRqkCdRbjtgHbcF/U8lSL6J17wrFuYADDzTRwlKyaDtF4BH9Cv/+gmopvDc3aRqP2yF7j//Btzpd8Btj803i6XQqCeWjz8ppn26spURdSLVW3y8B1JQqB0WsQRLgWbWTTzVi2fvUyY+s5poLAk7NiyAAxIpozOj/O
 HezGJiir
 /faf0jyrTN1CCMMX7Tw523EnvRaeCZJjD0hQy67DQkqy/18jIq9h+x35RlImWmHHbrDBNQEeku7bZ7yAthUzs9/0RBT7BlgWEPP//pkh+QvO3W1NvIcM46lUhDyv4x9SB/V7KFgd7ii+3rWk6OexiTkareBspQmr0W2Fau6OgkjK5gTobykvyS46rC8efyZAVE19yKq+Q39uHFNMxf244OF/oPMAFxpVm4WEGn7l+ewI+Kc6OHzfupTvifN9DxSjOnrJpN5L2LSncbVEnb+q6+GijySd7XPmBGujFVDZcHFKmOLVrgyfNJ0DjlratAPotQINRu+7d/+jYA9nL6ROZH/sygYYAEx/xcq23RTgH2sliWzFYWPBtswJBM4fN0m0lACiUQDsdE80PW+KoEYRggCujqt5th3mftiBVT0sh0u1Hv32Pgg44l/y46byKkQUt72We2lyHcRlcCFdTF9T8AWEX1oQTIKzzPQLK3CQ/pl3/gVjEdUFJOk5mTgOkeb8PEXa+PDq/keSBHd57wYMhT3V4Lg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:35:02PM +0100, Jan Kara wrote:
> here is the fifth revision of my patches implementing deferred inode reclaim
> to deal with MM warnings due to GFP_NOFAIL allocations from reclaim paths.
> 1) Inode reclaim can hang on frozen fs now the same way as with deferred inode
> reclaim. So far nobody complained about kswapd being blocked like that and
> blocking deferred inode reclaim worker is going to have even lower impact on
> the system. So this apparently isn't a practical problem today.

I don't think that's true with a WQ_FREEZABLE workqueue.
sb_start_intwrite() waits freezably, so kswapd or a direct reclaimer
stuck there on a frozen fs can still be frozen for suspend. A work item
stuck there can't. It keeps freeze_workqueues_busy() true and suspend
fails. I guess that /sys/power/freeze_filesystems=1 isn't widely used so
it shouldn't be super bad. And we can try and ignore it for now.

It's also not limited to the frozen fs. get_inode_reclaim_batch() pulls
inodes from all queues into the worker's private list. If the worker
blocks on the frozen fs the inodes of other superblocks in its batch are
stuck with it. IOW, deactivate_locked_super() waits for them with
s_umount held? So umounting an unrelated filesystem hangs until the
frozen one is thawed?

I think there's a second problem with 5/8. Evicting an unlinked ext4
inode can iget() xattr inodes:

    ext4_evict_inode()
    -> ext4_xattr_delete_inode()
       -> ext4_xattr_inode_dec_ref_all()
          -> ext4_xattr_inode_iget()
             -> ext4_iget()

This gets deferred with this series. If this is behind the unlinked
parent in the same worker's batch, iget() waits in
__wait_on_freeing_inode() for an eviction only that worker can do. If it
is still on the queue, the only work item queue_deferred_reclaim() wakes
for a small backlog is the one that's already blocked. I think this
deadlocks.

Can you send a v6 that sorts out 5/8? If you get it out soon we can
still land this for v7.5.

