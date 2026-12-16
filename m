Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66E4160A2608
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrA9pkC/
Received: by kanga.kvack.org (Postfix)
	id 8BCAE6B05B1; Wed, 16 Dec 2026 15:54:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86CE96B05B3; Wed, 16 Dec 2026 15:54:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AA1E6B05B4; Wed, 16 Dec 2026 15:54:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 55FE76B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:54:02 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E5E591608FB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:54:01 +0000 (UTC)
X-FDA: 85551048282.15.E2B69D6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id C5D394000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:53:59 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KrA9pkC/";
	spf=pass (imf17.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797454439;
	b=uTYSGaq9A3afJr1BfzBvWpRTzwCNKfDnaElVRQL6UP4CYjzCj9urRRB0YQz9Tn4qzpw2zi
	t/NtQ6EX3sUDGaZM05y76zfdLhkSRgTu8n8fopAChUGBlMsocJxD0pzjV9V3WLQ61LVE5u
	b1k/Mp5MjRLXkO/8JkFWNQOcCv3g9Y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797454439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	b=5XlwW0HHV1s8f+WcfPb2YHCygKMHRRkvnaR2dsD2mVVtyh7UUrgfYw3tA0Kl1M8RDe1VIp
	isTerwIk01snnVgMVPQxIc2XhhTSzEshvnWAwdaa30AlhXmVjZ3hcrto1sugRp2T42wTr+
	By72jtz1YEXwv5Gt5QUcrPokrb57BhU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KrA9pkC/";
	spf=pass (imf17.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30F9860098;
	Wed, 16 Dec 2026 20:53:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15C11F00936;
	Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454438;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KrA9pkC/znm/Hxsn/VC2KJ7XTWbjL8YMZNhSqQl7SbVS/9TBgb1FFDThzsgZEHX8l
	 FiULCbC67d0SetTmbS7Nfl7yL2LMMrELzyVcPvbFfI9fL+SN4g/EbrC/nSw2oy9o9M
	 +8fqYVjBchbBCmq00TqsFBtRBbAPMFSZR6R3/5vRYBr/EutfAeOP1fSKXfeQjUc6ge
	 UHLiRfLhkVWpdtKpF+A4ofl+13nq0G3z6lk8PGeLCs49/2Aav9OVpZrY8nfR9m5n/i
	 lA2R2vYjT/0gDby6OYRsXVtfLzRupCmETFtCM/cEdSEbstqkuNY/2dNfVatmmF3uwP
	 kNbny96LuXicQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0A553780043;
	Wed, 16 Dec 2026 15:53:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:53:58 -0500
X-ME-Sender: <xms:Zfoia3jYgH3G_EI4e5PboQ-UILs-0YJEd8jJdJtkpJOimBFfLhDTAg>
    <xme:Zfoia-3OhqzKvRR9OrmZzqgCM9krpHE8FF9uXtp52lYb82khbwx5DggdnYdj_lAOz
    LXcG52dVsv0bKicc_GBxw_W4yI-pccrCKjuyNPHuDh4ABjf3b9Mp8I>
X-ME-Proxy-Cause: dmFkZTGUkLFnUfvBz42RaUZCLhC9yHSPxZRkTxNh8qwQkhOV3eKJx4owe3pL3GyFplwQjV
    TYkxyMEW61jwqroBjDRFCcnhoH2EDhsxmekKnQjleT9w47fcfMn6ZQsvITJhYTcGd9hWIh
    VH4r/ebpWfsMfhuoDZjNDkshNAftY0PAiKWarSx7Wlo30pj7ay2lf0MOiapbs881capcXP
    4XIsJqXCQSNH9Ou7X9m1pdoBA0wIfRPwiOALOwxDZRMO0wN63DTmZsIM1vSvihUGHf1OB1
    D5c6ezC3U5gCF3ihP+JKNZY5Ao6kl7LZIsVA9Ha1KtfbYNLRkEJWsUkNZvZDZX6mVl/IpX
    PqthlZHqnUpH6K7FCBMSLzIMVJhb3y/TxzfXVDoZGMTfSLcVVozsQ4jA+fTDRrnYbGeIDB
    qMAyV2AHlt9GZcLXsPTJCuIEB1KFYyubqonJmMvnvDkOQeGXV/GZGKCQyyyh8dxYf7iGXz
    /FY2PSQQiLxdKKlUyPwNEn/SAX9SkkHY/0gMiJ0SBwJsWBTSnjX/t2KKU2Y5Lns210iQot
    Ci3jnF1tvMUaCvAm4Ke4Pivl1qcNIXkr2OqOGS+/dQ4BumgwzpVGcRqKQPQqUt0p2XinBn
    klWWzuU5HsFL5VJm1ipVOLVKCRX56hjZBpVEPhwTCCBh5pim9v1PkavrW/JQ
X-ME-Proxy: <xmx:Zfoia32DJvp_KQGzJTkJlBlzuITiYeG52PMBtkdk55dM6XslF7AsQg>
    <xmx:Zfoia3ics2vk5PcOoRSZDUDGSFlTGPkK6WR8ukd5RonUO5BxheKsjw>
    <xmx:ZfoiazSnY63ZhjcRLk-SIBwgSbmdnekWaXOChklmGiYN_C4xJNdBqw>
    <xmx:Zfoia57d9bF-GPW3WsGT7mgpbLGBXewqsIs2PFUodxGOg4kS-kpszw>
    <xmx:Zvoia7wnRXnlnqKgk7otsLDH9AnkCw_ALKf9soFb1UTbsvs_OJgvcWSM>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CBC79F6008F; Wed, 16 Dec 2026 15:53:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AnGefZkeHgAJ
Date: Wed, 16 Dec 2026 15:53:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Mike Rapoport" <rppt@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org, "Matthew Wilcox" <willy@infradead.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org, "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <1797447114.10.2.0@kernel.org>
In-Reply-To: <20261211065803.GA27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C5D394000A
X-Rspam-User:
X-Stat-Signature: if5xqqw3ro6cz7kgg8h55y8dreg6qjho
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797454439-815268
X-HE-Meta: U2FsdGVkX1/qHb9UERqC0GECT1QUX6j8iLPUi09IxRxa5WrHbWn5LncQVva3V+upQmAjQZQ1cx1yY6D+mbK1KNOvnBLyucenjvL2I1rzo2vgdaDlhz9pTAEfdqyeaCibs49nzyF2GE4JW/6ASirDgmXYFgswKrZgzkJo/sdsRQUoWXWgGPXD5O1Daqxjxwh6kmxzVSqpVz3lgXFQ1sDR3gMfp+RVV+tO+jYQ+AdMaRs4x/KFDL0Sv/NuII5fafIgO1q8axEWn4w9PPqM9t8lrTi4xvGJ/hTISCFzEK52EhdHSDAxh/l1UBPsuJR0uzqHf2ql7U55Uj1GMNXwG2P8u0e3zGinERpaGRA1AX4eeGx8y648GJUMm6UfAi7WQrRmQCn08SyRa0+AhYj0w24F7ERH8xxwiuA12+WjWxTB/tozCf4hKGqXKgjL1GD7TDtckfhNrXFqycc1gHV9R93SKduqO85dLu/olgS1xNR+UsBMzDmS2oDZx1tfp/a8gJckqZjbmfFozvaObN5aDoMFivSVNq3hiDSWifshGzRRALgSvaAljUo6SPw4tnu2YWmxdgFWJfB+ANiZLh3RxH/EJRRnPTHiC/XN6Q+jtClNMD0parNkhzK0vzCERzMjT++n+CNH2FukdiTA2Np/VWtvb2j9QlxVccmFC5rJcqGV8Nwdb+murBQcysFFO8RDq245enaWfB6Ro1ataztGwFBFgBCG3xAwq1CG1ALXdH0dePgirAUwkY+OnSkqCx4C/qDyVgQvSkp7ICVUxGHmAKDNqnSFuwgKTVmzrBkCGNiFHO10W69DthzxZhISdgrBftx3Xd0xtrFnWI6p9ZPzWDVfv4CfChHas8fhE/zwMX3NvDAly5dvgHVHIW8kqbnphrHuvkyfvBAT5UemlY3JJRHgSlroDh33l4Bk0CGmoCR8wtQ8Xwy3CsLoonhcmTWVpiye8Wh5wJI1EXhMHcXZZ18
 JiQYN54F
 1s419kxuu5X7qxx+7s7t7tfu9wckijF5ALLRAue4ZLPZaHOu9WS1ZI1c7zodigOqNmQ7cydR17RJPVPfw4k2AOoss3/SdJjlPuuHYd2rJNOXqx2H6otuJZgL6r04QaYd6Q9qJd4JMOMz3D/RGNKwVFxAQuJhtr/zvB8TBxGtXeIJuxq1UVhPBIZ9xoXPH8yu+qC2LxFzy5Lmxmr64XeLdBesRgFhkdrV9puVAAQRQ3ezXvOQl30Nfw/oW19CXajn/SYNxuXiJlKfLeRXBunXHz2BUogWcnGL35VQkPOT7+n2/zDKR1IvuxegEkfaDt/lZZ2fCvQBIfgBsnyTQgK6DZCJ6w6/Tb2PbPhVoT2JQni3mcMYWss8ZM7kIQQk1CL+YujC31OUOLipwAk5V3VBK8DQVV3mTRdNuqz21btrrscV07w6iHUjV5JNRgjbNuEmy6Z6bJhDKBlSixJjaqCPI3emyd+px452gArG4oJtV3rQfeSGxzG25+a/sCaVLx012r6eVdqhCVg9Dj4OGqYYrOSKgIE8zuMXAH4wLxCTRpAs8VlzpgDD8E4x0GQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 1:58 AM, Christoph Hellwig wrote:
> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
> but gup randomly returning -EGAIN and propagating it up looks like
> a real problem.  A killed task should not cause -EAGAIN and this probably
> create problems for tons of callers.
>
> Can we please revisit that design decision in the core gup code?

This got spread over a few threads (apologies). Here's where it all stands
now:

1) GUP returns -EINTR instead of -EAGAIN to a killed task.  v2 uses
   John's diff:
   https://lore.kernel.org/all/20261216185153.1391-1-mason@kernel.org/

2) iomap doesn't report that -EINTR to fserror.  Christian has already
   applied this one:
   https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

3) loop, zloop and ublk stop returning BLK_STS_AGAIN.  Christoph wasn't
   sure about a check in the blk-mq fast path, so v2 fixes the drivers:
   https://lore.kernel.org/all/20261216185153.1409-1-mason@kernel.org/

4) XFS stops overloading -EAGAIN, with one patch for aligned writes and
   one for unaligned:
   https://lore.kernel.org/all/20261216185153.1450-1-mason@kernel.org/

On Monday I said that the -rc6 regression from my 3779fe1637ab didn't
need an XFS change, but that relied on the blk-mq check.  Patch 1 of the
XFS v2 now fixes aligned writes.

-chris

