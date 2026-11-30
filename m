Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99934606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:18:22 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B8F846B05B3; Mon, 30 Nov 2026 08:18:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3F576B05B7; Mon, 30 Nov 2026 08:18:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A7C8B6B05BA; Mon, 30 Nov 2026 08:18:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 869D46B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:18:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 198D140A40
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:18:21 +0000 (UTC)
X-FDA: 85491839202.19.AD5A28D
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4C90D40016
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:18:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044699;
	b=w5beHvicU3phCLHRKBJ0MMLpIDvyj+qkAJ5Nc7ZqSKMWKqlfT3cJ+McVGMfdEO+ymzlmqJ
	wHCj0HFLFkfe2UQFGZT3zkjgdVRpeSvlfKqMEtBoh7M9Y6dV6MMJDLMZHKJ/4BjAg6CfD0
	XJJdpo4uiizPGvpVKggPg1CiQTNJuVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fz+/vww1tj1KObrtAPx5iqBr6UWAHCynAGHD8U5hyXU=;
	b=cMnN93mJofA3GoT9mjYqiL1gJe5aaYDqIeOxvqdq2wEPz1Ui5Y7YRoBZpM1JB9gnVweCgr
	movbcFqVOlkzm8lZWK3BYWXhkLvMpThvYis3y9Mn+exyepJnWpKFGQmFLy1MdIYpCl8/9F
	BjjLdFyJzUiX0MG+wxJXYDN9PWfQ+fE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=none;
	spf=pass (imf17.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7F59D68AFE; Mon, 30 Nov 2026 14:18:15 +0100 (CET)
Date: Mon, 30 Nov 2026 14:18:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Oscar Salvador <osalvador@suse.de>,
	Logan Gunthorpe <logang@deltatee.com>,
	Leon Romanovsky <leon@kernel.org>, Keith Busch <kbusch@kernel.org>,
	linux-block@vger.kernel.org, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device
 pgmaps
Message-ID: <20261130131814.GD29203@lst.de>
References: <20261126053433.88531-1-namjain@linux.microsoft.com> <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org> <74edd490-26bd-41a4-81ee-cd18b9f28154@linux.microsoft.com> <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Stat-Signature: bkbrjxs1p3aynjfchqfgw798pntykttw
X-Rspamd-Queue-Id: 4C90D40016
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796044699-602519
X-HE-Meta: U2FsdGVkX1+XCv69czraUhazoMV0bZxsrBSDCA7VprPpz4wVJ0GH2PMOGC85zgn7greJR4v6RxNe3ZGq09E7iUAm8EybuJv8AfMzMLQPR911TWSTCv0LG3Ux9X9jRZSUWNE4WA9UWVMgiJZVoUZHWBSLV9UE4oQJijP+HGBeyYdKBzjSDE7dN91VgoMPGdFhHlMIvaF0HbLHC130UaGrcItiaS/pTVMoeBQl/4/6tY51pak1PFufYIwJrAY8MXYX04qK+MzkNe9e2ezB0JezA1+aC0/Yie/27QtWID1iFtTzeJcPrrFLHZtgAUH5qbkv3QzNaOkP8/2+TzVebZWpkCSi3aCkxKj4UPjiInO2TwlWQD3no89ya1QmsG72H7DPSA1Xe3YSePeanjAsOzqhE6WJUktJhNq0DDVbnPti5C0gl6BGIT4yzBPCl14cqI9CoiHV6mAaInZSBE2fTE2CToUJcK9c7GMxSBOCbkAiWDHXFFJqx3PIw6XAlJH4EQXWXQPHDd/P6jJq5AnogB7RHe5IBbLbovcETF+kZlDejYPKIR2s1brFt75PlqRNinqqir0ZsaDsW/bJxixCSRIpURnR5k1QoCUNTOTSQK0g98L8qR0uVRfqOVpyFRRZgatKlHt2FtEV5RLxfDJg++HzawsMYLvkhsUfrsX44Mkmicop2N35OKfIPUVvYZDRAmXTuYFrOSrfqii5OOiyWE4R62oyV3mlFxulwnDGMaCfcP8+SYFa7IydFCHVCL0zYc0WL5nDjVtqN5H/K1f+8xegi/DqptNwfgbf5XGzEhAuD2p1oMRu17a7x6pt+tjAa3ys1ZxXuYkKqqIoqxwdrhq4HJnmEon3Nkc1stNE+DdXxDrdOMQtdAmwrcrksH2LGGD1bASXNSwwAqKY3nOz47LAAtUQ5T6zVtD3ab4YwtS1HdUymGSVs+163IE8h+nMsyQFfubo2BPp0eyyNGDfAm6
 JRfiE9WW
 cQn2NHmngMTF73ZzMre5J3oYwgIqs6o4HKxXnH6BvJejWgH9kW9jXLgBV2Rkkuz5eDF7vnizCU/BgWcSgg3pxRH3xT/XjHqz/vQkcpoPwMckd5ZvdTAP2f0TjV7z84MHqMKchHaHiQS8fZvWYLa9t593UsH4wb9TX928wK1MK5SeInlADa0kqKOr6NzoNpta55y7a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:32:20AM +0100, David Hildenbrand (Arm) wrote:
> Yeah, can we rename the function while moving it? in bio.h the "bio" context was
> quite clear. In memremap.h it's a bit weird.
> 
> If this is all about bios, I'd squeeze that into the filename and make it
> clearer for *what* they are compatible.

This is not about bios at all.  And despite the extremely misleading
subject it also has nothing to do with direct I/O at all.  Fundamentally
is is about dma mapping, as each incompatible pgmap or pgmap vs non-pgmap
pages can't be mapped in the same IOMMU transaction.


