Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75B77606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ar0ubR9g
Received: by kanga.kvack.org (Postfix)
	id 36AB46B05B3; Tue, 15 Dec 2026 04:43:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31C2A6B05B4; Tue, 15 Dec 2026 04:43:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25A4A6B05B5; Tue, 15 Dec 2026 04:43:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E49866B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:43:29 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2934F40536
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:43:29 +0000 (UTC)
X-FDA: 85545729738.05.4F92E77
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 744AB180014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:43:27 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ar0ubR9g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797327807;
	b=wBFgqregudxrZ2v4lb54UTfXVqQn72sCPeptnnLQYe1oUDmzUknqqq/9+2vn05mxHs8ZDm
	8wMMM3xzkAbT7xYKIwpeXy7q+JygjiffGwQany6AYY+CGtWywg0QX8jB1UQ78S6+883lSS
	JNS0KgdpFKplpXm2Ttbx/bs2ojcOCCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797327807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zzPN7LVU2a5svdbGji82vIZedmsTC60x7WJg4bFXOIA=;
	b=Qr+84bV1C/8aCoB8Eiw8hqTbNNRRgpZvud7GeK/8JMPX/ZVb+H3SfA9zRx9rt11bpTcZ2J
	vmOkZJw1nSOO5F0mjMqBcnTPsiOZCUzd3my0z3RYNpxpEA+Ki3MaNi8kpFOX1zwWRivfP3
	0bC2yEDj5oUiKVz40JlX3wJ2ZYR/aRU=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ar0ubR9g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8F55605DA;
	Tue, 15 Dec 2026 09:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF901F00936;
	Tue, 15 Dec 2026 09:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327806;
	bh=zzPN7LVU2a5svdbGji82vIZedmsTC60x7WJg4bFXOIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ar0ubR9gQm9FlFRvNhGV5XGKmrD1n5gCMP7mWQP5NheVjDiqS+b5n0hiFig4jZbHp
	 blZuVVBKyWSqg+DdGeD7gsXbTxpD/OJNSrkbh7+NKcaNPV1YskseECRoBoO+SQK/0h
	 FqehZ+kPSrlwkEjJKcnAAYa0/ELnwSW8QNQxJapXgifon9GWnIKNW2qEz9aFk49+8H
	 FvAC2Gzw+hj1KReI5pQnVjw9kSxz8h0guIl60uKQ/UR1azlqyApbaNwgUShXSQFKbs
	 9YvgfXKZ6ENDhzhCXJRXCD+9fVusY3WbZ3jLYCBIl1LXm5bBNWzxSeFHCw+EwWoUf1
	 6DO5FCEJsxG2Q==
Date: Tue, 15 Dec 2026 10:43:21 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, Anna Schumaker <anna@kernel.org>
Subject: Re: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
Message-ID: <20261215-stagnation-diese-furor-880139c02120@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
 <sashiko-outbox-270288@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-270288@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 744AB180014
X-Stat-Signature: ni6e6fcnwjepjcs4553fjcdkpk7rhrtd
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797327807-409137
X-HE-Meta: U2FsdGVkX1+wZD6MLuRDgTLsbdzCtSjbWMJZQPUB+mPZkrBTbU87sxL7oWIM0TENYTyu6WpNj8qje7tuGgLJT8oSbVPc9I/gqAgJmvMV3+rRpxYny3JDA9b6IrMDJ12gJu70YYY8Skonm22RI13K+T2CqfBirLiq/ot9/LLejQC3vGTER1Ly5dMr5vxiqqhnIAeO82IfJTh883gAVg5WClIoMj2QCAVPPce0Sp8dTUSpN4XMwP5RDrzwZTANhAqEG+Y7uwvRpcFjTiuZFd4Lvvnl+0RdTYSP8xrdGRxL2D9bqf3mSB99uqC7EZsBOFq0e61PuTsVLFXOhkGOmWM+jPzKzGT8B/jdgfOupSuncUS0w9qd5/kKljEP0QqvbEq93ue2BBCZLornqn2iHtLAKjOBwD+DOpady3dGy/BRk3/kQP8h1MPvew5ECC89DnigkevudBJNnIhi39cJ9f+JqUKiGo1n7iEtHxR9frAWcpMA4GKanMsPDddLj981uAVYsKkod32RyYA8qM5k6mXgl3bgaizPAH31ubb0qL69n+OODYuMjiCEZEQP4w0cok0fclV5+hhQA3+mxQdIelmVVN3r/Q9TE5wvEtwNO5kk3tuDoNUwat/dm/I1qgb25bSUU8p19K1bp4EjDONWHSWIjZq/dUHKCG2ZnrBswOE55FiWLWi/uQh9b8YADfIpEf1dLNd7K+ms+cArY1ojT4kqH03XuHkra+cojw1NPfLWosSFCCdqjb0D/YVImvyE9aaCostGq2pD36FtaAZulMAHZ/InmSQJkEQynvbCcqrnakttTmfrKNrLldXIuEUDQfDEbS9peqU7lH2gghza8IxEAqS8KZ5VQIdjbJSuBMuazT4NZWP2YcOB1sK6p0QWxnaG0b5fnWN59uQ9utlqKP/X5oBVvM8e/J9S7c/diVRvGNov7/xbXYJ79rFbni2vV2j1YqYABddAFg2QbcX1e+D
 WoeOPndx
 l+i91hAd8UF0/j0c++80e+auYR6Rrn4rrYyLdRHX3fLLYhsneLWzv2dzzUdDYmAij5MhK+4ymag0CIMNofwOwbOFNnmPrsGPwJFKB8E4+QMLLTsqMmfIKQ5t7SNZzPxhvnxVaBCl1w4bYchqeCd4abDmiywWwJ2HZTnte7vfB8rHFxOzJwuEz/hoK2t9VPFiuohX1AS2IayKV6WurMDwMMGa2aQbTReEDFpKJ0X5cI+ITszAzmuVldSbvr+BvMj0kVE8Ls2cjI+4lbVRSe9cRlNicZcU9oWSgYgDY/nexD+lAkpaf5IDL9W1UWkTArL6SZOOYUaQmKGFOwzTnf4D/nGKFA/iuBw+nFhz1+d2XandFtRb+W5dR3xkMqoq0PbkXe5wKLWA8Ft/SOj1M7IGsXm3x/b5iDpYZ65GbPcbvhim2to4pXnBZ3imaPPw8ZItt/SGnxE5oX5BareIyIKFAP0MLIc6nm8izEMwTNfJoe6oBPIkVl8xxNyXt/abZlHU9Md77ea25ezoa3Mq4dL7fYnTpuGzmn02Cg1XvSHrOJvcEiPxaTkjuZHf+b6VpWMkm6dneLMlsd1ytR09j9H3SUuhme2IQPNHJ19mZkz7iuHJWABrHNVfiG7NuvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:18:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] block: unlocked integrity reads race with
>   queue_limits_commit_update()

Pre-existing problem.

